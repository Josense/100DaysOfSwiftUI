//
//  FlagImage.swift
//  GuessTheFlag
//
//  Created by 王矸 on 2026/12/30.
//
import SwiftUI

struct FlagImage : View {
    let country: String
    var action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            Image(country)
                .clipShape(.capsule)
                .shadow(radius: 5)
        }
    }
}
