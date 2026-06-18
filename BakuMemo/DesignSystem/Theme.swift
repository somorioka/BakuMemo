//
//  Theme.swift
//  BakuMemo
//
//  「朝の青白く澄んだ空気」をテーマにしたデザイントークン。
//

import SwiftUI

enum Theme {
    // MARK: - Color

    enum Palette {
        /// 主役のアイスブルー。淡く澄んだ青。
        static let sky = Color(red: 0.42, green: 0.62, blue: 0.95)
        /// 少し深い青。アクセントやアイコンに。
        static let deepSky = Color(red: 0.30, green: 0.48, blue: 0.86)
        /// 朝もやのようなごく薄い水色。
        static let mist = Color(red: 0.86, green: 0.92, blue: 0.99)
        /// ほぼ白に近いオフホワイト。背景上端。
        static let dawn = Color(red: 0.97, green: 0.98, blue: 1.0)

        /// 主たる文字色。青みがかったダークグレー。
        static let ink = Color(red: 0.13, green: 0.17, blue: 0.27)
        /// 補助的な文字色。
        static let inkSecondary = Color(red: 0.45, green: 0.51, blue: 0.62)

        /// フラグの色（やわらかい朝日のアンバー）。
        static let flag = Color(red: 0.98, green: 0.74, blue: 0.38)
    }

    // MARK: - Spacing

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
    }

    // MARK: - Radius

    enum Radius {
        static let card: CGFloat = 22
        static let control: CGFloat = 16
    }
}

extension ShapeStyle where Self == Color {
    static var inkPrimary: Color { Theme.Palette.ink }
    static var inkSecondary: Color { Theme.Palette.inkSecondary }
    static var skyAccent: Color { Theme.Palette.sky }
}
