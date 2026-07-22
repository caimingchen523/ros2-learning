# 1.参数介绍

## 1.1背景

解决timer_period周期值的设置

## 1.2参数

参数是节点的一个配置值，可以认为参数是一个节点的设置

## 1.3 参数组成部分

参数由键值对（名字和数值）组成

`ros2`支持的参数值类型：
- bool和bool[]
- `int64`和`int64[]`
- `float64`和`float64[]`
- string和string[]
- byte[]

## 1.4体验参数

### 1.4.1运行乌龟模拟器

```
ros2 run turtlesim turtlesim_node
```
another terminal:
```
ros2 run turtlesim turtle_teleop_key
```

### 1.4.2查看节点有哪些参数

```
ros2 param list
```
查看每个参数的信息：
```
ros2 param describe /turtlesim background_b
```

### 1.4.3查看参数值
```
ros2 param get /turtlesim background_b
```

### 1.4.4设置参数
```
ros2 param set <node_name> <parameter_name> <value>
```
```
eg.
ros2 param set /turtlesim background_b 83
```
（暂时修改，不会保存）

### 1.4.5保存参数
```
ros2 param dump <node_name>
```

保存节点数据：
```
ros2 param dump /turtlesim
```
文件被存为`yaml`格式，查看：
```
cat ./turtlesim.yaml
```

### 1.4.6恢复参数值
```
ros2 param load /turtlesim ./turtlesim.yaml 
```

### 1.4.7启动节点时加载参数快照
```
ros2 run <package_name> <executable_name> --ros-args --params-file <file_name>
```

# 2.python玩转参数
## 2.1代码编写
### 2.1.1声明参数
修改`__init__`函数，最后面添加：
```
self.declare_parameter("writer_timer_period",5)
# 声明参数，参数名字，默认值
```
### 2.1.2获取并设置参数
修改`timer_callback`函数，最后面添加：
```
# 回调之后更新回调周期
timer_period=self.get_parameter('writer_timer_period').get_parameter_value().integer_value
# 更新回调周期
self.timer.timer_period_ns=timer_period*(1000*1000*1000)
```
更改参数：
```
 ros2 param set /li4 writer_timer_period 1
```

# 3.C++玩转参数
## 3.1编写代码
### 3.1.1声明参数

在private声明章节单价，默认值为1
```
unsigned int novel_price =1;
```
在构造函数中声明参数
```
this->declare_parameter<std::int64_t>("novel_price",novel_price);
```

### 3.1.2获取并设置参数
在`sell_book_callback`中更新并使用参数
```
this->get_parameter("novel_price",novel_price);
unsigned int num=int(request->money / novel_price);
```
涨价：
```
ros2 param set /stu novel_price 2
```

# 4.Action
## 4.1 背景

- 不能确认服务端接收并处理目标
- 没有反馈（不知道`stu`攒小说进度）
- 不想要了不能通知退款

## 4.2组成部分

- 目标：客户端告诉服务端要做什么，服务端针对目标要有响应，解决了不能确认服务端接收并处理目标问题
- 反馈：服务端告诉客户端此时进度
- 结果：服务端告诉客户端执行结果

>参数由服务构建，Action由话题和服务共同构建（一个action=三个服务+两个话题）
>三个话题：目标传递服务；结果传递服务；取消执行服务
>两个话题：反馈话题；状态话题

## 4.3感受Action

用两个终端启动：
```
ros2 run turtlesim turtlesim_node
```
```
ros2 run turtlesim turtle_teleop_key
```
方向键：topic
绝对旋转：采用Action

## 4.4`CLI`工具

### 4.4.1 action list

获取目前系统的action列表
```
ros2 action list
```
在list后加-t，可看到action类型

### 4.4.2 action info

查看action信息
```
ros2 action info /turtle1/rotate_absolute
```

### 4.4.3 action send_goal

用于发送action请求到服务端

弧度制0°：
```
ros2 action send_goal /turtle1/rotate_absolute turtlesim/action/RotateAbsolute "{theta:0}"
```
看到反馈：最后面加上--feedback
```
ros2 action send_goal /turtle1/rotate_absolute turtlesim/action/RotateAbsolute "{theta:0}" --feedback
```
