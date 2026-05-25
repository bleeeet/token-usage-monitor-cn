import Foundation

/// `codex app-server` を介して Codex の rate limit を取得。
/// 刷新时短暂启动 `codex app-server`，读取后立即关闭，避免空闲时常驻子进程。
final class CodexUsageProvider: UsageProvider, @unchecked Sendable {
    private let client: CodexAppServerClient

    init(client: CodexAppServerClient = .init()) {
        self.client = client
    }

    func fetch() async throws -> ServiceUsage {
        do {
            return try await fetchOnce()
        } catch DomainError.codexProcessExited {
            await client.stop()
            return try await fetchOnce()
        }
    }

    private func fetchOnce() async throws -> ServiceUsage {
        try await client.start()
        do {
            let dto = try await client.readRateLimits()
            await client.stop()
            return ServiceUsage(
                fiveHour: dto.fiveHourRateLimit(),
                weekly: dto.weeklyRateLimit(),
                weeklySonnet: nil
            )
        } catch {
            await client.stop()
            throw error
        }
    }

    func shutdown() async {
        await client.stop()
    }
}
