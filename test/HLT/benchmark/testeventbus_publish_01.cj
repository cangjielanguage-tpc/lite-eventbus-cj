// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class EventBusTest{
    let eventbus = EventBus<String>()
    var lastStringEvent:String = ""
    func fun_1(str: String): Unit {
        lastStringEvent = str
    }

    public override func beforeEach(): Unit {
        eventbus.subscribe("eventX", fun_1)
    }

    public override func afterEach(): Unit {
        eventbus.clear("eventX")
    }
    
    @Bench[10]
    @TestCase
    func testEventBusPublish10(): Unit {
        eventbus.publish("eventX", "hello")
    }

    @Bench[100]
    @TestCase
    func testEventBusPublish100(): Unit {
        eventbus.publish("eventX", "hello")
    }

    @Bench[1000]
    @TestCase
    func testEventBusPublish1000(): Unit {
        eventbus.publish("eventX", "hello")
    }

}
