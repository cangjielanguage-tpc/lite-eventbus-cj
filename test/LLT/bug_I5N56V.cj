// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

// 未经订阅事件直接发布该事件，缺少异常
// https://gitee.com/HW-PLLab/eventbus/issues/I5N56V?from=project-issue

from eventbus import eventbus.*

main() {
    try {
        let eventbus = EventBus<String>()
        eventbus.unSubscribe("event_Q", 123)
    } catch (e: NoneValueException) {
        return 0
    }
    return 1
}