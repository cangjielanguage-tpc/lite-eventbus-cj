// 3rd_party_lib:eventbus4cj/build/eventbus4cj

from std import collection.*
from std import unittest.*
from eventbus4cj import eventbus4cj.*
from std import sync.sleep
from std import time.Duration

@Test
public class EventBusTest{
    let eventbus = EventBus<String>()
    var returnFlag :Int64 = -1
    var eventID_1 :Int64 = 0
    var eventID_2 :Int64 = 0

    func fun_1(str: String): Unit {
        println(str)
    }
    func fun_2(str: String): Unit {
        println("stack of fun_2"+ str)
    }

    @TestCase
    func testSubscribeOnceAsync_01(): Unit {
        try{
            for (_ in 0..10) {
                eventID_1 = eventbus.subscribeOnceAsync("eventX", fun_1)
                sleep(Duration.nanosecond * 10*1000*1000)
                eventbus.waitSyncs()
                sleep(Duration.nanosecond * 100 * 1000 * 1000)
                eventbus.publish(eventID_1, "msg1_eventX")
                eventbus.clear("eventX",eventID_1)
            }
        }catch(e:Exception){
            println("Exception::> ${e}")
            returnFlag = 0
        }

        @Assert(returnFlag, 0)
    }


    @TestCase
    func testSubscribeOnceAsync_02(): Unit {
        eventID_2 = 20
        returnFlag = -1
        let eventbus2 = EventBus<String>()

        try{
            for (_ in 0..10) {
                eventID_2 = eventbus2.subscribeOnceAsync("eventB", fun_2)
                sleep(Duration.nanosecond *1000*1000)
                eventbus2.subscribe("eventB", fun_2)
                eventbus2.waitSyncs()
                eventbus2.publish(eventID_2, "msg1_eventB")
                sleep(Duration.nanosecond *100 * 1000 * 1000)
            }
        }catch(e:Exception){
            @Assert(e.toString().contains("eventName is one-time subscription"), true)
            returnFlag = 0
        }

        @Assert(returnFlag, 0)
    }

}
