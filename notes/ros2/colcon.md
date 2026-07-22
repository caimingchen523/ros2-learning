`colcon`: 功能包构建工具，用来编译代码

1.创建一个工作区文件夹
`mkdir colcon_test && cd colcon_test`

2.编译工程
`colcon build`

3.运行自己编的节点
`cd colcon_test`进入刚刚创建的工作空间
 source一下资源 `source install/setup.bash`

4.运行一个订杂志节点（看不到打印）
`ros2 run examples_rclcpp_minimal_subscriber subscriber_member_function`

5.打开新终端，先source再运行一个发行杂志节点
```
source install/setup.bash
ros2 run examples_rclcpp_minimal_publisher publisher_member_function
```

## 常用指令
1.只编译一个包
`colcon test --packages-select YOUR_PKG_NAME`

2.不编译测试单元
`colcon test --packages-select YOUR_PKG_NAME --cmake-args -DBUILD_TESTING`

3.运行编译的包的测试
`colcon test`

>4.允许通过修改`src`下的部分文件来改变install
     *每次调整python脚本时都不必重新build了*
     `colcon build --symlink-install`