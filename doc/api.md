### 接口说明

主要是核心类和成员函数说明,详细见 [API](./doc/api.md)

#### class EventBus

##### func publish

发布事件

```cangjie
func publish(eventName: String, args: T): Unit
```

##### func subscribe

订阅事件

```cangjie
func subscribe(eventName: String, callback: (T)->Unit): Int64
```

##### func unSubscribe

取消订阅事件

```cangjie
func unSubscribe(eventName: String, id: Int64): Unit
```

##### func subscribeOnce

只订阅一次事件

```cangjie
func subscribeOnce(eventName: String, callback: (T)-> Unit): Unit
```

##### func clear

清除事件

```cangjie
func clear(eventName: String): Unit
```

##### func subscribeAsync

异步订阅事件

```cangjie
func subscribeAsync(eventName: String, callback: (T)->Unit): Int64
```

##### func subscribeOnceAsync

异步订阅一次

```cangjie
func subscribeOnceAsync(eventName: String, callback: (T)-> Unit): Unit
```

##### func waitSyncs

等待所有异步完成

```cangjie
func waitSyncs(): Unit
```

#### class LinkedHashMap<K, V>

```
public init()
public func get(key: K): Option<V>
public func getI(index: Int64): Option<(K,V)>
public func contains(key: K): Bool
public func containsAll(keys: Collection<K>): Bool
public func put(key: K, value: V): Option<V>
public func putAll(elements: Collection<(K,V)>): Unit
public func remove(key: K): Option<V>
public func removeAll(keys: Collection<K>): Unit
public func removeIf(predicate: (K, V) -> Bool): Unit
public func clear(): Unit
public func clone(): Map<K, V>
public operator func [](key: K): V
public operator func [](key: K, value: V): Unit
public func keys(): Keys<K>
public func values(): Values<V>
public func size(): Int64
public func isEmpty(): Bool
public func iterator(): Iterator<(K,V)>
```

#### class LinkedHashMapIterator<K, V>

```
public init(list: Iterator<K>, map: HashMap<K, V>)
public func next(): Option<(K,V)>
public func iterator(): Iterator<(K,V)>
```

#### class LinkedList<T>

```
public init()
public func size(): Int64
public func clear(): Unit
public func isEmpty(): Bool
public func iterator(): Iterator<T>
public func getFirst(): T
public func getLast(): T
public func get(index: Int64): T
public func set(index: Int64, element: T): T
public func prepend(element: T): Unit
public func append(element: T): Unit
public func insert(index: Int64, element: T): Unit
public func remove(index: Int64): T
public func removeFirst(): T
public func removeLast(): T
```

#### class LinkedListIterator<T>

```
public func next(): ?T
public func iterator(): Iterator<T>
```