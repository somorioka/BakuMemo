//
//  IdeaDetailView.swift
//  BakuMemo
//
//  アイデアの詳細（全文表示・フラグ・削除）。
//

import SwiftUI
import SwiftData

struct IdeaDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let idea: Idea

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "yyyy年M月d日(E) HH:mm"
        return formatter
    }()

    var body: some View {
        ZStack {
            MorningBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: Theme.Spacing.lg) {
                    Text(Self.dateFormatter.string(from: idea.createdAt))
                        .font(.footnote)
                        .foregroundStyle(.inkSecondary)

                    Text(idea.body)
                        .font(.title3)
                        .foregroundStyle(.inkPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(Theme.Spacing.lg)
            }
        }
        .navigationTitle("アイデア")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    withAnimation(.snappy) { idea.isFlagged.toggle() }
                } label: {
                    Image(systemName: idea.isFlagged ? "star.fill" : "star")
                        .foregroundStyle(idea.isFlagged ? Theme.Palette.flag : .inkSecondary)
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button(role: .destructive) {
                    modelContext.delete(idea)
                    dismiss()
                } label: {
                    Image(systemName: "trash")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        IdeaDetailView(idea: SampleData.makeSampleIdeas()[0])
    }
    .modelContainer(SampleData.previewContainer)
}
