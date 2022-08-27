// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class EventBusTest{
    @TestCase
    func testUnSubScribe(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 0
        func fun_1(str: String): Unit {
            println(str +"::>")
        }
        var res_1:Int64 = -1
        try{
            res_1 = eventbus.subscribe("eventX", fun_1)
            eventbus.unSubscribe("eventX",res_1)
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 1
        }
        @Assert(returnFlag, 0)
    }

}
