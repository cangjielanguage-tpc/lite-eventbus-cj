// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus import eventbus.*
from std import collection.*

main () {
    let map = LinkedHashMap<Int64, Int64>()
    map.put(1,1)
    map.put(2,2)
    map.put(4,4)
    map.put(3,3)
    map.put(5,5)
    map.put(6,6)
    map.remove(2)
    let ssc = map.contains(1)

    let list = LinkedList<Int64>()
    list.append(11)
    list.append(10)
    list.append(9)
    list.append(8)
    list.append(66)
    list.insert(2,6)

    var eventbus = EventBus<String>()
    func B(str: String): Unit {
        println("模块B: " + str)
    }
    let ssc9 = eventbus.subscribeOnce("eventX", B)
    try {
        let ssc3 =  eventbus.subscribe("eventX", B)
    } catch (e:Exception) {
        println("cass pass")
    }
    try {
        let ssc1 = map.removeIf(predicates)
    } catch (e:Exception) {
        println("cass pass")
    }
    if (map.size != 5) {
        return 1
    }

    if (map.isEmpty() != false) {
        return 1
    }
    map.iterator()
    map.clear()
    list.clear()
    return 0
}
func predicates(a:Int64,b:Int64): Bool {
    let map = LinkedHashMap<Int64, Int64>()
    map.put(1,1)
    return map.contains(a)
}


