import Playgrounds
import math_h

// extension
extension String {
    func trimmed() -> String {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    mutating func trim() {
        self = self.trimmed()
    }
}


// extension for protocal
protocol Person {
    var name: String { get }
    func sayHello()
}

extension Person {
    func sayHello() {
        print("Hi, I'm \(name)")
    }
}

struct PP: Person {
    let name = "PP"
}

// checkpoint
protocol Building {
    var roomNum: Int { get }
    var cost: Int { get }
    var agentName: String { get }
    func describe()
}

extension Building {
    func describe() {
        print("\(roomNum), \(cost), \(agentName)")
    }
}

struct Office: Building {
    let roomNum: Int
    let cost: Int
    let agentName: String
}

struct House: Building {
    let roomNum: Int
    let cost: Int
    let agentName: String
}


#Playground {
    protocol Vehicle {
        var name: String { get }
        var currentPassengers: Int { get set }
        func estimateTime(for distance: Int) -> Int
        func travel(distance: Int)
    }
    
    var quote = "   The truth is rarely pure and never simple   "
    quote.trim()
}


