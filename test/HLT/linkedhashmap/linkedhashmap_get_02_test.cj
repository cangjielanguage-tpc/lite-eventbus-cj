// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K为Bool|Char
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<Bool, String> = LinkedHashMap<Bool, String>()
    var mapIns_2 :LinkedHashMap<Bool, String> = LinkedHashMap<Bool, String>()
    let mapIns_3 :LinkedHashMap<Char, Bool> = LinkedHashMap<Char, Bool>()

    @TestCase
    func testGetWithKey(): Unit {
        //mapIns_1.putAll([(-8 > 0,"【\"^_^\"】"),(true,"hello cangjie"),(false,"")])
        var str_1 :String = """
                            hello cangjie::>
                            仓颉
                            """
        mapIns_2.putAll([(-8 is UInt64,str_1),(true,"###>${str_1}<###")])
       // println("str_1:> ${str_1}")
        //mapIns_3.putAll([('\\',32.00 is Float64),('\u{20BB7}',false)])
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.get(-8 > 0).getOrThrow()
            var mapIns_1_V2 = mapIns_1.get(false).getOrThrow()
            if(mapIns_1_V1 != "【\"^_^\"】" && mapIns_1_V2 != "" ){
               returnFlag = 1
            }
        }catch(e1:Exception){
            returnFlag = -1
        }

        try{
            var mapIns_2_V1 = mapIns_2.get(-8 is UInt64).getOrThrow()
            if(!(mapIns_2_V1.contains("hello cangjie::>"))){
               returnFlag = 2
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_3_V1 = mapIns_3.get('\\').getOrThrow()
            var mapIns_3_V2 = mapIns_3.get('\u{20BB7}').getOrThrow()
            if(mapIns_3_V1 != true && mapIns_3_V2 != false){
               returnFlag = 3
            }
        }catch(e3:Exception){
            returnFlag = 0
        }
       @Assert(returnFlag, 0)

    }
}

