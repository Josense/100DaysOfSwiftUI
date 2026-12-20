import Playgrounds
import math_h

#Playground {
    func randomInt(arr: [Int]?) -> Int {
        return arr?.randomElement() ?? Int.random(in: 1...100)
    }
    
    let random = randomInt(arr: [1, 2, 3])
}
