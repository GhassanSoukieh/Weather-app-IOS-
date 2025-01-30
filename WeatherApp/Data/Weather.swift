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
    let current: current
    let daily : daily
    
    struct daily : Decodable {
        let time: [String]
        let temperature2MMax: [Double]
        let temperature2MMin: [Double]
    }
    
    struct current : Decodable {
        let time : String
        let temperature2M : Float
        let weatherCode: Int
    }
    
    
    struct hourly: Decodable {
        let time: [String]
        let temperature2M: [Double]
    }
}




