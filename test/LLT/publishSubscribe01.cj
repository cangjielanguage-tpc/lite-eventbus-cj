// EXEC: cjc lib.o %f -o a.out
// EXEC: ./a.out

import eventbus.*

main () {
    let eventbus = EventBus()

    func A(): Unit {
        println("模块A")
    }
    func B(): Unit {
        println("模块B")
    }
    func C(): Unit {
        println("模块C")
    }

    // 订阅事件 eventX
    eventbus.subscribe("eventX", A)
    eventbus.subscribe("eventX", B)
    eventbus.subscribe("eventX", C)

    // 发布事件 eventX
    eventbus.publish("eventX")
}
