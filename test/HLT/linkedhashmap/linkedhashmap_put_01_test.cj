// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K V为基础类型
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
    var mapIns_2 :LinkedHashMap<UInt8, Float16> = LinkedHashMap<UInt8, Float16>() //空实例
    let mapIns_3 :LinkedHashMap<Char, Bool> = LinkedHashMap<Char, Bool>()
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(19000)

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll(mapIns_basic) //超长
        //mapIns_3.putAll([('\\',32.00 is Float64),('\u{20BB7}',false)])
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.put(UInt64(8),Int32(80)).getOrThrow()
            var mapIns_1_V2 = mapIns_1.put(UInt64(mapIns_basic.size -1),Int32(18)).getOrThrow()
            if(mapIns_1_V1 != 8 ){
               returnFlag = 1
            }
            if(mapIns_1_V2 != 18999){
               returnFlag = 2
            }
        }catch(e1:Exception){
            returnFlag = -1
        }
        try{
            var mapIns_2_V1 = mapIns_2.put(8,8.0).getOrThrow()
            if(mapIns_2_V1 != 8.0){
               returnFlag = 3
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_3_V1 = mapIns_3.put('H',true).getOrThrow()
            if(mapIns_3_V1 != true){
               returnFlag = 4
            }
        }catch(e3:Exception){
            @Assert(e3.toString(), "NoneValueException")
            returnFlag = 0
        }
       @Assert(returnFlag, 0)

    }

}

func generateLargeMap(para_1: Int64):HashMap<UInt64, Int32>{
    var map_1:HashMap<UInt64, Int32> = HashMap<UInt64, Int32>()
    for(i in 0..para_1){
        map_1.put(UInt64(i+1),Int32(i+1))
    }
    return map_1
}
