//
//  LightItUpView.swift
//  TapFrenzy
//
//  Light It Up: tap the lit card before it goes dark.
//

import SwiftUI

struct LightItUpView: View {
    var body: some View {
        ZStack {
            AppBackground()
            Text("Light It Up — coming soon")
                .font(.title2.weight(.bold))
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    LightItUpView()
}
