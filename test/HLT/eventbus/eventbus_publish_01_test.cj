// 3rd_party_lib:eventbus4cj/build/eventbus4cj
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus4cj import eventbus4cj.*

@Test
public class EventBusTest{
    let eventbus = EventBus<String>()
    var eventID_1 :Int64 = 0
    var eventID_2 :Int64 = 0
    @TestCase
    func testPublish(): Unit {
        var returnFlag :Int64 = 0
        func fun_1(str: String): Unit {
            println(str)
        }
        func fun_2(str: String): Unit {
            println("stack of fun_2"+ str)
        }
        try{
            eventID_1 =  eventbus.subscribe("eventX", fun_1)
            eventID_2 =  eventbus.subscribe("eventX", fun_2)
            // 订阅事件后发布
            eventbus.publish(eventID_1, "hello cangjie ,come on 得喂(#`O′)")
            eventbus.publish(eventID_2, "hello cangjie ,come on 得喂(#`O′)")
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 1
        }
        @Assert(returnFlag, 0)
    }

}
