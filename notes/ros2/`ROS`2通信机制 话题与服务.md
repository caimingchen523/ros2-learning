# `ROS`2话题

 topic通信模型是一种发布订阅模型
## 1.话题的发布订阅模型

 两个节点通过话题来相互通信
 可以1对n，n对1，n对n
 
## 2.规则

-  话题名字是关键，发布订阅接口类型要相同，发布的是字符串，接受也要用字符串
-  同一个人（节点）可以订阅多个话题/发布多个话题
- 同一个话题可以有多个发布者

## 3.相关工具

### `RQT`工具之`rqt——graph`

运行过程中，可以通过命令看到节点和节点之间的数据关系

依次打开三个终端：
分别输入：
```
ros2 run demo_nodes_py listener
```
```
ros2 run demo_nodes_cpp talker
```
```
rqt_graph
```

### 命令行界面`CLI`工具

- 查看topic：
```
ros2 topic -h
```
- 返回系统中当前活动的所有主题的列表
```
ros2 topic list
```
- `ros2 topic list -t`增加消息类型
```
ros2 topic list -t
```
- 打印实时话题内容
```
ros2 topic echo /chatter
```
- 查看主题信息
```
ros2 topic info /chatter
```
- 查看消息类型
```
ros2 interface show std_msgs/msg/String
```
- 手动发布命令
```
ros2 topic pub /chatter std_msgs/msg/String "{data: 'petrichor'}"
```
>==data冒号的后面一定要跟空格==

## 4.编写发布者代码
 
 1.导入消息类型
 2.声明并创建发布者
 3.编写发布逻辑发布数据

```
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class WriterNode(Node):
    def __init__(self,name):
        super().__init__(name)
        self.get_logger().info("hello%s." % name)
        self.pub_novel=self.create_publisher(String,"clever_girl",10)
        self.count=0
        self.timer_period=5
        self.timer=self.create_timer(self.timer_period,self.timer_callback)
        
    def timer_callback(self):
        pass
        msg=String()
        msg.data="the %d time she got full score"%(self.count)
        self.pub_novel.publish(msg)
        self.get_logger().info("published a new chapter:%s"%msg.data)
        self.count+=1

def main(args=None):
    rclpy.init(args=args)
    li4_node=WriterNode("li4")
    rclpy.spin(li4_node)
    rclpy.shutdown()

```
### Gemini老师详解

#### 创建工作空间  🛠️ 第一部分：装备大喇叭与上发条（初始化设置）

- **`self.pub_novel=self.create_publisher(String,"clever_girl",10)`**
    
    - `self`：指代这个节点（小兵）自己。
        
    - `pub_novel`：你给这个大喇叭起的名字（变量名），意思是“小说发布者”。
        
    - `create_publisher`：`ROS` 2 官方提供的自带技能，意思是“创造一个发布者（大喇叭）”。
        
    - `String`：规定这个大喇叭只能广播“纯文本字符串”类型的数据。
        
    - `"clever_girl"`：**话题名称（Topic）**。这就像是广播频道的名字，系统里其他的机器人只要调到这个频道，就能听到你的喊话。
        
    - `10`：**队列长度（`QoS`）**。相当于大喇叭的缓存区大小，如果网络卡了，最多保留最新产生的 10 条消息排队发送，多余的就丢弃。
        
- **`self.count=0`**
    
    - 给小兵准备一个随身携带的记事本（变量），记录它一共广播了多少次，初始值设为 0。
        
- **`self.timer_period=5`**
    
    - 设定闹钟的间隔时间，单位是秒。这里设为 5 秒。
        
- **`self.timer=self.create_timer(self.timer_period,self.timer_callback)`**
    
    - `create_timer`：`ROS` 2 的定时器技能。意思是给小兵上一个永远不停的发条：“每隔 `timer_period`（5秒）的时间，就去强制执行一次 `timer_callback` 这个函数里的动作”。
        

#### ⚙️ 第二部分：闹钟响了干什么（定时回调函数）

这里定义了小兵每隔 5 秒钟被叫醒后，具体要执行的一系列动作。

- **`def timer_callback(self):`**
    
    - 定义一个专属的函数房间，名字叫 `timer_callback`。上面那个定时器每隔 5 秒就会把程序踢进这个房间里走一圈。
        
- **`pass`**
    
    - 这是 Python 里的“占位符”，意思是“什么都不做”。这里通常是你平时写代码占位置留下的，可以直接删掉，完全不影响程序运行。
        
- **`msg=String()`**
    
    - 拿出一张名叫 `msg` 的空白信纸（实例化一个 `String` 类型的消息实体对象），准备往上面写内容。
        
- **`msg.data="the %d time she got full score"%(self.count)`**
    
    - `msg.data`：指向信纸上专门用来写字的空白处。
        
    - `"..." % (self.count)`：这是一种字符串填空游戏。`%d` 是一个代表整数的空位，后面的 `% (self.count)` 会把当前记事本上的数字填进去。如果 `count` 是 0，信纸上写的内容就是 "the 0 time she got full score"。
        
