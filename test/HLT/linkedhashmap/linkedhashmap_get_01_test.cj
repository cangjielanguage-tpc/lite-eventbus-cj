// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K为基础数值类型
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<Int8, UInt32> = LinkedHashMap<Int8, UInt32>()
    var mapIns_2 :LinkedHashMap<UInt8, Int16> = LinkedHashMap<UInt8, Int16>()
    let mapIns_3 :LinkedHashMap<Int64, Float16> = LinkedHashMap<Int64, Float16>()
    var mapIns_4 :LinkedHashMap<Float32, UInt64> = LinkedHashMap<Float32, UInt64>()
    var mapIns_5 :LinkedHashMap<Float64, UInt8> = LinkedHashMap<Float64, UInt8>()

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll([(-8,32),(8,236),(-8,56)])
        mapIns_2.putAll([(8,32),(12,237),(45,536)])
        mapIns_3.putAll([(-8,32.00),(23,23.6),(-718,-56.217)])
        mapIns_4.putAll([(-8.234,32),(1.2346,236),(-26.6954,56)])
        mapIns_5.putAll([(-8.23574,6),(12346.32648,36),(-26.6954,16)])
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.get(8).getOrThrow()
            var mapIns_1_V2 = mapIns_1.get(-8).getOrThrow()
            if(mapIns_1_V1 != 236 && mapIns_1_V2 != 56 ){
               returnFlag = 1
            }
        }catch(e1:Exception){
            returnFlag = -1
        }
        try{
            var mapIns_2_V1 = mapIns_2.get(12).getOrThrow()
            if(mapIns_2_V1 != 237){
               returnFlag = 2
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_3_V1 = mapIns_3.get(-718).getOrThrow()
            if(mapIns_3_V1 != -56.217){
               returnFlag = 3
            }
        }catch(e3:Exception){
            returnFlag = -3
        }
        try{
            var mapIns_4_V1 = mapIns_4.get(-26.6954).getOrThrow()
            if(mapIns_4_V1 != 56){
               returnFlag = 4
            }
        }catch(e4:Exception){
            returnFlag = -4
        }
        try{
            var mapIns_5_V1 = mapIns_5.get(12346.32648).getOrThrow()
            if(mapIns_5_V1 != 36){
               returnFlag = 5
            }
        }catch(e5:Exception){
            returnFlag = -5
        }
       @Assert(returnFlag, 0)

    }

}

