// EXEC: cjc lib.o %f -o a.out
// EXEC: ./a.out

// unSubscribe(eventName: String, id: Int64)::取消订阅时id不存在时缺少异常
// https://gitee.com/HW-PLLab/eventbus/issues/I5N5OS?from=project-issue

import eventbus.*

main() {
    try {
        let eventbus = EventBus<String>()
        eventbus.publish("event_Q", "123131233123")
    } catch (e:NoneValueException) {
        return 0
    }
    return 1
}