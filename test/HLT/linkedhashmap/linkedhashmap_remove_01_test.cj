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
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(1600)

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll(mapIns_basic) //超长
        mapIns_3.putAll([('\\',32.00 is Float64),('\u{20BB7}',false)])
        var returnFlag :Int64 = 0
        try{
            var k :UInt64 = 0
            var res :Int32 = 0
            var b:Int32 =0
            for(i in 0..mapIns_1.size()- 1000){
                k = mapIns_1.getI(i).getOrThrow()[0]
                res = mapIns_1.remove(k).getOrThrow() //remove后当前entry被删除，索引整体前移
                b += res   //[0..1199]奇数项value值之和
            }
            @Assert(b, 360000)
           }catch(e1:Exception){
               println("Exception::> ${e1}")
               returnFlag = -1
           }
        try{
            @Assert(mapIns_2.size(),0)
            var mapIns_2_V1 = mapIns_2.remove(8).getOrThrow()
        }catch(e2:Exception){
            @Assert("${e2}","NoneValueException")
            returnFlag = 0
        }
        try{
            var mapIns_3_V1 = mapIns_3.remove('\u{20BB7}').getOrThrow()
            @Assert(mapIns_3_V1, false)
        }catch(e3:Exception){
            returnFlag = -2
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
