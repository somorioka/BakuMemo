//
//  IdeaListView.swift
//  BakuMemo
//
//  振り返り：リスト表示。
//

import SwiftUI
import SwiftData

struct IdeaListView: View {
    @Environment(\.modelContext) private var modelContext
    let ideas: [Idea]

    var body: some View {
        if ideas.isEmpty {
            EmptyStateView(
                systemImage: "tray",
                title: "まだアイデアがありません",
                message: "「放り込む」タブから最初のアイデアを書き殴ってみましょう。"
            )
        } else {
            ScrollView {
                LazyVStack(spacing: Theme.Spacing.md) {
                    ForEach(ideas) { idea in
                        NavigationLink {
                            IdeaDetailView(idea: idea)
                        } label: {
                            IdeaCard(idea: idea) {
                                toggleFlag(idea)
                            }
                        }
                        .buttonStyle(.plain)
                        .contextMenu {
                            Button(role: .destructive) {
                                delete(idea)
                            } label: {
                                Label("削除", systemImage: "trash")
                            }
                        }
                    }
                }
                .padding(.vertical, Theme.Spacing.sm)
            }
            .scrollIndicators(.hidden)
        }
    }

    private func toggleFlag(_ idea: Idea) {
        withAnimation(.snappy) {
            idea.isFlagged.toggle()
        }
    }

    private func delete(_ idea: Idea) {
        withAnimation {
            modelContext.delete(idea)
        }
    }
}

#Preview {
    NavigationStack {
        ZStack {
            MorningBackground()
            IdeaListView(ideas: SampleData.makeSampleIdeas())
                .padding(.horizontal, Theme.Spacing.lg)
        }
    }
    .modelContainer(SampleData.previewContainer)
}
