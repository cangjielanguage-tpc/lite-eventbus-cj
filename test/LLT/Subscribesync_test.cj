// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus4cj import eventbus4cj.*
from std import sync.sleep
from std import time.Duration

main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B"+ str)
    }

    let str1 = eventbus.subscribeAsync("eventX", A)
    sleep(Duration.nanosecond * 1000*1000)
    eventbus.waitSyncs()
    //eventbus.publish(str1, "hello  1")
    //eventbus.publish(str1, "hello  2")
    eventbus.clear("eventX",str1)
    eventbus.clear("eventB",str1)

    let eventbus2 = EventBus<String>()
    let str2 = eventbus2.subscribeOnceAsync("eventX", B)
    sleep(Duration.nanosecond * 1000*1000)
    eventbus2.publish(str2, "hello  3")
    //eventbus2.publish("eventX", "hello  4")
}



