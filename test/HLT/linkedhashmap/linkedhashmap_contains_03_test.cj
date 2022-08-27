// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class LinkedHashMapTest{
   var mapIns_1 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
   var mapIns_2 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
   var mapIns_basic :HashMap<UInt64, Int32> = HashMap<UInt64, Int32>()

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_basic = generateLargeMap(32000)
        mapIns_1.putAll(mapIns_basic) //超长

        var returnFlag :Int64 = 0
        var k:UInt64
        try{
            k = mapIns_1.getI(mapIns_basic.size() -1).getOrThrow()[0]
            var mapIns_1_V1:Bool = mapIns_1.contains(k)
            if(mapIns_1_V1 != true ){
               returnFlag = 1
            }
        }catch(e1:Exception){
            returnFlag = -1
        }
        try{
            k = mapIns_1.getI(mapIns_basic.size() -1).getOrThrow()[0]
            mapIns_1.remove(k)
            var mapIns_1_V2:Bool = mapIns_1.contains(k)
            if(mapIns_1_V2 == true){
               returnFlag = 3
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_2_V1:Bool = mapIns_2.contains(12)
            if(mapIns_2_V1 == true){
               returnFlag = 4
            }
        }catch(e2:Exception){
            returnFlag = -3
        }
       @Assert(returnFlag, 0)

    }

}

func generateLargeMap(para_1: Int64):HashMap<UInt64, Int32>{
    var map_1:HashMap<UInt64, Int32> = HashMap<UInt64, Int32>()
    for(i in 0..para_1){
        map_1.put(UInt64(i+1),Int32(i-200))
    }
    return map_1
}