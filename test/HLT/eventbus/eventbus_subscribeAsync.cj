// 3rd_party_lib:eventbus/build/eventbus

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*
from std import sync.*

@Test
public class EventBusTest{
    let eventbus = EventBus<String>()
    var returnFlag :Int64 = 0

    func fun_1(str: String): Unit {
        println(str)
    }
    func fun_2(str: String): Unit {
        println("stack of fun_2")
    }

    let count = AtomicInt64(0)
    let list = ArrayList<Future<Int64>>()

    @TestCase
    func testSubscribeAsync_01(): Unit {
        for (i in 0..10) {
            spawn { =>
                try{
                    eventbus.subscribeAsync("eventX", fun_1)
                    eventbus.subscribeAsync("eventB", fun_2)
                    sleep(1000*1000)
                    eventbus.waitSyncs()
                }catch(e:Exception){
                    println("Exception::> ${e}")
                    returnFlag = i+1
                }
                    eventbus.publish("eventX", "msg1_eventX")
                    eventbus.publish("eventB", "msg2_eventB")
                    eventbus.clear("eventX")
            }
            sleep(100 * 1000 * 1000)
        }

        @Assert(returnFlag, 0)
    }

    @TestCase
    func testSubscribeAsync_02(): Unit {
        for (i in 0..100) {
            spawn { =>
                try{
                    eventbus.subscribeAsync("eventX", fun_1)
                    eventbus.subscribeAsync("eventB", fun_2)
                    sleep(1000*1000)
                    eventbus.waitSyncs()
                    eventbus.publish("eventX", "msg1_eventX")
                    eventbus.publish("eventB", "msg2_eventB")
                    // eventbus.clear("eventX")
                }catch(e:Exception){
                    println("Exception::> ${e}")
                    returnFlag = i+1
                }
            }
            sleep(100 * 1000 * 1000)
        }

        @Assert(returnFlag, 0)
    }

}
