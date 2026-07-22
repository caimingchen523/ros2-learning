# 1.订阅话题

## 1.1编写

- 创建话题订阅者能力，用于拿到数据
```
rclcpp::Subscription<std_msgs::msg::String>::SharedPtr sub_;
```
```
sub_=this->create_subscription<std_msgs::msg::String>("clever_girl",10,std::bind(&engineerNode::topic_callback,this,_1));
```
- 创建一个话题发布者的能力，用于给李四送稿费
```
rclcpp::Publisher<std_msgs::msg::UInt32>::SharedPtr pub_;
```
```
pub_=this->create_publisher<std_msgs::msg::UInt32>("clever_girl_money",10)
```
- 获取日志打印器的能力
```
RCLCPP_INFO(this->get_logger(),"hello")
```

## 1.2代码实现

创建话题订阅者的一般流程：
- 导入订阅的话题接口类型
- 创建订阅回调函数
- 声明并创建订阅者
- 编写订阅回调处理逻辑

```
#include "rclcpp/rclcpp.hpp"
//1.import message type: std_msgs/msg/String
#include "std_msgs/msg/string.hpp"

using std::placeholders::_1;
using std::placeholders::_2;

class engineerNode: public rclcpp::Node
{
    private:
    //3.Declare Subscriber
    rclcpp::Subscription<std_msgs::msg::String>::SharedPtr sub_novel;
    //2.create callback funnction
    void novel_callback(const std_msgs::msg::String::SharedPtr novels)
    {
        //4.write callback logic
        RCLCPP_INFO(this->get_logger(),"read%s",novels->data.c_str());
    }

    public:
        engineerNode(std::string name):Node(name)
        {
             RCLCPP_INFO(this->get_logger(),"hello%s",name.c_str());  
             //3. create subscriber
             sub_novel=this->create_subscription<std_msgs::msg::String>("clever_girl",10,std::bind(&engineerNode::novel_callback,this,_1));                 
        }
};
```
>注意 由于include了msgs，也要在`cmakelists`里添加
>```
>find_package(std_msgs REQUIRED)
>
>ament_target_dependencies(
    stu_node
    rclcpp
    std_msgs
)

  在package里添加：
  <depend>std_msgs</depend>
>```

代码逻辑：
创建一个 `ROS`2 节点 → 创建一个订阅者 → 监听某个话题 → 收到消息 → 自动调用回调函数 → 处理消息

具体解释：
>```
>using std::placeholders::_1;
>把std::placeholders::_1简化成_1
>  
>  sub_novel=this->create_subscription<std_msgs::msg::String>(
    "clever_girl",
    10,
    std::bind(
        &engineerNode::novel_callback,
        this,
        _1
    )
    );
     创建一个订阅者，监听 clever_girl 话题，收到String消息后调用novel_callback
     this->create_subscription<消息类型>：创建一个订阅者，接收什么消息
      std::bind(...)收到消息执行哪个函数
      std::bind(
    &类名::函数名,
    对象,
    参数占位符
     )
>```

模板：
```
class NodeName : public rclcpp::Node
{

private:

    //1.声明订阅者
    rclcpp::Subscription<消息类型>::SharedPtr sub_name;


    //2.callback函数
    void callback(
        const 消息类型::SharedPtr msg
    )
    {

        //处理收到的数据

    }


public:

    //3.构造函数
    NodeName(std::string name)
    :Node(name)
    {

        //4.创建订阅者
        sub_name =
        this->create_subscription<消息类型>(
            "topic名字",
            10,
            std::bind(
                &NodeName::callback,
                this,
                _1
            )
        );

    }

};
```

python模板：
```
# 1. 导入ROS2相关库
import rclpy
from rclpy.node import Node

# 2. 导入消息类型
from std_msgs.msg import String


# 3. 创建节点类
class NodeName(Node):

    # 4. 构造函数
    def __init__(self, name):

        # 初始化父类Node
        super().__init__(name)


        # 5. 创建订阅者
        self.sub_name = self.create_subscription(
            MessageType,          # 消息类型
            "topic_name",         # 话题名字
            self.callback_name,    # 回调函数
            10                    # 队列长度
        )


    # 6. 创建回调函数
    def callback_name(self, msg):

        # 7. 获取消息数据
        data = msg.data


        # 8. 编写收到消息后的逻辑
        self.get_logger().info(
            "received: %s" % data
        )



# 9. 主函数
def main(args=None):

    # 初始化ROS2
    rclpy.init(args=args)


    # 创建节点对象
    node = NodeName("node_name")


    # 循环等待消息
    rclpy.spin(node)


    # 关闭ROS2
    rclpy.shutdown()



# 10. 程序入口
if __name__ == '__main__':
    main()
```
# 2.发布稿费

创建发布者
```
pub_=this->create_publisher<std_msgs::msg::UInt32>("clever_girl_money",10);
```

完成代码：
```
#include "rclcpp/rclcpp.hpp"
//1.import message type: std_msgs/msg/String
#include "std_msgs/msg/string.hpp"
//1)Import the publisher's message interface type
#include "std_msgs/msg/u_int32.hpp"

using std::placeholders::_1;
using std::placeholders::_2;

class engineerNode: public rclcpp::Node
{
    private:
    //3.Declare Subscriber
    rclcpp::Subscription<std_msgs::msg::String>::SharedPtr sub_novel;
    //2)declare topic publisher
    rclcpp::Publisher<std_msgs::msg::UInt32>::SharedPtr pub_money;

    //2.create callback funnction
    void novel_callback(const std_msgs::msg::String::SharedPtr novels)
    {
        //3)write publish logic
        std_msgs::msg::UInt32 money;
        money.data=10;
        //publish money
        pub_money->publish(money);

        //4.write callback logic
        RCLCPP_INFO(this->get_logger(),"read%s",novels->data.c_str());
    }

    public:
        engineerNode(std::string name):Node(name)
        {
             RCLCPP_INFO(this->get_logger(),"hello%s",name.c_str());  
             //3. create subscriber
             sub_novel=this->create_subscription<std_msgs::msg::String>("clever_girl",10,std::bind(&engineerNode::novel_callback,this,_1));   
             //create topic publisher     
             pub_money=this->create_publisher<std_msgs::msg::UInt32>("clever_girl_money",10);         
        }
};



int main(int argc,char ** argv)
{
    rclcpp::init(argc,argv);
    auto node = std::make_shared<engineerNode>("stu");
    rclcpp::spin(node);
    rclcpp::shutdown();
    return 0;
}
```


```
rqt_graph
```
![[Pasted image 20260718164705.png]]