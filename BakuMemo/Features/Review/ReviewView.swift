//
//  ReviewView.swift
//  BakuMemo
//
//  放り込んだアイデアを「振り返る」画面。
//  カレンダー表示とリスト表示を切り替えられる。
//

import SwiftUI
import SwiftData

struct ReviewView: View {
    enum Mode: String, CaseIterable, Identifiable {
        case calendar = "カレンダー"
        case list = "すべてのリスト"
        var id: String { rawValue }
    }

    @Query(sort: \Idea.createdAt, order: .reverse) private var ideas: [Idea]
    @State private var mode: Mode = .list

    var body: some View {
        NavigationStack {
            ZStack {
                MorningBackground()

                VStack(spacing: Theme.Spacing.md) {
                    modePicker

                    Group {
                        switch mode {
                        case .calendar:
                            IdeaCalendarView(ideas: ideas)
                        case .list:
                            IdeaListView(ideas: ideas)
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .padding(.horizontal, Theme.Spacing.lg)
            }
            .navigationTitle("振り返る")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Text("\(ideas.count) ideas")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.inkSecondary)
                }
            }
        }
    }

    private var modePicker: some View {
        Picker("表示モード", selection: $mode) {
            ForEach(Mode.allCases) { mode in
                Text(mode.rawValue).tag(mode)
            }
        }
        .pickerStyle(.segmented)
        .padding(.top, Theme.Spacing.sm)
    }
}

#Preview {
    ReviewView()
        .modelContainer(SampleData.previewContainer)
}
