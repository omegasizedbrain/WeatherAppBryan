//
//  ViewModel.swift
//  WeatherAppBryan
//
//  Created by Bryan JR on 2025-12-05.
//

import Foundation

@MainActor
class WeatherViewModel : ObservableObject{
    
    @Published var weatherMap: WeatherMap?
    @Published var error = ""
    
    
    func fetchWeather(city: String) async {
        
        do {
            
            let url = URL(string :"https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=bfba338535bcf63ea717cc29e1fdf812")
            
            let (data, _) = try await URLSession.shared.data(from : url!)
            
            if  let jsonString  = String(data: data , encoding : .utf8){
                
                print(jsonString )
                
            }else{
                print(" Failed to conevrt Json data to String")
            }
            // convert  Json array to User array
            
            self.weatherMap = try JSONDecoder().decode(WeatherMap.self, from: data)
            
            
            print("done")
            
        } catch{
            print("error \(error)")
            self.error = error.localizedDescription
        }
        
    }
}
