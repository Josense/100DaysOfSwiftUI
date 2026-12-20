import Playgrounds
import math_h

#Playground {
    // 类
    
    // 构造器
    class Vehicle {
        let isElectric: Bool

        init(isElectric: Bool) {
            self.isElectric = isElectric
        }
    }
    
    class Car: Vehicle {
        let isConvertible: Bool

        init(isElectric: Bool, isConvertible: Bool) {
            self.isConvertible = isConvertible
            super.init(isElectric: isElectric)
        }
    }
    
    //
    struct A {
        var a = 1;
    }
    
    var a1 = A();
    var a2 = a1;
    a2.a = 2;
    print(a1.a);
    
    // checkpoint
    class Animal {
        let legs: Int
        
        init(legs: Int) {
            self.legs = legs
        }
    }
    class Dog: Animal {
        func speak() {
            print("Wow")
        }
    }
    class Cat: Animal {
        let isTame: Bool
        init(isTame: Bool, legs: Int) {
            self.isTame = isTame
            super.init(legs: legs)
        }
    }
    class Corgi: Dog {
        override func speak() {
            print("Corgi Wow")
        }
    }
    class Poodle: Dog {
        override func speak() {
            print("Poodle Wow")
        }
    }
    class Persian: Cat {}
    class Lion: Cat {}
}



