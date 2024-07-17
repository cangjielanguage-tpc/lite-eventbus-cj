// EXEC: cjc %import-path %L %l %f
// EXEC: ./main


import eventbus4cj.*
import std.sync.sleep
import std.time.Duration

main() {
    let eventbus = EventBus<String>()
    func fun_1(str: String): Unit {
        println(str)
    }
    var ID1 :Int64 = 0
     try{
        for (i in 0..10) {
            ID1 = eventbus.subscribeOnceAsync("eventX", fun_1)
            sleep(Duration.nanosecond * 10*1000*1000)
            eventbus.waitSyncs()
            eventbus.publish(ID1-i, "msg1_eventX")
        }
     }catch(e:Exception){
         return 0
     }
    return 0
}


