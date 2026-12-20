import Playgrounds
import math_h

#Playground {
    enum PasswordError: Error {
        case short, obvious
    }

    // 函数抛出异常
    func checkPassword(_ password: String) throws -> String {
        if password.count < 5 {
            throw PasswordError.short
        }

        if password == "12345" {
            throw PasswordError.obvious
        }

        if password.count < 8 {
            return "OK"
        } else if password.count < 10 {
            return "Good"
        } else {
            return "Excellent"
        }
    }
    
    let string = "12345"

    do {
        let result = try checkPassword(string)
        print("Password rating: \(result)")
    } catch {
        print("There was an error. \(error)")
    }
    
    
    // checkpoint
    enum SqrtError: Error {
        case outOfRange, noRoot
    }
    
    func sqrt(_ number: Int) throws -> Int {
        if (number < 1 || number > 10000) {
            throw SqrtError.outOfRange
        }
        for i in 1...100 {
            if i * i == number {
                return i
            }
        }
        throw SqrtError.noRoot
    }
    
    for i in 1...10000 {
        do {
            print("the sqrt of \(i) is \(try sqrt(i))")
        } catch {
            print("no sqrt for \(i)")
        }
        
    }
}

