// 3rd_party_lib:eventbus4cj/build/eventbus4cj
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus4cj import eventbus4cj.*

@Test
public class EventBusTest{
    @TestCase
    func testClear(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 1
        var eventID_1 :Int64 = 0

        func fun_1(str: String): Unit {
            println(str)
        }
        var res_2:Int64 = -1
        try{
            eventID_1 = eventbus.subscribe("event_X", fun_1)
            eventbus.clear("event_X",eventID_1)
            eventbus.unSubscribe(eventID_1)
        }catch(e:Exception){
        //    println("Exception::> ${e}")
           returnFlag = 0
        }
        @Assert(returnFlag, 0)
    }

}
