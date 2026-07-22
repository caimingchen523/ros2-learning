# 1.节点管理之launch文件

允许我们同时启动和配置多个包含`ROS2`节点的可执行文件

# 2.编写launch文件

三种方法：`python xml yaml`

使用launch同时启动李四和`stu`节点：

## 2.1创建文件

在`village_li`和`hunnu`目录下创建launch文件夹

## 2.2编写文件

在`village_li`目录下创建`village.launch.py`文件。需要导入两个库：`LaunchDescription`：描述launch文件内容,`Node`:声明节点所在的位置

>launch 文件夹必须与 `setup.py` 在同一层级

```
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    li4_node=Node(package="village_li",executable="li4_node")
    stu_node=Node(package="hunnu",executable="stu_node")

    launch_d=LaunchDescription([li4_node,stu_node])
    return launch_d
```

修改`setup.py`将`launch`文件拷贝到安装目录
```
from glob import glob
import os
```
  在setup的data_files里的最后添加
  ```
  (os.path.join('share',package_name,'launch'),glob('launch/*.launch.py')),
  ```

## 2.3`cmake`编译类型功能包的launch文件安装

在`cmakelists`添加：
```
install(DIRECTORY launch
  DESTINATION share/${PROJECT_NAME}
  )
```

## 2.4 修改参数

添加至`li4_node=Node()`的括号里最后面
```
parameters=[{'writer_timer_period':1}]
```


# 2.时光记录仪之`rosbag2`

用于记录话题的数据

## 2.1常用指令

记录某一个话题
```
ros2 bag record /clever_girl
```
（较新版本的`ros2`推荐这样写：
```
ros2 bag record --topics /clever_girl
```
记录多个话题数据
```
ros2 bag record topic-name1 topic-name2
```
记录所有话题
```
ros2 bag record -a
```
其他：
`-o name`自定义输出文件的名字
```
ros2 bag record -o file-name topic-name
```

播放话题数据
```
ros2 bag play file-name
```
查看数据
```
ros2 topic echo /clever_girl
```
倍速播放`-r`
```
ros2 bag play file-name -r 10
```
>-r 10 十倍速

循环播放`-l`
```
ros2 bag play file-name -l
```
播放单个话题
```
ros2 bag play file-name --topics /clever_girl
```

# 3.`RQT`工具

`RQT是GUI框架`，通过插件方式实现各种各样的界面工具

# 4.`RVIZ2`

数据可视化工具

# 5.`Gazebo`

用于模拟真实环境生产数据
是一个独立的应用程序，可独立于`ROS2`使用
`Gazebo`与`ROS`版本的集成通过`gazebo_ros_pkgs`的包完成

## 5.1安装gazebo
`jazzy版本`
```
# 1. 刷新软件源列表
sudo apt update

# 2. 安装 ROS 2 Jazzy 与 Gazebo 的桥接和仿真软件
sudo apt install ros-jazzy-ros-gz
```
`ROS 2 Humble (Ubuntu 22.04)版本`
```
# 1. 刷新软件源
sudo apt update

# 2. 安装 ROS 2 Humble 官方适配的 Gazebo 功能包
sudo apt install ros-humble-ros-gz

# (可选) 如果一定要安装旧版 Gazebo 经典版，包名是 gazebo 纯字母：
sudo apt install gazebo ros-humble-gazebo-ros-pkgs
```
