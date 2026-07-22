客户端发送请求给服务端，服务端可以根据客户端的请求做一些处理，然后返回结果给客户端

*话题没有返回，适用于单向或大量的数据传递。而服务是双向的，客户端发送请求，服务端响应请求*

>注意事项：
- 同一个服务（名称相同 ）有且只能有一个节点来提供
- 同一个服务可以被多个客户端调用

# 启动服务端

打开终端，运行：
```
ros2 run examples_rclpy_minimal_service service
```
这个命令用于运行一个服务节点，这个服务的功能是将两个数字相加

# 使用命令查看服务列表

```
ros2 service list
```

# 手动调用服务

再启动一 个终端
```
ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 5,b: 10}"
```
>注意a：，b: 后的空格


# `ROS2`服务常用命令

## 1.查看服务列表

```
ros2 service list
```

## 2.手动调用服务

```
ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 5,b: 10}"
```

## 3.查看服务接口类型

```
ros2 service type /add_two_ints
```

## 4.查找使用某一接口的服务

```
ros2 service find example_interfaces/srv/AddTwoInts
```

