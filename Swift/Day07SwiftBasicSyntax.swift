import Playgrounds
import math_h

#Playground {
    // 函数
    func printTimesTables(number: Int, end: Int) {
        for i in 1...end {
            print("\(i) x \(number) is \(i * number)")
        }
    }

    printTimesTables(number: 5, end: 20)
    
    // 返回类型与返回值
    func pythagoras(a: Double, b: Double) -> Double {
        let input = a * a + b * b
        let root = sqrt(input)
        return root
    }

    let c = pythagoras(a: 3, b: 4)
    print(c)
    
    // 单行的函数可以省略 return 关键字
    func pythagorasV2(a: Double, b: Double) -> Double {
        sqrt(a * a + b * b)
    }
    
    pythagorasV2(a: 3, b: 4)
    
    func greet(name: String) -> String {
        if name == "Taylor Swift" {
            "Oh wow!"
        } else {
            "Hello, \(name)"
        }
    }
    
    greet(name: "alice")
    
    // 多个返回值
    func getUser() -> (firstName: String, lastName: String) {
        (firstName: "Taylor", lastName: "Swift")
    }

    let user = getUser()
    print("Name: \(user.firstName) \(user.lastName)")

    func getUser() -> (String, String) {
        ("Taylor", "Swift")
    }

    let user = getUser()
    print("Name: \(user.0) \(user.1)")
}
