// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import eventbus4cj.*

main() {
    try {
        let eventbus = EventBus<String>()
        eventbus.unSubscribe(6)
    } catch (e: IndexOutOfBoundsException) {
        return 0
    }
    return 1
}


