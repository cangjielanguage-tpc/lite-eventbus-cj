// 3rd_party_lib:eventbus/build/eventbus
package  pkg_1

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

/*
    public func next(): Option<(K,V)>
    public func iterator(): Iterator<(K,V)>
*/
@Test
public class LinkedHashMapIteratorTest{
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
            var arrL:ArrayList<HashMap<String,Int64>> = ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("cangjie_test",-6019)])])
            mapIns_2.putAll([(Cla_1(251),entryV_2),(Cla_1(-71),arrL)])
            var r3 :Int64 = 0
            var a3 :Int64 = 0
            var it_k2 = mapIns_2.iterator() //Iterator<Cla_1, ArrayList<HashMap<String,Int64>>>
            for(i in 0..mapIns_2.size()){
            if(i < 1){
               a3 = it_k2.next().getOrThrow()[1][0]["^_^"]
               r3 += a3
            }
                break
            }
        }catch(e2:Exception){
            @Assert(e2.toString().contains("NoneValueException"),true)
            returnFlag = 0
        }
        /*###############++############*/
        var a :Int64 = 0
        var r :Int64 = 0
        try{
            var it_k = mapIns_1.iterator() //Iterator<(UInt64,Int32)>
            for(i in 0..mapIns_1.size() -1000000){
                a = Int64(it_k.next().getOrThrow()[1])
                r += a
            }
           @Assert(r, 21840604500)
        }catch(e1:Exception){
            println("Exception:: ${e1}")
            returnFlag = -1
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
