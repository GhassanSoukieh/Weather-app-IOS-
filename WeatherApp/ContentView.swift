//
//  ContentView.swift
//  WeatherApp
//
//  Created by Ghassan Soukieh on 2025-01-21.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        ZStack{
            CustomBackground()
            
            
            //Here goes the content of the page vertically:
            
            VStack {
                Text ("Weather")
                    .font(Font.custom("chalkboard SE", size: 40))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding()
            
            // End of the verticall content.
            //frflkfklggfdkgkld
            
            
            
            
            
            
            
        }
    }
}



#Preview {
    ContentView()
}
