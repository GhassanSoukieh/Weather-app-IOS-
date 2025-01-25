//
//  UI components .swift
//  WeatherApp
//
//  Created by Ghassan Soukieh on 2025-01-21.
//
import SwiftUI





@ViewBuilder
// Custom background with gradient color
func CustomBackground() -> some View {
  LinearGradient(gradient: Gradient(colors: [.blue, .green]), // Change colors as desired
                 startPoint: .topLeading,
                 endPoint: .bottomTrailing)
    .edgesIgnoringSafeArea(.all) // Extend background to cover the entire screen
}
