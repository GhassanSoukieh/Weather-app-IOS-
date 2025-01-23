//
//  SevenDayForecastView.swift
//  WeatherApp
//
//  Created by Ghassan Soukieh on 2025-01-23.
//

import Foundation
import SwiftUI


struct SevenDayForecastView: View {
    
    @State private var model = WeatherViewModel()
    
    
    var body: some View {
        
        ZStack{
            CustomBackground()
            Text("SevenDayForecastView")
            
            if model.dataIsLoaded {
                
                VStack{
                    
                    
                    
                    
                    
                    
                    
                    
                }
                
            }
        }
        
        
        .task {
            await model.fetchWeather()
        }
    }
}
