// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

/*
    public func size(): Int64
    public func isEmpty(): Bool
    public func iterator(): Iterator<(K,V)>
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
            var mapIns_1_V1 = mapIns_1.size()
            var mapIns_1_V2 = mapIns_1.isEmpty()
            @Assert(mapIns_1_V1, 1209000)
            @Assert(mapIns_1_V2, false)
            var a :Int64 = 0
            var r :Int64 = 0
            var it_1:Iterator<(UInt64,Int32)> = mapIns_1.iterator()
            for(i in 0..mapIns_1.size() - 100000){
                a = Int64(it_1.next().getOrThrow()[1])
                r += a
            }
            @Assert(r, 614941054500)
        }catch(e1:Exception){
            println("Exception ::> ${e1}")
            returnFlag = -1
        }
        try{
            @Assert(mapIns_2.isEmpty(), true)
            mapIns_2.putAll([(Cla_1(-71),entryV_2),(Cla_1(-71),ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("cangjie_test",-6019)])]) )]) //key重复
            @Assert(mapIns_2.size(),1)
        }catch(e2:Exception){
            returnFlag = -2
        }

        try{
            @Assert(mapIns_3.size(), 2)
            @Assert(mapIns_3.isEmpty(), false)
            var aa :Int64 = 0
            var res :Int64 = 0
            var it_2:Iterator<(Char, Struct_1)> = mapIns_3.iterator()
            for(i in 0..mapIns_3.size()){
                aa = it_2.next().getOrThrow()[1].x
                res += aa
            }
            @Assert(res, 117)
            mapIns_3.clear()
            @Assert(mapIns_3.isEmpty(), true)
        }catch(e3:Exception){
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
