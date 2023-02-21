### EventBus库

#### 介绍

一款发布/订阅事件总线框架。将事件的接受者和发送者分开，简化了组件之间的通信，使用简单，效率高，体积小。

#### 1. 提供事件的订阅和取消订阅功能

##### 1.1 订阅事件

```cangjie
/**
 * EventBus的构造器
 */
public init()
/**
 * 订阅事件
 * 
 * @param eventName 传入的订阅事件的name
 * @param callback 传入的函数类型
 * 异常 IllegalArgumentException - 如果 eventName事件已经进行一次订阅 则抛出异常
 * @return 返回值为事件集合的索引
 */
public func subscribe(eventName: String, callback: (T)->Unit): Int64
```

##### 1.2 取消订阅事件

```cangjie
/**
 * 取消订阅事件
 * 
 * @param eventID 传入的取消订阅事件的ID
 */
public func unSubscribe(eventID: Int64): Unit
```

##### 1.3 只订阅一次事件

```cangjie
/**
 * 只订阅一次事件
 * 
 * @param eventName 传入的订阅事件的name
 * @param callback 传入的函数类型
 * @return 返回值为事件集合的索引
 */
public func subscribeOnce(eventName: String, callback: (T)-> Unit): Int64
```

##### 1.4 异步订阅事件

```cangjie
/**
 * 异步订阅事件
 * 
 * @param eventName 传入的订阅事件的name
 * @param callback 传入的函数类型
 * @return 返回值为事件集合的索引
 */
public func subscribeAsync(eventName: String, callback: (T)->Unit): Int64
```

##### 1.5 异步订阅一次事件

```cangjie
/**
 * 异步订阅一次事件
 * 
 * @param eventName 传入的订阅事件的name
 * @param callback 传入的函数类型
 * @return 返回值为事件集合的索引
 */
public func subscribeOnceAsync(eventName: String, callback: (T)-> Unit): Int64
```

##### 1.6 等待所有异步完成

```cangjie
/**
 * 等待所有异步完成
 * 
 */
public func waitSyncs(): Unit
```

##### 1. 示例

```cangjie
from eventbus import eventbus.*

main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B")
    }
    func C(str: String): Unit {
        println("模块C")
    }
    
    let str1 = eventbus.subscribe("eventX", A)
    let str2 = eventbus.subscribeOnce("eventY", B)
    let str3 = eventbus.unSubscribe(str1)
    let str4 = eventbus.subscribeAsync("eventX", C)
    let str5 = eventbus.subscribeOnceAsync("eventX", C)
    let str6 = eventbus.waitSyncs()
    eventbus.publish(str2, "hello")
    
}
```
执行结果如下：

```shell
模块B
```

#### 2. 提供事件的发布功能。

##### 2.1 发布事件

```cangjie
/**
 * 发布事件
 * 
 * @param eventID 传入的是事件发布的ID
 * @param args 传入的T类型参数
 */
public func publish(eventID: Int64, args: T): Unit
```

##### 2.2 清除事件

```cangjie
/**
 * 清除事件
 * 
 * @param eventName 传入清除事件的name
 * @param eventID 传入清除事件的iD
 *
 */
public func clear(eventName: String,eventID: Int64): Unit
```

##### 2. 示例

```cangjie
from eventbus import eventbus.*

main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B")
    }
    func C(str: String): Unit {
        println("模块C")
    }
    
    let str1 = eventbus.subscribe("eventX", A)
    let str2 = eventbus.subscribeOnce("eventY", C)
    eventbus.publish(str2, "hello")
    eventbus.clear("eventX",str1)
    
}
```
执行结果如下：

```shell
模块C
```


