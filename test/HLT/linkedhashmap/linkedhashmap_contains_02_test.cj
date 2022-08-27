// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K为复合类型
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<String, String> = LinkedHashMap<String, String>()
    var mapIns_2 :LinkedHashMap<Cla_1, String> = LinkedHashMap<Cla_1, String>()
    var mapIns_3 :LinkedHashMap<Struct_1, UInt32> = LinkedHashMap<Struct_1, UInt32>()
    let mapIns_4 :LinkedHashMap<Enum_1, Cla_1> = LinkedHashMap<Enum_1, Cla_1>()

    @TestCase
    func testGetWithKey(): Unit {
        var str_1 :String = """
                            hello cangjie::>
                            仓颉
                            """
        var str_2 :String = ##"你好::>仓颉
                            "##
        mapIns_1.putAll([(str_1,str_1),(str_2,"###>${str_2}<###")])
        mapIns_2.putAll([(Cla_1(-36),str_1),(Cla_1(91),"结果为:>${str_2}")])
        mapIns_3.putAll([(Struct_1(-12),32),(Struct_1(-12),3961)])
        mapIns_4.putAll([(Enum_1.Year,Cla_1(35)),(Enum_1.Week(32),Cla_1(-69))])

        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1:Bool = mapIns_1.contains(str_1)
            var mapIns_1_V2:Bool = mapIns_1.contains("^_^${str_2}")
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
            var mapIns_2_V1:Bool = mapIns_2.contains(Cla_1(91))
            if(mapIns_2_V1 != true){
               returnFlag = 3
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_3_V1:Bool = mapIns_3.contains(Struct_1(-12))
            if(mapIns_3_V1 != true){
               returnFlag = 4
            }
        }catch(e3:Exception){
            returnFlag = -3
        }
        try{
            var mapIns_4_V1:Bool = mapIns_4.contains(Enum_1.Week(32))
            if(mapIns_4_V1 != true){
               returnFlag = 5
            }
        }catch(e4:Exception){
            returnFlag = -4
        }
       @Assert(returnFlag, 0)

    }

}

public class Cla_1 <:Hashable & Equatable<Cla_1>{
    public var x:Int64
    public Cla_1(para_1:Int64){
        this.x = para_1
    }
    public func hashCode():Int64{
        return Int64(x)
    }
    public operator func ==(right:Cla_1):Bool{
        return this.x == right.x
    }
    public operator func !=(right:Cla_1):Bool{
        return false
    }
}

public struct Struct_1 <:Hashable & Equatable<Struct_1>{
    public var x:Int64
    public Struct_1(para_1:Int64){
        this.x = para_1
    }
    public func hashCode():Int64{
        return Int64(x)
    }
    public operator func ==(right:Struct_1):Bool{
        return this.x == right.x
    }
    public operator func !=(right:Struct_1):Bool{
        return false
    }
}

public enum Enum_1 <:Hashable & Equatable<Enum_1>{
   |Year
   |Week(Int32)
    public func hashCode():Int64{
        return Int64(16)
    }
    public operator func ==(right:Enum_1):Bool{
        return true
    }
    public operator func !=(right:Enum_1):Bool{
        return false
    }
}
