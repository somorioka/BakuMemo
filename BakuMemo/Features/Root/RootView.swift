//
//  RootView.swift
//  BakuMemo
//
//  ルートのタブ構成。「放り込む」と「振り返る」の2つ。
//

import SwiftUI
import SwiftData

struct RootView: View {
    enum Section: Hashable {
        case capture
        case review
    }

    @State private var selection: Section = .capture

    var body: some View {
        TabView(selection: $selection) {
            Tab("放り込む", systemImage: "plus.circle.fill", value: Section.capture) {
                CaptureView()
            }

            Tab("振り返る", systemImage: "calendar", value: Section.review) {
                ReviewView()
            }
        }
        .tint(Theme.Palette.deepSky)
    }
}

#Preview {
    RootView()
        .modelContainer(SampleData.previewContainer)
}
