// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K为基础数值类型
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<Int8, UInt32> = LinkedHashMap<Int8, UInt32>()
    var mapIns_2 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
    let mapIns_3 :LinkedHashMap<Int64, Float16> = LinkedHashMap<Int64, Float16>()
    var mapIns_4 :HashMap<UInt64, Int32> = HashMap<UInt64, Int32>()

    @TestCase
    func testGetIWithIndex(): Unit {
        mapIns_1.putAll([(-8,32),(8,236),(-8,56)])
        mapIns_4 = generateLargeMap(12000)
        mapIns_2.putAll(mapIns_4) //超长
        mapIns_3.putAll([(-8,32.00),(23,23.6),(-718,-56.217)])
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.getI(1).getOrThrow()
            var mapIns_1_V2 = mapIns_1.getI(0).getOrThrow()
            if((mapIns_1_V1[0] != 8 && mapIns_1_V1[1] != 236) && (mapIns_1_V2[0] != -8 && mapIns_1_V2[1] != 56) ){
               returnFlag = 1
            }
        }catch(e1:Exception){
            println("Exception::> ${e1}")
            returnFlag = -1
        }
        try{
            var mapIns_2_V1 = mapIns_2.getI(mapIns_4.size()-1).getOrThrow()
            if(mapIns_2_V1[0] != 11999 && mapIns_2_V1[1] != 11799){
               returnFlag = 2
            }
            var mapIns_2_V2 = mapIns_2.getI(mapIns_4.size()).getOrThrow() //index越界
        }catch(e2:Exception){
            @Assert("${e2}", "IndexOutOfBoundsException")
            returnFlag = 0
        }
        try{
            var mapIns_3_V1 = mapIns_3.getI(2).getOrThrow()
             if(mapIns_3_V1[0] != -718 && mapIns_3_V1[1] != -56.217){
               returnFlag = 3
            }
            mapIns_3.put(-8,-64.23) //put后key重复发生值覆盖
            var mapIns_3_V2 = mapIns_3.getI(0).getOrThrow()
            if(mapIns_3_V2[1] != -64.23){
                returnFlag = 4
            }
            var mapIns_3_V3 = mapIns_3.getI(-3).getOrThrow()
        }catch(e3:Exception){
            @Assert("${e3}", "IndexOutOfBoundsException")
            returnFlag = 0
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

