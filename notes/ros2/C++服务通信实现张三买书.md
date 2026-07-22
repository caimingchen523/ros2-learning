# 1.服务端实现

## 1.1步骤

1.导入服务接口
2.创建服务端回调函数
3.声明并创建服务器
4.编写回调函数逻辑处理请求

## 1.2代码实现

在package添加依赖
```
<depend>village_interfaces</depend>
```
在`cmakelists`添加依赖`village_interfaces`

```
ament_target_dependencies(stu_node
 rclcpp
 village_interfaces
 std_msgs)
```

代码：
```
#include "village_interfaces/srv/sell_novel.hpp"
```

创建买书请求回调函数
```
void sell_novel_callback(const village_interfaces::srv::SellNovel::Request::SharedPtr request,
                             const village_interfaces::srv::SellNovel::Response::SharedPtr response)
    {

    }
```

引入库
```
#include <queue>
```
在private里定义书库
```
std::queue<std::string> novels_queue;
```
在novel_callback里：
```
novels_queue.push(novels->data);
```
## 死锁

互相等待：卖书服务回调函数等着书库里小说章节数量满足张三需求，接收小说的程序等着这边卖书回调函数结束，好把书放进书库

## 多线程

`ros2`默认单线程

在每次收到服务请求后，单独开一个线程来处理，不影响其他部分

### 回调函数组
`ros2`要使用多线程执行器和回调组来实现多线程，先在`engineerNode`中声明回调组成员变量
```
rclcpp::CallbackGroup::SharedPtr sell_novels_callback_group;
```
声明服务器：
```
rclcpp::Service<village_interfaces::srv::SellNovel>::SharedPtr sell_server;
```
主函数中：
```
rclcpp::executors::MultiThreadedExecutor executor;
    executor.add_node(node);
    executor.spin();
```
public：声明并创建服务器，同时自定义回调组
```
 sell_novels_callback_group=this->create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);

             sell_server=this->create_service<village_interfaces::srv::SellNovel>("sell_novel",
                                                                                    std::bind(&engineerNode::sell_novel_callback,this,_1,_2),
                                                                                    rmw_qos_profile_services_default,
                                                                                    sell_novels_callback_group);
```
买书回调函数：
```
void sell_novel_callback(const village_interfaces::srv::SellNovel::Request::SharedPtr request,
                             const village_interfaces::srv::SellNovel::Response::SharedPtr response)
    {
        RCLCPP_INFO(this->get_logger(),"receive a purchase request,%d",request->money);
        unsigned int num=request->money/(1.0);
        if(num>novels_queue.size())
        {
           RCLCPP_INFO(this->get_logger(),"not enough,queue%d,sell%d",novels_queue.size(),num);
           rclcpp::Rate rate(1);
           while (novels_queue.size()<num)
           {
            RCLCPP_INFO(this->get_logger(),"wait,need%d",num-novels_queue.size());
            rate.sleep();
           }
        }
        RCLCPP_INFO(this->get_logger(),"queue:%d,sell:%d",novels_queue.size(),num);

        for(int i=0;i<(int)num;i++)
        {
            response->novels.push_back(novels_queue.front());
            novels_queue.pop();
        }
    }
```