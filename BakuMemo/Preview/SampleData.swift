//
//  SampleData.swift
//  BakuMemo
//
//  SwiftUI プレビュー用のサンプルデータ。
//

import Foundation
import SwiftData

@MainActor
enum SampleData {
    /// サンプルのアイデアを投入済みのインメモリ ModelContainer。
    static let previewContainer: ModelContainer = {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        do {
            let container = try ModelContainer(for: Idea.self, configurations: configuration)
            for idea in makeSampleIdeas() {
                container.mainContext.insert(idea)
            }
            return container
        } catch {
            fatalError("プレビュー用 ModelContainer の作成に失敗しました: \(error)")
        }
    }()

    static func makeSampleIdeas() -> [Idea] {
        let calendar = Calendar.current
        let now = Date.now

        func date(daysAgo: Int, hour: Int, minute: Int) -> Date {
            let day = calendar.date(byAdding: .day, value: -daysAgo, to: now) ?? now
            return calendar.date(bySettingHour: hour, minute: minute, second: 0, of: day) ?? day
        }

        return [
            Idea(
                body: "iOSアプリ開発。アイデアを極限まで速く「放り込める」体験を作りたい。純正メモはタイトル設定とか、保存場所とか、考えることが多すぎる。",
                createdAt: date(daysAgo: 0, hour: 10, minute: 24),
                isFlagged: true
            ),
            Idea(
                body: "自動アーカイブ機能。一定時間見返さないメモは「沈殿」して見えなくなる仕組み。これでインボックスがゼロに保たれる。",
                createdAt: date(daysAgo: 0, hour: 15, minute: 45)
            ),
            Idea(
                body: "朝の散歩中に思いついたこと。澄んだ空気の中だと、頭の中も整理されていく感覚がある。アプリの世界観もこれにしたい。",
                createdAt: date(daysAgo: 1, hour: 7, minute: 12)
            ),
            Idea(
                body: "Liquid Glass を使った投入アニメーション。アイデアが水面に吸い込まれるような動き。",
                createdAt: date(daysAgo: 2, hour: 21, minute: 30),
                isFlagged: true
            ),
            Idea(
                body: "カレンダーで振り返ると、自分のアイデアの量にムラがあるのが分かって面白い。",
                createdAt: date(daysAgo: 3, hour: 13, minute: 5)
            ),
            Idea(
                body: "タブは2つだけ。放り込む、振り返る。シンプルさが正義。",
                createdAt: date(daysAgo: 4, hour: 9, minute: 48)
            )
        ]
    }
}
