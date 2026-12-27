//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by 王矸 on 2026/12/21.
//

import SwiftUI

let roundCount = 3

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var currAnswer = ""
    
    @State private var score = 0
    @State private var count = roundCount

    var body: some View {
        ZStack {
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3),
            ], center: .top, startRadius: 200, endRadius: 400).ignoresSafeArea()
            
            VStack {
                Spacer()
                Text("Guess the Flag")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.white)
                VStack(spacing: 15) {
                    Text("Tap the flag of ")
                        .foregroundStyle(.secondary)
                        .font(.subheadline.weight(.heavy))
                    Text(countries[correctAnswer])

                        .font(.largeTitle.weight(.semibold))
                    
                    Divider().padding(10)
                    ForEach(0..<3) { number in
                        Button {
                            flagTapped(number)
                        } label: {
                            Image(countries[number])
                                .clipShape(.capsule)
                                .shadow(radius: 5)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                Spacer()
            }.padding()
            
        }.alert("Result: \(scoreTitle)", isPresented: $showingScore) {
                let action = if count <= 0 {
                    "Restart Round"
                } else {
                    "Restart"
                }
                Button(action) { askQuestion() }
            } message: {
                let resultMessage = if scoreTitle == "Wrong" {
                    "Wrong! That's the flag of \(currAnswer)."
                } else {
                    "Your current score is \(score)."
                }
                let roundMessage = if count <= 0 {
                    "\n The total score of this round is \(score)."
                } else {
                    ""
                }
                Text("\(resultMessage)\(roundMessage)")
            }
    }
    
    func flagTapped(_ number: Int) {
        currAnswer = countries[number]
        if number == correctAnswer {
            scoreTitle = "Correct"
            score += 1
        } else {
            scoreTitle = "Wrong"
            score -= 1
        }
        showingScore = true
        count -= 1
    }
    
    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
        currAnswer = ""
        if count <= 0 {
            count = roundCount
            score = 0
        }
    }
}

#Preview {
    ContentView()
}
