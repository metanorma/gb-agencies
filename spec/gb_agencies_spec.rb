require "spec_helper"

RSpec.describe GbAgencies do
  guidance_mandates = %w[guide guidelines]
  {
    "zh" => "中华人民共和国国家标准化指导性技术文件",
    "en" => "Standardized guidelines",
  }.each do |language, title|
    guidance_mandates.each do |mandate|
      it "returns the national #{mandate} title in #{language}" do
        gba = GbAgencies::Agencies.new(language)
        expect(gba.standard_class("national", "GB", mandate)).to eq title
      end

      it "returns the national #{mandate} agency in #{language}" do
        gba = GbAgencies::Agencies.new(language)
        expect(gba.standard_agency("national", "GB", mandate)).to eq(
          gba.standard_agency("national", "GB/Z", nil),
        )
      end

      it "returns the national #{mandate} agency string in #{language}" do
        gba = GbAgencies::Agencies.new(language)
        expect(gba.standard_agency1("national", "GB", mandate)).to eq(
          gba.standard_agency1("national", "GB/Z", nil),
        )
      end

      it "returns a GB/Z identifier for #{mandate} in #{language}" do
        gba = GbAgencies::Agencies.new(language)
        expect(gba.docidentifier("national", "GB", mandate, "2025",
                                 "123")).to eq(
                                   "GB/Z&#x2002;123&mdash;2025",
                                 )
      end
    end
  end

  mandates = %w[mandatory recommended guide]
  {
    "zh" => {
      labels: { "PRC" => "中华人民共和国", "industry_standard" => "行业标准" },
      prefixes: {
        "AQ" => ["中华人民共和国安全生产行业标准", "应急管理部"],
        "BB" => ["中华人民共和国包装行业标准", "工业和信息化部"],
        "ZZ" => ["中华人民共和国XXXX行业标准", nil],
      },
    },
    "en" => {
      labels: LABELS,
      prefixes: {
        "AQ" => ["PRC Production Safety Industry Standard",
                 "Ministry of Emergency Management"],
        "BB" => ["PRC Packaging Industry Standard",
                 "Ministry of Industry and Information Technology"],
        "ZZ" => ["PRC XXXX Industry Standard", nil],
      },
    },
  }.each do |language, data|
    data.fetch(:prefixes).each do |prefix, (standard_class, agency)|
      mandates.each do |mandate|
        it "resolves professional #{prefix} #{mandate} in #{language}",
           :aggregate_failures do
          gba = GbAgencies::Agencies.new(language, data.fetch(:labels))
          args = ["professional", prefix, mandate]
          expect(gba.standard_class(*args)).to eq standard_class
          expect(gba.standard_agency(*args)).to eq agency
          expect(gba.standard_agency1(*args)).to eq agency
        end
      end
    end
  end

  it "returns standard class in English" do
    gba = GbAgencies::Agencies.new("en", LABELS, "My Org")
    expect(gba.standard_class("national", "GB", "mandatory")).to eq "National standard"
    expect(gba.standard_class("national", "GB", "recommended")).to eq "National standard (Recommended)"
    expect(gba.standard_class("national", "GB", "guide")).to eq "Standardized guidelines"
    expect(gba.standard_class("sector", "AQ", "guide")).to eq "PRC Production Safety Industry Standard"
    expect(gba.standard_class("local", "81", "guide")).to eq "Hong Kong Special Administrative Region Local Standard"
    expect(gba.standard_class("enterprise", "ZZZ", "guide")).to eq "My Org Enterprise Standard"
    expect(gba.standard_class("group", "ZZZ", "guide")).to eq "Group Standard"
  end

  it "returns standard class in Chinese" do
    gba = GbAgencies::Agencies.new("zh", LABELS, "My Org")
    expect(gba.standard_class("national", "GB", "mandatory")).to eq "\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u6807\u51C6"
    expect(gba.standard_class("national", "GB", "recommended")).to eq "\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u6807\u51C6"
    expect(gba.standard_class("national", "GB", "guide")).to eq "\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u6807\u51C6\u5316\u6307\u5BFC\u6027\u6280\u672F\u6587\u4EF6"
    expect(gba.standard_class("sector", "AQ", "guide")).to eq "PRC\u5B89\u5168\u751F\u4EA7Industry Standard"
    expect(gba.standard_class("local", "81", "guide")).to eq "\u9999\u6E2F\u7279\u522B\u884C\u653F\u533ALocal Standard"
    expect(gba.standard_class("enterprise", "ZZZ", "guide")).to eq "My OrgEnterprise Standard"
    expect(gba.standard_class("group", "ZZZ", "guide")).to eq "Group Standard"
  end

  it "returns standard agency in English as single string" do
    gba = GbAgencies::Agencies.new("en", LABELS, "My Org")
    expect(gba.standard_agency1("national", "GB", "mandatory")).to eq "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China"
    expect(gba.standard_agency1("national", "GB", "recommended")).to eq "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China"
    expect(gba.standard_agency1("national", "GB", "guide")).to eq "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China"
    expect(gba.standard_agency1("sector", "AQ", "guide")).to eq "Ministry of Emergency Management"
    expect(gba.standard_agency1("local", "81", "guide")).to eq "Hong Kong Special Administrative Region"
    expect(gba.standard_agency1("enterprise", "ZZZ", "guide")).to eq "My Org"
    expect(gba.standard_agency1("group", "ZZZ", "guide")).to eq "My Org"
  end

  it "returns standard agency in Chinese as single string" do
    gba = GbAgencies::Agencies.new("zh", LABELS, "My Org")
    expect(gba.standard_agency1("national", "GB", "mandatory")).to eq "\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u8D28\u91CF\u76D1\u7763\u68C0\u9A8C\u68C0\u75AB\u603B\u5C40 \u4E2D\u56FD\u56FD\u5BB6\u6807\u51C6\u5316\u7BA1\u7406\u59D4\u5458\u4F1A"
    expect(gba.standard_agency1("national", "GB", "recommended")).to eq "\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u8D28\u91CF\u76D1\u7763\u68C0\u9A8C\u68C0\u75AB\u603B\u5C40 \u4E2D\u56FD\u56FD\u5BB6\u6807\u51C6\u5316\u7BA1\u7406\u59D4\u5458\u4F1A"
    expect(gba.standard_agency1("national", "GB", "guide")).to eq "\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u8D28\u91CF\u76D1\u7763\u68C0\u9A8C\u68C0\u75AB\u603B\u5C40 \u4E2D\u56FD\u56FD\u5BB6\u6807\u51C6\u5316\u7BA1\u7406\u59D4\u5458\u4F1A"
    expect(gba.standard_agency1("sector", "AQ", "guide")).to eq "应急管理部"
    expect(gba.standard_agency1("local", "81", "guide")).to eq "\u9999\u6E2F\u7279\u522B\u884C\u653F\u533A"
    expect(gba.standard_agency1("enterprise", "ZZZ", "guide")).to eq "My Org"
    expect(gba.standard_agency1("group", "ZZZ", "guide")).to eq "My Org"
  end

  it "returns standard agency in English as string or array" do
    gba = GbAgencies::Agencies.new("en", LABELS, "My Org")
    expect(gba.standard_agency("national", "GB", "mandatory")).to eq "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China"
    expect(gba.standard_agency("national", "GB", "recommended")).to eq "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China"
    expect(gba.standard_agency("national", "GB", "guide")).to eq "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China"
    expect(gba.standard_agency("sector", "AQ", "guide")).to eq "Ministry of Emergency Management"
    expect(gba.standard_agency("local", "81", "guide")).to eq "Hong Kong Special Administrative Region"
    expect(gba.standard_agency("enterprise", "ZZZ", "guide")).to eq "My Org"
    expect(gba.standard_agency("group", "ZZZ", "guide")).to eq "My Org"
  end

  it "returns standard agency in Chinese as string or array" do
    gba = GbAgencies::Agencies.new("zh", LABELS, "My Org")
    expect(gba.standard_agency("national", "GB", "mandatory")).to eq  ["\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u8D28\u91CF\u76D1\u7763\u68C0\u9A8C\u68C0\u75AB\u603B\u5C40", "\u4E2D\u56FD\u56FD\u5BB6\u6807\u51C6\u5316\u7BA1\u7406\u59D4\u5458\u4F1A"]
    expect(gba.standard_agency("national", "GB", "recommended")).to eq  ["\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u8D28\u91CF\u76D1\u7763\u68C0\u9A8C\u68C0\u75AB\u603B\u5C40", "\u4E2D\u56FD\u56FD\u5BB6\u6807\u51C6\u5316\u7BA1\u7406\u59D4\u5458\u4F1A"]
    expect(gba.standard_agency("national", "GB", "guide")).to eq  ["\u4E2D\u534E\u4EBA\u6C11\u5171\u548C\u56FD\u56FD\u5BB6\u8D28\u91CF\u76D1\u7763\u68C0\u9A8C\u68C0\u75AB\u603B\u5C40", "\u4E2D\u56FD\u56FD\u5BB6\u6807\u51C6\u5316\u7BA1\u7406\u59D4\u5458\u4F1A"]
    expect(gba.standard_agency("sector", "AQ", "guide")).to eq "应急管理部"
    expect(gba.standard_agency("local", "81", "guide")).to eq "\u9999\u6E2F\u7279\u522B\u884C\u653F\u533A"
    expect(gba.standard_agency("enterprise", "ZZZ", "guide")).to eq "My Org"
    expect(gba.standard_agency("group", "ZZZ", "guide")).to eq "My Org"
  end

  {
    "AQ" => ["应急管理部", "Ministry of Emergency Management"],
    "BB" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "CH" => ["自然资源部", "Ministry of Natural Resources"],
    "CJ" => ["住房和城乡建设部", "Ministry of Housing and Urban-Rural Development"],
    "CY" => ["国家新闻出版署", "National Press and Publication Administration"],
    "DA" => ["国家档案局", "National Archives Administration"],
    "DB" => ["中国地震局", "China Earthquake Administration"],
    "DL" => ["国家能源局", "National Energy Administration"],
    "DZ" => ["自然资源部", "Ministry of Natural Resources"],
    "FZ" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "GH" => ["中华全国供销合作总社", "All China Federation of Supply and Marketing Cooperatives"],
    "GM" => ["国家密码管理局", "State Cryptography Administration"],
    "HG" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "HJ" => ["生态环境部", "Ministry of Ecology and Environment"],
    "HY" => ["自然资源部", "Ministry of Natural Resources"],
    "JB" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "JC" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "JG" => ["住房和城乡建设部", "Ministry of Housing and Urban-Rural Development"],
    "JT" => ["交通运输部", "Ministry of Transport"],
    "LB" => ["文化和旅游部", "Ministry of Culture and Tourism"],
    "LD" => ["人力资源和社会保障部", "Ministry of Human Resources and Social Security"],
    "LS" => ["国家粮食和物资储备局", "National Food and Strategic Reserves Administration"],
    "LY" => ["国家林业和草原局", "National Forestry and Grassland Administration"],
    "MH" => ["中国民用航空局", "Civil Aviation Administration of China"],
    "MT" => ["国家能源局", "National Energy Administration"],
    "NY" => ["农业农村部", "Ministry of Agriculture and Rural Affairs"],
    "QB" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "QC" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "SC" => ["农业农村部", "Ministry of Agriculture and Rural Affairs"],
    "SH" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "SN" => ["海关总署", "General Administration of Customs"],
    "SY" => ["国家能源局", "National Energy Administration"],
    "TB" => ["国家铁路局", "National Railway Administration"],
    "TD" => ["自然资源部", "Ministry of Natural Resources"],
    "TY" => ["国家体育总局", "General Administration of Sport of China"],
    "WB" => ["国家发展和改革委员会", "National Development and Reform Commission"],
    "WH" => ["文化和旅游部", "Ministry of Culture and Tourism"],
    "WM" => ["商务部", "Ministry of Commerce"],
    "WS" => ["国家卫生健康委员会", "National Health Commission"],
    "WW" => ["国家文物局", "National Cultural Heritage Administration"],
    "XB" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "YB" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "YC" => ["国家烟草专卖局", "State Tobacco Monopoly Administration"],
    "YD" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "YS" => ["工业和信息化部", "Ministry of Industry and Information Technology"],
    "YY" => ["国家药品监督管理局", "National Medical Products Administration"],
    "YZ" => ["国家邮政局", "State Post Bureau"],
    "ZY" => ["国家中医药管理局", "National Administration of Traditional Chinese Medicine"],
  }.each do |prefix, (zh, en)|
    it "returns the confirmed sector agency for #{prefix} in both languages" do
      expect(GbAgencies::Agencies.new("zh").standard_agency("sector", prefix, "guide")).to eq zh
      expect(GbAgencies::Agencies.new("en").standard_agency("sector", prefix, "guide")).to eq en
    end
  end

  it "returns document identifier" do
    gba = GbAgencies::Agencies.new("en", LABELS, "My Org")
    expect(gba.docidentifier("local", "PREFIX", "guide", "2002", "123")).to eq "DBPREFIX/Z 123&mdash;2002"
    expect(gba.docidentifier("group", "PREFIX", "guide", "2002", "123")).to eq "T/PREFIX 123&mdash;2002"
    expect(gba.docidentifier("enterprise", "PREFIX", "guide", "2002", "123")).to eq "Q/PREFIX 123&mdash;2002"
    expect(gba.docidentifier("group", "ABC", "recommended", nil, "80021.1")).to eq "T/ABC 80021.1"
    expect(gba.docidentifier("sector", "PREFIX", "guide", "2002", "123")).to eq "PREFIX/Z&#x2002;123&mdash;2002"
    expect(gba.docidentifier("national", "PREFIX", "guide", "2002", "123")).to eq "PREFIX/Z&#x2002;123&mdash;2002"
    expect(gba.docidentifier("national", "PREFIX", "guide", nil, "123")).to eq "PREFIX/Z&#x2002;123"
    expect(gba.docidentifier(nil, "PREFIX", "guide", nil, "123")).to eq "123"
    expect(gba.docidentifier("national", "PREFIX", "guide", nil, "/123")).to eq "PREFIX/Z/123"
    expect(gba.docidentifier("group", "PREFIX", "guide", nil, "/123")).to eq "T/PREFIX/123"
  end

  it "validates prefixes" do
    gba = GbAgencies::Agencies.new("en", LABELS, "My Org")
    expect { gba.gbtype_validate("national", "ZZ") }.to output(/ZZ is not a recognised national prefix/).to_stderr
    expect { gba.gbtype_validate("national", "GB") }.not_to output(/GB is not a recognised national prefix/).to_stderr
    expect { gba.gbtype_validate("sector", "ZZ") }.to output(/ZZ is not a recognised sector prefix/).to_stderr
    expect { gba.gbtype_validate("sector", "NY") }.not_to output(/NY is not a sector national prefix/).to_stderr
    expect { gba.gbtype_validate("local", "ZZ") }.to output(/ZZ is not a recognised local prefix/).to_stderr
    expect { gba.gbtype_validate("local", "81") }.not_to output(/81 is not a recognised local prefix/).to_stderr
  end
end
