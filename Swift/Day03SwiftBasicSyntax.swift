import Playgrounds

#Playground {
    // ------------ 容器 ------------
    // 数组
    var beatles = ["John", "Paul", "George", "Ringo"]
    var numbers = [4, 8, 15, 3, 1, 7]
    numbers.sorted()
    print(numbers)
    let numbersreversed = numbers.reverse()

    var temperatures = [25.3, 28.2]
//    temperatures[0] = "0"
    beatles.append("Adrian")
    var empty = [Int]()
    empty.append(0)
//    empty.append("0")
    var empty2 = Array<Int>()
    
    // 字典
    var employee2 = ["name": "Taylor Swift","job": "Singer","location": "Nashville"]
    employee2["salary"] = "100"
    print(employee2["name"])
    print(employee2["contact", default: "Unknown"])

    // 集合
    let people = Set(["Denzel Washington", "Tom Cruise", "Nicolas Cage", "Samuel L Jackson"])
    print(people)
    
    // 枚举
    enum Weekday {
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
    }
    var day = Weekday.friday
}
