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
    LinkedList<T>:T为基础类型
*/
@Test
public class LinkedListTest{
    var returnFlag :Int64 = 0
    var mapIns_basic :HashMap<UInt64, Int32> = generateLargeMap(1200000)
    var it_1 :Iterator<UInt64> = mapIns_basic.keys().iterator()
    var listIns_1:LinkedList<UInt64> = LinkedList<UInt64>()
    var listIns_2:LinkedList<Float32> = LinkedList<Float32>()

    @TestCase
    func testComplex_1(): Unit {
        var res1 :UInt64 = 0
        @Assert(listIns_1.isEmpty(), true)
        for(i in 0..mapIns_basic.size()){
            listIns_1.append(it_1.next().getOrThrow())
            res1 += listIns_1.get(i)
        }
        //println("res1:: ${res1}")
        @Assert(listIns_1.size(), 1200000)
        @Assert(res1, 720000600000)
        var liData :UInt64 = 0
        var liDataR :UInt64 = 0
        var it_2 :Iterator<UInt64> = listIns_1.iterator()
        for(i in 0..listIns_1.size()){
            liData = it_2.next().getOrThrow()
            if(liData % 2 == 0){
                liDataR += liData
            }
            if(i*1000 == listIns_1.size()){
                break
            }
        }
        @Assert(liDataR, 360600)
        var liData2 :UInt64 = 0
        var liData3 :UInt64 = 0
        var it_3 :Iterator<UInt64> = listIns_1.iterator()
        for(i in 0..listIns_1.size()){
            //调用LinkedListIterator::iterator()和next(),调用LinkedListIterator内部持有一个非公有的主构造器来构造LinkedListIterator对象实例
            liData2 = it_3.next().getOrThrow()
            liData3 += liData2
        }
        @Assert(liData3, 720000600000)
        listIns_1.clear()
        @Assert(listIns_1.size(), 0)
        /*###############++############*/
        var returnCode1 :Int64 = 0
        var returnCode2 :Int64 = 0
        @Assert(listIns_2.size(), 0)
        listIns_2.clear()
        try{
            try{
                listIns_2.get(0)
            }catch(e1:Exception){
                returnCode1 = -1
            }
            try{
                var it_3 :Iterator<Float32> = listIns_2.iterator()
            }catch(e2:Exception){
                returnCode2 = -1
            }
        }catch(e3:Exception){
             if(returnCode1 != 0 && returnCode2 == -1){
                 if(returnCode1 + returnCode2 == -2){
                    returnFlag = 0
                 }
            }else {
                returnFlag = -1
            }
        }
        @Assert(listIns_2.isEmpty(), true)
        listIns_2.append(12.365)
        @Assert(listIns_2.get(0), 12.365)
        @Assert(listIns_2.size(), 1)
        listIns_2.clear()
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
