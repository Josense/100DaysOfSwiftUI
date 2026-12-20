import Playgrounds
import math_h

#Playground {
    struct Album {
        let title: String
        let artist: String
        let year: Int

        func printSummary() {
            print("\(title) (\(year)) by \(artist)")
        }
    }
    
    let red = Album(title: "red", artist: "redd", year: 10)
    let wings = Album(title: "Wings", artist: "BTS", year: 2016)
    
    print(red.title)
    print(wings.artist)

    red.printSummary()
    wings.printSummary()

    struct Employee {
        let name: String
        private(set) var vacationRemaining: Int = 14

        mutating func takeVacation(days: Int) {
            if vacationRemaining > days {
                vacationRemaining -= days
                print("I'm going on vacation!")
                print("Days remaining: \(vacationRemaining)")
            } else {
                print("Oops! There aren't enough days remaining.")
            }
        }
    }
    
    var archer = Employee(name: "Sterling Archer", vacationRemaining: 14)
    archer.takeVacation(days: 5)
    print(archer.vacationRemaining)
    var archer2 = Employee(name: "Sterling Archer")
    var archer3 = Employee.init(name: "Sterling Archer")
    
    // 字段更新观察者
    struct App {
        var contacts = [String]() {
            willSet {
                print("Current value is: \(contacts)")
                print("New value will be: \(newValue)")
            }

            didSet {
                print("There are now \(contacts.count) contacts.")
                print("Old value was \(oldValue)")
            }
        }
    }

    var app = App()
    app.contacts.append("Adrian E")
    app.contacts.append("Allen W")
    app.contacts.append("Ish S")
    
    
    // 静态字段和方法
    @MainActor
    struct School {
        static var studentCount = 0

        static func add(student: String) {
            print("\(student) joined the school.")
            studentCount += 1
        }
    }

    // checkpoint
    enum Gear {
        case Up, Down
    }
    struct Car {
        let model: String
        let numsOfSeats: Int
        private(set) var gear: Gear
        
        init(model: String, numsOfSeats: Int) {
            self.model = model
            self.numsOfSeats = numsOfSeats
            self.gear = .Down
        }
        
        mutating func toggleGear() {
            if gear == .Up {
                gear = .Down
            } else {
                gear = .Up
            }
        }
    }
}
