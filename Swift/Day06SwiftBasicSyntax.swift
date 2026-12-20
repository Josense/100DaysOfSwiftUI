import Playgrounds

#Playground {
    // for
    let platforms = ["iOS", "macOS", "tvOS", "watchOS"]
    
    for os in platforms {
        print("Swift works great on \(os).")
    }
    
    for i in 1...12 {
        print("5 x \(i) is \(5 * i)")
    }
    
    for i in 1..<5 {
        print("Counting from 1 through 5: \(i)")
    }
    
    print(platforms[1...])
    
    //  while
    var countdown = 10
    while countdown > 0 {
        print("\(countdown)…")
        countdown -= 1
    }
    print("Blast off!")
    
    var number: Int = 10
    while number > 0 {
        number -= 2
        if number.isMultiple(of: 2) {
            print("\(number) is an even number.")
        }
    }
    
    // checkpoint
    for i in 1...100 {
        if i.isMultiple(of: 15) {
            print("FizzBuzz")
        } else if i.isMultiple(of: 5) {
            print("Buzz")
        } else if i.isMultiple(of: 3) {
            print("Fizz")
        } else {
            print(i)
        }
    }
}
