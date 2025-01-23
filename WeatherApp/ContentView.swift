//
//  ContentView.swift
//  WeatherApp
//
//  Created by Ghassan Soukieh on 2025-01-21.
//

import SwiftUI

struct ContentView: View {
    @State private var model = WeatherViewModel()
    @State private var Temp : Float = 0.0
    
    
    
    var body: some View {
        
        NavigationStack{
            ZStack{
                CustomBackground()
                //Here goes the content of the page vertically:
                VStack {
                    Text ("Weather")
                        .font(Font.custom("chalkboard SE", size: 40))
                    
                    if model.dataIsLoaded {
                        
                        
                        if let temp = model.WeatherDate?.hourly.temperature2M.first {
                            Text("\(Int(temp.rounded(.up))) C")
                                .font(Font.custom("chalkboard SE", size: 40))
                        }
                        
                        if let Time = model.WeatherDate?.hourly.time.first {
                            Text("\(Time)")
                            
                        }
                        
                        if let TimeZone = model.WeatherDate?.timezone {
                            Text("\(TimeZone)")
                                .font(Font.custom("chalkboard SE", size: 20))
                        }
                        
                    } else {
                        Text("Loading...")
                    }
                    
                    NavigationLink(destination: SevenDayForecastView()) {
                        Text("View 7-Day Forecast")
                            .font(Font.custom("chalkboard SE", size: 20))
                            .padding()
                            .frame(maxWidth: .infinity)
                            .foregroundColor(.white)
                            .background(Color.blue)
                            .cornerRadius(10)
                            .shadow(radius: 5)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .padding()
            } // end of Z
            // End of the verticall content.
        }
        .task {
            await model.fetchWeather()
        }
    }
}

#Preview {
    ContentView()
}





// What to do next :
// 1 - correct the time, Display the correct hour with correct temp.
// 2 - Display the 7 days forecast.
// 3 - Add option to change the location.
// 4 - Work on apperance, of course the app will not be green :) 
