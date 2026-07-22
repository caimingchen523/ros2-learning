# 创建一个C++功能包
## 1.创建湖师大功能包

```
ros2 pkg create hunnu --build-type ament_cmake --dependencies rclcpp
```
# 2.`POP`方式编写节点

在`src`里创建`hunnu`，在`hunnu`里的`src`创建`stu.cpp`
```
#include "rclcpp/rclcpp.hpp"

int main(int argc,char ** argv)
{
    rclcpp::init(argc,argv);
    auto node = std::make_shared<rclcpp::Node>("stu");
    RCLCPP_INFO(node->get_logger(),"hello");
    rclcpp::spin(node);
    rclcpp::shutdown();

}
```
在`cmakelists`最后添加
```
add_executable(stu_node src/stu.cpp)
ament_target_dependencies(stu_node rclcpp)

install(TARGETS
 stu_node
 DESTINATION lib/${PROJECT_NAME}
)
```
>*`argc` (Argument Count)：代表参数的数量。它是一个整数，记录了你在终端里一共敲了几个词。
   `argv` (Argument Vector)：代表具体的参数内容。它是一个装满字符串的数组，把你敲的每一个词都原封不动地装在里面。

节点模板：
```
#include "rclcpp/rclcpp.hpp"


int main(int argc, char **argv)
{
    // 初始化ROS2
    rclcpp::init(argc, argv);


    // 创建节点
    auto node = std::make_shared<rclcpp::Node>("节点名字");


    // 输出日志
    RCLCPP_INFO(
        node->get_logger(),
        "输出内容"
    );


    // 保持节点运行
    rclcpp::spin(node);


    // 关闭ROS2
    rclcpp::shutdown();


    return 0;
}
```
编译运行：
```
colcon build --packages-select hunnu
source install/setup.bash
ros2 run hunnu stu_node
```
# 3.`OOP`方法编写节点

```
#include "rclcpp/rclcpp.hpp"

class engineerNode: public rclcpp::Node
{
    private:
    
    public:
        engineerNode(std::string name):Node(name)
        {
             RCLCPP_INFO(this->get_logger(),"hello%s",name.c_str());                   
        }
};



int main(int argc,char ** argv)
{
    rclcpp::init(argc,argv);
    auto node = std::make_shared<engineerNode>("stu");
    rclcpp::spin(node);
    rclcpp::shutdown();

}
```
模板：
```
#include "rclcpp/rclcpp.hpp"


class MyNode : public rclcpp::Node
{

private:

    // 私有变量
    // publisher
    // subscriber
    // timer


public:

    // 构造函数
    MyNode(std::string name)
    : Node(name)
    {

        RCLCPP_INFO(
            this->get_logger(),
            "node started"
        );

    }

};


int main(int argc,char **argv)
{

    rclcpp::init(argc,argv);


    auto node =
    std::make_shared<MyNode>("节点名字");


    rclcpp::spin(node);


    rclcpp::shutdown();

}
```
## 来自Gemini的解释
 
### 🛠️ 第一部分：引入工具箱

- **`#include "rclcpp/rclcpp.hpp"`**
    
    - **干什么**：引入 `ROS` 2 的 C++ 专属核心工具箱 。
    - 
### 🧬 第二部分：画定制版图纸（定义类与继承）

这里是你设计了一个名为 `engineerNode`（工程师节点）的新兵种。

- **`class engineerNode: public rclcpp::Node`**
    
    - **干什么**：设计新图纸。`class` 表示定义一个类；`engineerNode` 是你给新兵种起的名字；`: public rclcpp::Node` 表示**继承**自` ROS `2 官方提供的通用节点图纸（`rclcpp::Node`）。
        
    - **语法模板**：`class 你的类名 : public 父类名`
- **`private:` 与 `public:`**
    
    - **干什么**：访问权限控制。`private` 下面的东西是私有的，相当于金库，只有类内部能用；`public` 下面的东西是对外的公开接口，别人可以调用 。这里你的 `private` 暂时是空的，以后可以在里面放雷达数据、私有变量等。
        
- **`engineerNode(std::string name):Node(name)`**
    
    - **干什么**：这是这个类的**构造函数**（出厂设置）。
        
    - `std::string name`：要求外面在造这个小兵时，必须传进一个字符串名字。
        
    - `:Node(name)`：这是最关键的！把它收到的名字，直接转手交给“父类（官方系统）”去完成登记造册。如果不加这句，ROS 系统不承认你的节点。
        
    - **什么时候写**：在类里面定义初始化规则时必写。
        
- **`{ RCLCPP_INFO(this->get_logger(),"hello%s",name.c_str()); }`**
    
    - **干什么**：构造函数里的具体动作。只要这个小兵一出生，就会执行大括号里的代码。
        
    - `this->get_logger()`：`this` 代表“小兵自己”，拿起自己的大喇叭 。
        
    - `name.c_str()`：把 C++ 标准的 `std::string` 名字，转换成底层的 C 语言风格字符串（`.c_str()`）。因为 `RCLCPP_INFO` 这个大喇叭比较老派，它只认识 C 风格的字符串填空。
        

### ⚙️ 第三部分：主控室开机造人（主函数）

图纸画好了，接下来要在 `main` 房间里通电开机了。

- **`int main(int argc,char ** argv)`**
    
    - **干什么**：程序的总开关、主控室。计算机永远从这里开始往下执行 。接收终端里敲入的附带指令 。
        
- **`rclcpp::init(argc,argv);`**
    
    - **干什么**：通电开机！唤醒底层的 ROS 2 系统，把终端参数传给它识别 。写任何 ROS 2 程序的必经之路。
        
- **`auto node = std::make_shared<engineerNode>("stu");`**
    
    - **干什么**：诞生定制小兵！这里用到了智能指针 `std::make_shared`，去内存里照着你刚刚画的 `engineerNode` 图纸，真正创造出一个实体小兵，并给他起名叫 `"stu"` 。
        
    - **细节**：一旦这句话执行，就会触发上面的“构造函数”，终端就会打印出 `hello stu`。
        
- **`rclcpp::spin(node);`**
    
    - **干什么**：把名叫 stu 的定制节点按在这里待命，不让程序瞬间结束，直到你按 Ctrl + C 。
        
- **`rclcpp::shutdown();`**
    
    - **干什么**：断电下班。安全切断与 `ROS` 2 系统的连接，释放电源和内存 。
        

