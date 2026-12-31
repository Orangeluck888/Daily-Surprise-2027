local function GetLanguage()
    return locale ~= nil and locale or "zh"
end

local is_chinese = GetLanguage():find("zh") ~= nil

local MOD_VERSION = "2027.0.0.0"

name = is_chinese and "每日惊喜 2027" or "Daily Surprise 2027"

description = is_chinese and [[
每天日出时刻，随机给一名或多名玩家发放一个惊喜或惊吓效果，共 100 种不同效果（60 惊喜 + 40 惊吓）。
效果支持自定义持续时间、每日选择玩家数量、是否启用惊吓、惊吓几率与日志级别。
每天自动刷新、玩家离线自动清理，支持多人联机并附带系统提示与角色台词。
版本: ]]..MOD_VERSION..[[]] or [[
Each dawn, one or more players receive a random surprise or scare effect. There are 100 different effects in total (60 buffs + 40 debuffs).
You can configure the effect duration, number of players chosen per day, whether scares are enabled, scare chance, and log level.
Effects refresh daily and clean up automatically when a player leaves. Multiplayer supported with system messages and character quotes.
Version: ]]..MOD_VERSION..[[]]

author = is_chinese and "橙小幸" or "OrangeCat "
version = MOD_VERSION

dst_compatible = true
dont_starve_compatible = false
reign_of_giants_compatible = false
shipwrecked_compatible = false
hamlet_compatible = false

client_only_mod = false
all_clients_require_mod = true

api_version = 10

icon_atlas = "preview.xml"
icon = "preview.tex"

server_filter_tags = {
    "每日惊喜",
    "Daily Surprise",
    "2027",
    "Orange",
    "OrangeCat",
    "橙小幸",
}

local function Title(key, title)
    return {
        name = "SECTION_" .. key,
        label = title,
        hover = "",
        options = {{ description = "", data = 0 }},
        default = 0,
    }
end

local labels = {
    -- ========== 分组标题 ==========
    section_effect = is_chinese and "效果与持续时间" or "Effects & Duration",
    section_player = is_chinese and "玩家选择" or "Player Selection",
    section_scare  = is_chinese and "每日惊吓" or "Daily Scare",
    section_log    = is_chinese and "日志与调试" or "Log & Debug",
    section_info   = is_chinese and "模组信息" or "Mod Info",

    -- ========== 通用 ==========
    on  = is_chinese and "开启" or "Enable",
    off = is_chinese and "关闭" or "Disable",

    -- ========== 效果持续时间 ==========
    buff_duration = is_chinese and "效果持续时间" or "Effect Duration",
    buff_duration_hover = is_chinese
        and "每日发放的效果会持续多久（按游戏内时间计算）。时间到后会自动清除效果，并在下次日出重新随机。"
        or "How long the daily effect lasts (in game time). The effect is cleaned up automatically and a new one is rolled at the next dawn.",

    dur_quarter  = is_chinese and "1/4 天（6 分钟）" or "1/4 Day (6 min)",
    dur_half     = is_chinese and "半天（12 分钟）" or "Half Day (12 min)",
    dur_1        = is_chinese and "1 天（24 分钟）" or "1 Day (24 min)",
    dur_1_5      = is_chinese and "1.5 天（36 分钟）" or "1.5 Days (36 min)",
    dur_2        = is_chinese and "2 天（48 分钟）" or "2 Days (48 min)",
    dur_3        = is_chinese and "3 天（72 分钟）" or "3 Days (72 min)",
    dur_5        = is_chinese and "5 天（120 分钟）" or "5 Days (120 min)",

    -- ========== 玩家选择数量 ==========
    random_players_count = is_chinese and "每日选择玩家数量" or "Players Chosen Per Day",
    random_players_count_hover = is_chinese
        and "每天日出时随机选择多少名在线玩家发放效果。选择数量超过在线人数时，按在线人数全员发放。"
        or "How many online players are randomly chosen at dawn to receive an effect. If the number exceeds online players, everyone receives one.",

    players_1   = is_chinese and "1 人" or "1 Player",
    players_2   = is_chinese and "2 人" or "2 Players",
    players_3   = is_chinese and "3 人" or "3 Players",
    players_4   = is_chinese and "4 人" or "4 Players",
    players_5   = is_chinese and "5 人" or "5 Players",
    players_6   = is_chinese and "6 人" or "6 Players",
    players_7   = is_chinese and "7 人" or "7 Players",
    players_8   = is_chinese and "8 人" or "8 Players",
    players_9   = is_chinese and "9 人" or "9 Players",
    players_10  = is_chinese and "10 人" or "10 Players",
    players_11  = is_chinese and "11 人" or "11 Players",
    players_12  = is_chinese and "12 人" or "12 Players",
    players_all = is_chinese and "所有人" or "All Players",

    -- ========== 每日惊吓总开关 ==========
    enable_debuff = is_chinese and "启用每日惊吓" or "Enable Daily Scare",
    enable_debuff_hover = is_chinese
        and "总开关。开启后，每次发放效果时先按「每日惊吓几率」判定：若命中则从 40 个惊吓效果中随机抽取，否则从 60 个惊喜效果中随机抽取。关闭后每天只发放惊喜效果。"
        or "Master switch. When enabled, each daily roll first checks the Scare Chance: if hit, a random debuff is picked from 40 debuffs; otherwise a random buff is picked from 60 buffs. When disabled, only buffs are given.",

    enable_debuff_on  = is_chinese and "开启（惊喜 + 惊吓）" or "Enable (Buffs + Scares)",
    enable_debuff_off = is_chinese and "关闭（仅惊喜）" or "Disable (Buffs Only)",

    -- ========== 每日惊吓几率 ==========
    debuff_chance = is_chinese and "每日惊吓几率" or "Scare Chance",
    debuff_chance_hover = is_chinese
        and "开启每日惊吓后，每次发放效果命中惊吓的概率。0% = 永远惊喜，100% = 永远惊吓。仅在「启用每日惊吓」开启时生效。"
        or "Probability of receiving a debuff when Daily Scare is enabled. 0% = always a buff, 100% = always a debuff. Only effective when Daily Scare is enabled.",

    chance_0   = "0%",
    chance_10  = "10%",
    chance_20  = "20%",
    chance_30  = "30%",
    chance_40  = "40%",
    chance_50  = "50%",
    chance_60  = "60%",
    chance_70  = "70%",
    chance_80  = "80%",
    chance_90  = "90%",
    chance_100 = "100%",

    -- ========== 日志级别 ==========
    log_level = is_chinese and "日志级别" or "Log Level",
    log_level_hover = is_chinese
        and "控制服务器日志与系统消息的详细程度。此选项只影响日志输出，不影响任何游戏平衡或效果强度。发布到创意工坊时建议保持「仅警告」。"
        or "Controls the verbosity of server logs and system messages. This only affects logging, not gameplay balance. 'Warning' is recommended for Workshop release.",

    log_verbose   = is_chinese and "详细（开发调试）" or "Verbose (Debug)",
    log_important = is_chinese and "仅重要" or "Important",
    log_warning   = is_chinese and "仅警告（推荐）" or "Warning (Recommended)",
    log_silent    = is_chinese and "无日志" or "Silent",

    -- ========== 模组信息 ==========
    version_info = is_chinese and ("版本: " .. MOD_VERSION) or ("Version: " .. MOD_VERSION),
    author_info  = is_chinese and "作者：橙小幸（橙子 / Orange）" or "Author: Orange (橙小幸 / 橙子)",
    contact      = is_chinese and "Q群: 1042944194 欢迎交流。" or "QQ Group: 1042944194 Welcome!",
    thanks       = is_chinese and "感谢支持！" or "Thank you for your support!",
}

