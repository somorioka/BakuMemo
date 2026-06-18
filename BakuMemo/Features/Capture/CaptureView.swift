//
//  CaptureView.swift
//  BakuMemo
//
//  起動直後に入力できる「放り込む」画面。
//  円形ボタン、または上スワイプでアイデアプールへ投入する。
//

import SwiftUI
import SwiftData
import UIKit

struct CaptureView: View {
    @Environment(\.modelContext) private var modelContext

    @State private var text: String = ""
    @State private var isThrowing = false
    @FocusState private var isFocused: Bool

    private var trimmed: String {
        text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var canThrow: Bool {
        !trimmed.isEmpty
    }

    var body: some View {
        ZStack {
            MorningBackground()

            VStack(spacing: Theme.Spacing.lg) {
                poolHeader

                editor

                Spacer(minLength: 0)

                throwButton

                Text("上にスワイプ、またはボタンで放り込む")
                    .font(.footnote)
                    .foregroundStyle(.inkSecondary)
                    .opacity(canThrow ? 1 : 0.5)
                    .padding(.bottom, Theme.Spacing.sm)
            }
            .padding(.horizontal, Theme.Spacing.lg)
            .padding(.top, Theme.Spacing.xl)
        }
        .gesture(swipeUpGesture)
        .onAppear { isFocused = true }
    }

    // MARK: - Header

    private var poolHeader: some View {
        VStack(spacing: Theme.Spacing.sm) {
            Circle()
                .stroke(Theme.Palette.sky.opacity(0.5), lineWidth: 1.5)
                .frame(width: 56, height: 56)
                .background(
                    Circle().fill(Theme.Palette.sky.opacity(0.08))
                )
                .overlay(
                    Image(systemName: "drop")
                        .font(.system(size: 22, weight: .light))
                        .foregroundStyle(Theme.Palette.sky)
                )
                .scaleEffect(isThrowing ? 1.18 : 1)

            Text("IDEA POOL")
                .font(.caption.weight(.semibold))
                .tracking(2)
                .foregroundStyle(.inkSecondary)
        }
    }

    // MARK: - Editor

    private var editor: some View {
        ZStack(alignment: .topLeading) {
            if text.isEmpty {
                Text("ここにアイデアを書き殴る…")
                    .font(.title3)
                    .foregroundStyle(.inkSecondary.opacity(0.6))
                    .padding(.top, 8)
                    .padding(.leading, 5)
            }

            TextEditor(text: $text)
                .font(.title3)
                .foregroundStyle(.inkPrimary)
                .scrollContentBackground(.hidden)
                .focused($isFocused)
                .frame(minHeight: 180)
        }
        .opacity(isThrowing ? 0 : 1)
        .offset(y: isThrowing ? -120 : 0)
        .scaleEffect(isThrowing ? 0.85 : 1, anchor: .top)
    }

    // MARK: - Throw button

    private var throwButton: some View {
        Button(action: throwIdea) {
            Image(systemName: "arrow.up")
                .font(.system(size: 26, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 66, height: 66)
                .background(
                    Circle().fill(
                        LinearGradient(
                            colors: [Theme.Palette.sky, Theme.Palette.deepSky],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                )
                .shadow(color: Theme.Palette.deepSky.opacity(0.35), radius: 16, y: 8)
        }
        .buttonStyle(.plain)
        .disabled(!canThrow)
        .opacity(canThrow ? 1 : 0.4)
        .scaleEffect(canThrow ? 1 : 0.94)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: canThrow)
    }

    // MARK: - Gesture

    private var swipeUpGesture: some Gesture {
        DragGesture(minimumDistance: 40)
            .onEnded { value in
                if value.translation.height < -60 && canThrow {
                    throwIdea()
                }
            }
    }

    // MARK: - Action

    private func throwIdea() {
        guard canThrow else { return }
        isFocused = false

        let idea = Idea(body: trimmed)
        modelContext.insert(idea)

        let haptic = UIImpactFeedbackGenerator(style: .soft)
        haptic.impactOccurred()

        withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
            isThrowing = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
            text = ""
            isThrowing = false
            isFocused = true
        }
    }
}

#Preview {
    CaptureView()
        .modelContainer(SampleData.previewContainer)
}
