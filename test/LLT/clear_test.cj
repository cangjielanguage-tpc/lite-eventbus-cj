// EXEC: cjc lib.o %f -o a.out
// EXEC: ./a.out

import eventbus.*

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
    eventbus.subscribeOnce("eventX", B)
    eventbus.subscribe("eventX", C)

    // 发布事件 eventX
    eventbus.publish("eventX", "hello  1")

    // 清除事件 eventX
    eventbus.clear("eventX")
    eventbus.clear("eventY")

    // 再次发布事件 eventX
    eventbus.publish("eventX", "hello  2")
}
