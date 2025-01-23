//
//  Weather.swift
//  WeatherApp
//
//  Created by Ghassan Soukieh on 2025-01-21.
//

import Foundation


struct Weather: Decodable {
    let timezone : String
    let hourly: hourly
    
    
    struct hourly: Decodable {
        let time: [String]
        let temperature2M: [Double]
    }
}




