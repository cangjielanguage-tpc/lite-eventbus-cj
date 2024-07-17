//3rd_party_lib:lite-eventbus-cj/target/release/eventbus4cj

import std.collection.*
import std.unittest.*
import eventbus4cj.*

@Test
public class EventBusTest{
    @TestCase
    func testClear(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 0
        func fun_1(str: String): Unit {
            println(str)
        }
        try{
            eventbus.clear("event_X",0)
            eventbus.subscribe("event_X", fun_1)
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 1
        }
        @Assert(returnFlag, 0)
    }

}
