// 3rd_party_lib:eventbus4cj/build/eventbus4cj

from std import collection.*
from std import unittest.*
from eventbus4cj import eventbus4cj.*
from std import sync.sleep
from std import time.Duration

@Test
public class EventBusTest{
    let eventbus = EventBus<String>()
    var returnFlag :Int64 = 0
    var eventID_1 :Int64 = 0
    var eventID_2 :Int64 = 0

    func fun_1(str: String): Unit {
        println(str)
    }
    func fun_2(str: String): Unit {
        println("stack of fun_2"+str)
    }

    @TestCase
    func testSubscribeAsync_01(): Unit {
        for (i in 0..3) {
            spawn { =>
                try{
                    eventID_1 = eventbus.subscribeAsync("eventX", fun_1)
                    eventID_2 = eventbus.subscribeAsync("eventB", fun_2)
                    sleep(Duration.nanosecond * 1000*1000*1000 )
                    eventbus.waitSyncs()
                }catch(e:Exception){
                    println("Exception::> ${e}")
                    returnFlag = i+1
                }
                    eventbus.publish(eventID_1, "msg1_eventX")
                    eventbus.publish(eventID_2, "msg2_eventB")
                    // eventbus.clear("eventX")
            }
            sleep(Duration.nanosecond *100 * 1000 * 1000)
        }

        @Assert(returnFlag, 0)
    }

    @TestCase
    func testSubscribeAsync_02(): Unit {
        for (i in 0..4) {
            spawn { =>
                try{
                    eventID_1 = eventbus.subscribeAsync("eventX", fun_1)
                    eventID_2 = eventbus.subscribeAsync("eventB", fun_2)
                    sleep(Duration.nanosecond *1000*1000*1000)
                    eventbus.waitSyncs()
                    eventbus.publish(eventID_1, "msg1_eventX")
                    eventbus.publish(eventID_2, "msg2_eventB")
                    // eventbus.clear("eventX")
                }catch(e:Exception){
                    println("Exception::> ${e}")
                    returnFlag = i+1
                }
            }
            sleep(Duration.nanosecond *100 * 1000 * 1000)
        }

        @Assert(returnFlag, 0)
    }

}
