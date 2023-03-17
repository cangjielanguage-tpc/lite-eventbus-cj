// 3rd_party_lib:eventbus/build/eventbus

from std import collection.*
from std import unittest.*
import secodeFuzz.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.ArrayList
from eventbus import eventbus.*

func fun_1(str: String): Unit {
    println(str)
}


func call_fuzz(eventName:String,str1:String){
    var eventID_1 :Int64 = 0
    let eventbus = EventBus<String>()
    eventID_1 = eventbus.subscribe(eventName, fun_1)
    eventbus.publish(eventID_1, str1)
    return
}

func unboundTest():Unit{
    var case_name = CString("Fuzz_EventBus.publish")
    unsafe{
        DT_FUZZ_String_2(0,30000000,case_name,0,call_fuzz)
        case_name.free()
    }
}

main(){
    unboundTest()
    return
}
