import Foundation

enum DomainError: Error, Equatable, LocalizedError, Sendable {
    case keychainTokenMissing
    case anthropicUnauthorized
    case anthropicRateLimited(retryAfter: TimeInterval?)
    case anthropicHTTP(status: Int)
    case codexCLINotFound
    case codexProcessExited
    case codexRPCError(message: String)
    case decoding(String)
    case timeout
    case network(String)

    var errorDescription: String? {
        description(language: .zh)
    }

    func description(language: AppLanguage) -> String? {
        switch self {
        case .keychainTokenMissing:
            switch language {
            case .zh: return "未在钥匙串中找到 Claude Code 的 OAuth 令牌。请在终端运行 `claude login`。"
            case .en: return "Claude Code OAuth token was not found in Keychain. Run `claude login` in Terminal."
            case .ja: return "Claude Code の OAuth トークンが Keychain に見つかりません。ターミナルで `claude login` を実行してください。"
            }
        case .anthropicUnauthorized:
            switch language {
            case .zh: return "Anthropic 认证失败 (401)。请运行 `claude login` 重新登录。"
            case .en: return "Anthropic authentication failed (401). Run `claude login` again."
            case .ja: return "Anthropic からの認証エラー (401)。`claude login` で再ログインしてください。"
            }
        case .anthropicRateLimited(let retryAfter):
            if let sec = retryAfter {
                let mins = max(1, Int((sec / 60).rounded()))
                switch language {
                case .zh: return "已达到 Anthropic API 速率限制。约 \(mins) 分钟后会自动重试。"
                case .en: return "Anthropic API rate limit reached. The app will retry in about \(mins) minutes."
                case .ja: return "Anthropic API のレート制限に達しました。約 \(mins) 分後に自動で再試行します。"
                }
            }
            switch language {
            case .zh: return "Anthropic API 速率限制 (429)。将等待下一次刷新。"
            case .en: return "Anthropic API rate limit (429). Waiting for the next refresh."
            case .ja: return "Anthropic API のレート制限 (429)。次回更新まで待機します。"
            }
        case .anthropicHTTP(let status):
            switch language {
            case .zh: return "Anthropic API 错误 (状态码 \(status))"
            case .en: return "Anthropic API error (status \(status))"
            case .ja: return "Anthropic API エラー (status \(status))"
            }
        case .codexCLINotFound:
            switch language {
            case .zh: return "找不到 Codex CLI。请运行 `npm i -g @openai/codex`。"
            case .en: return "Codex CLI was not found. Run `npm i -g @openai/codex`."
            case .ja: return "Codex CLI が見つかりません。`npm i -g @openai/codex` を実行してください。"
            }
        case .codexProcessExited:
            switch language {
            case .zh: return "codex app-server 已退出。将尝试重新启动。"
            case .en: return "codex app-server exited. The app will try to restart it."
            case .ja: return "codex app-server が終了しました。再起動を試みます。"
            }
        case .codexRPCError(let message):
            switch language {
            case .zh: return "Codex RPC 错误: \(message)"
            case .en: return "Codex RPC error: \(message)"
            case .ja: return "Codex RPC エラー: \(message)"
            }
        case .decoding(let detail):
            switch language {
            case .zh: return "解析响应失败: \(detail)"
            case .en: return "Failed to decode response: \(detail)"
            case .ja: return "レスポンスのデコードに失敗: \(detail)"
            }
        case .timeout:
            switch language {
            case .zh: return "通信超时。"
            case .en: return "The request timed out."
            case .ja: return "通信がタイムアウトしました。"
            }
        case .network(let detail):
            switch language {
            case .zh: return "网络错误: \(detail)"
            case .en: return "Network error: \(detail)"
            case .ja: return "ネットワークエラー: \(detail)"
            }
        }
    }
}