configuration_options = {
    -- ===================== 效果与持续时间 =====================
    Title("effect", labels.section_effect),
    {
        name = "buff_duration",
        label = labels.buff_duration,
        hover = labels.buff_duration_hover,
        options = {
            { description = labels.dur_quarter, data = 0.25 },
            { description = labels.dur_half,    data = 0.5  },
            { description = labels.dur_1,       data = 1    },
            { description = labels.dur_1_5,     data = 1.5  },
            { description = labels.dur_2,       data = 2    },
            { description = labels.dur_3,       data = 3    },
            { description = labels.dur_5,       data = 5    },
        },
        default = 1,
    },

    -- ===================== 玩家选择 =====================
    Title("player", labels.section_player),
    {
        name = "random_players_count",
        label = labels.random_players_count,
        hover = labels.random_players_count_hover,
        options = {
            { description = labels.players_1,   data = 1   },
            { description = labels.players_2,   data = 2   },
            { description = labels.players_3,   data = 3   },
            { description = labels.players_4,   data = 4   },
            { description = labels.players_5,   data = 5   },
            { description = labels.players_6,   data = 6   },
            { description = labels.players_7,   data = 7   },
            { description = labels.players_8,   data = 8   },
            { description = labels.players_9,   data = 9   },
            { description = labels.players_10,  data = 10  },
            { description = labels.players_11,  data = 11  },
            { description = labels.players_12,  data = 12  },
            { description = labels.players_all, data = 100 },
        },
        default = 1,
    },

    -- ===================== 每日惊吓 =====================
    Title("scare", labels.section_scare),
    {
        name = "enable_debuff",
        label = labels.enable_debuff,
        hover = labels.enable_debuff_hover,
        options = {
            { description = labels.enable_debuff_on,  data = true  },
            { description = labels.enable_debuff_off, data = false },
        },
        default = true,
    },
    {
        name = "debuff_chance",
        label = labels.debuff_chance,
        hover = labels.debuff_chance_hover,
        options = {
            { description = labels.chance_0,   data = 0   },
            { description = labels.chance_10,  data = 0.1 },
            { description = labels.chance_20,  data = 0.2 },
            { description = labels.chance_30,  data = 0.3 },
            { description = labels.chance_40,  data = 0.4 },
            { description = labels.chance_50,  data = 0.5 },
            { description = labels.chance_60,  data = 0.6 },
            { description = labels.chance_70,  data = 0.7 },
            { description = labels.chance_80,  data = 0.8 },
            { description = labels.chance_90,  data = 0.9 },
            { description = labels.chance_100, data = 1   },
        },
        default = 0.3,
    },

    -- ===================== 日志与调试 =====================
    Title("log", labels.section_log),
    {
        name = "log_level",
        label = labels.log_level,
        hover = labels.log_level_hover,
        options = {
            { description = labels.log_verbose,   data = 3 },
            { description = labels.log_important, data = 2 },
            { description = labels.log_warning,   data = 1 },
            { description = labels.log_silent,    data = 0 },
        },
        default = 1,
    },

    -- ===================== 模组信息 =====================
    Title("info", labels.section_info),
    Title("info_version", labels.version_info),
    Title("info_author", labels.author_info),
    Title("info_contact", labels.contact),
    Title("info_thanks", labels.thanks),
}