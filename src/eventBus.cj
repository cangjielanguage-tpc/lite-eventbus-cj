package eventbus

public class EventBus {
    private let eventObject = LinkedHashMap<String, LinkedList<()->Unit>>()

    public init(){}

    // 发布事件
    public func publish(eventName: String): Unit{
        try {
            let callbacklist = this.eventObject[eventName];
            // 执行每一个回调函数
            for(callback in callbacklist){
                callback();
            }
        }
        catch (e: Exception) {
            println(e)
            println(eventName + "Not found!")
        }

    }

    // 订阅事件
    public func subscribe(eventName: String, callback: ()-> Unit): Unit{

        if(!this.eventObject.contains(eventName)){
            let list = LinkedList<()-> Unit>()
            list.append(callback)
            this.eventObject.put(eventName, list)
            ()
        } else {
            // 存储订阅者的回调函数
            this.eventObject[eventName].append(callback)
        }
    }
}
