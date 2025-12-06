//
//  ViewModel.swift
//  WeatherAppBryan
//
//  Created by Bryan JR on 2025-12-05.
//

import Foundation
import WatchConnectivity

@MainActor
class WeatherViewModel : NSObject, ObservableObject, WCSessionDelegate{
    
    @Published var weatherMap: WeatherMap?
    @Published var error = ""
    var session : WCSession = .default
    @Published var selectedCity: WeatherInfo?
    
    override init(){
        super.init()
        selectedCity = nil
        if WCSession.isSupported(){
            self.session = WCSession.default
            session.delegate = self
            session.activate()
        }
        
    }
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        print("message: \(message)")
        
        let name = message["name"] as! String
        let temp = message["temp"] as! Double
        self.selectedCity = WeatherInfo(name: name, temp: temp)
    }
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: (any Error)?) {
    
    }
    func sendData(city: WeatherMap){
        session.sendMessage(["name": city.name, "temp": city.main.temp], replyHandler: nil)
    }
    
    #if os(iOS)
        func sessionDidBecomeInactive(_ session: WCSession) {
            print("Session Did Become Inactive")
        }
        func sessionDidDeactivate(_ session: WCSession) {
            print("Session Did Deactivate")
        }
    #endif
    
    
    func startSession(){
        
        self.session.activate()
    }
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
            sendData(city: self.weatherMap!)
            
        } catch{
            print("error \(error)")
            self.error = error.localizedDescription
        }
        
    }
}


