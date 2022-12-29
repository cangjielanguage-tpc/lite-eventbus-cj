// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus import eventbus.*
from std import collection.*

main () {
    let list = LinkedList<Int64>()
    list.append(11)
    list.prepend(22)
    list.insert(1,33)
    list.insert(0,44)
    
    try {
        list.insert(10,100)
    }catch(e: Exception) {
        println("insert: 10 => "+e.toString()) // insert: 10 => IndexOutOfBoundsException
    }

    var str = ""
    for (m in list){
        str = str + "${m},"
    }  
    println("list: ${str}") // 22,33,11,44,

    println("isEmpty: ${list.isEmpty()}") // false
    println("getFirst: ${list.getFirst()}") // 22
    println("getLast: ${list.getLast()}") // 44

    list.set(2,88)
    var str2 = ""
    for (m in list){
        str2 = str2 + "${m},"
    }
    println("set: ${str2}") // 22,33,88,44,
  
    try {
        list.set(10,88)
    }catch(e: Exception) {
        println("set:10 => "+e.toString()) //  set:10 => IndexOutOfBoundsException
    } 

    try {
        list.remove(10)
    }catch(e: Exception) {
        println("remove:10 => "+e.toString()) //  set:10 => IndexOutOfBoundsException
    } 


    println("removeFirst: ${list.removeFirst()}") //22
    println("removeLast: ${list.removeLast()}") //44

    var str3 = ""
    for (m in list){
        str3 = str3 + "${m},"
    }
    println("set: ${str3}") // 33,88,

    list.removeFirst()
    list.removeLast()
    var str4 = ""
    for (m in list){
        str4 = str4 + "${m},"
    }
    println("result: ${str4}") // 

    try {
        list.getFirst()
    }catch(e: Exception) {
        println("getFirst => "+e.toString()) //  set:10 => IndexOutOfBoundsException
    } 

    try {
        list.getLast()
    }catch(e: Exception) {
        println("getLast: => "+e.toString()) //  set:10 => IndexOutOfBoundsException
    }

    try {
        list.get(2)
    }catch(e: Exception) {
        println("get: => "+e.toString()) //  set:10 => IndexOutOfBoundsException
    }

    try {
        list.removeFirst()
    }catch(e: Exception) {
        println("removeFirst: => "+e.toString()) //  set:10 => IndexOutOfBoundsException
    }

    try {
        list.removeLast()
    }catch(e: Exception) {
        println("removeLast: => "+e.toString()) //  set:10 => IndexOutOfBoundsException
    }

    list.iterator()
    return 0
}


