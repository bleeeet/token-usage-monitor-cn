import SwiftUI
import AppKit

struct UsagePopoverView: View {
    @Bindable var viewModel: UsageViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            header

            ServiceSectionView(
                title: "Claude Code",
                brand: .claude,
                result: viewModel.snapshot.claude,
                language: viewModel.language
            )

            Divider()

            ServiceSectionView(
                title: "Codex",
                brand: .codex,
                result: viewModel.snapshot.codex,
                language: viewModel.language
            )

            Divider()
            footer
        }
        .padding(16)
        .frame(width: 320)
    }

    private var header: some View {
        HStack {
            Text(AppText.appTitle(viewModel.language))
                .font(.system(size: 14, weight: .semibold))
            Spacer()
            Menu {
                Picker(AppText.language(viewModel.language), selection: $viewModel.language) {
                    ForEach(AppLanguage.allCases) { language in
                        Text(language.displayName).tag(language)
                    }
                }
            } label: {
                Image(systemName: "gearshape")
            }
            .menuStyle(.button)
            .buttonStyle(.borderless)
            .help(AppText.settings(viewModel.language))
        }
    }

    private var footer: some View {
        HStack {
            if viewModel.snapshot.fetchedAt > .distantPast {
                Text(AppText.refreshed(viewModel.language, time: formattedTime(viewModel.snapshot.fetchedAt)))
                    .font(.system(size: 10))
                    .foregroundStyle(.tertiary)
            }
            Spacer()
            Button {
                Task { await viewModel.refresh() }
            } label: {
                if viewModel.isLoading {
                    ProgressView().controlSize(.small)
                } else {
                    Image(systemName: "arrow.clockwise")
                }
            }
            .buttonStyle(.borderless)
            .help(AppText.refreshNow(viewModel.language))

            Button(AppText.quit(viewModel.language)) {
                NSApplication.shared.terminate(nil)
            }
            .buttonStyle(.borderless)
            .foregroundStyle(.secondary)
        }
    }

    private func formattedTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = viewModel.language.locale
        formatter.timeStyle = .short
        formatter.dateStyle = .none
        return formatter.string(from: date)
    }
}
