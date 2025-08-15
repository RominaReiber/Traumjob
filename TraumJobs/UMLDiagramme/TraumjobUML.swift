//
//  TraumjobUML.swift
//  TraumJobs
//
//  Created by Romina Reiber on 15.08.25.
//

import SwiftUI

struct TraumjobUML: View {
    var body: some View {
        VStack {
            Text("Traumjob-UML").underline()
            Image("TraumJobUML")
                .resizable()
                .scaledToFit()
                .frame(width: 500, height: 300)
        }
    }
}

#Preview {
    TraumjobUML()
}
