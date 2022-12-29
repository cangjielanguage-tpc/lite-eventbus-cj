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

    var kArr:Array<Int8> = Array<Int8>()
    var kArrL:ArrayList<UInt8> = ArrayList<UInt8>([12,8,45])
    var kSet:HashSet<Bool> = HashSet<Bool>([-8 is UInt64,true,false])
    var kArr2:Array<Char> = Array<Char>(['J','\\','\u{20BB7}'])

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll([(-8,32),(8,236),(-8,56)])
        kArr = Array<Int8>([-8,8,-8])
        mapIns_2.putAll([(8,32),(12,237),(45,536)])
        //mapIns_3.putAll([(-8 is UInt64,"\"\""),(true,"###>磨人的小妖精<###")])
        //mapIns_4.putAll([('\\',32.00 is Float64),('\u{20BB7}',false)])

        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1:Bool = mapIns_1.containsAll(kArr)
            if(mapIns_1_V1 != true ){
               returnFlag = 1
            }
        }catch(e1:Exception){
            returnFlag = -1
        }
        try{
            var mapIns_2_V1:Bool = mapIns_2.containsAll(kArrL)
            if(mapIns_2_V1 != true ){
               returnFlag = 2
            }
            kArrL.append(8)
            var mapIns_2_V2:Bool = mapIns_2.containsAll(kArrL)
            if(mapIns_2_V2 != true ){
               returnFlag = 3
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_3_V1:Bool = mapIns_3.containsAll(kSet)
            println("size::> ${kSet.size}")
            if(mapIns_3_V1 != true){
               returnFlag = 4
            }
        }catch(e3:Exception){
            returnFlag = -3
        }
        try{
            var mapIns_4_V1:Bool = mapIns_4.containsAll(kArr2)
            if(mapIns_4_V1 == true){
               returnFlag = 5
            }
            var mapIns_4_V2:Bool = mapIns_4.containsAll(Array<Char>())
            @Assert(mapIns_4_V2, true)
        }catch(e4:Exception){
            returnFlag = -4
        }
       @Assert(returnFlag, 4)

    }

}

