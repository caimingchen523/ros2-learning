# 1.编写一个python服务

服务端：
1.导入服务接口
2.创建服务端回调函数
3.声明并创建服务器
4.编写回调函数逻辑处理请求

# 2.编写服务端李四代码

## 2.1导入服务接口

在`package.xml`中添加：
```
<depend>village_interfaces</depend>
```

在`li4.py`中：
```
from village_interfaces.srv import BorrowMoney
```
## 2.2创建服务端回调函数

```
def borrow_money_callback(self,request,response):
```

## 2.3声明并创建服务端
```
self.borrow_server=self.create_service(BorrowMoney,"borrow_money",self.borrow_money_callback)
```

## 2.4编写回调函数逻辑处理请求
```
def borrow_money_callback(self,request,response):
        self.get_logger().info("received borrow money request from %s,account money:%d " %(request.name,self.account))
        if request.money<=self.account*0.1:
            response.success = True
            response.money=request.money
            self.account=self.account-request.money
            self.get_logger().info("successful,borrow%d,remain%d" %(response.money,self.account))
        else:
            response.success=False
            response.money=0
            self.get_logger.info("sorry")
        return response
```

## 2.5 初始化account
```
self.account=80
```

# 3.编写客户端代码

步骤：
1.导入服务接口
2.创建请求结果接收回调函数
3.声明并创建客户端
4.编写结果接收逻辑
5.调用客户端发送请求

## 4.1导入服务接口

因为李三李四在同一个包所以不需要再次修改`package.xml`

```
from village_interfaces.srv import BorrowMoney
```

## 4.2创建请求结果接收回调函数

```
def borrow_response_callback(self,response):
        result=response.result()
        if result.success:
            self.get_logger().info("borrowed%d" %result.money)
        else:
            self.get_logger().info("unhappy")
```

## 4.3声明并创建客户端

```
self.borrow_client=self.create_client(BorrowMoney,"borrow_money") 
```

## 4.4调用客户端发送请求

```
  def borrow_money_eat(self,money=10):
        self.get_logger().info("borrow %d"% money)
        while not self.borrow_client.wait_for_service(1.0):
            self.get_logger().warn("not online")
        request=BorrowMoney.Request()
        request.name=self.get_name()
        request.money=money

        self.borrow_client.call_async(request).add_done_callback(self.borrow_response_callback)
```
>```
>call_async(request)发服务请求，不等结果
>add_done_callback()结果回来后执行该函数
>```