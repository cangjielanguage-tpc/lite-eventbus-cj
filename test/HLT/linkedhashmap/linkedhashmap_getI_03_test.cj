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

    @TestCase
    func testGetIWithIndex(): Unit {
        mapIns_1.putAll([("-8 > 0",1336548747),("\"\"",2354021),("结果为:> false",110),("",126)])
        var str_1 :String = """
                            hello cangjie::>
                            仓颉
                            """
        var str_2 :String = ##"你好::>仓颉
                            "##
        mapIns_2.putAll([(str_1,str_1),(str_2,"###>${str_2}<###")])
        //println("str_2:> ${str_2}")
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.getI(5%2).getOrThrow()
            var mapIns_1_V2 = mapIns_1.getI(3).getOrThrow()
            if(mapIns_1_V1[0] != "\"\"" && mapIns_1_V1[1] != 2354021){
               returnFlag = 1
            }
            if(mapIns_1_V2[0] != "" && mapIns_1_V2[1] != 126){
               returnFlag = 2
            }
        }catch(e1:Exception){
            returnFlag = -1
        }

        try{
            var mapIns_2_V1 = mapIns_2.getI(1).getOrThrow()
            if(!(mapIns_2_V1[0].equals(str_2) && mapIns_2_V1[1].contains("###>你好::>仓颉"))){
               returnFlag = 3
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
       @Assert(returnFlag, 0)

    }
}

