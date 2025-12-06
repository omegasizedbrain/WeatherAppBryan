//
//  ContentView.swift
//  WeatherAppBryan Watch App
//
//  Created by Bryan JR on 2025-12-05.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject
    var vm = WeatherViewModel()
    
    var body: some View {
        VStack {
            
            Text("Selected City Info")
            if let weatherMap = vm.selectedCity{
                Text("City Name: \(weatherMap.name)")
                Text("City Temp: \(weatherMap.temp)")
            }else{
                Text("No Weather Data")
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
