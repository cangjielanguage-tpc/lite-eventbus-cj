// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K V为基础类型
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
    var mapIns_2 :LinkedHashMap<UInt8, Float16> = LinkedHashMap<UInt8, Float16>()
    let mapIns_3 :LinkedHashMap<Char, Bool> = LinkedHashMap<Char, Bool>()
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(19000)

    var entryColl_1:HashMap<UInt64, Int32> = HashMap<UInt64, Int32>([(120,-121),(26,9897)])
    var entryColl_2:HashMap<UInt8, Float16> = HashMap<UInt8, Float16>([(10,-12.1),(26,9.897)])
    var entryColl_3:HashMap<Char, Bool> = generateLargeMap2(6003)

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll(mapIns_basic) //超长
        mapIns_3.putAll([('\\',32.00 is Float64),('\u{20BB7}',false)])
        var returnFlag :Int64 = 0
        try{
            var aa :Int32 = mapIns_1.get(120).getOrThrow()
            @Assert(aa, 120)
            var mapIns_1_V1 = mapIns_1.putAll(entryColl_1)
            @Assert(mapIns_1.size(), 19000)
            var bb :Int32 = mapIns_1.get(120).getOrThrow()
            @Assert(bb,-121)
        }catch(e1:Exception){
            println("Exception::> ${e1}")
            returnFlag = -1
        }

        try{
            var mapIns_2_V1 = mapIns_2.putAll(entryColl_2)
            @Assert(mapIns_2.size(),2)
        }catch(e2:Exception){
            returnFlag = -2
        }

        try{
            mapIns_3.putAll(entryColl_3)
            if(mapIns_3.size() != 6004){
               returnFlag = 2
            }
            mapIns_3.putAll(HashMap<Char, Bool>())
            @Assert(mapIns_3.size(),6004)
        }catch(e3:Exception){
            returnFlag = -3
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

func generateLargeMap2(para_1: Int64):HashMap<Char, Bool>{
    var map_1:HashMap<Char, Bool> = HashMap<Char, Bool>()
    for(i in 1..=para_1){
        if(i %2 == 1){
            map_1.put(Char(i),true)
        }else if(i %2 == 0){
            map_1.put(Char(i),false)
        }
    }
    return map_1
}
