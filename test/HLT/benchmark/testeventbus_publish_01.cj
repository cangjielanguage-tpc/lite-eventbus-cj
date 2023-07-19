// 3rd_party_lib:eventbus4cj/build/eventbus4cj
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus4cj import eventbus4cj.*

@Test
public class EventBusTest{
    let eventbus = EventBus<String>()
    var lastStringEvent:String = ""
    var CallID:Int64 = -1
    func fun_1(str: String): Unit {
        lastStringEvent = str
    }

    public override func beforeEach(): Unit {
        CallID = eventbus.subscribe("eventX", fun_1)
    }

    public override func afterEach(): Unit {
        //eventbus.clear("eventX",CallID)
    }

    @Bench[10]
    @TestCase
    func testEventBusPublish10(): Unit {
        eventbus.publish(CallID, "hello")
    }

    @Bench[100]
    @TestCase
    func testEventBusPublish100(): Unit {
        eventbus.publish(CallID, "hello")
    }

    @Bench[1000]
    @TestCase
    func testEventBusPublish1000(): Unit {
        eventbus.publish(CallID, "hello")
    }

}
