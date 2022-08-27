// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class Mytest{
    let mapIns_1 = LinkedHashMap<Int64, Float64>()
    @TestCase
    func mytest(): Unit {
        var returnFlag :Int64 = 1
        if(mapIns_1 is LinkedHashMap<Int64, Float64>){
           returnFlag = 0
        }
        @Assert(returnFlag, 0)
    }
}
