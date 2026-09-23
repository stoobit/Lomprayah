//
//  WTMapView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 23.09.26.
//

import SwiftUI
import MapKit
import CoreLocation

struct WTMapView: View {
    let bangrakPier = CLLocationCoordinate2D(latitude: 9.5646, longitude: 100.0618)
    let thongSalaPier = CLLocationCoordinate2D(latitude: 9.708890, longitude: 99.983770)
    
    var body: some View {
        Map {
            MapPolyline(
                coordinates: [bangrakPier, thongSalaPier],
                contourStyle: .straight
            )
            .stroke(.brandRed, style: .init(
                lineWidth: 1, lineCap: .round, dash: [0])
            )
            
//            Marker("Bangrak Pier (Koh Samui)", coordinate: bangrakPier)
//            Marker("Thong Sala Pier (Koh Phangan)", coordinate: thongSalaPier)
        }
//        .mapStyle(.standard(pointsOfInterest: .excludingAll))
        .mapStyle(.imagery)
    }
}



#Preview {
    WTMapView()
}
