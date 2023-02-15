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

#### 3.要用于实现 LinkedHashMap 数据结构及相关操作函数

```cangjie
/**
 * LinkedHashMap 的构造器
 */
public init()
/**
 * 获取对应的value值
 * 
 * @param key 传递键，获取值
 * @return Option<V> - 键对应的值是用 Option 封装的
 */
public func get(key: K): Option<V>
/**
 * 获取对应的键值对
 * 
 * @param index 传入的索引
 * @return Option<(K,V)> - 索引对应的(K,V)值是用 Option 封装的
 */
public func getI(index: Int64): Option<(K,V)>
/**
 * 判断是否包含指定键的映射
 * 
 * @param key 传递要判断的
 * @return 如果存在，则返回 true；否则，返回 false
 */
public func contains(key: K): Bool
/**
 * 判断是否包含指定集合键的映射
 * 
 * @param keys 键传递待判断的
 * @return 如果存在，则返回 true；否则，返回 false
 */
public func containsAll(keys: Collection<K>): Bool
/**
 * 将指定的值与此映射中指定的键关联
 * 
 * @param key 键要放置的键
 * @param value 值要分配的值
 * @return Option<V> 如果赋值之前 key 存在，旧的 value 用 Option 封装；否则，返回 Option<V>.None
 */
public func put(key: K, value: V): Option<V>
/**
 * 传递指定元素进行遍历，并按顺序赋值
 * 
 * @param elements elements
 * 
 */
public func putAll(elements: Collection<(K,V)>): Unit
/**
 * 从此映射中删除指定键的映射（如果存在）
 * 
 * @param key 传入要删除的 key
 * @return Option<V> - 被移除映射的 V 用 Option 封装
 */
public func remove(key: K): Option<V>
/**
 * 从此映射中删除指定集合的映射（如果存在）
 * 
 * @param keys - 传入要删除的集合
 * 
 */
public func removeAll(keys: Collection<K>): Unit
/**
 * 传入 lambda 表达式，如果满足条件，则删除对应的键值
 * 
 * @param predicate 传递一个 lambda 表达式进行判断
 * 
 */
public func removeIf(predicate: (K, V) -> Bool): Unit
/**
 * 清除所有键值对
 * 
 */
public func clear(): Unit
/**
 * 克隆 LinkedHashMap
 * 
 * @return 返回一个 Map<K, V>
 */
public func clone(): Map<K, V>
/**
 * 运算符重载集合，如果键存在，返回键对应的值，如果不存在，抛出异常。
 * 
 * @param key 传递值进行判断
 * @return 与键对应的值
 */
public operator func [](key: K): V
/**
 * 运算符重载集合，如果键存在，新 value 覆盖旧 value，如果键不存在
 * 
 * @param key 传递值进行判断
 * @param value 传递要设置的值
 * 
 */
public operator func [](key: K, value: V): Unit
/**
 * 返回 LinkedHashMap 中所有的 key，并将所有 key 存储在一个 Keys 容器中
 * 
 * @return 保存所有返回的 key
 */
public func keys(): Keys<K>
/**
 * 返回 LinkedHashMap 中所有的 value，并将所有 value 存储在一个 Values 容器中
 * 
 * @return 保存所有返回的 value
 */
public func values(): Values<V>
/**
 * 返回键值的个数
 * 
 * @return 键值的个数
 */
public prop let size: Int64
/**
 * 判断是否为空
 * 
 * @return 如果是，则返回 true，否则，返回 false
 */
public func isEmpty(): Bool
/**
 * 返回 LinkedHashMap 的迭代器
 * 
 * @return 返回 LinkedHashMap 的迭代器
 */
public func iterator(): Iterator<(K,V)>
/**
 * 返回迭代中的下一个元素
 * 
 * @return Option<(K,V)> 类型
 */
public func next(): Option<(K,V)>
/**
 * 返回迭代器
 * 
 * @return Iterator<(K,V)> 类型
 */
public func iterator(): Iterator<(K,V)>
```

##### 3. 示例

