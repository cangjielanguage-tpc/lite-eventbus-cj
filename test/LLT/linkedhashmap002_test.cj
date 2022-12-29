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
    var str = ""
    for (m in map){
        str = str + "${m[0]}=${m[1]},"
    }
    
    println("put: ${str}") // 1=1,4=4,3=3,5=5,6=6,
    println(map.get(3).getOrThrow()) // 3
    
    match (map.getI(2)) {
        case Some(m) => 
            println("key: ${m[0]},value: ${m[1]}") // key: 3,value: 3
        case None => throw NoneValueException()
    }

    var arr: Array<Int64> = [1,4,3,5,6]
    println(map.containsAll(arr)) // true

    var arr2: HashMap<Int64, Int64> = HashMap<Int64, Int64>([(11,11),(22,22)])
    map.putAll(arr2)
    var str2 = ""
    for (m in map){
        str2 = str2 + "${m[0]}=${m[1]},"
    }
    println("putAll: ${str2}") // 1=1,4=4,3=3,5=5,6=6,1=1,4=4,3=3,5=5,6=6,11=11,22=22,

    var arr3: Array<Int64> = [1,4,3,5,6]
    map.removeAll(arr3)
    var str3 = ""
    for (m in map){
        str3 = str3 + "${m[0]}=${m[1]},"
    }
    println("removeAll: ${str3}") // 11=11,22=22,

    var newMap = map.clone()
    var str4 = ""
    for (m in newMap){
        str4 = str4 + "${m[0]}=${m[1]},"
    }
    if (str4 != "11=11,22=22,") {
        return 1
    }
    
    if (map[11] != 11) {
        return 1
    }
    
    if (map.keys().size != 2) {
        return 1
    }
    
    if (map.values().size != 2) {
        return 1
    }
    
    if (map.size != 2) {
        return 1
    }

    if (map.isEmpty() != false) {
        return 1
    }

    map.iterator()
    return 0
}


