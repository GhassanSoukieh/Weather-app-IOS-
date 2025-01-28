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
    @State private var locationService = LocationManager()
    
    
    
    
    var body: some View {
        NavigationStack{
            ZStack{
                CustomBackground()
                //Here goes the content of the page vertically:
                VStack {
                    
                    
                    if model.dataIsLoaded {
                        
                        if let temp = model.WeatherDate?.current.temperature2M {
                            let roundedTemp = Int(temp.rounded(.toNearestOrAwayFromZero))
                            Text("\(roundedTemp)˚C")
                                .font(Font.custom("ArialHB", size: 70))
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                        }
                        if let Time = model.WeatherDate?.current.time {
                            Text("\(Time)")
                            
                        }
                        
                        HStack{
                            
                            if let TimeZone = model.WeatherDate?.timezone {
                                Text("\(TimeZone)")
                                    .font(Font.custom("ArialHB", size: 20))
                            }
                            
                            NavigationLink(destination: ChangeLocationUi()) {
                                Image (systemName: "gearshape.fill")
                                    .foregroundColor(Color.black)
                            }
                        }
                        .padding(.bottom, 350)
                        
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
        
        
        .onAppear() {
            locationService.requestLocation()
        }
        .refreshable {
            locationService.requestLocation()
        }
        
        .onChange(of: locationService.location) { oldValue, newValue in
            Task {
                if let location = newValue {
                    await model.fetchWeather(location: location)
                }
            }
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
