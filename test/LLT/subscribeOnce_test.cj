// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus4cj import eventbus4cj.*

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
    let str1 = eventbus.subscribe("eventX", A)
    //eventbus.subscribeOnce("eventX", B)
    let str2 = eventbus.subscribeOnce("eventY", B)
    let str3 = eventbus.subscribe("eventX", C)
    println("--------ss------>${str2}")
    // 发布事件 eventX
    eventbus.publish(str2, "hello  1")

    // 再次发布事件 eventX
    eventbus.publish(str2, "hello  2")
}


