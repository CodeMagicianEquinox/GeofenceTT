//
//  GeofenceService.swift
//  GeofenceTT
//
//  Created by Timothy Terrance on 5/27/26.
//

import Foundation
import CoreLocation
import Combine


class GeofenceService:NSObject,ObservableObject,CLLocationManagerDelegate {
    
    // Shared variables
    @Published var statusText:String = "Not started"
    @Published var lastEventText:String = "No events yet"
    
    
    //Create Manager
    private let manager = CLLocationManager()
    
    
    override init() {
        
        super .init()
        manager.delegate = self
        
    }
    
    // STEP 1: ASK FOR PERMISSIONS
    func requestPermissions() {
        
        manager.requestAlwaysAuthorization()
        
    }
    
    // STEP 2: START GEOFENCE FEATURE
    // COORDINATE --> LAT+LONG --> CLLocationCoordinate2D
    // RADIUS --> IN METERS --> CLLocationDistance
    // ID --> Save the region --> String
    
    func startGeofence(center:CLLocationCoordinate2D, radius:CLLocationDistance, id:String){
        
        guard CLLocationManager.isMonitoringAvailable(for: CLCircularRegion.self) else {
            statusText = "Geofencing not available on this device"
            return
        }
        
        // get to this line
        // new region
        let region:CLCircularRegion = CLCircularRegion(center: center, radius: radius, identifier: id)
        
        //SETUP
        region.notifyOnEntry = true
        region.notifyOnExit = true
        
        manager.startMonitoring(for: region)
        
        statusText = "Monitoring: \(region)"
        
        
        
    }
    
    
    //Stops the geofencing updates for a specific region
    func stopGeofence(id:String) {
        
        for region in manager.monitoredRegions where region.identifier == id {
            
            manager.stopMonitoring(for: region)
            
        }
        
        statusText = "Not monitoring \(id)"
        
    }
    
    // MARK: Delegate functions ---> CoreFunction from the package
    func locationManager(_ manager: CLLocationManager, didStartMonitoringFor region: CLRegion) {
        
        lastEventText = "Did start monitoring \(region.identifier)"
        
    }
    
    func locationManager(_ manager: CLLocationManager, didEnterRegion region: CLRegion) {
        
        lastEventText = "🚪 Entered \(region.identifier)"
        
    }
    
    func locationManager(_ manager: CLLocationManager, didExitRegion region: CLRegion) {
        
        lastEventText = "🚪❌ Exited \(region.identifier)"
        
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        
        lastEventText = "ERROR \(error.localizedDescription)"
        
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        
        switch manager.authorizationStatus {
        case .notDetermined: statusText = "Permission: Not determined"
        case .authorizedAlways: statusText = "Permission: Authorized always"
        case .authorizedWhenInUse: statusText = "Permission: Authorized when in use"
        case .denied: statusText = "Permission: Denied"
        case .restricted: statusText = "Permission: Restricted"
        @unknown default: statusText = "Unknown"
        }
        
    }
    
    
}
