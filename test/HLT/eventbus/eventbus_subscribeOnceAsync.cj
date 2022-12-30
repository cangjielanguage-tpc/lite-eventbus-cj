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

    @TestCase
    func testSubscribeOnceAsync_01(): Unit {
         for (i in 0..10) {
            spawn { =>
                try{
                    eventbus.subscribeOnceAsync("eventX", fun_1)
                    sleep(1000*1000)
                    eventbus.waitSyncs()
                    
                    // eventbus.clear("eventX")
                }catch(e:Exception){
                    println("Exception::> ${e}")
                    returnFlag = i+1
                }
                eventbus.publish("eventX", "msg1_eventX")
                eventbus.publish("eventX", "msg2_eventX")

                eventbus.subscribe("eventX", fun_1)
            }
            sleep(100 * 1000 * 1000)
        }

        @Assert(returnFlag, 0)
    }


    @TestCase
    func testSubscribeOnceAsync_02(): Unit {
        returnFlag = 0
        let eventbus2 = EventBus<String>()

         for (i in 0..10) {
            spawn { =>
                 try{
                    eventbus2.subscribeOnceAsync("eventB", fun_2)
                    eventbus2.subscribe("eventB", fun_2)
                    sleep(1000*1000)
                    
                }catch(e:Exception){
                    println("Exception::> ${e}")
                    returnFlag = i+1
                }
                eventbus2.waitSyncs()
                eventbus2.publish("eventB", "msg1_eventB")
                eventbus2.publish("eventB", "msg2_eventB")
                eventbus2.clear("eventB")

                eventbus.subscribe("eventX", fun_1)
            }
            sleep(100 * 1000 * 1000)
        }

        @Assert(returnFlag, 0)
    }


}
