// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
    var mapIns_2 :LinkedHashMap<Cla_1, ArrayList<HashMap<String,Int64>>> = LinkedHashMap<Cla_1,ArrayList<HashMap<String,Int64>>>() //空实例
    let mapIns_3 :LinkedHashMap<Char, Struct_1> = LinkedHashMap<Char, Struct_1>()
    let mapIns_4 :LinkedHashMap<Enum_1, Cla_1> = LinkedHashMap<Enum_1, Cla_1>()
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(1209000)

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll(mapIns_basic) //超长
        mapIns_3.putAll([('\\',Struct_1(98)),('\u{20BB7}',Struct_1(19))])
        mapIns_4.putAll([(Enum_1.Year,Cla_1(35)),(Enum_1.Week(32),Cla_1(-69))])
        var entryV_2 = ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("^_^",6512)])])
        var returnFlag :Int64 = 0
        try{
            @Assert(mapIns_1.size(), 1209000)
            var mapIns_1_V1 = mapIns_1.clear()
            @Assert(mapIns_1.size(), 0)
        }catch(e1:Exception){
            returnFlag = -1
        }
        try{
            @Assert(mapIns_2.size(), 0)
            mapIns_2.clear()
            @Assert(mapIns_2.size(), 0)
            mapIns_2.putAll([(Cla_1(-71),entryV_2),(Cla_1(-71),ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("cangjie_test",-6019)])]) )]) //key重复
            @Assert(mapIns_2.size(), 1)
            mapIns_2.clear()
            @Assert(mapIns_2.size(), 0)
        }catch(e2:Exception){
            returnFlag = -2
        }
        try{
            @Assert(mapIns_3.size(), 2)
            var mapIns_3_V1 = mapIns_3.clear()
            @Assert(mapIns_3.size(), 0)
        }catch(e3:Exception){
            returnFlag = -3
        }
        try{
            @Assert(mapIns_4.size(), 1)
            var mapIns_4_V1 = mapIns_4.clear()
            @Assert(mapIns_4.size(), 0)
        }catch(e4:Exception){
            returnFlag = -4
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