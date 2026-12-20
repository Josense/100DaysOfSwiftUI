import Playgrounds

#Playground {
    // ------------ 条件语句 if switch ------------
    let score = 85
    if score > 80 && score < 90 {
        print("Great job!")
    }
    
    switch score{
    case 80:
        print("no god")
    default:
        print("greet!")
    }
    
    // 三目运算符
    let hour = 23
    print(hour < 12 ? "It's before noon" : "It's after noon")
}
