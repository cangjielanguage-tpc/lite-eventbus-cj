### 接口说明

主要是核心类和成员函数说明

#### class EventBus<T>

```cangjie
/**
 * 发布事件
 * 
 * @param eventID 传入的是发布的ID
 * @param args 传入的T类型参数
 */
public func publish(eventID: Int64, args: T): Unit

/**
 * 订阅事件
 * 
 * @param eventName 传入的订阅事件的name
 * @param callback 传入的函数类型
 * @return 返回值为eventName的索引
 */
public func subscribe(eventName: String, callback: (T)->Unit): Int64

/**
 * 取消订阅事件
 * 
 * @param eventID 传入的取消订阅事件的ID
 */
public func unSubscribe(eventID: Int64): Unit

/**
 * 只订阅一次事件
 * 
 * @param eventName 传入的订阅事件的name
 * @param callback 传入的函数类型
 * @return 返回值为eventName的索引
 */
public func subscribeOnce(eventName: String, callback: (T)-> Unit): Int64

/**
 * 清除事件
 * 
 * @param eventName 传入清除事件的name
 * @param eventID 传入的iD
 *
 */
public func clear(eventName: String,eventID: Int64): Unit

/**
 * 异步订阅事件
 * 
 * @param eventName 传入的订阅事件的name
 * @param callback 传入的函数类型
 * @return 返回值为eventName的索引
 */
public func subscribeAsync(eventName: String, callback: (T)->Unit): Int64

/**
 * 异步订阅一次事件
 * 
 * @param eventName 传入的订阅事件的name
 * @param callback 传入的函数类型
 * @return 返回值为eventName的索引
 */
public func subscribeOnceAsync(eventName: String, callback: (T)-> Unit): Int64

/**
 * 等待所有异步完成
 * 
 */
public func waitSyncs(): Unit
```

#### class LinkedHashMap<K, V>
双向链表的HashMap
```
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
public func size(): Int64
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
```

#### class LinkedHashMapIterator<K, V>
LinkedHashMap 的迭代器
```
public init(list: Iterator<K>, map: HashMap<K, V>)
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

#### class LinkedList<T>
双向链表实现的List
```
public init()
/**
 * 返回键值的个数
 * 
 * @return 键值的个数
 */
public func size(): Int64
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
```

#### class LinkedListIterator<T>
LinkedList迭代器
```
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