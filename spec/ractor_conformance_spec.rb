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
  def in_child_ractor(args, body, prelude: "")
    script = +"require \"gb_agencies\"\n"
    script << prelude
    script << "ractor = Ractor.new(#{args.inspect}) { |*a| #{body} }\n"
    script << "print(RUBY_VERSION.start_with?('3.') ? " \
              "ractor.take : ractor.value)\n"

    out, err, status = Open3.capture3(RbConfig.ruby, "-Ilib", "-e", script)
    raise "#{err}#{out}" unless status.success?

    out
  end

  it "resolves standard classes and agencies in a non-main Ractor" do
    result = in_child_ractor(
      "en",
      "gba = GbAgencies::Agencies.new(a[0]); " \
      "[gba.standard_class('national', 'GB', 'recommended'), " \
      "gba.standard_agency('sector', 'AQ', 'guide'), " \
      "gba.standard_agency1('national', 'GB', 'mandatory')].inspect",
    )

    expect(result).to eq(
      '["National standard (Recommended)", ' \
      '"Ministry of Emergency Management", ' \
      '"General Administration of Quality Supervision, Inspection and ' \
      'Quarantine; Standardization Administration of China"]',
    )
  end

  it "resolves Chinese standard classes, agencies and identifiers " \
     "in a non-main Ractor" do
    result = in_child_ractor(
      ["zh",
       { "PRC" => "中华人民共和国", "industry_standard" => "行业标准" }],
      "lang, labels = a[0]; " \
      "gba = GbAgencies::Agencies.new(lang, labels); " \
      "[gba.standard_class('sector', 'AQ', 'guide'), " \
      "gba.standard_agency('national', 'GB', 'mandatory'), " \
      "gba.docidentifier('national', 'GB', 'guide', '2025', '123')].inspect",
    )

    expect(result).to eq(
      '["中华人民共和国安全生产行业标准", ' \
      '["中华人民共和国国家质量监督检验检疫总局", ' \
      '"中国国家标准化管理委员会"], ' \
      '"GB/Z&#x2002;123&mdash;2025"]',
    )
  end

  it "publishes the lookup tables as shareable main-Ractor-only state" do
    prelude = <<~RUBY
      GbAgencies.publish_ractor_state!
      GbAgencies.publish_ractor_state!
      %i[SECTOR NATIONAL LOCAL SCOPEPFX].each do |name|
        table = GbAgencies::Agencies.const_get(name)
        raise "\#{name} is not shareable" unless Ractor.shareable?(table)
      end
    RUBY

    result = in_child_ractor(
      nil,
      "begin; GbAgencies.publish_ractor_state!; :published; " \
      "rescue Ractor::IsolationError; " \
      "GbAgencies::Agencies.new('en').standard_agency('sector', 'GM', " \
      "'guide'); end",
      prelude: prelude,
    )

    expect(result).to eq("State Cryptography Administration")
  end
end
