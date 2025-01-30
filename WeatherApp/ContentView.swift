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
    @State private var scale: CGFloat = 1.0
    
    
    
    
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
                        
                        if let WeatherCode = model.WeatherDate?.current.weatherCode {
                            let WeatherImage = model.WeatherCodeToImage(code: WeatherCode)
                            let icon = model.getWeatherIcon(Image: WeatherImage)
                            Image (systemName: icon)
                                .font(.system(size: 200)) // Set the size (adjust as needed)
                                .foregroundColor(.white)
                                .padding(.bottom, 20)
                                .scaleEffect(scale)
                                .onAppear {
                                    withAnimation(.easeInOut(duration: 1).repeatForever(autoreverses: true)) {
                                        scale = 0.9 // Scale up and down
                                    }
                                }
                        }
                        
                        if let WeatherCode = model.WeatherDate?.current.weatherCode {
                            let WeatherStatus = model.WeatherCodeToImage(code:WeatherCode)
                            Text("\(WeatherStatus)")
                                .foregroundColor(.white)
                                .font(Font.custom("ArialHB", size: 30))
                                .padding(.bottom , 20)
                            
                        }
                        
                        
                        
                        
                        //                        if let Time = model.WeatherDate?.current.time {
                        //                            let CleanTime = model.formatDate(Time)
                        //                            Text("\(CleanTime)")
                        //                                .foregroundColor(.white)
                        //
                        //                        }
                        
                        HStack{
                            
                            if let TimeZone = model.WeatherDate?.timezone {
                                let city = model.betterFormat(Location: TimeZone)
                                
                                
                                Text("\(city)")
                                    .font(Font.custom("ArialHB", size: 20))
                                    .foregroundColor(.white)
                            }
                            
                            NavigationLink(destination: ChangeLocationUi()) {
                                Image (systemName: "gearshape.fill")
                                    .foregroundColor(Color.white)
                            }
                        }
                        .padding(.bottom, 300)
                        
                    } else {
                        Text("Loading...")
                    }
                    
                    NavigationLink(destination: SevenDayForecastView()) {
                        Text("7-Day Forecast")
                            .font(Font.custom("ArialHB", size: 20))
                            .padding()
                            .frame(maxWidth: 300)
                            .foregroundColor(.white)
                            .background(Color.blue.opacity(0.5))
                            .cornerRadius(50)
                            .shadow(radius: 5)
                        
                    }
                    
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .padding()
                .padding(.top, 30)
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
