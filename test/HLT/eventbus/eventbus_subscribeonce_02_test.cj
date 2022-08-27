// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class EventBusTest{
    @TestCase
    @Skip
    func testSubScribeOnce(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 0
        func fun_2(str: String): Unit {
            println("stack of fun_2")
        }
        var res_2:Int64 = -1
        try{
            eventbus.subscribeOnce("eventX", fun_2)
            eventbus.clear("eventX")
            res_2 = eventbus.subscribe("eventX", fun_2)
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 1
        }
        println("res_2::> ${res_2}")
        @Assert(returnFlag,1)
        @Assert(res_2,0)
    }

}
