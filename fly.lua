- Roblox飞行脚本1.0版
-- 作者：你的名字
-- 描述：为玩家角色添加飞行功能

if _G.FlyScriptLoaded然后
返回
结束
_G.FlyScriptLoaded = true

本地玩家= game:GetService(“玩家")
local UserInputService = game:GetService(" UserInputService ")
本地运行服务=游戏:获取服务(“运行服务”)

本地玩家=玩家。本地播放器
本地角色=玩家。角色或玩家字符添加:等待()
本地人形=字符:WaitForChild("人形")
local root part = character:wait for child(" HumanoidRootPart ")

-- 飞行配置
本地飞行速度= 50
local isFlying = false
局部身体速度

-- 界面提示
本地函数显示消息(味精)
游戏：获取服务(“初学者GUI”):设置核心("发送通知",{
Title = "飞行系统",
Text = msg，
持续时间= 3
    })
结束

-- 启动飞行
局部函数开始飞行()
如果是飞翔，则返回结束
    
isFlying = true
人形的PlatformStand = true
    
    -- 创建物理控制器
身体速度=实例。新(“车身速度”)
身体速度速度=向量3.new(0，0，0)
身体速度MaxForce = Vector3.new(10000，10000，10000)
身体速度Parent = rootPart
    
showMessage("飞行模式已开启！按F键关闭")
end

-- 停止飞行
局部函数stopFlying()
如果不存在，则返回end
    
isFlying = false
人形的。PlatformStand = false
    
如果身体速度那么
身体速度:摧毁()
车身速度=零
结束
    
    showMessage("飞行模式已关闭！按 F 键开启")
结束

-- 键盘控制
UserInputService。InputBegan:Connect(函数(input，gameProcessed)
如果游戏已处理，则返回end
    
    -- F 键切换飞行
如果输入。KeyCode == Enum。KeyCode.F那么
如果我在撒谎
停止飞行()
其他
开始飞行()
结束
结束
结束)

-- 飞行移动控制
运行服务。心跳:连接(函数()
如果不是飞行或非身体速度，则返回结束
    
局部 方向= Vector3.new(0，0，0)
    
    -- 移动控制
if UserInputService:is keydown(Enum)的键码.w)然后
方向=方向+根部分的cframe .关于视觉向量
终点
if UserInputService:IsKeyDown(Enum)Und dann der schlüssel
方向=方向-根部分的cframe .关于视觉向量
结束
if UserInputService:is keydown(Enum)密码，a)然后
方向=方向-根部分.使用CFrame。右向量
终点
if UserInputService:is keydown(Enum)密码(四)然后
方向=方向+根部分。右向量
结束
if UserInputService:IsKeyDown(Enum .密码。空间)
方向=方向+向量新建(0，1，0)
结束
如果UserInputService:是keydown(枚举)密码。左转)然后
方向=方向+向量新(0，-1，0)
结束
    
    -- 应用速度
如果方向。那么震级> 0
身体速度。速度=方向。单位*飞行速度
其他
体 速 体=向量新建(0，0，0)
结束
结束)

-- 角色重置处理
玩家添加的字符:连接（函数（新的字符)
字符=新字符
人类形=字符:WaitForChild("人类形")
root part = character:wait for child(" HumanoidRootPart ")
停止飞行()
结束)

显示消息
