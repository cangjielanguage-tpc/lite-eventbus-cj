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
        var returnFlag :Int64 = 1
        func fun_1(str: String): Unit {
            println(str +"::>")
        }
        var res_1:Int64 = -1
        try{
            //unSubscribe(eventName: String, id: Int64)::> id不存在
            eventbus.clear("eventX")
            res_1 = eventbus.subscribe("eventX", fun_1)
            eventbus.unSubscribe("eventX",res_1+12)
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 0
        }
        @Assert(returnFlag, 0)
    }

}
