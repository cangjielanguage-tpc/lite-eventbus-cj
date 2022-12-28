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

    eventbus.subscribeAsync("eventX", A)
    sleep(1000*1000)
    // 发布事件 eventX
    eventbus.waitSyncs()
    eventbus.publish("eventX", "hello  1")
    eventbus.publish("eventX", "hello  2")
    eventbus.clear("eventX")
    eventbus.clear("eventB")

    let eventbus2 = EventBus<String>()
    eventbus2.subscribeOnceAsync("eventX", B)
    sleep(1000*1000)
    eventbus2.publish("eventX", "hello  3")
    //eventbus2.publish("eventX", "hello  4")
}



