// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

/*
    public operator func [](key: K): V
    public operator func [](key: K, value!: V): Unit
*/
@Test
public class LinkedHashMapTest{
    var mapIns_1 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
    var mapIns_2 :LinkedHashMap<Cla_1, ArrayList<HashMap<String,Int64>>> = LinkedHashMap<Cla_1,ArrayList<HashMap<String,Int64>>>() //空实例
    let mapIns_3 :LinkedHashMap<Char, Struct_1> = LinkedHashMap<Char, Struct_1>()
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(1209000)

    @TestCase
    func testGetWithKey(): Unit {
        mapIns_1.putAll(mapIns_basic) //超长
        mapIns_3.putAll([('\\',Struct_1(98)),('\u{20BB7}',Struct_1(19))])
        var entryV_2 = ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("^_^",6512)])])
        var returnFlag :Int64 = 0
        try{
            @Assert(mapIns_3.size(), 2)
            var mapIns_3_V1:Int64 = mapIns_3['\u{20BB7}'].x
            @Assert(mapIns_3_V1, 19)
            mapIns_3['\u{20BB7}'] = Struct_1(-21)
            @Assert(mapIns_3['\u{20BB7}'].x, -21)
            mapIns_3['Q'] = Struct_1(-21)  //新增entry
            @Assert(mapIns_3['Q'].x, -21)
            var mapIns_3_V2 = mapIns_3['Y'] // Exception
        }catch(e4:Exception){
            returnFlag = 0
        }

        try{
            @Assert(mapIns_1.size(), 1209000)
            var mapIns_1_V1 = mapIns_1[120926]
            @Assert(mapIns_1_V1, 120926)
            mapIns_1[2361]= -2361 //全参调用，key值重复，覆盖原有的value ::[](key: K, value!: V)
            @Assert(mapIns_1[2361],-2361)
            @Assert(mapIns_1.size(), 1209000)
            mapIns_1[12090021] = -2361 //全参调用，key值无重复，新增一个entry ::[](key: K, value!: V)
            try{
                @Assert(mapIns_1.size(),1209001)
            }catch(e1:Exception){
                returnFlag = -1
            }
            var mapIns_1_V3 = mapIns_1[1209006] // Exception
        }catch(e2:Exception){
            //e2.printStackTrace()
            if(returnFlag != 0){
                returnFlag = returnFlag
            }
        }

        try{
            @Assert(mapIns_2.size(), 0)
            mapIns_2.putAll([(Cla_1(-71),entryV_2),(Cla_1(91),ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("cangjie_test",-6019)])]) )]) //key重复
            @Assert(mapIns_2.size(), 2)
            var mapIns_2_V1:Int64 = mapIns_2[Cla_1(-71)][0]["^_^"]
            @Assert(mapIns_2_V1, 6512)
            mapIns_2[Cla_1(91)][0]["cangjie_test"] = 3691
            @Assert(mapIns_2[Cla_1(91)][0]["cangjie_test"], 3691)
        }catch(e3:Exception){
            returnFlag = -2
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