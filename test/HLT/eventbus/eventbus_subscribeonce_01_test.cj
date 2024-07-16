//3rd_party_lib:lite-eventbus-cj/target/release/eventbus4cj
package  pkg_1

import std.collection.*
import std.unittest.*
import eventbus4cj.*

@Test
public class EventBusTest{
    @TestCase
    //@Skip
    func testSubScribeOnce(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 1
        func fun_2(str: String): Unit {
            println("stack of fun_2"+str)
        }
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
