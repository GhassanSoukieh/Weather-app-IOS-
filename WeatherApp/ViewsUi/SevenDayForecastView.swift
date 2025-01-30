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
    @State private var locationService = LocationManager()
    
    
    
    var body: some View {
        
        ZStack{
            CustomBackground()
            
            ScrollView{
                VStack(spacing: 5) {
                    Text("7-Day Forecast")
                        .padding(.top, 20)
                        .padding(.bottom, 20)
                        .font(Font.custom("ArialHB", size: 30 ))
                        .foregroundColor(Color.white)
                    
                    
                    if model.dataIsLoaded {
                        VStack(spacing: 10) {
                            ForEach(0..<7, id: \.self) { index in
                                VStack(alignment: .leading) {
                                    // Display the date
                                    if let date = model.WeatherDate?.daily.time[index] {
                                        let DateFormat = model.formatDate(date)
                                        
                                        Text("\(DateFormat)")
                                            .font(.title2)
                                            .fontWeight(.semibold)
                                            .foregroundColor(.white)
                                        
                                    }
                                    
                                    // Max Temp
                                    if let maxTemp = model.WeatherDate?.daily.temperature2MMax[index] {
                                        let roundedTemp = Int(maxTemp.rounded(.toNearestOrAwayFromZero))
                                        Text("Max Temp: \(roundedTemp)˚C")
                                            .foregroundColor(.yellow)
                                            .font(.body)
                                    }
                                    
                                    // Min Temp
                                    if let minTemp = model.WeatherDate?.daily.temperature2MMin[index] {
                                        let roundedTemp = Int(minTemp.rounded(.toNearestOrAwayFromZero))
                                        Text("Min Temp: \(roundedTemp)°C")
                                            .foregroundColor(.blue)
                                            .font(.body)
                                    }
                                }
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.white.opacity(0.2))
                                        
                                )
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                }
            }
            
        }
        
        .task {
            if let location = locationService.location {
                await model.fetchWeather(location: location)
            }
        }
        
        
    }
}

#Preview {
    SevenDayForecastView()
}




