// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*
from std import random.*

//LinkedHashMap<K,V>::K为自定义符合类型(Cla_1,Struct_1,Enum_1)
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<Cla_1, String> = LinkedHashMap<Cla_1, String>()
    var mapIns_2 :LinkedHashMap<Struct_1, UInt32> = LinkedHashMap<Struct_1, UInt32>()
    let mapIns_3 :LinkedHashMap<Enum_1, Cla_1> = LinkedHashMap<Enum_1, Cla_1>()
    @TestCase
    func testGetIWithIndex(): Unit {
        var str_1 :String = """
                            hello cangjie::>
                            仓颉
                            """
        var str_2 :String = ##"你好::>仓颉"##
        mapIns_1.putAll([(Cla_1(-36),str_1),(Cla_1(91),"结果为:>${str_2}")])
        mapIns_2.putAll([(Struct_1(-12),32),(Struct_1(-12),3961)])
        mapIns_3.putAll([(Enum_1.Year,Cla_1(35)),(Enum_1.Week(32),Cla_1(-69))])
        println("mapIns_3.v1 ::> ${Cla_1(35).x.toString()}")
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.getI(1).getOrThrow()
            if(mapIns_1_V1[0].x !=91 && !(mapIns_1_V1[1].contains("结果为:>你好::>仓颉"))){
               returnFlag = 1
            }
        }catch(e1:Exception){
            returnFlag = -1
        }
        try{
            var mapIns_2_V1 = mapIns_2.getI(0).getOrThrow()
            if(mapIns_2_V1[0].x != -12 && mapIns_2_V1[1] != 3961){
               returnFlag = 2
            }
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_3_V1 = mapIns_3.getI(0).getOrThrow()
            if(!(mapIns_3_V1[0] is Enum_1) && mapIns_3_V1[1].x != -69 ){
               returnFlag = 3
            }
            var mapIns_3_V2 = mapIns_3.getI(1).getOrThrow() //key值重复，索引越界
        }catch(e3:Exception){
            @Assert("${e3}", "IndexOutOfBoundsException")
            returnFlag = 0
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
        return Int64(64)
    }
    public operator func ==(right:Enum_1):Bool{
        return true
    }
    public operator func !=(right:Enum_1):Bool{
        return false
    }
}
