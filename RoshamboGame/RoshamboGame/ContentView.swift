//
//  ContentView.swift
//  RoshamboGame
//
//  Created by 王矸 on 2027/1/2.
//

import SwiftUI

let TotalRound: Int = 3;

struct ContentView: View {
    private let choices = ["Rock", "Paper", "Scissors"]
    private let results = ["Win", "Lose"]
    
    @State private var choice = Int.random(in: 0...2)
    @State private var result = Int.random(in: 0...1)
    private var expectedResult: String {
        choices[(choice + result + 1) % 3]
    }

    @State private var showingAlert: Bool = false
    @State private var correct : Bool = false

    @State private var round: Int = TotalRound;
    @State private var score: Int = 0;
    
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("剩余轮次: \(round)")
                    .font(.title)
                Divider()
                
                Text("计算机出: \(choices[choice])")
                Text("这局你需要 \(results[result])")
                
                ForEach(choices, id:\.self) { pick in
                    Button(pick) {
                        computeResult(pick)
                        showingAlert = true
                        
                    }.buttonStyle(.borderedProminent).padding(20)
                    
                }
                
                Divider()
                Text("当前得分: \(score)")
            }.navigationTitle("RoshamboGameApp")
                .alert("当前结果", isPresented: $showingAlert) {
                    Button(round == 0 ? "开始新一局": "确定") {
                                resetRound()
                            }
                        } message: {
                            Text("\(correct ? "正确" : "错误")\n\(round == 0 ? "最终得分：\(score)" : "当前得分：\(score)")")
                        }
        }
    }
    
    func computeResult(_ pick: String?) {
        if (pick == expectedResult) {
            correct = true
            score += 1
        } else {
            correct = false
            score -= 1
        }
        round -= 1
        choice = Int.random(in: 0...2)
        result = Int.random(in: 0...1)
    }
    
    func resetRound() {
        if (round == 0) {
            correct = false
            round = TotalRound
            score = 0
        }
    }
}

#Preview {
    ContentView()
}
