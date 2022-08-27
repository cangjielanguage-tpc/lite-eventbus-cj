// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class EventBusTest{
    @TestCase
    func testSubScribe(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 0
        func fun_1(str: String): Unit {
            println(str)
        }
        func fun_2(str: String): Unit {
            println("stack of fun_2")
        }
        var res_1:Int64 = -1
        var res_2:Int64 = -1
        try{
            res_1 = eventbus.subscribe("eventX", fun_1)
            res_2 = eventbus.subscribe("eventX", fun_2)
        }catch(e:Exception){
           println("Exception::> ${e}")
        }
        //println("res_2::> ${res_2}")
        @Assert(res_1, 0)
        @Assert(res_2, 1)
    }

}
