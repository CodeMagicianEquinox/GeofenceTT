//
//  GeofenceViewModel.swift
//  GeofenceTT
//
//  Created by Timothy Terrance on 5/27/26.
//

import Foundation
import Combine
import CoreLocation

class GeofenceViewModel:ObservableObject{
    
    @Published var statusText: String = "Not started"
    @Published var lastEvent: String = "No events yet"
    @Published var events: [GeofenceModel] = []
    
    // Normal init
    // private let service:GeofenceService = GeofenceService()
    
    private let service:GeofenceService
    
    // set = [unique elements]
    private var cancellables: Set<AnyCancellable> = []
    
    // Dependency Injection
    init(service:GeofenceService = GeofenceService()){
        self.service = service
    }
    
    func bindService(){
        
        service.$statusText
            .receive(on: DispatchQueue.main)
            .assign(to: &$statusText)
        
        
        service.$lastEventText
            .receive(on: DispatchQueue.main)
            .sink {
                [weak self] eventText in
                guard let self = self else { return }
                
                self.lastEvent = eventText
                
                if eventText != "No events yet" {
                    self.events.insert(GeofenceModel(message: eventText), at: 0)
                }
            }
            .store(in: &cancellables)
    }
    
    func requestPermissions(){
        service.requestPermissions()
        
    }
    
    func startGeo(){
        let center: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 32.7083333, longitude: -117.155722)
        
        let radius: CLLocationDistance = 2000
        
        
        service.startGeofence(center: center, radius: radius, id: "SDGKU")
    }
    
    func stopGeo(){
        service.stopGeofence(id: "SDGKU")
    }
    
    func clearLogs(){
        events.removeAll()
    }
    
}
