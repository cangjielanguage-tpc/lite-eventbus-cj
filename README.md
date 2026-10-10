<div align="center">
<h1>eventbus4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.2.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-98.1%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>



## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>介绍

一款发布/订阅事件总线框架。将事件的接受者和发送者分开，简化了组件之间的通信，使用简单，效率高，体积小。

### 特性

- 🚀 简单但功能强大：eventbus4cj是一个小型库，具有超级容易学习的API。

- 💪 事件和订阅程序继承：在eventbus4cj中，面向对象范式应用于事件和订阅程序类。假设事件类A是B的超类。B类型的已发布事件也将被发布给对A感兴趣的订阅者。

- 🛠️ 可配置：要根据您的需求调整eventbus4cj，您可以使用建造者模式(builder pattern)调整它的行为。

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
│   ├── cjcov     
│   ├── design.md  
│   └── feature_api.md 
├── src
│    └── eventBus.cj
└── test   
    ├── HLT
    ├── LLT
    └── UT
```

- `doc`存放库的设计文档、使用文档、需求文档、LLT 用例覆盖报告
- `src`是库源码目录
- `test`存放 HLT 测试用例、LLT 自测用例和 UT 单元测试用例

### 接口说明

主要是核心类和成员函数说明,详细见 [API](./doc/feature_api.md)


## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/>使用说明

### 编译（win/linux）

两种编译方式

1. 使用脚本编译 
    1. 下载配置[编译脚本](https://gitcode.com/Cangjie-TPC/TPC-Test-Framework.git)
    2. ciTest build
2. 使用cjpm编译 
    1. 该三方库依赖stdx，请参考[stdx](https://gitcode.com/Cangjie/Cangjie-STDX#%E4%BD%BF%E7%94%A8%E6%8C%87%E5%AF%BC)文档配置`CANGJIE_STDX_PATH`路径
    2. cjpm build

### 功能示例

#### 订阅发布功能示例

```cangjie
import eventbus4cj.*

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
    let str2 = eventbus.subscribe("eventX", B)
    let str3 = eventbus.subscribe("eventX", C)
    eventbus.publish(str2, "hello")
}

```

执行结果如下：

```shell
模块B
```

#### 一次订阅发布功能示例

```cangjie
import eventbus4cj.*

main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B: " + str)
    }
    func C(str: String): Unit {
        println("模块C: " + str)
    }

    let str1 = eventbus.subscribe("eventX", A)
    let str2 = eventbus.subscribeOnce("eventY", B)
    let str3 = eventbus.subscribe("eventX", C)

    eventbus.publish(str2, "hello  1")

    eventbus.publish(str2, "hello  2")
}

```

执行结果如下：

```shell
模块B: hello  1
模块C: hello  2
```

#### 异步订阅发布功能示例

```cangjie
import eventbus4cj.*
main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B")
    }

    let str1 = eventbus.subscribeAsync("eventX", A)
    sleep(Duration.nanosecond * 1000*1000)
    eventbus.waitSyncs()
    eventbus.clear("eventX",str1)
    eventbus.clear("eventB",str1)

    let eventbus2 = EventBus<String>()
    let str2 = eventbus2.subscribeOnceAsync("eventX", B)
    sleep(Duration.nanosecond * 1000*1000)
    eventbus2.publish(str2, "hello  3")
}

```

执行结果如下：

```shell
模块B
```

## 约束与限制

 在下述版本验证通过：

| 编号 | 依赖构建工具                                 | 版本号         |
| ---- | -------------------------------------------- | -------------- |
| 1    | **cjc**                                      | v1.2.0 |

## 开源协议

本项目基于 [MIT license](./LICENSE) ，请自由的享受和参与开源。

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。
