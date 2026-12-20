import Playgrounds

#Playground {
    // ------------ 变量、常量、字符串、数值类型 ------------
    var greeting = "Hello, playground"

    /**
     * Day 1 变量、常量、字符串 和 数字
     */

    // ------------ 变量 -----------------------------
    var name = "Alice" // 变量声明
    name = "Bob"       // 变量赋值

    let Pi = 3.14;      // 常量声明
    // Swift 的变量命名一般使用驼峰的方式
    // Swift 支持末尾的分号，但是一般只有单行多语句时会使用
    // Swift 是类型安全的，即一旦确定了变量的类型，就不能再改变

    // ------------ 字符串 -----------------------------
    // 字符串使用双引号，双引号字面量使用反斜杠转义
    let description = "A course from \"Hacking With Swift\""
    // 多行字符串，注意三引号必须在单独的行。
    let multiLine = """
        SwiftUI is a powerful framework for building
        user-interactive apps for iOS, macOS, tvOS, and
        even watchOS. But you can’t build software without 
        having a programming language, so behind SwiftUI 
        lies Swift itself: a powerful, flexible, and 
        modern programming language that you’ll use for 
        all your SwiftUI apps.
    """
    // 字符串的常用方法
    multiLine.count // 获取字符串长度
    description.uppercased() // 全大写
    description.hasPrefix("A course") // 前缀匹配
    description.hasSuffix(".jpg")     // 后缀匹配



    // ------------ 整数 -----------------------------
    let reallyBig = 100_000_000
    // 基本四则运算
    let score = 10
    let lowerScore = score - 2
    let higherScore = score + 10
    let doubledScore = score * 2
    let squaredScore = score * score
    let halvedScore = score / 2
    print(score)
    // 变量操作
    var counter = 10
    counter = counter + 5
    counter += 10

    print(counter.isMultiple(of: 10)) // 查看整数是否是 10 的倍数



    // ------------ 浮点数 -----------------------------
    let number = 0.1 + 0.2  // 默认是 double 类型，即双精度浮点数
    print(number)
    let a = 1
    let b = 2.0
    // let c = a + b  // 默认不允许直接在整型和浮点型之间进行运算
    let c = a + Int(b)
    let d = Double(a) + b  // 我们必须使用明确的类型转换
    print(c, d)

    let e = d + 2  // 但是和字面量之间的运算是允许的, 在 Swift 中，纯数字字面量没有固定的类型，编译器会根据上下文自动推断。
    print(e)

    // 早期的代码中会有 CGFloat 类型，是一个会根据“系统架构”自动改变底层类型的原生浮点类型。
    // 在64 位系统上（现代所有 iPhone、iPad 和 Mac）：CGFloat 的底层就是 Double（64位双精度浮点数）；
    // 在 32 位系统上（老旧设备，如 iPhone 5 及更早设备）：CGFloat 的底层是 Float（32位单精度浮点数）
}



