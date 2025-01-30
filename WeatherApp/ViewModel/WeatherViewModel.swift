//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by Ghassan Soukieh on 2025-01-21.
//

import Foundation
import CoreLocation

@Observable
class WeatherViewModel {
    
    private(set) var WeatherDate: Weather?
    private(set) var dataIsLoaded: Bool = false
    
    init () {
        
    }
    
    
    func fetchWeather(location : CLLocation) async {
        
        
        let latitude = location.coordinate.latitude
        let longitude = location.coordinate.longitude
        print ("\(latitude ) latitude from my location")
        print ("\(longitude) longitude from my location")
        
        let urlString = "https://api.open-meteo.com/v1/forecast?latitude=\(latitude)&longitude=\(longitude)&current=temperature_2m,weather_code&daily,is_day&hourly=temperature_2m&daily=temperature_2m_max,temperature_2m_min&timezone=auto"
        
        
        
        
        
        guard let UrlObject = URL(string: urlString) else {
            print ("Invalid URL")
            return
        }
        
        
        
        
        //After we have a vaild URL we try to get the data from it:
        if let data = try? await URLSession.shared.data(from: UrlObject) {
            print(String(data: data.0, encoding: .utf8))
            // Print the data after successfully fetching it.
            
            //We create an instance of decoder to handle the json data
            let Decoder = JSONDecoder()
            
            //convert JSON keys from snake_case to camelCase for Swift property
            Decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            do{
                let results = try Decoder.decode(Weather.self, from: data.0)
                print (results)
                WeatherDate = results
                dataIsLoaded = true
                print ("Data is loaded")
                
            } catch {
                print(error)
            }
            
        }
    }
    
    func WeatherCodeToImage(code: Int) -> String {
        switch code {
        case 0: return "Clear Day" // Example: Clear sky
        case 1, 2, 3: return "Cloudy" // Example: Partly cloudy, mainly clear, overcast
        case 51, 53, 55, 56, 57: return "Rain" // Example: Drizzle and Freezing Drizzle
        case 61, 63, 65, 66, 67: return "Rain" // Example: Rain and Freezing Rain
        case 71, 73, 75, 77, 85, 86: return "Snow" // Example: Snow fall, Snow grains, Snow showers
        case 95, 96, 99: return "Thunderstorm" // Example: Thunderstorm and Thunderstorm with hail
        case 45, 48: return "Fog" // Example: Fog and Depositing rime fog
        default: return "unknown" // Important: Handle unknown codes
        }
    }
    
    func getWeatherIcon(Image : String) -> String {
        switch Image {
        case "Clear Day":
            return "sun.max"
        case "Cloudy":
            return "cloud"
        case "Rain":
            return "cloud.rain"
        case "Snow":
            return "snow"
        case "Thunderstorm":
            return "cloud.bolt"
        default :
            return "unknown"
        }
        
    }
    
    func betterFormat(Location: String) -> String {
        var cleanLocation = "" //
        for char in Location {
            if char == "/" || char == "_" {
                cleanLocation.append(" ")
            } else {
                cleanLocation.append(char)
            }
        }
        return cleanLocation
    }
    
    
    // This code is takne from Chat gpt:
    
    func formatDate(_ dateString: String) -> String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm" // Match API format
        inputFormatter.locale = Locale(identifier: "en_US_POSIX") // Ensure correct parsing
        
        if let date = inputFormatter.date(from: dateString) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "MMMM d, yyyy 'at' h:mm a" // Desired format
            return outputFormatter.string(from: date)
        }
        
        return "Invalid Date" // Handle parsing errors
    }
    
}

