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
    var mapIns_3 :LinkedHashMap<Struct_1, Unit> = LinkedHashMap<Struct_1, Unit>()
    let mapIns_4 :LinkedHashMap<Enum_1, Cla_1> = LinkedHashMap<Enum_1, Cla_1>()

    @TestCase
    func testGetWithKey(): Unit {
        var entryV_1 = Array<HashSet<Char>>([HashSet<Char>(['J','\u{20BB7}'])])
        var entryV_2 = ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("^_^",6512)])])
        mapIns_3.putAll([(Struct_1(16),()),(Struct_1(-29),())])
        mapIns_4.putAll([(Enum_1.Year,Cla_1(35))])
        var returnFlag :Int64 = 0
        try{
            var mapIns_1_V1 = mapIns_1.putAll([("entryV_Array<HashSet<Char>>",entryV_1),("entryV_Array<HashSet<Char>>_2",entryV_1)])
            @Assert(mapIns_1.size(), 2)
        }catch(e1:Exception){
            returnFlag = -1
        }

        try{
             mapIns_2.putAll([(Cla_1(-71),entryV_2),(Cla_1(-71),ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("cangjie_test",-6019)])]) )]) //key重复
             @Assert(mapIns_2.size(), 1)
             var mapIns_2_V1:Int64 = mapIns_2.getI(0).getOrThrow()[1][0]["cangjie_test"]
             @Assert(mapIns_2_V1,-6019)
        }catch(e2:Exception){
            returnFlag = -2
        }

        try{
            mapIns_3.putAll(HashMap<Struct_1, Unit>([(Struct_1(16),()),((Struct_1(91),()))]))
            @Assert(mapIns_3.size(), 3)
        }catch(e3:Exception){
            returnFlag = -3
        }

        try{
            mapIns_4.putAll(HashMap<Enum_1, Cla_1>([(Enum_1.Week(32),Cla_1(-69))]))
            @Assert(mapIns_4.size(), 1)
            var mapIns_4_V1:Int64 = mapIns_4.getI(0).getOrThrow()[1].x
            @Assert(mapIns_4_V1,-69)
        }catch(e3:Exception){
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
