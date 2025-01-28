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
        
        let urlString = "https://api.open-meteo.com/v1/forecast?latitude=\(latitude)&longitude=\(longitude)&current=temperature_2m,is_day&hourly=temperature_2m&daily=temperature_2m_max,temperature_2m_min&timezone=auto"
        

        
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
}

