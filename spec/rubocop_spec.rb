require "json"
require "open3"
require "rubocop"

RSpec.describe RuboCop do
  subject(:result) do
    root = File.expand_path("..", __dir__)
    Open3.capture3(
      "bundle", "exec", "rubocop", "--cache", "false", "--format", "json",
      "lib/gb_agencies/version.rb", chdir: root
    )
  end

  let(:report) { JSON.parse(result.first) }

  it "loads the configuration without crashing" do
    # Exit 1 reports offenses; exit 2 indicates an error.
    expect([0, 1]).to include(result.last.exitstatus), result[1]
  end

  it "reports on the requested Ruby file" do
    expect(report.fetch("files").map { |file| file.fetch("path") })
      .to eq(["lib/gb_agencies/version.rb"])
  end

  it "inspects the file with the configured plugins" do
    expect(report.fetch("summary").fetch("inspected_file_count")).to eq(1)
  end
end
