<div align="center">
<h1>EventBus</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.36.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-95.2%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>



## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>介绍

一款发布/订阅事件总线框架。将事件的接受者和发送者分开，简化了组件之间的通信，使用简单，效率高，体积小。

### 特性

- 🚀 简单但功能强大：EventBus是一个小型库，具有超级容易学习的API。

- 💪 事件和订阅程序继承：在EventBus中，面向对象范式应用于事件和订阅程序类。假设事件类A是B的超类。B类型的已发布事件也将被发布给对A感兴趣的订阅者。

- 🛠️ 可配置：要根据您的需求调整EventBus，您可以使用建造者模式(builder pattern)调整它的行为。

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

- `doc`是库的设计文档、提案、库的使用文档、LLT 用例覆盖率报告
- `src`是库源码目录
- `test`是存放测试用例，包括HLT用例、LLT 用例和UT用例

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
func subscribe(eventName: String, callback: (T)->Unit): Unit
```

##### func unSubscribe

取消订阅事件

```cangjie
func unSubscribe(eventName: String): Unit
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

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/>编译执行

### 编译

```shell
git clone https://gitee.com/HW-PLLab/eventbus.git;
git clone https://gitee.com/HW-PLLab/testJekins.git;
cd eventbus;
cp -r ../testJekins/src/ci_test .;
python3 ci_test/main.py build;

```

### 安装

```shell
# install cjc;
source cangjie/envsetup.sh;
cjc -v;
```

### 运行

```shell
python3 ci_test/main.py test;
```

### 使用说明

#### 订阅发布功能示例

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
from eventbus import eventbus.*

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
    //eventbus.subscribeOnce("eventX", B)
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
from eventbus import eventbus.*

main () {
    let eventbus = EventBus<String>()

    func A(str: String): Unit {
        println("模块A: " + str)
    }
    func B(str: String): Unit {
        println("模块B")
    }

    let str1 = eventbus.subscribeAsync("eventX", A)
    sleep(1000*1000)
    eventbus.waitSyncs()
    eventbus.clear("eventX",str1)
    eventbus.clear("eventB",str1)

    let eventbus2 = EventBus<String>()
    let str2 = eventbus2.subscribeOnceAsync("eventX", B)
    sleep(1000*1000)
    eventbus2.publish(str2, "hello  3")
}

```

执行结果如下：

```shell
模块B
```

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

主要写参与贡献的人以及个人主页链接

[@chinesebear](https://gitee.com/chinesebear)[@Thanksyjj](https://gitee.com/Thanksyjj)[@liyanqing14](https://gitee.com/liyanqing14)