```cangjie
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus import eventbus.*
from std import collection.*

main () {
    let map = LinkedHashMap<Int64, Int64>()
    map.put(1,1)
    map.put(2,2)
    map.put(4,4)
    map.put(3,3)
    map.put(5,5)
    map.put(6,6)
    map.remove(2)
    var str = ""
    for (m in map){
        str = str + "${m[0]}=${m[1]},"
    }
    println(map.get(3).getOrThrow()) 

    var arr: Array<Int64> = [1,4,3,5,6]
    println(map.containsAll(arr)) 

    var arr2: HashMap<Int64, Int64> = HashMap<Int64, Int64>([(11,11),(22,22)])
    map.putAll(arr2)
    var str2 = ""
    for (m in map){
        str2 = str2 + "${m[0]}=${m[1]},"
    }

    var arr3: Array<Int64> = [1,4,3,5,6]
    map.removeAll(arr3)
    var str3 = ""
    for (m in map){
        str3 = str3 + "${m[0]}=${m[1]},"
    }

    var newMap = map.clone()
    var str4 = ""
    for (m in newMap){
        str4 = str4 + "${m[0]}=${m[1]},"
    }
    if (str4 != "11=11,22=22,") {
        return 1
    }
    
    if (map[11] != 11) {
        return 1
    }
    
    if (map.keys().size != 2) {
        return 1
    } 
    if (map.values().size != 2) {
        return 1
    }
    if (map.size != 2) {
        return 1
    }
    if (map.isEmpty() != false) {
        return 1
    }
    map.iterator()
    return 0
}

```
执行结果如下：

```shell
3
true
```

#### 4.双向链表实现的 LinkedList 

```cangjie
/**
 *  LinkedList 的构造器
 */
public init()
/**
 * 返回键值的个数
 * 
 * @return 键值的个数
 */
public prop let size: Int64
/**
 * 清除所有键值对
 * 
 */
public func clear(): Unit
/**
 * 判断是否为空
 * 
 * @return 如果是，则返回 true，否则，返回 false
 */
public func isEmpty(): Bool
/**
 * 返回迭代器
 * 
 * @return Iterator<T> 类型
 */
public func iterator(): Iterator<T>
/**
 * 返回第一个数据
 * 
 * @return T 类型
 */
public func getFirst(): T
/**
 * 返回最后一个数据
 * 
 * @return T 类型
 */
public func getLast(): T
/**
 * 获取指定位置的元素
 * 
 * @param index 数据的索引
 * @return 返回指定位置的元素
 */
public func get(index: Int64): T
/**
 * 指定位置的元素替换为指定的元素
 * 
 * @param index 数据的索引
 * @param element 元素的 T 类型
 * @return 返回指定位置的元素
 */
public func set(index: Int64, element: T): T
/**
 * 将指定元素插入
 * 
 * @param element 要插入的元素
 * 
 */
public func prepend(element: T): Unit
/**
 * 将指定的元素附加到此集合末尾
 * 
 * @param element 要插入的元素
 * 
 */
public func append(element: T): Unit
/**
 * 指定位置插入指定元素
 * 
 * @param index 数据的索引
 * @param element 元素的 T 类型
 * 
 */
public func insert(index: Int64, element: T): Unit
/**
 * 删除指定位置的元素
 * 
 * @param index 数据的索引
 * @return 返回指定位置的元素
 */
public func remove(index: Int64): T
/**
 * 删除第一个位置的元素
 * 
 * @return 返回指定位置的元素
 */
public func removeFirst(): T
/**
 * 删除最后一个位置的元素
 * 
 * @return 返回指定位置的元素
 */
public func removeLast(): T
/**
 * 返回迭代中的下一个元素
 * 
 * @return  Option<T> 类型
 */
public func next(): ?T
/**
 * 返回迭代器
 * 
 * @return  Iterator<T> 类型
 */
public func iterator(): Iterator<T>
```

##### 4. 示例

```cangjie
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from eventbus import eventbus.*
from std import collection.*

main () {
    let list = LinkedList<Int64>()
    list.append(11)
    list.prepend(22)
    list.insert(1,33)
    list.insert(0,44)
    
    try {
        list.insert(10,100)
    }catch(e: Exception) {
        println("insert: 10 => "+e.toString()) 
    }

    var str = ""
    for (m in list){
        str = str + "${m},"
    }
    if (list.getFirst() != 22) {
        return 1
    }

   return 0
}
```
执行结果如下：

```shell
insert: 10 => IndexOutOfBoundsException
```
