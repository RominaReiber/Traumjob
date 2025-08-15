//
//  UML.swift
//  TraumJobs
//
//  Created by Romina Reiber on 15.08.25.
//

import SwiftUI

struct UML: View {
    var body: some View {
        VStack {
            Text("Pfotencheck-UML").underline()
            Image("PfotencheckUML")
                .resizable()
                .scaledToFit()
                .frame(width: 500, height: 300)
        }
    }
}

#Preview {
    UML()
}
