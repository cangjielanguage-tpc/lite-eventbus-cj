// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K为String
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<String, UInt64> = LinkedHashMap<String, UInt64>()
    var mapIns_2 :LinkedHashMap<String, String> = LinkedHashMap<String, String>()
    let mapIns_3 :LinkedHashMap<String, Bool> = LinkedHashMap<String, Bool>()

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll([("-8 > 0",1336548747),("\"\"",2354021),("结果为:> false",110),("",126)])
        var str_1 :String = """
                            hello cangjie::>
                            仓颉
                            """
        var str_2 :String = ##"你好::>仓颉
                            "##
        mapIns_2.putAll([(str_1,str_1),(str_2,"###>${str_2}<###")])
        //println("str_2:> ${str_2}")
        mapIns_3.putAll([("come on ${str_2}",32.00 is Float64),(str_1+str_2,false)])
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.get("-8 > 0").getOrThrow()
            var mapIns_1_V2 = mapIns_1.get("\"\"").getOrThrow()
            var mapIns_1_V3 = mapIns_1.get("").getOrThrow()
            if(mapIns_1_V1 != 1336548747 && mapIns_1_V2 != 2354021 && mapIns_1_V3 != 126 ){
               returnFlag = 1
            }
        }catch(e1:Exception){
            returnFlag = -1
        }

        try{
            var mapIns_2_V1 = mapIns_2.get(str_1).getOrThrow()
            var mapIns_2_V2 = mapIns_2.get(str_2).getOrThrow()
            if(!(mapIns_2_V1.equals(str_1) && mapIns_2_V2.contains("你好::>仓颉"))){
               returnFlag = 2
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_3_V1 = mapIns_3.get("come on ${str_2}").getOrThrow()
            var mapIns_3_V2 = mapIns_3.get(str_1+str_2).getOrThrow()
            if(mapIns_3_V1 != true && mapIns_3_V2 != false){
               returnFlag = 3
            }
        }catch(e3:Exception){
            returnFlag = -3
        }
       @Assert(returnFlag, 0)

    }
}

