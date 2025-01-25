//
//  ChangeLocationUi.swift
//  WeatherApp
//
//  Created by Ghassan Soukieh on 2025-01-25.
//


import Foundation
import SwiftUI


struct ChangeLocationUi : View {
    
    var body: some View {
        
        ZStack {
            CustomBackground()
            
            VStack {
                Text("Change Location")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding()
        }
        
        
    }
}

#Preview {
    ChangeLocationUi()
}


