//
//  ContentView.swift
//  WeatherAppBryan
//
//  Created by Bryan JR on 2025-12-05.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var vm = WeatherViewModel()
    @State var searchKey: String = ""
    @State var cityName: String = ""
    @State var currTemp: Double = 0.0
    @State var minTemp: Double = 0.0
    @State var maxTemp: Double = 0.0
    @State var lat: Double = 0.0
    @State var lon: Double = 0.0
    var body: some View {
        VStack {
            Text("City Weather").font(.title)
            Spacer()
            TextField("Enter City Name", text: $searchKey)
            Button("Search"){
                Task{
                    await vm.fetchWeather(city: searchKey)
                    print(vm.weatherMap)
                    if(vm.weatherMap != nil){
                        cityName = vm.weatherMap?.name ?? ""
                        currTemp = vm.weatherMap?.main.temp ?? 0.0
                        minTemp = vm.weatherMap?.main.temp_min ?? 0.0
                        maxTemp = vm.weatherMap?.main.temp_max ?? 0.0
                        lat = vm.weatherMap?.coord.lat ?? 0.0
                        lon = vm.weatherMap?.coord.lon ?? 0.0
                    }
                }
                
            }
            
            Text("City Name: \(cityName)")
            Text("Current Temp \(currTemp)")
            Text("Minimum Temp \(minTemp)\nMaximum Temp \(maxTemp)")
            Text("Latitude: \(lat), Longitide: \(lon)")
            
            Spacer()
            Text("Bryan Williams -- 991706032")
        }
        .padding()
        .onAppear(){
            vm.startSession()
        }
    }
    
}

#Preview {
    ContentView()
}
