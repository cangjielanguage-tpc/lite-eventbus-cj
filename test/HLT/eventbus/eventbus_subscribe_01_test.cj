// 3rd_party_lib:eventbus4cj/build/eventbus4cj
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus4cj import eventbus4cj.*

@Test
public class EventBusTest{
    @TestCase
    func testSubScribe(): Unit {
        let eventbus = EventBus<String>()

        func fun_1(str: String): Unit {
            println(str)
        }
        func fun_2(str: String): Unit {
            println("stack of fun_2"+str)
        }
        try{
            eventbus.subscribe("eventX", fun_1)
            eventbus.subscribe("eventX", fun_2)
        }catch(e:Exception){
           println("Exception::> ${e}")
        }
        //println("res_2::> ${res_2}")

    }

}
