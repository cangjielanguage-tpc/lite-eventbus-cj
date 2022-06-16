<p align="center">
<img src="./doc/assets/logo.png" width="60%" >
</p>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.28.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-90%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>



## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>介绍

一款发布/订阅事件总线框架。将事件的接受者和发送者分开，简化了组件之间的通信，使用简单，效率高，体积小。

### 特性

- 🚀 轻量 （大概 50k 的jar包）

- 🚀 有诸多高级特性，例如多种类型的线程模式，subscriber的优先级，等等

- 💪 很好的应用于Activity之间，Fragment之间，后台线程之间的通信，避免使用intent或者handler所带来的复杂度

- 🛠️ 可以避免复杂的，易于出错的依赖和生命周期问题

- 🌍 速度快，尤其是在做了优化之后

### 路线

<p align="center">
<img src="./doc/assets/milestone.png" width="100%" >
</p>



##    <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 软件架构

### 架构图

<p align="center">
<img src="./doc/assets/framework.png" width="60%" >
</p>

- 解耦事件的发送者和接收者

- 简化组件之间的通信


### 源码目录

```shell
.
├── README.md
├── doc
│   ├── assets     
│   ├── design.md  
│   ├── proposal.md
│   └── xxx_lib.md 
├── src
│    ├── eventBus.cj
│    └── linkedHashMap.cj
└── test   
    ├── HLT
    ├── LLT
    └── UT
```

- `doc`是库的设计文档、提案、库的使用文档
- `src`是库源码目录
- `test`是存放测试用例，包括HLT用例、LLT 用例和UT用例

### 接口说明

主要是核心类和成员函数说明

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

#### class xxx

##### func yyy

成员函数功能描述

```cangjie
func yyy(): Unit
```

##### func zzz

成员函数功能描述

```cangjie
func zzz(): Unit
```

#### func xxxx

Top level函数功能描述

```cangjie
func xxxx(): Unit
```

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/>编译执行

### 编译

编译描述和具体shell命令

```shell
cpm update
cpm build
```

### xx示例

示例描述

```cangjie
import eventbus.*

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

    // 订阅事件 eventX
    eventbus.subscribe("eventX", A)
    eventbus.subscribe("eventX", B)
    eventbus.subscribe("eventX", C)

    // 发布事件 eventX
    eventbus.publish("eventX", "hello")
}

```

执行结果如下：

```shell
Stdout : 模块A: hello
Stdout : 模块B
Stdout : 模块C
```



## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

主要写参与贡献的人以及个人主页链接

[@chinesebear](https://gitee.com/chinesebear)[@Thanksyjj](https://gitee.com/Thanksyjj)[@liyanqing14](https://gitee.com/liyanqing14)