- **`self.pub_novel.publish(msg)`**
    
    - **最核心的动作！** 小兵拿起名叫 `pub_novel` 的大喇叭，把刚才写好的信纸 `msg` 塞进去，通过频道广播给整个 ROS 2 网络！
        
- **`self.get_logger().info("published a new chapter:%s"%msg.data)`**
    
    - 小兵用正常的音量（INFO 级别）在你的黑色终端屏幕上打印一行字 。这句话是专门给你（开发者）看的，方便你确认它刚才确实把消息发出去了 。
        
- **`self.count+=1`**
    
    - 广播完毕后，把随身记事本上的数字加 1。这样等下一个 5 秒钟闹钟再响的时候，填进信纸里的数字就会变成 1、2、3，依次递增。

## 5.编写订阅话题

### 5.1代码编写

1.导入订阅的话题接口类型
2.创建订阅回调函数
3.声明并创建订阅者
4.编写订阅回调处理逻辑

```
import rclpy
from rclpy.node import Node
from std_msgs.msg import String,UInt32

class WriterNode(Node):
    def __init__(self,name):
        super().__init__(name)
        self.get_logger().info("hello%s." % name)
        self.pub_novel=self.create_publisher(String,"clever_girl",10)
        self.count=0
        self.account = 0
        self.timer_period=5
        self.timer=self.create_timer(self.timer_period,self.timer_callback)

        self.sub_money=self.create_subscription(UInt32,"clever_girl_money",self.recv_money_callback,10)
        
    def timer_callback(self):
        pass
        msg=String()
        msg.data="the %d time she got full score"%(self.count)
        self.pub_novel.publish(msg)
        self.get_logger().info("published a new chapter:%s"%msg.data)
        self.count+=1

    def recv_money_callback(self,money):
        self.account+=money.data
        self.get_logger().info("received%d ,now has %d"%(money.data,self.account))

def main(args=None):
    rclpy.init(args=args)
    li4_node=WriterNode("li4")
    rclpy.spin(li4_node)
    rclpy.shutdown()
```
#### Gemini解答

##### 📥 第一步：准备好收钱的“信纸包”（导入消息类型）

- **`from std_msgs.msg import String, UInt32`**
    
    - **干什么**：你在原来只有 `String`（纯文本）的基础上，多拿了一种叫 `UInt32` 的官方信纸。
        
    - **是什么意思**：`UInt32` 代表“无符号 32 位整数（Unsigned Integer 32）”。大白话来说，就是**只能填入零和正整数**的数据类型。既然是收钱（打赏），自然不能是负数或者小数，用这个类型非常严谨！
        

##### 👂 第二步：给小兵装上“顺风耳”（初始化订阅者）

- **`self.sub_money = self.create_subscription(UInt32, "clever_girl_money", self.recv_money_callback, 10)`**
    
    - `self.sub_money`：你给这个“顺风耳”起的名字（变量名），意思是“收钱订阅者”。
        
    - `create_subscription`：ROS 2 官方自带的技能，意思是“创造一个订阅者”。
        
    - `UInt32`：规定这个顺风耳只能接收正整数类型的数据。如果别人发了个字符串过来，系统会自动拒收。
        
    - `"clever_girl_money"`：**话题名称（频道名称）**。小兵会死死盯住这个频道，网络里谁往这个频道里发钱，它都能收到。
        
    - `self.recv_money_callback`：**回调函数绑定**。这是告诉小兵：“一旦在这个频道里听到消息，千万别愣着，立刻去执行 `recv_money_callback` 这个函数里的动作！”
        
    - `10`：**队列长度（QoS）**。相当于小兵手里的排队号码牌。如果短时间内打赏的人太多，小兵处理不过来，最多允许 10 笔钱排队等待处理，多出来的就只能遗憾丢弃了。
        

##### ⚙️ 第三步：听到消息后干什么（定义回调函数）

这里定义了小兵每次听到 `"clever_girl_money"` 频道有动静时，具体要执行的连贯动作。这也是订阅者最核心的灵魂所在。

- **`def recv_money_callback(self, money):`**
    
    - 定义一个专属的房间。只要顺风耳听到消息，程序就会自动跳进这个房间。
        
    - `money`：**这是系统自动塞进来的参数**。它是一封已经写好金额的 `UInt32` 信纸实体。刚才谁在频道里发了多少钱，现在就装在这个变量里。
        
- **`self.account += money.data`**
    
    - `money.data`：拆开信纸，读取里面的具体数字（比如 50）。
        
    - `+=`：把它累加到小兵自己的随身账户（`self.account`）里。
        
- **`self.get_logger().info("received%d ,now has %d" % (money.data, self.account))`**
    
    - 小兵拿起大喇叭，在你的黑色终端屏幕上打印一行字，向你汇报战况。
        
    - 这里用了两个 `%d` 整数填空。第一个空填入刚收到的钱（`money.data`），第二个空填入现在的账户总额（`self.account`）。
        
    - 实际运行效果就像这样：`received 50, now has 50`。
