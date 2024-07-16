//3rd_party_lib:lite-eventbus-cj/target/release/eventbus4cj
package  pkg_1

import std.collection.*
import std.unittest.*
import eventbus4cj.*

@Test
public class EventBusTest{
    @TestCase
    func testUnSubScribe(): Unit {
        let eventbus = EventBus<String>()
        var returnFlag :Int64 = 1
        var eventID_1 :Int64 = 12

        func fun_1(str: String): Unit {
            println(str +"::>")
        }

        try{
            //unSubscribe(eventName: String, id: Int64)::> id不存在
            eventbus.clear("eventX",eventID_1)    
            eventID_1 = eventbus.subscribe("eventX", fun_1)
            eventbus.unSubscribe(eventID_1 + 1)
        }catch(e:Exception){
           println("Exception::> ${e}")
           returnFlag = 0
        }
        @Assert(returnFlag, 0)
    }

}
