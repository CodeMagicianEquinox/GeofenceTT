//
//  GeofenceView.swift
//  GeofenceTT
//
//  Created by Timothy Terrance on 5/27/26.
//


import SwiftUI


struct GeofenceView:View {
    
    @StateObject var vm:GeofenceViewModel = GeofenceViewModel()
    
    var body: some View {
        VStack(spacing:20){
            Text("Geofence Alert")
                .font(.title2)
                .bold()
            
            Text(vm.statusText)
            Text(vm.lastEvent)
                .font(.footnote)
            
            HStack{
                Button("Request permissions"){
                    vm.requestPermissions()
                    }.buttonStyle(.borderedProminent)
                
                Button("Start"){
                    vm.startGeo()
                }.buttonStyle(.bordered)
                
                Button("Stop"){
                    vm.stopGeo()
                
                }
            }
            // UI componenet "List" is like a For each loop --> needs an array, maps thru them
            List(vm.events){ event in
                VStack(spacing: 20){
                    Text(event.message)
                    Text(event.date.formatted(date:.abbreviated, time: .standard))
                        .font(.title)
                        .bold()
                }
                
            }
        }
    }
}

#Preview {
    GeofenceView()
}
