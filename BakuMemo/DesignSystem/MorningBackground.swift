//
//  MorningBackground.swift
//  BakuMemo
//
//  朝の澄んだ空気をイメージした共通背景。
//

import SwiftUI

struct MorningBackground: View {
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        ZStack {
            switch colorScheme {
            case .dark:
                darkGradient
            default:
                lightGradient
            }
            // ほのかな光のにじみ
            glow
        }
        .ignoresSafeArea()
    }

    private var lightGradient: some View {
        LinearGradient(
            colors: [
                Theme.Palette.dawn,
                Theme.Palette.mist,
                Theme.Palette.mist.opacity(0.7)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    private var darkGradient: some View {
        LinearGradient(
            colors: [
                Color(red: 0.05, green: 0.08, blue: 0.16),
                Color(red: 0.07, green: 0.11, blue: 0.22),
                Color(red: 0.04, green: 0.06, blue: 0.13)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    private var glow: some View {
        RadialGradient(
            colors: [
                Theme.Palette.sky.opacity(colorScheme == .dark ? 0.22 : 0.30),
                .clear
            ],
            center: .init(x: 0.5, y: 0.12),
            startRadius: 0,
            endRadius: 420
        )
        .blendMode(.plusLighter)
    }
}

#Preview {
    MorningBackground()
}
