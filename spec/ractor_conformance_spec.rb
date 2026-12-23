# frozen_string_literal: true

require "spec_helper"
require "open3"
require "rbconfig"

# Ractor contract (gb-agencies#35): metanorma compiles documents in
# non-main Ractors, so the public API has to run there.
#
# Every example runs in a child Ruby process: once a process has spawned a
# Ractor, later examples in it can fail on lazy class-level state, so the
# suite process never creates one.
RSpec.describe "Ractor conformance" do
  # Runs the block inside Ractor.new in a fresh process and returns its
  # printed result. Ractor#take became Ractor#value in Ruby 4.0.
  def in_child_ractor(args, body)
    script = +"require \"gb_agencies\"\n"
    script << "ractor = Ractor.new(#{args.inspect}) { |*a| #{body} }\n"
    script << "print(RUBY_VERSION.start_with?('3.') ? ractor.take : ractor.value)\n"

    out, err, status = Open3.capture3(RbConfig.ruby, "-Ilib", "-e", script)
    raise "#{err}#{out}" unless status.success?

    out
  end

  it "resolves a national standard class and agency in a non-main Ractor" do
    result = in_child_ractor(
      "en",
      "gba = GbAgencies::Agencies.new(a[0]); " \
      "[gba.standard_class('national', 'GB', 'mandatory'), " \
      "gba.standard_agency('national', 'GB', 'mandatory'), " \
      "gba.standard_agency1('national', 'GB', 'recommended')].inspect",
    )

    expect(result).to eq(
      [
        "National standard",
        "General Administration of Quality Supervision, Inspection and " \
        "Quarantine; Standardization Administration of China",
        "General Administration of Quality Supervision, Inspection and " \
        "Quarantine; Standardization Administration of China",
      ].inspect,
    )
  end

  it "resolves a sector standard class and agency in a non-main Ractor" do
    result = in_child_ractor(
      ["en", LABELS],
      "gba = GbAgencies::Agencies.new(*a[0]); " \
      "[gba.standard_class('sector', 'AQ', 'guide'), " \
      "gba.standard_agency('sector', 'AQ', 'guide')].inspect",
    )

    expect(result).to eq(
      [
        "PRC Production Safety Industry Standard",
        "Ministry of Emergency Management",
      ].inspect,
    )
  end

  it "returns a document identifier in a non-main Ractor" do
    result = in_child_ractor(
      "en",
      "gba = GbAgencies::Agencies.new(a[0]); " \
      "[gba.docidentifier('national', 'GB', 'recommended', '2025', '123'), " \
      "gba.docidentifier('group', 'PREFIX', 'guide', '2002', '123')].inspect",
    )

    expect(result).to eq(
      ["GB/T&#x2002;123&mdash;2025", "T/PREFIX 123&mdash;2002"].inspect,
    )
  end

  it "validates a prefix in a non-main Ractor" do
    result = in_child_ractor(
      "en",
      "gba = GbAgencies::Agencies.new(a[0]); " \
      "[gba.gbtype_validate('national', 'GB')[:name], " \
      "gba.gbtype_validate('sector', 'ZZ').inspect].inspect",
    )

    expect(result).to eq('["National standard", "nil"]')
  end
end
