package eventbus

public class EventBus<T> {
    private let eventObject = LinkedHashMap<String, LinkedList<(T)->Unit>>()

    public init(){}

    // 发布事件
    public func publish(eventName: String, args: T): Unit{
        try {
            // 执行每一个回调函数
            for(fn in this.eventObject[eventName]){
                fn(args)
            }
        }
        catch (e: Exception) {
            println(e)
            println(eventName + "Not found!")
        }

    }

    // 订阅事件
    public func subscribe(eventName: String, callback: (T)->Unit): Unit{

        if(!this.eventObject.contains(eventName)){
            let list = LinkedList<(T)->Unit>()
            list.append(callback)
            this.eventObject.put(eventName, list)
            ()
        } else {
            // 存储订阅者的回调函数
            this.eventObject[eventName].append(callback)
        }
    }
}
