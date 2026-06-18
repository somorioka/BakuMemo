//
//  EmptyStateView.swift
//  BakuMemo
//

import SwiftUI

struct EmptyStateView: View {
    let systemImage: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: systemImage)
                .font(.system(size: 44, weight: .light))
                .foregroundStyle(Theme.Palette.sky.opacity(0.7))

            Text(title)
                .font(.headline)
                .foregroundStyle(.inkPrimary)

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.inkSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(Theme.Spacing.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ZStack {
        MorningBackground()
        EmptyStateView(
            systemImage: "tray",
            title: "まだアイデアがありません",
            message: "「放り込む」タブから最初のアイデアを書き殴ってみましょう。"
        )
    }
}
