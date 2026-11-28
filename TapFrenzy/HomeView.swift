//
//  HomeView.swift
//  TapFrenzy
//
//  The Home screen. Pick a mode: Tap Frenzy (Tutorial 1) or Light It Up.
//

import SwiftUI

struct HomeView: View {

    // Best score for each mode (saved with @AppStorage)
    @AppStorage("highScore") private var tapFrenzyBest = 0
    @AppStorage("lightItUpHighScore") private var lightItUpBest = 0
    @AppStorage("roundLength") private var roundLength = 60

    @State private var showSettings = false

    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                let isLandscape = geo.size.width > geo.size.height
                let buttons = isLandscape
                    ? AnyLayout(HStackLayout(spacing: 16))
                    : AnyLayout(VStackLayout(spacing: 16))

                ZStack {
                    AppBackground()

                    VStack(spacing: isLandscape ? 20 : 32) {
                        VStack(spacing: 6) {
                            Text("Tap Games")
                                .font(.system(size: 44, weight: .heavy, design: .rounded))
                                .foregroundStyle(
                                    LinearGradient(colors: [Theme.lime, Theme.mango, Theme.tangerine],
                                                   startPoint: .leading, endPoint: .trailing)
                                )
                            Text("Pick a mode")
                                .font(.headline)
                                .foregroundStyle(Theme.cream.opacity(0.7))
                        }

                        buttons {
                            NavigationLink {
                                ContentView()
                            } label: {
                                ModeButton(title: "Tap Frenzy",
                                           subtitle: "Tap as fast as you can",
                                           icon: "hand.tap.fill",
                                           color: Theme.tangerine,
                                           best: tapFrenzyBest)
                            }

                            NavigationLink {
                                LightItUpView()
                            } label: {
                                ModeButton(title: "Light It Up",
                                           subtitle: "Tap the lit card · \(roundLength)s",
                                           icon: "lightbulb.max.fill",
                                           color: Theme.leaf,
                                           best: lightItUpBest)
                            }
                        }
                        .buttonStyle(PressableButtonStyle())
                    }
                    .padding(24)
                    .frame(maxWidth: isLandscape ? 720 : 480)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                    }
                    .accessibilityLabel("Settings")
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
        }
        .tint(Theme.cream)
    }
}

// MARK: - Mode button

/// One big rounded button on the Home screen.
struct ModeButton: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    let best: Int

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Theme.cream)
                .frame(width: 60, height: 60)
                .background(color.gradient, in: RoundedRectangle(cornerRadius: 16, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.title2.weight(.bold))
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(Theme.cream.opacity(0.7))
                Label("Best \(best)", systemImage: "trophy.fill")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.mango)
            }
            .foregroundStyle(Theme.cream)

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.headline)
                .foregroundStyle(color)
        }
        .padding(18)
        .frame(maxWidth: .infinity)
        .background(Theme.cream.opacity(0.08), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(color.opacity(0.6), lineWidth: 1.5)
        )
        .contentShape(Rectangle())
    }
}

#Preview {
    HomeView()
}
