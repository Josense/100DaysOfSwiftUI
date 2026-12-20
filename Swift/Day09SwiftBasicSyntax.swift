import Playgrounds
import math_h

#Playground {
    // 将函数赋值给变量
    func greetUser() {
        print("Hi there!")
    }
    greetUser()
    var greetCopy = greetUser
    greetCopy()
    
    // 闭包
    let sayHello = { (name: String) -> String in
        return "Hi \(name)!"
    }
    
    // 尾随闭包
    let team = ["Gloria", "Suzanne", "Piper", "Tiffany", "Tasha"]
    let captainFirstTeam = team.sorted { name1, name2 in
        if name1 == "Suzanne" {
            return true
        } else if name2 == "Suzanne" {
            return false
        }

        return name1 < name2
    }
    
    let captainFirstTeamV2 = team.sorted {
        if $0 == "Suzanne" {
            return true
        } else if $1 == "Suzanne" {
            return false
        }

        return $0 < $1
    }
    
    // 闭包参数声明
    func makeArray(size: Int, using generator: () -> Int) -> [Int] {
        var numbers = [Int]()

        for _ in 0..<size {
            let newNumber = generator()
            numbers.append(newNumber)
        }

        return numbers
    }
    
    let rolls = makeArray(size: 50, using: { Int.random(in: 1...10)})
    let rolls2 = makeArray(size: 50) {
        Int.random(in: 1...100)
    }
    
    // checkpoints
    let luckyNumbers = [7, 4, 38, 21, 16, 15, 12, 33, 31, 49]
    luckyNumbers.filter { it in
        it % 2 != 0
    }.sorted { a, b in
        a < b
    }.map { it in
        "\(it) is a lucky number"
    }.forEach { it in
        print(it)
    }
}

