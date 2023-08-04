// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus4cj import eventbus4cj.*

main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B" + str)
    }
    func C(str: String): Unit {
        println("模块C" + str)
    }

    // 订阅事件 eventX
    eventbus.subscribe("eventX", A)
    eventbus.subscribe("eventX", B)
    var subscribeId = eventbus.subscribe("eventX", C)

    // 发布事件 eventX
    eventbus.publish(subscribeId, "hello  1")

    // 模块C 取消订阅
    eventbus.unSubscribe(subscribeId)

    // 再次发布事件 eventX
    try {
        let eventbus = EventBus<String>()
        eventbus.publish(subscribeId, "hello  2")
    } catch (e:NoneValueException) {
        return 0
    }
    return 1
}


