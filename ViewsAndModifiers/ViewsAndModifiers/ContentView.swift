//
//  ContentView.swift
//  ViewsAndModifiers
//
//  Created by 王矸 on 2026/12/29.
//

import SwiftUI

struct WaterMark: ViewModifier {
    var text: String
    
    func body(content: Content) -> some View {
        return ZStack {
            content
            Text(text)
                .font(.caption)
                .foregroundStyle(.white)
                .padding(5)
                .background(.black)
        }
    }
}

extension View {
    func watermarked(with text: String) -> some View {
        return modifier(WaterMark(text: text))
    }
}


struct HeadLight: ViewModifier {
    func body(content: Content) -> some View {
        return content.font(.title)
            .foregroundStyle(.blue)
    }
}

extension View {
    func headlight()-> some View {
        return modifier(HeadLight())
    }
}


struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
            Button("Hello, world!") {
                // do nothing
                print(type(of: self.body))
            }
            .background(.red)
            .frame(width: 200, height: 200)
            
            Text("Hello, world!")
                .padding()
                .background(.red)
                .padding()
                .background(.blue)
                .padding()
                .background(.green)
                .padding()
                .background(.yellow)
            
            VStack {
                Text("Gryffindor")
                    .blur(radius: 0)
                Text("Hufflepuff")
                Text("Ravenclaw")
                Text("Slytherin")
            }
            .blur(radius: 5)
            
            Color.blue
                .frame(width: 300, height: 200)
                .watermarked(with: "Hacking with Swift")
        }
        .headlight()
        .padding()
    }
}

#Preview {
    ContentView()
}
