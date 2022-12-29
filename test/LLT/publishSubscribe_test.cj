// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus import eventbus.*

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
    eventbus.subscribe("eventX", A)
    eventbus.subscribe("eventX", B)
    eventbus.subscribe("eventX", C)

    // 发布事件 eventX
    eventbus.publish("eventX", "hello")
}


