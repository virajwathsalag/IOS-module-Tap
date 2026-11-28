//
//  Theme.swift
//  TapFrenzy
//
//  Every colour the app uses lives here, so the whole look can be
//  changed in one place. Warm and funky: greens and oranges.
//

import SwiftUI

enum Theme {

    // MARK: Background (one flat deep jungle green)
    static let background = Color(red: 0.05, green: 0.22, blue: 0.13)

    // MARK: Greens
    static let lime = Color(red: 0.66, green: 0.92, blue: 0.26)   // bright, zingy
    static let leaf = Color(red: 0.18, green: 0.62, blue: 0.27)   // deeper, for buttons with white text

    // MARK: Oranges
    static let tangerine = Color(red: 1.00, green: 0.55, blue: 0.10)
    static let mango     = Color(red: 1.00, green: 0.78, blue: 0.22)
    static let ember     = Color(red: 0.93, green: 0.30, blue: 0.08) // hot orange-red, used for "danger"

    // MARK: Text
    static let cream = Color(red: 1.00, green: 0.96, blue: 0.86)   // warm white
}

/// The solid colour behind every screen, so they all match.
struct AppBackground: View {
    var body: some View {
        Theme.background
            .ignoresSafeArea()
    }
}
