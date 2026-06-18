//
//  Idea.swift
//  BakuMemo
//

import Foundation
import SwiftData

@Model
final class Idea {
    var body: String
    var createdAt: Date
    var isFlagged: Bool

    init(body: String, createdAt: Date = .now, isFlagged: Bool = false) {
        self.body = body
        self.createdAt = createdAt
        self.isFlagged = isFlagged
    }
}

extension Idea {
    /// 一覧などで使う先頭行（タイトル代わり）。
    var headline: String {
        let trimmed = body.trimmingCharacters(in: .whitespacesAndNewlines)
        let firstLine = trimmed.split(separator: "\n", maxSplits: 1).first.map(String.init) ?? trimmed
        return firstLine.isEmpty ? "（無題のアイデア）" : firstLine
    }
}
