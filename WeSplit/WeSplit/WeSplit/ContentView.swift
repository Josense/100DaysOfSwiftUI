//
//  ContentView.swift
//  WeSplit
//
//  Created by 王矸 on 2026/12/16.
//

import SwiftUI

// 分摊金额计算器
struct ContentView: View {
    @State private var checkAmount = 0
    @State private var personNum = 0
    @State private var tipPercent = 20
    @FocusState private var amountIsFocused: Bool
    
    private let tipPercents = [10, 15, 20, 25, 0]
    
    private var totalAmount: Double {
        return Double(checkAmount) * (1 + Double(tipPercent) / Double(100));
    }
    
    private var totalPerPerson: Double {
        let personRealNum = Double(personNum + 2);
        return totalAmount / personRealNum;
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField(
                        "Amount",
                        value: $checkAmount,
                        format: .currency(code: Locale.current.currency?.identifier ?? "USD")
                    ).keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
                    Picker(
                        "Number of People",
                        selection: $personNum
                    ) {
                        ForEach(2..<100) {
                            Text("\($0) people")
                        }
                    }.pickerStyle(.navigationLink)
                    
                    Section("How much tip do you want to leave?") {
                        Picker(
                            "Tip percentage",
                            selection: $tipPercent
                        ) {
                            ForEach(0...100, id:\.self) {
                                Text($0, format: .percent)
                                    .foregroundStyle($0 == 0 ? Color.red : .secondary)
                            }
                            
                        }.pickerStyle(.navigationLink)
                    }
                    
                }
                
                Section("Total Amount") {
                    Text(
                        totalAmount,
                        format: .currency(code:
                            Locale.current.currency?.identifier ?? "USD"
                        )
                    )
                }
                
                Section("Per capita amount") {
                    Text(
                        totalPerPerson,
                        format: .currency(code:
                            Locale.current.currency?.identifier ?? "USD"
                        )
                    )
                }
            }.navigationTitle("WeSplit")
            .toolbar {
                if amountIsFocused {
                    Button("Done") {
                        amountIsFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
