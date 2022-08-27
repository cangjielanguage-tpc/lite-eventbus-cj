// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

//LinkedHashMap<K,V>::K V为复合类型
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<String, Array<HashSet<Char>>> = LinkedHashMap<String, Array<HashSet<Char>>>()
    var mapIns_2 :LinkedHashMap<Cla_1, ArrayList<HashMap<String,Int64>>> = LinkedHashMap<Cla_1,ArrayList<HashMap<String,Int64>>>()
    var mapIns_3 :LinkedHashMap<Struct_1, Range<Int64>> = LinkedHashMap<Struct_1, Range<Int64>>()
    let mapIns_4 :LinkedHashMap<Enum_1, Cla_1> = LinkedHashMap<Enum_1, Cla_1>()
    let mapIns_5 :LinkedHashMap<String, (Int64,Cla_1,HashSet<Char>)> = LinkedHashMap<String, (Int64,Cla_1,HashSet<Char>)>()

    @TestCase
    func testGetWithKey(): Unit {
        var entryV_1 = Array<HashSet<Char>>([HashSet<Char>(['J','\u{20BB7}'])])
        var entryV_2 = ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("^_^",6512)])])
        var range_1 :Range<Int64> = 1..12:3
        var range_2 :Range<Int64> = 1..12:-1 //empty
        var range_3 :Range<Int64> = 12..-2:-2
        var range_4 :Range<Int64> = 12..-2:2  //empty
        mapIns_3.putAll([(Struct_1(16),range_1),(Struct_1(-29),range_2),(Struct_1(16),range_3),(Struct_1(69),range_4)])
        mapIns_4.putAll([(Enum_1.Year,Cla_1(35))])
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.remove("entryV_Array<HashSet<Char>>").getOrThrow() //当前k值在原始Map中不存在
        }catch(e1:Exception){
            @Assert("${e1}", "NoneValueException")
            returnFlag = 0
        }
        mapIns_1.putAll([("entryV_Array<HashSet<Char>>",entryV_1)])
        var mapIns_1_V2 = mapIns_1.remove("entryV_Array<HashSet<Char>>").getOrThrow()
        @Assert(mapIns_1_V2, entryV_1)

        try{
             mapIns_2.putAll([(Cla_1(-71),entryV_2),(Cla_1(-71),ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("cangjie_test",-6019)])]) )]) //key重复
             @Assert(mapIns_2.size(), 1)
             var mapIns_2_V1 = mapIns_2.remove(Cla_1(-71)).getOrThrow()[0]["cangjie_test"] //k重复 返回ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("cangjie_test",-6019)])])
             @Assert(mapIns_2_V1,-6019)
        }catch(e2:Exception){
            returnFlag = -1
        }
        try{
            var mapIns_3_V1 = mapIns_3.remove(Struct_1(16)).getOrThrow()
            @Assert(mapIns_3_V1.step,-2) //返回12..-2:-2
        }catch(e3:Exception){
            returnFlag = -2
        }
        try{
            var mapIns_4_V1 = mapIns_4.remove(Enum_1.Year).getOrThrow()
            if(mapIns_4_V1.x != 35){
               returnFlag = 1
            }
            @Assert(mapIns_4.size(), 0)
        }catch(e4:Exception){
            returnFlag = -3
        }
        try{
            mapIns_5.putAll([("k_tuple_1",(-6512,Cla_1(629),HashSet<Char>(['H','Z'])))])
            var mapIns_5_V1:(Int64,Cla_1,HashSet<Char>) = mapIns_5.remove("k_tuple_1").getOrThrow() //返回元组
            if(mapIns_5_V1[0] != -6512){
               returnFlag = 2
            }
            @Assert(mapIns_5_V1[1].x, 629)
            @Assert(mapIns_5_V1[2], HashSet<Char>(['H','Z']))
        }catch(e5:Exception){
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
        return Int64(64)
    }
    public operator func ==(right:Enum_1):Bool{
        return true
    }
    public operator func !=(right:Enum_1):Bool{
        return false
    }
}
