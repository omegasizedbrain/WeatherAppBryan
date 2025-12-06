//
//  Model.swift
//  WeatherAppBryan
//
//  Created by Bryan JR on 2025-12-05.
//

import Foundation

struct Coord: Codable{
    var lon: Double
    var lat: Double
}
struct Weather: Codable{
    var id: Int
    var main: String
    var description: String
    var icon: String
}

struct Main: Codable{
    var temp: Double
    var feels_like: Double
    var temp_min: Double
    var temp_max: Double
    var pressure: Int
    var humidity: Int
    var sea_level: Int
    var grnd_level: Int
}
struct Wind: Codable{
    var speed: Double
    var deg: Int
    var gust: Double?
}
struct Rain: Codable{
    var _1h : Double
}
struct Clouds: Codable{
    var all: Int
}

struct Sys: Codable{
    var type: Int
    var id: Int
    var country: String
    var sunrise: Int
    var sunset: Int
}
struct WeatherMap: Codable{
    var coord: Coord
    var weather: [Weather]
    var base: String
    var main: Main
    var visibility: Int
    var wind: Wind
    var rain: Rain?
    var clouds: Clouds
    var dt: Int
    var timezone: Int
    var id: Int
    var name: String
    var cod: Int
}

struct WeatherInfo{
    
    let name : String
    let temp : Double
}
