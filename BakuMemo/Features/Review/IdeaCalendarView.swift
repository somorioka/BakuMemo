//
//  IdeaCalendarView.swift
//  BakuMemo
//
//  振り返り：カレンダー表示。日付ごとの件数を表示し、
//  日付をタップするとその日のアイデアを下に表示する。
//

import SwiftUI
import SwiftData

struct IdeaCalendarView: View {
    @Environment(\.modelContext) private var modelContext
    let ideas: [Idea]

    @State private var displayedMonth: Date = .now
    @State private var selectedDate: Date?

    private let calendar = Calendar.current

    private var ideasByDay: [Date: [Idea]] {
        Dictionary(grouping: ideas) { calendar.startOfDay(for: $0.createdAt) }
    }

    private var selectedIdeas: [Idea] {
        guard let selectedDate else { return [] }
        return ideasByDay[calendar.startOfDay(for: selectedDate)] ?? []
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.md) {
                monthGrid

                if let selectedDate {
                    selectedSection(for: selectedDate)
                }
            }
            .padding(.vertical, Theme.Spacing.sm)
        }
        .scrollIndicators(.hidden)
    }

    // MARK: - Month grid

    private var monthGrid: some View {
        VStack(spacing: Theme.Spacing.md) {
            monthHeader
            weekdayHeader
            daysGrid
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
    }

    private var monthHeader: some View {
        HStack {
            Text(monthTitle)
                .font(.headline)
                .foregroundStyle(.inkPrimary)

            Spacer()

            Button {
                changeMonth(by: -1)
            } label: {
                Image(systemName: "chevron.left")
            }

            Button {
                changeMonth(by: 1)
            } label: {
                Image(systemName: "chevron.right")
            }
        }
        .foregroundStyle(Theme.Palette.deepSky)
    }

    private var weekdayHeader: some View {
        HStack(spacing: 0) {
            ForEach(weekdaySymbols, id: \.self) { symbol in
                Text(symbol)
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(.inkSecondary)
                    .frame(maxWidth: .infinity)
            }
        }
    }

    private var daysGrid: some View {
        let columns = Array(repeating: GridItem(.flexible(), spacing: 4), count: 7)
        return LazyVGrid(columns: columns, spacing: 6) {
            ForEach(Array(daysInMonth.enumerated()), id: \.offset) { _, day in
                if let day {
                    dayCell(day)
                } else {
                    Color.clear.frame(height: 44)
                }
            }
        }
    }

    private func dayCell(_ date: Date) -> some View {
        let startOfDay = calendar.startOfDay(for: date)
        let count = ideasByDay[startOfDay]?.count ?? 0
        let isSelected = selectedDate.map { calendar.isDate($0, inSameDayAs: date) } ?? false
        let isToday = calendar.isDateInToday(date)

        return Button {
            withAnimation(.snappy) {
                selectedDate = isSelected ? nil : date
            }
        } label: {
            VStack(spacing: 2) {
                Text("\(calendar.component(.day, from: date))")
                    .font(.subheadline)
                    .foregroundStyle(count > 0 || isSelected ? .white : Color.inkSecondary)

                if count > 0 {
                    Text("\(count)件")
                        .font(.system(size: 9, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.9))
                } else {
                    Color.clear.frame(height: 11)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 44)
            .background(dayBackground(count: count, isSelected: isSelected))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(Theme.Palette.deepSky, lineWidth: isToday && !isSelected ? 1.5 : 0)
            )
        }
        .buttonStyle(.plain)
    }

    private func dayBackground(count: Int, isSelected: Bool) -> some View {
        let opacity: Double
        if isSelected {
            opacity = 1.0
        } else if count > 0 {
            opacity = min(0.4 + Double(count) * 0.18, 0.95)
        } else {
            opacity = 0
        }
        return RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(Theme.Palette.sky.opacity(opacity))
    }

    // MARK: - Selected section

    private func selectedSection(for date: Date) -> some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
            Text(sectionTitle(for: date))
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.inkPrimary)
                .padding(.leading, Theme.Spacing.xs)

            if selectedIdeas.isEmpty {
                Text("この日はアイデアがありません。")
                    .font(.footnote)
                    .foregroundStyle(.inkSecondary)
                    .padding(.vertical, Theme.Spacing.md)
            } else {
                ForEach(selectedIdeas) { idea in
                    NavigationLink {
                        IdeaDetailView(idea: idea)
                    } label: {
                        IdeaCard(idea: idea) {
                            withAnimation(.snappy) { idea.isFlagged.toggle() }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Helpers

    private var monthTitle: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "yyyy年 M月"
        return formatter.string(from: displayedMonth)
    }

    private func sectionTitle(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "M月d日(E)"
        return formatter.string(from: date)
    }

    private var weekdaySymbols: [String] {
        ["日", "月", "火", "水", "木", "金", "土"]
    }

    /// 月のセル配列。月初の曜日に合わせて先頭に nil を詰める。
    private var daysInMonth: [Date?] {
        guard
            let monthInterval = calendar.dateInterval(of: .month, for: displayedMonth),
            let firstWeekday = calendar.dateComponents([.weekday], from: monthInterval.start).weekday
        else { return [] }

        let leadingEmpty = firstWeekday - calendar.firstWeekday
        let normalizedLeading = (leadingEmpty + 7) % 7

        var days: [Date?] = Array(repeating: nil, count: normalizedLeading)

        var current = monthInterval.start
        while current < monthInterval.end {
            days.append(current)
            current = calendar.date(byAdding: .day, value: 1, to: current) ?? monthInterval.end
        }
        return days
    }

    private func changeMonth(by value: Int) {
        if let newMonth = calendar.date(byAdding: .month, value: value, to: displayedMonth) {
            withAnimation(.snappy) {
                displayedMonth = newMonth
            }
        }
    }
}

#Preview {
    NavigationStack {
        ZStack {
            MorningBackground()
            IdeaCalendarView(ideas: SampleData.makeSampleIdeas())
                .padding(.horizontal, Theme.Spacing.lg)
        }
    }
    .modelContainer(SampleData.previewContainer)
}
