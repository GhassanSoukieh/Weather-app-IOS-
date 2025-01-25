//
//  LocationData.swift
//  WeatherApp
//
//  Created by Ghassan Soukieh on 2025-01-25.
//

import Foundation

struct LocationData: Decodable {
    let lat: Double
    let lon: Double
    let DisplayName: String
}
