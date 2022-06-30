# EventBus #

eventBus最终实现是支持客户端和服务端通信。将 eventBus 封装在 client.cj 和 server.cj 里，在客户端订阅，服务端发布，可达到如下例子的效果：

## Example:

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

完了之后可考虑下面：

### 接口说明

主要是核心类和成员函数说明,详细见 [API](./doc/api.md)

#### class Client

##### func Start

开启客户端

```cangjie
func Start(): Unit
```

##### func Stop

关闭客户端

```cangjie
func Stop(): Unit
```

##### func EventBus

返回底层的eventBus

```cangjie
func EventBus(): Unit
```

##### func Subscribe

订阅事件

```cangjie
func subscribe(eventName: String, callback: (T)->Unit, serverAddr, serverPath string): Unit
```

##### func subscribeOnce

只订阅一次事件

```cangjie
func subscribeOnce(eventName: String, callback: (T)-> Unit, serverAddr, serverPath string): Unit
```

#### class ClientService

##### func PushEvent

导出服务以监听远程事件

```cangjie
func PushEvent(): Unit
```

#### class Server

##### func Start

开启服务端

```cangjie
func Start(): Unit
```

##### func Stop

关闭服务端

```cangjie
func Stop(): Unit
```

##### func EventBus

返回包装的事件总线

```cangjie
func EventBus(): Unit
```

##### func HasClientSubscribed

订阅事件

```cangjie
func HasClientSubscribed(arg: SubscribeArg): Bool
```

#### class ServerService

##### func Register

向此事件总线注册一个远程处理程序

```cangjie
func Register(arg: SubscribeArg, success: Bool): Unit
```
