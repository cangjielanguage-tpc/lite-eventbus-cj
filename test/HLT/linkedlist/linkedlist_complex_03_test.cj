// 3rd_party_lib:eventbus/build/eventbus
package  pkg_3

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

/*
    public init()
    public func append(element: T): Unit
    public func getFirst(): T
    public func getLast(): T
    public func set(index: Int64, element: T): T
    public func prepend(element: T): Unit
    public func insert(index: Int64, element: T): Unit
    public func remove(index: Int64): T
    public func removeFirst(): T
    public func removeLast(): T
*/
@Test
public class LinkedListTest{
    var returnFlag :Int64 = 0
    var returnCode1 :Int64 = 0
    var returnCode2 :Int64 = 0
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(1200000)
    var listIns_1:LinkedList<UInt64> = LinkedList<UInt64>()
    var listIns_2:LinkedList<Int64> = LinkedList<Int64>()
    var listIns_3:LinkedList<LinkedHashMap<UInt64, Int32>> = LinkedList<LinkedHashMap<UInt64, Int32>>()
    var listIns_4:LinkedList<(Cla_1,Struct_1,Enum_1)> = LinkedList<(Cla_1,Struct_1,Enum_1)>()

    var b :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
    var it_1 :Iterator<UInt64> = mapIns_basic.keys().iterator()
    @TestCase
    func testComplex_1(): Unit {
        var res1 :UInt64 = 0
        for(i in 1..=5){
            listIns_2.append(i)
            b.putAll(mapIns_basic)
            listIns_3.append(b)
        }
        for(i in 0..mapIns_basic.size()){
            listIns_1.append(it_1.next().getOrThrow())
            res1 += listIns_1.get(i)
        }
       // println("res1:: ${listIns_1.size()}")
        @Assert(res1, 720000600000)
        @Assert(listIns_1.size(), 1200000)
        var r1 :Int64 = listIns_1.size()
        var r2 :UInt64 = 0
        var r3 :UInt64 = 0
        var r4 :UInt64 = 0
        var r5 :UInt64 = 0
         for(i in 0..r1){
            r2 = listIns_1.removeFirst()
            r1 = listIns_1.size()
            if(r1 == 1199900){
                r4 = listIns_1.getFirst()
                r5 = listIns_1.getLast()
                break
            }
            r3 += r2
        }
        @Assert(r3, 4950)
        @Assert(r4, 101)
        @Assert(r5, 1200000)
        @Assert(listIns_1.size(), 1199900)
        /*###############++############*/
        var a1:Int64 = 0
        @Assert(listIns_2.getFirst(), 1)
        a1 = listIns_2.set(0,listIns_2.getLast() +1)
        @Assert(a1, 1)
        @Assert(listIns_2.getFirst(), 6)
        @Assert(listIns_2.size(), 5)
        listIns_2.insert(0,12)
        println("cvcxv:: ${listIns_2.toArray()}")
        if(listIns_2.getFirst() != 12){
            returnCode1 = -1
        }
        @Assert(listIns_2.size(),6)
        listIns_2.insert(5,36)
        if(listIns_2.getLast() != 36){
            returnCode2 = -2
        }
        listIns_2.prepend(96)
        @Assert(listIns_2.size(), 8)
       // println("cvcxv:: ${listIns_2.toArray()}")
        @Assert(listIns_2.removeFirst(), 96)
        listIns_2.clear()
        listIns_2.prepend(96)
        @Assert(listIns_2.getFirst(), 96)
        @Assert(listIns_2.removeLast(), 96)
        if(returnCode1 == -1 && returnCode2 == -2){
            returnFlag = -1
        }
        /*###############++############*/
        var tuple1:(Cla_1,Struct_1,Enum_1)
        var member1:Cla_1
        var member2:Struct_1
        var member3:Enum_1
        try{
            tuple1 = listIns_4.getFirst()
            tuple1 = listIns_4.getLast()
            tuple1 = listIns_4.removeFirst()
            tuple1 = listIns_4.removeLast()
        }catch(e1:Exception){
            @Assert("${e1}","IndexOutOfBoundsException")
        }
        var mm1 :(Cla_1,Struct_1,Enum_1) = (Cla_1(36),Struct_1(-51),Enum_1.Year)
        listIns_4.prepend(mm1)
        @Assert(listIns_4.getLast()[0].x, 36)
        listIns_4.append((Cla_1(312),Struct_1(-64),Enum_1.Week(23)))
        @Assert(listIns_4.getLast()[0].x, 312)
        listIns_4.remove(1)
        @Assert(listIns_4.getLast()[0].x, 36)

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