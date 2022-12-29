// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class EventBusTest{
    @TestCase
    func testClear(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 1
        func fun_1(str: String): Unit {
            println(str)
        }
        var res_2:Int64 = -1
        try{
            eventbus.subscribe("event_X", fun_1)
            eventbus.clear("event_X")
            eventbus.unSubscribe("event_X")
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 0
        }
        @Assert(returnFlag, 0)
    }

}
