# 工作空间&功能包
## 1.创建工作空间
```
mkdir -p town_ws/src
cd town_ws/src
```
## 2.创建功能包
```
ros2 pkg create village_li --build-type ament_python --dependencies rclpy
```
>`pkg create 创建包
>`--build-type 指定包的编译类型 三个选项：ament_python ament_cmake cmake(如果build-type 啥也不写回默认ament_cmake)
>`dependencies 指的是功能包的依赖 rclpy是ros2的python客户端接口

## 3.创建节点文件
在`village_li`文件右击新建文件`li4.py

# 使用非`OOP`方法编写节点
## 1.编写程序
1.导入库文件
2.初始化客户端库
3.新建节点
4.spin循环节点
5.关闭客户端库

```
import rclpy
from rclpy.node import Node


def main(args=None):
    rclpy.init(args=args)
    li4_node=Node("li4")
    li4_node.get_logger().info("Hello I'm li4")
    rclpy.spin(li4_node)
    rclpy.shutdown()
```
`setup.py:
```
 'li4_node=village_li.li4:main'
```

# `OOP`
 面向过程 `POP
 面向对象 `OOP
 函数式思想 `FP

对象=属性+行为

## 1.类与对象（抽象与具体）

`eg.`你家的美的冰箱是对象，冰箱是类

## 2.封装、继承与多态

封装：将属性和行为封装在一起
继承：顾名思义
多态：`eg.`一个鱼类可以有多种不同类型，即为多态


# 使用`OOP`的方法编写节点

```
import rclpy
from rclpy.node import Node

class WriterNode(Node):
    def __init__(self,name):
        super().__init__(name)
        self.get_logger().info("hello%s." % name)

def main(args=None):
    rclpy.init(args=args)
    li4_node=WriterNode("li4")
    rclpy.spin(li4_node)
    rclpy.shutdown()
```

## 来自Gemini的代码详解
>
### 🛠️ 第一阶段：准备工具包（拿图纸）

- **`import rclpy`**
    
    - **什么意思**：召唤“专属翻译官” 。rclpy 是 ROS 2 的 Python 接口。
        
    - **什么时候写**：写任何 ROS 2 Python 程序的第一行必须写它。它告诉系统：“把 ROS 2 的基本工具包给我拿过来。”
        
- **`from rclpy.node import Node`**
    
    - **什么意思**：在工具箱里找特定图纸 。
        
    - **什么时候写**：当你需要造一个“细胞（节点）”时写。意思是：“从 rclpy 工具包里，专门把官方提供的通用节点图纸（Node）拿出来放在手边。”
        

### 🧬 第二阶段：画你自己的定制图纸（定义类）

这里是你自己设计了一个叫 `WriterNode` 的新兵种。

- **`class WriterNode(Node):`**
    
    - **什么意思**：`class` 在 Python 里代表“类（图纸）”。这句话的意思是：我要设计一张名叫 `WriterNode` 的新图纸，并且它是**继承**自官方的 `Node` 图纸的 。这就像“儿子继承父亲”，这个新兵种天生就拥有官方节点的所有能力。
        
    - **什么时候写**：当你想把机器人的某个具体功能（比如控制摄像头、控制底盘）封装成一个独立模块时写。
        
- **`def __init__(self, name):`**
    
    - **什么意思**：这是这块图纸的“出厂设置（初始化函数）” 。每次根据这块图纸造新兵时，这句话最先自动运行。`self` 代表“这个小兵自己”，`name` 是给小兵起名字的参数。
        
- **`super().__init__(name)`**
    
    - **什么意思**：`super()` 代表“父类（官方老图纸）”。这句话非常关键，意思是：“叫醒底层的 ROS 2 系统，把我收到的名字（name）交给底层的官方系统去登记造册。”如果不写这句，ROS 系统根本不承认你这个节点。
        
- **`self.get_logger().info("hello%s." % name)`**
    
    - **什么意思**：小兵开口说话 。
        
        - `self`：代表小兵自己。
            
        - `.get_logger().info(...)`：拿起大喇叭用正常音量广播 。
            
        - `"hello%s." % name`：这是一种填空题写法。`%s` 是一个空位，后面的 `% name` 会把小兵的名字填进这个空位里。如果名字是 "li4"，屏幕上就会打印 `hello li4.`。
            

### ⚙️ 第三阶段：流水线开机（主函数执行）

图纸画好了，接下来要在主控室（main）里按开关造人了。

- **`def main(args=None):`**
    
    - **什么意思**：定义一个总开关（主函数） 。以后的开机动作都打包放在这个房间里。
        
- **`rclpy.init(args=args)`**
    
    - **什么意思**：通电开机！唤醒底层的 ROS 2 系统，让它做好准备 。
        
    - **什么时候写**：`main` 房间里的第一步，永远是这句。
        
- **`li4_node=WriterNode("li4")`**
    
    - **什么意思**：诞生小兵！按照你上面刚画好的 `WriterNode` 定制图纸，真正创造出一个实体小兵，并给他起名叫 `"li4"`。
        
- **`rclpy.spin(li4_node)`**
    
    - **什么意思**：不许死，一直活着！计算机速度极快，如果没有这句话，小兵喊完 hello 瞬间就程序结束了。`spin`（旋转）会把 `li4_node` 按在这里一直待命，直到你按 `Ctrl + C` 终止 。
        
    - **什么时候写**：写在小兵造出来之后、系统关机之前。
        
- **`rclpy.shutdown()`**
    
    - **什么意思**：断电下班！当你按了 `Ctrl + C` 打断程序后，这行代码负责打扫战场，安全切断电源 。
        






 
