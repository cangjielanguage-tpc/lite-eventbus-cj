// 3rd_party_lib:eventbus/build/eventbus
package  pkg_3

from std import collection.*
from std import unittest.*
from eventbus import eventbus.*

/*
    public init()
    public func size(): Int64
    public func clear(): Unit
    public func isEmpty(): Bool
    public func append(element: T): Unit
    public func iterator(): Iterator<T>
    public func get(index: Int64): T
    public func set(index: Int64, element: T): T
    LinkedList<T>:T为复合类型
*/
@Test
public class LinkedListTest{
    var returnFlag :Int64 = 0
    var returnCode :Int64 = 0
    var list_m1 :HashMap<UInt64, Int32> = generateLargeMap(1200000)
    var list_m2 :LinkedHashMap<UInt64, Int32> = LinkedHashMap<UInt64, Int32>()
    var str_1:String = ###"
                            仓颉,test
                            ￥【^_^】
                       "###
    var list_m3 :HashSet<String> = HashSet<String>(["\"\"","HashSet<String>",str_1])
    var list_m4 = ArrayList<HashMap<String,Int64>>([HashMap<String,Int64>([("^_^",6512)])])
    var list_m5 = Array<Cla_1>([Cla_1(23),Cla_1(-694)])
    var list_m6:(Cla_1,Struct_1,Enum_1) = (Cla_1(-581),Struct_1(321),Enum_1.Year) //tuple
    var list_m7:LinkedList<Float32> = LinkedList<Float32>()

    var listIns_1:LinkedList<HashMap<UInt64, Int32>> = LinkedList<HashMap<UInt64, Int32>>()
    var listIns_2:LinkedList<LinkedHashMap<UInt64, Int32>> = LinkedList<LinkedHashMap<UInt64, Int32>>()
    var listIns_3:LinkedList<HashSet<String>> = LinkedList<HashSet<String>>()
    var listIns_4:LinkedList<ArrayList<HashMap<String,Int64>>> = LinkedList<ArrayList<HashMap<String,Int64>>>()
    var listIns_5:LinkedList<Array<Cla_1>> = LinkedList<Array<Cla_1>>()
    var listIns_6:LinkedList<(Cla_1,Struct_1,Enum_1)> = LinkedList<(Cla_1,Struct_1,Enum_1)>()
    var listIns_7:LinkedList<LinkedList<Float32>> = LinkedList<LinkedList<Float32>>()



    @TestCase
    func testComplex_1(): Unit {
        @Assert(listIns_1.isEmpty(), true)
        listIns_1.append(list_m1)
        @Assert(listIns_1.size(),1)
        try{
            listIns_1.get(2) //越界
        }catch(e1:Exception){
           // println("Exception ::> ${e1}")
            @Assert("${e1}","IndexOutOfBoundsException")
            returnFlag = 0
        }
        try{
            listIns_1.set(2,HashMap<UInt64, Int32>([(69,-12),(32,874)])) //越界
        }catch(e2:Exception){
            @Assert("${e2}","IndexOutOfBoundsException")
            returnFlag = 0
        }
        @Assert(listIns_1.get(0)[200],200)
        listIns_1.clear()
        @Assert(listIns_1.size(),0)
        /*###############++############*/
        list_m2.putAll(list_m1)
        listIns_2.append(list_m2)
        @Assert(listIns_2.isEmpty(),false)
        var it_1 :Iterator<LinkedHashMap<UInt64, Int32>> = listIns_2.iterator()
        var liData :Int32 = 0
        var liDataR :Int32 = 0
        @Assert(listIns_2.size(),1)
        for(i in 0..listIns_2.size()){
            try{
                liData = it_1.next().getOrThrow()[UInt64(i+1)]
                liDataR += liData
                }catch(e3:Exception){
                    //println("Exception ::> ${e3}")
                    returnFlag = -1
                }
        }
        @Assert(liDataR, 1)
        listIns_2.clear()
        @Assert(listIns_2.size(), 0)
        /*###############++############*/
        listIns_3.clear()
        for(i in 0..10){
            listIns_3.append(list_m3)
        }
        @Assert(listIns_3.size(), 10)
        @Assert(listIns_3.get(8), list_m3)

        /*###############++############*/
        @Assert(listIns_4.isEmpty(),true)
        var it_2 :Iterator<ArrayList<HashMap<String,Int64>>> = listIns_4.iterator()
        try{
            it_2.next().getOrThrow()
        }catch(e4:Exception){
            @Assert("${e4}","NoneValueException")
        }
        for(i in 0..10){
            listIns_4.append(list_m4)
        }
        @Assert(listIns_4.size(), 10)

        /*###############++############*/
        listIns_5.append(list_m5)
        listIns_6.append(list_m6)
        listIns_7.append(list_m7)
        @Assert(listIns_5.size()+listIns_6.size()+listIns_7.size(),3)
        @Assert(listIns_5.get(0)[1].x == -694 && listIns_6.get(0)[1].x == 321 ,true)
        var listIns_8:LinkedList<(ArrayList<HashMap<String,Int64>>,Unit,LinkedList<(Cla_1,Struct_1,Enum_1)>,LinkedList<LinkedHashMap<UInt64, Int32>>)> =
        LinkedList<(ArrayList<HashMap<String,Int64>>,Unit,LinkedList<(Cla_1,Struct_1,Enum_1)>,LinkedList<LinkedHashMap<UInt64, Int32>>)>()
        listIns_8.append((list_m4,(),listIns_6,listIns_2))
        @Assert(listIns_8.size(), 1)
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
