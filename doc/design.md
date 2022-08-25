### 三方库设计说明

#### 1 需求场景分析

一款发布/订阅事件总线框架。将事件的接受者和发送者分开，简化了组件之间的通信，使用简单，效率高，体积小。

#### 2 三方库对外提供的特性

🚀 简单但功能强大：EventBus是一个小型库，具有超级容易学习的API。

💪 事件和订阅程序继承：在EventBus中，面向对象范式应用于事件和订阅程序类。假设事件类A是B的超类。B类型的已发布事件也将被发布给对A感兴趣的订阅者。

🛠️ 可配置：要根据您的需求调整EventBus，您可以使用建造者模式(builder pattern)调整它的行为。

🌍 速度快，尤其是在做了优化之后

#### 3 License分析

MIT License

|  Permissions   | Limitations  |
|  ----  | ----  |
| Commercial use |  |
| Modification  |  |
| Distribution  |   |
| Private use   |   |

#### 4 依赖分析

无外部依赖

#### 5 特性设计文档

##### 5.1 核心特性

###### 5.1.1 特性介绍

eventBus最终实现是支持客户端和服务端通信。将 eventBus 封装在 client.cj 和 server.cj 里，在客户端订阅，服务端发布

###### 5.1.2 实现方案

<p align="center">
<img src="./assets/framework.png" width="60%" >
</p>

- 解耦事件的发送者和接收者

- 简化组件之间的通信

###### 5.1.3 核心类和成员函数说明

#### class Client

##### func Start

💡 客户端

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- |  --- | --- |
| Start | 无 | Unit | 开启客户端 |
| Stop  | 无 | Unit | 关闭客户端 |
| EventBus  | 无 | Unit | 返回底层的eventBus |
| subscribe   | eventName: String, </br> callback: (T)->Unit, </br>  serverAddr,  </br> serverPath string) | Unit | 订阅事件 |
| subscribeOnce  | eventName: String, </br> callback: (T)->Unit, </br>  serverAddr,  </br> serverPath string) | Unit | 只订阅一次事件 |

💡 客户端Service

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- |  --- | --- |
| PushEvent | 无 | Unit | 导出服务以监听远程事件 |


💡 服务端

| 成员函数 | 入参 | 返回值 | 作用描述 |
| --- | --- |  --- | --- |
| Start | 无 | Unit | 开启服务端 |
| Stop  | 无 | Unit | 关闭服务端 |
| EventBus | 无 | Unit | 返回包装的事件总线 |
| HasClientSubscribed  | arg: SubscribeArg | Bool | 订阅事件 |
| Register | arg: SubscribeArg, success: Bool | Unit | 向此事件总线注册一个远程处理程序 |


### 接口说明

主要是核心类和成员函数说明,详细见 [API](./doc/api.md)

###### 5.1.4 展示示例

server.cj
```cj
main() {
    let server = NewServer(":2010", "/_server_bus_", New())
    server.Start()
    // ...
    server.EventBus().Publish("main:calculator", 4, 6)
    // ...
    server.Stop()
}
```

client.cj
```cj
main() {
    let client = NewClient(":2015", "/_client_bus_", New())
    client.Start()
    client.Subscribe("main:calculator", calculator, ":2010", "/_server_bus_")
    // ...
    client.Stop()
}
```

下边是官方的 EventBus 原理图：

<p align="center">
<img src="./assets/eventBus.png" width="80%">
</p>

参考 Go 语言，异步相关 API 待开发
+ SubscribeAsync()
+ SubscribeOnceAsync()
+ WaitAsync()

### SubscribeAsync(topic string, fn interface{}, transactional bool)
使用异步回调订阅主题。如果'fn'不是函数，则返回错误。
```go
topic - String
fn - 回调函数
transactional - Bool // Transactional确定主题的后续回调是串行运行（true）还是并发运行（false）

func slowCalculator(a, b int) {
	time.Sleep(3 * time.Second)
	fmt.Printf("%d\n", a + b)
}

bus := EventBus.New()
bus.SubscribeAsync("main:slow_calculator", slowCalculator, false)

bus.Publish("main:slow_calculator", 20, 60)

fmt.Println("start: do some stuff while waiting for a result")
fmt.Println("end: do some stuff while waiting for a result")

bus.WaitAsync() // wait for all async callbacks to complete

fmt.Println("do some stuff after waiting for result")
```
***
### SubscribeOnceAsync(topic string, args ...interface{})
SubscribeOnceAsync的工作原理与SubscribeOnce类似，只是回调以异步方式执行。
```
topic - String
args ...interface{} - 订阅者接收发布者传入的所有参数
```
***
###  WaitAsync()
WaitAsync等待所有异步回调完成。

***