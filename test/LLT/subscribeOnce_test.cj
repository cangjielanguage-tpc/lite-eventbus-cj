// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus import eventbus.*

main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B: " + str)
    }
    func C(str: String): Unit {
        println("模块C: " + str)
    }

    // 订阅事件 eventX
    eventbus.subscribe("eventX", A)
    //eventbus.subscribeOnce("eventX", B)
    eventbus.subscribeOnce("eventY", B)
    eventbus.subscribe("eventX", C)

    // 发布事件 eventX
    eventbus.publish("eventX", "hello  1")

    // 再次发布事件 eventX
    eventbus.publish("eventX", "hello  2")
}


