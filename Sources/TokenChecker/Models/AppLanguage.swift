import Foundation

enum AppLanguage: String, CaseIterable, Identifiable, Codable, Sendable {
    case zh
    case en
    case ja

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .zh: return "中文"
        case .en: return "English"
        case .ja: return "日本語"
        }
    }

    var locale: Locale {
        switch self {
        case .zh: return Locale(identifier: "zh_Hans")
        case .en: return Locale(identifier: "en")
        case .ja: return Locale(identifier: "ja")
        }
    }
}

enum AppText {
    static func appTitle(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "Token 用量统计器"
        case .en: return "Token Usage Monitor"
        case .ja: return "Token 使用量モニター"
        }
    }

    static func settings(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "设置"
        case .en: return "Settings"
        case .ja: return "設定"
        }
    }

    static func language(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "语言"
        case .en: return "Language"
        case .ja: return "言語"
        }
    }

    static func loading(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "正在获取..."
        case .en: return "Loading..."
        case .ja: return "取得中..."
        }
    }

    static func noFiveHourData(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "没有 5 小时窗口的数据"
        case .en: return "No 5-hour window data"
        case .ja: return "5時間ウィンドウのデータがありません"
        }
    }

    static func fiveHour(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "5 小时"
        case .en: return "5 hours"
        case .ja: return "5時間"
        }
    }

    static func weekly(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "每周"
        case .en: return "Weekly"
        case .ja: return "週次"
        }
    }

    static func fetchFailed(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "获取失败"
        case .en: return "Fetch failed"
        case .ja: return "取得失敗"
        }
    }

    static func unknownReason(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "原因未知"
        case .en: return "Unknown reason"
        case .ja: return "原因不明"
        }
    }

    static func resetSoon(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "即将重置"
        case .en: return "Resetting soon"
        case .ja: return "まもなくリセット"
        }
    }

    static func resetLabel(_ language: AppLanguage, remaining: String, time: String) -> String {
        switch language {
        case .zh: return "剩余 \(remaining) (\(time) 重置)"
        case .en: return "\(remaining) left (resets at \(time))"
        case .ja: return "あと \(remaining) (\(time) リセット)"
        }
    }

    static func refreshed(_ language: AppLanguage, time: String) -> String {
        switch language {
        case .zh: return "已刷新: \(time)"
        case .en: return "Updated: \(time)"
        case .ja: return "更新: \(time)"
        }
    }

    static func refreshNow(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "立即刷新"
        case .en: return "Refresh now"
        case .ja: return "今すぐ更新"
        }
    }

    static func quit(_ language: AppLanguage) -> String {
        switch language {
        case .zh: return "退出"
        case .en: return "Quit"
        case .ja: return "終了"
        }
    }
}
