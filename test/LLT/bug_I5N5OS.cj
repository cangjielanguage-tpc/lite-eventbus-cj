// EXEC: cjc %import-path %L %l %f
// EXEC: ./main


import eventbus4cj.*

main() {
    try {
        let eventbus = EventBus<String>()
        eventbus.publish(6, "123131233123")
    } catch (e:NoneValueException) {
        return 0
    }
    return 1
}


