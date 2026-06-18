//
//  BakuMemoApp.swift
//  BakuMemo
//
//  Created by 森岡 蒼 on 2026/06/19.
//

import SwiftUI
import SwiftData

@main
struct BakuMemoApp: App {
    let modelContainer: ModelContainer

    init() {
        do {
            modelContainer = try ModelContainer(for: Idea.self)
        } catch {
            fatalError("ModelContainer の初期化に失敗しました: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(modelContainer)
    }
}
