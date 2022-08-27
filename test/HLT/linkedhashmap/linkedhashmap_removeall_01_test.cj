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
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(18000)

    var entryColl_1:HashMap<UInt64, Int32> = HashMap<UInt64, Int32>([(120,-121),(26,9897)])
    var entryColl_2:HashMap<UInt8, Float16> = HashMap<UInt8, Float16>([(10,-12.1),(26,9.89)])

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll(mapIns_basic) //超长
        var returnFlag :Int64 = 0
        try{
            mapIns_1.putAll(entryColl_1)
            var bb = ArrayList<UInt64>(mapIns_1.keys())
            @Assert(mapIns_1.size(), 18000)
            mapIns_1.removeAll(bb)
            @Assert(mapIns_1.size(),0)
        }catch(e1:Exception){
            println("Exception::> ${e1}")
            returnFlag = -1
        }

        try{
            var mapIns_2_V1 = mapIns_2.putAll(entryColl_2)
            var key_arr1:Array<UInt8> = Array<UInt8>([10,32])
            mapIns_2.removeAll(key_arr1)
            @Assert(mapIns_2.size(),1)
            @Assert(mapIns_2.getI(0).getOrThrow()[1],9.89)
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var key_arr2:Array<Char> = Array<Char>(['l','O'])
            @Assert(mapIns_3.size(),0)
            mapIns_3.removeAll(key_arr2)
            @Assert(mapIns_3.size(),0)
            mapIns_3.putAll([('\\',32.00 is Float64),('\u{20BB7}',false)])
            mapIns_3.removeAll(Array<Char>())
            @Assert(mapIns_3.size(),2)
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

