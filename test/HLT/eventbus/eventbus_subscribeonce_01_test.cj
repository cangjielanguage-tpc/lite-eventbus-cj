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
        var returnFlag :Int64 = 1
        func fun_2(str: String): Unit {
            println("stack of fun_2")
        }
        var res_2:Int64 = -1
        try{
            eventbus.clear("eventX",0)
            eventbus.subscribeOnce("eventX", fun_2)
            eventbus.subscribe("eventX", fun_2)
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 0
        }
        @Assert(returnFlag,0)
    }

}
