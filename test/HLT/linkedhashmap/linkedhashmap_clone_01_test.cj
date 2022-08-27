// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

@Test
public class LinkedHashMapTest{
    var sourceMapIns_1 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
    var sourceMapIns_2 :LinkedHashMap<Cla_1, ArrayList<HashMap<String,Int64>>> = LinkedHashMap<Cla_1,ArrayList<HashMap<String,Int64>>>()
    let sourceMapIns_3 :LinkedHashMap<Char, Struct_1> = LinkedHashMap<Char, Struct_1>()
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(1209000)

    @TestCase
    func testGetWithKey(): Unit {
        sourceMapIns_1.putAll(mapIns_basic) //超长
        sourceMapIns_3.putAll([('\\',Struct_1(98)),('\u{20BB7}',Struct_1(19))])
        var entryV_2 = ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("^_^",6512)])])
        var returnFlag :Int64 = 0

        try{
            var targetMap_1 = sourceMapIns_1.clone()
            @Assert(targetMap_1.size(), 1209000)
        }catch(e1:Exception){
            returnFlag = -1
        }


        try{
            var targetMap_2 = sourceMapIns_2.clone()
            @Assert(targetMap_2.size(), 0)
            sourceMapIns_2.putAll([(Cla_1(-71),entryV_2),(Cla_1(-71),ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("cangjie_test",-6019)])]) )]) //key重复
            var targetMap_3 = sourceMapIns_2.clone()
            @Assert(targetMap_3.size(),1)
        }catch(e2:Exception){
            returnFlag = -2
        }

        try{
            var cc :LinkedHashMap<Char,Struct_1>  = LinkedHashMap<Char,Struct_1>()
            cc.putAll([('J',Struct_1(98)),('K',Struct_1(19))])
            var targetMap_4 = cc.clone()
            @Assert(targetMap_4.size(), 2)
            targetMap_4 = sourceMapIns_3.clone()
            @Assert(targetMap_4.size(), 2)
            @Assert(targetMap_4.contains('J'),false)
            @Assert(targetMap_4.contains('\u{20BB7}'),true)
        }catch(e3:Exception){
        println("Exception ::> ${e3}")
            returnFlag = -3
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