// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K为基础类型
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<Int8, UInt32> = LinkedHashMap<Int8, UInt32>()
    var mapIns_2 :LinkedHashMap<UInt8, Int16> = LinkedHashMap<UInt8, Int16>()
    var mapIns_3 :LinkedHashMap<Bool, String> = LinkedHashMap<Bool, String>()
    let mapIns_4 :LinkedHashMap<Char, Bool> = LinkedHashMap<Char, Bool>()

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll([(-8,32),(8,236),(-8,56)])
        mapIns_2.putAll([(8,32),(12,237),(45,536)])
        //mapIns_3.putAll([(-8 is UInt64,"\"\""),(true,"###>磨人的小妖精<###")])
        //mapIns_4.putAll([('\\',32.00 is Float64),('\u{20BB7}',false)])

        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1:Bool = mapIns_1.contains(8)
            var mapIns_1_V2:Bool = mapIns_1.contains(-81)
            if(mapIns_1_V1 != true ){
               returnFlag = 1
            }
            if(mapIns_1_V2 == true){
               returnFlag = 2
            }
        }catch(e1:Exception){
            returnFlag = -1
        }
        try{
            var k :UInt8 = 0
            var res :Int64 = 0
            var resFlag :Bool
            var b:UInt8 =0
            var r:Int64 = 0
            for(i in 0..mapIns_2.size){
                k = mapIns_2.getI(i).getOrThrow()[0]
                resFlag = mapIns_2.contains(k)
                res = match(resFlag){
                    case true => Int64(0)
                    case false => Int64(1)
                }
                 b += k
                 r += res
            }
            if(b != 65){
               returnFlag = 3
            }
            if(r != 0){
               returnFlag = 4
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_3_V1:Bool = mapIns_3.contains(-8 is UInt64)
            if(mapIns_3_V1 != true){
               returnFlag = 5
            }
        }catch(e3:Exception){
            returnFlag = -3
        }
        try{
            var mapIns_4_V1:Bool = mapIns_4.contains('\u{20BB7}')
            if(mapIns_4_V1 != true){
               returnFlag = 0
            }
        }catch(e4:Exception){
            returnFlag = -4
        }
       @Assert(returnFlag, 0)

    }

}

