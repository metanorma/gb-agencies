module GbAgencies
  class Agencies
    def initialize(lang, labels = nil, issuer = nil)
      @lang = lang
      @labels = labels || { "PRC" => "", "industry_standard" => "",
                            "local_standard" => "", "enterprise_standard" => "",
                            "group_standard" => "" }
      @issuer = issuer || "(not supplied)"
    end

    SECTOR = { "zh" => {
      AQ: { industry: "安全生产", admin: "应急管理部" },
      BB: { industry: "包装", admin: "工业和信息化部" },
      CB: { industry: "船舶", admin: "国防科学工业委员会" },
      CH: { industry: "测绘", admin: "自然资源部" },
      CJ: { industry: "城镇建设", admin: "住房和城乡建设部" },
      CY: { industry: "新闻出版", admin: "国家新闻出版署" },
      DA: { industry: "档案", admin: "国家档案局" },
      DB: { industry: "地震", admin: "中国地震局" },
      DL: { industry: "电力", admin: "国家能源局" },
      DZ: { industry: "地质矿产", admin: "自然资源部" },
      EJ: { industry: "核工业", admin: "国防科学工业委员会" },
      FZ: { industry: "纺织", admin: "工业和信息化部" },
      GA: { industry: "公共安全", admin: "公安部" },
      GH: { industry: "供销", admin: "中华全国供销合作总社" },
      GM: { industry: "密码", admin: "国家密码管理局" },
      GY: { industry: "广播电影电视", admin: "国家广播电影电视总局" },
      HB: { industry: "航空", admin: "国防科学工业委员会" },
      HG: { industry: "化工", admin: "工业和信息化部" },
      HJ: { industry: "环境保护", admin: "生态环境部" },
      HS: { industry: "海关", admin: "海关总署" },
      HY: { industry: "海洋", admin: "自然资源部" },
      JB: { industry: "机械", admin: "工业和信息化部" },
      JC: { industry: "建材", admin: "工业和信息化部" },
      JG: { industry: "建筑工业", admin: "住房和城乡建设部" },
      JR: { industry: "金融", admin: "中国人民银行" },
      JT: { industry: "交通", admin: "交通运输部" },
      JY: { industry: "教育", admin: "教育部" },
      LB: { industry: "旅游", admin: "文化和旅游部" },
      LD: { industry: "劳动和劳动安全", admin: "人力资源和社会保障部" },
      LS: { industry: "粮食", admin: "国家粮食和物资储备局" },
      LY: { industry: "林业", admin: "国家林业和草原局" },
      MH: { industry: "民用航空", admin: "中国民用航空局" },
      MT: { industry: "煤炭", admin: "国家能源局" },
      MZ: { industry: "民政", admin: "民政部" },
      NY: { industry: "农业", admin: "农业农村部" },
      QB: { industry: "轻工", admin: "工业和信息化部" },
      QC: { industry: "汽车", admin: "工业和信息化部" },
      QJ: { industry: "航天", admin: "国防科学工业委员会" },
      QX: { industry: "气象", admin: "中国气象局" },
      SB: { industry: "国内贸易", admin: "商务部" },
      SC: { industry: "水产", admin: "农业农村部" },
      SH: { industry: "石油化工", admin: "工业和信息化部" },
      SJ: { industry: "电子", admin: "信息产业部" },
      SL: { industry: "水利", admin: "水利部" },
      SN: { industry: "商检", admin: "海关总署" },
      SY: { industry: "石油天然气", admin: "国家能源局" },
      TB: { industry: "铁道", admin: "国家铁路局" },
      TD: { industry: "土地管理", admin: "自然资源部" },
      TJ: { industry: "铁道交通", admin: "铁道部标准所" },
      TY: { industry: "体育", admin: "国家体育总局" },
      WB: { industry: "物资管理", admin: "国家发展和改革委员会" },
      WH: { industry: "文化", admin: "文化和旅游部" },
      WJ: { industry: "兵工民品", admin: "国防科学工业委员会" },
      WM: { industry: "外经贸", admin: "商务部" },
      WS: { industry: "卫生", admin: "国家卫生健康委员会" },
      WW: { industry: "文物保护", admin: "国家文物局" },
      XB: { industry: "稀土", admin: "工业和信息化部" },
      YB: { industry: "黑色冶金", admin: "工业和信息化部" },
      YC: { industry: "烟草", admin: "国家烟草专卖局" },
      YD: { industry: "通信", admin: "工业和信息化部" },
      YS: { industry: "有色冶金", admin: "工业和信息化部" },
      YY: { industry: "医药", admin: "国家药品监督管理局" },
      YZ: { industry: "邮政", admin: "国家邮政局" },
      ZY: { industry: "中医药", admin: "国家中医药管理局" },
    }, 
    "en" => {
      AQ: { industry: "Production Safety", admin: "Ministry of Emergency Management" },
      BB: { industry: "Packaging", admin: "Ministry of Industry and Information Technology" },
      CB: { industry: "Ships", admin: "National Defense Commission" },
      CH: { industry: "Surveying and Mapping", admin: "Ministry of Natural Resources" },
      CJ: { industry: "Town Construction", admin: "Ministry of Housing and Urban-Rural Development" },
      CY: { industry: "News Publishing", admin: "National Press and Publication Administration" },
      DA: { industry: "Archiving", admin: "National Archives Administration" },
      DB: { industry: "Seismology", admin: "China Earthquake Administration" },
      DL: { industry: "Electricity", admin: "National Energy Administration" },
      DZ: { industry: "Geological and Mineral Products", admin: "Ministry of Natural Resources" },
      EJ: { industry: "Nuclear Industry", admin: "National Defense Commission" },
      FZ: { industry: "Textile", admin: "Ministry of Industry and Information Technology" },
      GA: { industry: "Public Safety", admin: "Ministry of Public Security" },
      GH: { industry: "Supply and Marketing", admin: "All China Federation of Supply and Marketing Cooperatives" },
      GM: { industry: "Cryptography", admin: "State Cryptography Administration" },
      GY: { industry: "Radio, Film and Television", admin: "State Administration of Radio, Film and Television" },
      HB: { industry: "Aviation", admin: "National Defense Commission" },
      HG: { industry: "Chemical Industry", admin: "Ministry of Industry and Information Technology" },
      HJ: { industry: "Environmental Protection", admin: "Ministry of Ecology and Environment" },
      HS: { industry: "Customs", admin: "General Administration of Customs" },
      HY: { industry: "Oceanography", admin: "Ministry of Natural Resources" },
      JB: { industry: "Mechanical Engineering", admin: "Ministry of Industry and Information Technology" },
      JC: { industry: "Building Materials", admin: "Ministry of Industry and Information Technology" },
      JG: { industry: "Construction Industry", admin: "Ministry of Housing and Urban-Rural Development" },
      JR: { industry: "Financial", admin: "People’s Bank of China" },
      JT: { industry: "Traffic", admin: "Ministry of Transport" },
      JY: { industry: "Education", admin: "Ministry of Education" },
      LB: { industry: "Tourism", admin: "Ministry of Culture and Tourism" },
      LD: { industry: "Labor and Work Safety", admin: "Ministry of Human Resources and Social Security" },
      LS: { industry: "Food", admin: "National Food and Strategic Reserves Administration" },
      LY: { industry: "Forestry", admin: "National Forestry and Grassland Administration" },
      MH: { industry: "Civil Aviation", admin: "Civil Aviation Administration of China" },
      MT: { industry: "Coal", admin: "National Energy Administration" },
      MZ: { industry: "Civil Affairs", admin: "Ministry of Civil Affairs" },
      NY: { industry: "Agriculture", admin: "Ministry of Agriculture and Rural Affairs" },
      QB: { industry: "Light Industry", admin: "Ministry of Industry and Information Technology" },
      QC: { industry: "Automotive", admin: "Ministry of Industry and Information Technology" },
      QJ: { industry: "Aerospace", admin: "National Defense Commission" },
      QX: { industry: "Meteorological", admin: "China Meteorological Administration" },
      SB: { industry: "Domestic Business", admin: "Ministry of Commerce" },
      SC: { industry: "Aquatic Products", admin: "Ministry of Agriculture and Rural Affairs" },
      SH: { industry: "Petrochemical", admin: "Ministry of Industry and Information Technology" },
      SJ: { industry: "Electronics", admin: "Ministry of Information Industry" },
      SL: { industry: "Water Resources", admin: "Ministry of Water Resources" },
      SN: { industry: "Inspection", admin: "General Administration of Customs" },
      SY: { industry: "Natural Gas", admin: "National Energy Administration" },
      TB: { industry: "Rail Transport", admin: "National Railway Administration" },
      TD: { industry: "Land Management", admin: "Ministry of Natural Resources" },
      TJ: { industry: "Railway Traffic", admin: "Ministry of Railways Standards" },
      TY: { industry: "Sports", admin: "General Administration of Sport of China" },
      WB: { industry: "Materials Management", admin: "National Development and Reform Commission" },
      WH: { industry: "Culture", admin: "Ministry of Culture and Tourism" },
      WJ: { industry: "Ordnance", admin: "National Defense Commission" },
      WM: { industry: "Foreign Trade", admin: "Ministry of Commerce" },
      WS: { industry: "Health", admin: "National Health Commission" },
      WW: { industry: "Cultural Relics Protection", admin: "National Cultural Heritage Administration" },
      XB: { industry: "Rare Earths", admin: "Ministry of Industry and Information Technology" },
      YB: { industry: "Ferrous Metallurgy", admin: "Ministry of Industry and Information Technology" },
      YC: { industry: "Tobacco", admin: "State Tobacco Monopoly Administration" },
      YD: { industry: "Communication", admin: "Ministry of Industry and Information Technology" },
      YS: { industry: "Non-Ferrous Metallurgy", admin: "Ministry of Industry and Information Technology" },
      YY: { industry: "Medicine", admin: "National Medical Products Administration" },
      YZ: { industry: "Postal", admin: "State Post Bureau" },
      ZY: { industry: "Chinese Medicine", admin: "National Administration of Traditional Chinese Medicine" },
    }
    }.freeze

    NATIONAL = {
      "zh" => {
        GB: { name: "中华人民共和国国家标准",
              admin: ["中华人民共和国国家质量监督检验检疫总局", "中国国家标准化管理委员会"] },
      "GB/T": { name: "中华人民共和国国家标准",
                admin: ["中华人民共和国国家质量监督检验检疫总局", "中国国家标准化管理委员会"] },
      "GB/Z": { name: "中华人民共和国国家标准化指导性技术文件",
                admin: ["中华人民共和国国家质量监督检验检疫总局", "中国国家标准化管理委员会"] },
      GBZ: { name: "中华人民共和国国家职业卫生标准", admin: "中华人民共和国卫生部" },
      GJB: { name: "中华人民共和国国家军用标准", admin: "中国人民解放军装备总部" },
      GBn: { name: "中华人民共和国国家内部标准", admin: "" },
      GHZB: { name: "中华人民共和国国家环境质量标准", admin: "" },                                                                                                                  GWKB: { name: "中华人民共和国国家环境保护标准", admin: "环境保护部" },
      GWPB: { name: "中华人民共和国国家污染物排放标准", admin: "" },
      JJF: { name: "中华人民共和国国家计量技术规范", admin: "中华人民共和国国家质量监督检验检疫总局" },
      JJG: { name: "中华人民共和国国家计量检定规程", admin: "中华人民共和国国家质量监督检验检疫总局" },
      },
      "en" => {
        GB: { name: "National standard",
              admin: "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China" },
              "GB/T": { name: "National standard (Recommended)",
                        admin: "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China" },
                        "GB/Z": { name: "Standardized guidelines",
                                  admin: "General Administration of Quality Supervision, Inspection and Quarantine; Standardization Administration of China" },
                                  GBZ: { name: "National occupational health standards", admin: "Ministry of Health" },
                                  GJB: { name: "National military standards", admin: "Chinese People’s Liberation Army Equipment Headquarters" },
                                  GBn: { name: "National internal standards", admin: "" },
                                  GHZB: { name: "National environmental quality standards", admin: "" },                                                                                                                  GWKB: { name: "National Environmental Protection Standards", admin: "Ministry of Environmental Protection" },
                                  GWPB: { name: "National pollutant discharge standards", admin: "" },
                                  JJF: { name: "National calibration specifications", admin: "General Administration of Quality Supervision, Inspection and Quarantine" },
                                  JJG: { name: "National calibration verification regulations", admin: "General Administration of Quality Supervision, Inspection and Quarantine" },
      }
    }.freeze

    LOCAL = {
      "zh" => {
        "11": "北京市",
        "12": "天津市",
        "13": "河北省",
        "14": "山西省",
        "15": "内蒙古自治区",
        "21": "辽宁省",
        "22": "吉林省",
        "23": "黑龙江省",
        "31": "上海市",
        "32": "江苏省",
        "33": "浙江省",
        "34": "安徽省",
        "35": "福建省",
        "36": "江西省",
        "37": "山东省",
        "41": "河南省",
        "42": "湖北省",
        "43": "湖南省",
        "44": "广东省",
        "45": "广西壮族自治区",
        "46": "海南省",
        "50": "重庆市",
        "51": "四川省",
        "52": "贵州省",
        "53": "云南省",
        "54": "西藏自治区",
        "61": "陕西省",
        "62": "甘肃省",
        "63": "青海省",
        "64": "宁夏回族自治区",
        "65": "新疆维吾尔自治区",
        "71": "台湾省",
        "81": "香港特别行政区",
        "82": "澳门特别行政区",
      }, 
      "en" => {
        "11": "Beijing City",
        "12": "Tianjin",
        "13": "Hebei Province",
        "14": "Shanxi Province",
        "15": "Inner Mongolia Autonomous Region",
        "21": "Liaoning Province",
        "22": "Jilin Province",
        "23": "Heilongjiang Province",
        "31": "Shanghai",
        "32": "Jiangsu Province",
        "33": "Zhejiang Province",
        "34": "Anhui Province",
        "35": "Fujian Province",
        "36": "Jiangxi Province",
        "37": "Shandong Province",
        "41": "Henan Province",
        "42": "Hubei Province",
        "43": "Hunan Province",
        "44": "Guangdong Province",
        "45": "Guangxi Zhuang Autonomous Region",
        "46": "Hainan",
        "50": "Chongqing",
        "51": "Sichuan Province",
        "52": "Guizhou Province",
        "53": "Yunnan Province",
        "54": "Tibet Autonomous Region",
        "61": "Shaanxi Province",
        "62": "Gansu Province",
        "63": "Qinghai Province",
        "64": "Ningxia Hui Autonomous Region",
        "65": "Xinjiang Uygur Autonomous Region",
        "71": "Taiwan Province",
        "81": "Hong Kong Special Administrative Region",
        "82": "Macao Special Administrative Region",
      }
    }.freeze

    def gb_mandate_suffix(prefix, mandate)
      if prefix == "GB"
        prefix += "/T" if mandate == "recommended"
        prefix += "/Z" if %w[guide guidelines].include?(mandate)
      end
      prefix
    end

    def mandate_suffix(prefix, mandate)
      prefix += "/T" if mandate == "recommended"
      prefix += "/Z" if %w[guide guidelines].include?(mandate)
      prefix
    end

    def standard_class(scope, prefix, mandate)
      spc = @lang == "zh" ? "" : " "
      case scope
      when "national"
        NATIONAL&.dig(@lang, gb_mandate_suffix(prefix, mandate).to_sym,
                      :name) || "XXXX"
      when "sector", "professional"
        "#{@labels["PRC"]}#{spc}#{SECTOR&.dig(@lang, prefix.to_sym, 
        :industry) || 'XXXX'}#{spc}#{@labels["industry_standard"]}"
      when "local"
        "#{LOCAL&.dig(@lang, prefix.to_sym) || 'XXXX'}#{spc}#{@labels["local_standard"]}"
        when "enterprise" 
          #issuer = get_metadata[:issuer]
          "#{@issuer}#{spc}#{@labels["enterprise_standard"]}"
        when "group" then @labels["group_standard"]
        end
    end

    # return agency name as single string
    def standard_agency1(scope, prefix, mandate)
      case scope
      when "national"
        ret = NATIONAL&.dig(@lang, gb_mandate_suffix(prefix, mandate).to_sym,
                            :admin) || nil
        ret = ret.join(" ") if ret && ret.is_a?(Array)
        ret
      when "sector", "professional"
        SECTOR&.dig(@lang, prefix.to_sym, :admin) || nil
      when "local"
        LOCAL&.dig(@lang, prefix.to_sym) || nil 
      when "enterprise", "group"
        @issuer || nil
      end
    end

    # return agency name, allowing arrays in output
    def standard_agency(scope, prefix, mandate)
      case scope
      when "national"
        NATIONAL&.dig(@lang, gb_mandate_suffix(prefix, mandate).to_sym,
                      :admin) || nil
      when "sector", "professional"
        SECTOR&.dig(@lang, prefix.to_sym, :admin) || nil
      when "local"
        "#{LOCAL&.dig(@lang, prefix.to_sym) || 'XXXX'}#{@labels["local_issuer"]}" 
      when "enterprise", "group"
        @issuer || nil
      end
    end

    SCOPEPFX = {
      :local => "DB",
      group: "T",
      :enterprise => "Q",
    }.freeze

    def docidentifier(scope, prefix, mandate, docyear, docnum)
      initslash = %r{^/}.match(docnum)
      dn = case scope
           when nil
             docnum
           when "local"
             "#{SCOPEPFX[scope.to_sym]}#{mandate_suffix(prefix, mandate)}/"\
               "#{docnum}".gsub(%r{/([TZ])/}, "/\\1 ")
           when "group", "enterprise"
             "#{SCOPEPFX[scope.to_sym]}/"\
               "#{prefix}#{initslash ? "" : " "}#{docnum}"
           else
             "#{mandate_suffix(prefix, mandate)}#{initslash ? "" : "&#x2002;"}#{docnum}"
           end
      dn += "&mdash;#{docyear}" if dn && docyear
      dn
    end

    def gbtype_validate(scope, prefix)
      case scope
      when "national"
        NATIONAL.dig(@lang, prefix.to_sym) ||
          warn("GB: #{prefix} is not a recognised national prefix")
      when "sector"
        SECTOR.dig(@lang, prefix.to_sym) ||
          warn("GB: #{prefix} is not a recognised sector prefix")
      when "local"
        LOCAL.dig(@lang, prefix.to_sym) ||
          warn("GB: #{prefix} is not a recognised local prefix")
      end
    end

    RACTOR_TABLES = [SECTOR, NATIONAL, LOCAL, SCOPEPFX].freeze
    private_constant :RACTOR_TABLES

    # Deep-freeze the read-only lookup tables and make them shareable with
    # non-main Ractors (gb-agencies#35). Idempotent; called at load time and
    # through GbAgencies.publish_ractor_state!.
    def self.share_ractor_tables!
      return true unless defined?(Ractor)

      RACTOR_TABLES.each { |table| Ractor.make_shareable(table) }
      RACTOR_TABLES.all? { |table| Ractor.shareable?(table) } ||
        raise("GbAgencies lookup tables are not Ractor-shareable")
    end
  end
end

# The lookup tables are read-only and loaded once: freeze them deeply at
# load time so non-main Ractors can read them (gb-agencies#35).
GbAgencies::Agencies.share_ractor_tables!
