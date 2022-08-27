// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class EventBusTest{
    let eventbus = EventBus<String>()
    @TestCase
    func testPublish(): Unit {
        var returnFlag :Int64 = 0
        func fun_1(str: String): Unit {
            println(str)
        }
        func fun_2(str: String): Unit {
            println("stack of fun_2")
        }
        try{
            eventbus.subscribe("eventX", fun_1)
            eventbus.subscribe("eventX", fun_2)
            // 订阅事件后发布
            eventbus.publish("eventX", "hello cangjie ,come on 得喂(#`O′)")
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 1
        }
        @Assert(returnFlag, 0)
    }

}
