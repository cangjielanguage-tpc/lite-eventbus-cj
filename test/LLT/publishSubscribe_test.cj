// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus4cj import eventbus4cj.*

main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B")
    }
    func C(str: String): Unit {
        println("模块C")
    }

    // 订阅事件 eventX
    let str1 = eventbus.subscribe("eventX", A)
    let str2 = eventbus.subscribe("eventX", B)
    let str3 = eventbus.subscribe("eventX", C)

    // 发布事件 eventX
    eventbus.publish(str2, "hello")
}


