//
//  ContentView.swift
//  UnitConvert
//
//  Created by 王矸 on 2026/12/21.
//

import SwiftUI

struct ContentView: View {
    private let units: [String] = ["m", "km", "feet", "yard"]
    private let unitsToMeter: [Double] = [1, 1000, 0.3048, 0.9144]
    
    @State private var inputValue: Double = 0
    
    @State private var inputUnit: Int = 0
    @State private var outputUnit: Int = 1
    
    private var outputValue: Double {
        let meter = inputValue * unitsToMeter[inputUnit]
        return meter / unitsToMeter[outputUnit]
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("input") {
                    TextField(
                        "input value",
                        value: $inputValue,
                        format: .number
                    )
                    Picker("Unit", selection: $inputUnit) {
                        ForEach(unitsToMeter.indices, id:\.self) { index in
                            Text("\(units[index])").tag(index)
                        }
                    }.pickerStyle(.segmented)
                }
                
                Section("output") {
                    Text(
                        outputValue,
                        format: .number
                    )
                    Picker("Unit", selection: $outputUnit) {
                        ForEach(unitsToMeter.indices, id:\.self) {
                            Text("\(units[$0])")
                        }
                    }.pickerStyle(.segmented)
                }
            }.navigationTitle("Unit Convert")
        }
    }
}

#Preview {
    ContentView()
}
