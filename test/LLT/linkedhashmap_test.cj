// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus import eventbus.*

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
        println(str)
        if (!str.equals("1=1,4=4,3=3,5=5,6=6,")) {
            return 1
        }
        return 0
}


