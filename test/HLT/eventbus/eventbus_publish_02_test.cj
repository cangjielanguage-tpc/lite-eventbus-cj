// 3rd_party_lib:eventbus4cj/build/eventbus4cj
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus4cj import eventbus4cj.*

@Test
public class EventBusTest{
    @TestCase
    func testPublish(): Unit {
        var returnFlag:Int64 = 1
        let eventbus = EventBus<String>()
        var eventID_1 :Int64 = 0
        try{
            // 未订阅事件直接发布
            eventbus.publish(eventID_1, "hello cangjie come on 得喂(#`O′)")
        }catch(e1:NoneValueException){
            //println("Exception ::> ${e1}")
            @Assert(e1.toString().contains("NoneValueException"),true)
            returnFlag = 0
        }
        @Assert(returnFlag, 0) //未订阅事件直接发布，event_Q在事件列表中不存在，发布时预期要抛异常
    }
}
