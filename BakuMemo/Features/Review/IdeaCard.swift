//
//  IdeaCard.swift
//  BakuMemo
//
//  振り返り画面で使うアイデアのカード表示。
//

import SwiftUI

struct IdeaCard: View {
    let idea: Idea
    var onToggleFlag: () -> Void

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "M月d日 HH:mm"
        return formatter
    }()

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
            HStack(alignment: .top, spacing: Theme.Spacing.sm) {
                Text(idea.body)
                    .font(.body)
                    .foregroundStyle(.inkPrimary)
                    .lineLimit(3)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Button(action: onToggleFlag) {
                    Image(systemName: idea.isFlagged ? "star.fill" : "star")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(idea.isFlagged ? Theme.Palette.flag : .inkSecondary.opacity(0.5))
                }
                .buttonStyle(.plain)
            }

            Text(Self.dateFormatter.string(from: idea.createdAt))
                .font(.caption)
                .foregroundStyle(.inkSecondary)
        }
        .padding(Theme.Spacing.md)
        .background(
            RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                .fill(.ultraThinMaterial)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                .stroke(Color.white.opacity(0.4), lineWidth: 0.5)
        )
        .shadow(color: Theme.Palette.deepSky.opacity(0.08), radius: 10, y: 4)
    }
}

#Preview {
    ZStack {
        MorningBackground()
        IdeaCard(idea: SampleData.makeSampleIdeas()[0], onToggleFlag: {})
            .padding()
    }
}
