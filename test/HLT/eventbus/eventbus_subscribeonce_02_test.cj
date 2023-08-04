// 3rd_party_lib:eventbus4cj/build/eventbus4cj
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus4cj import eventbus4cj.*

@Test
public class EventBusTest{
    @TestCase
    //@Skip
    func testSubScribeOnce(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 0
        var eventID_1 :Int64 = 0

        func fun_2(str: String): Unit {
            println("stack of fun_2"+ str)
        }
        var res_2:Int64 = -1
        try{
            eventID_1 = eventbus.subscribeOnce("eventX", fun_2)
            eventbus.clear("eventX",eventID_1)
            eventbus.subscribe("eventX", fun_2)
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 1
        }
        println("res_2::> ${res_2}")
        @Assert(returnFlag,1)
    }

}
