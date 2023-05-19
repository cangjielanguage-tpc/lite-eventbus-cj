// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

// 未经订阅事件直接发布该事件，缺少异常
// https://gitee.com/HW-PLLab/eventbus/issues/I5N56V?from=project-issue

from eventbus4cj import eventbus4cj.*

main() {
    try {
        let eventbus = EventBus<String>()
        eventbus.unSubscribe(6)
    } catch (e: IndexOutOfBoundsException) {
        return 0
    }
    return 1
}


