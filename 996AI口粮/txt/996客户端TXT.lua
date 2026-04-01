介绍
功能：TXT部分功能界面使用编辑器创建，实现界面在前端管理
优点：实现界面可视化管理；界面操作可能更流畅；主要针对不会Lua用户
所有的界面编辑都是可视化操作
新增编辑器快捷键F12
用法思路：

服务器变量通过M2 [其他设置] 推送到客户端
客户端通过可视化去填写服务器变量，达到自动生成代码的目的
变量类型

   客户端格式 服务器变量类型            名字
  $(<H>, 变量名)     HUMAN            HUMAN(私有变量)
  $(<G>, 变量名)     GOLBAL            GOLBAL(全局变量)
  $(<U>, 变量名)     GUILD            GUILD(行会变量)
  $(<N>, 变量名)     NATION            NATION(国家变量)
  $(<O>, 变量名)     其他类型        N1, T1, U3, S6, S$XXX, N$XXX
  $<T_变量名>          表         ^ index1, index2, ... ^
  $<V_变量名>          表         { conten1, conten2, ... }
NPC面板
普通面板

TXT如何打开前端界面
TXT打开前端界面

语法：SENDCUSTMSG 9999 界面参数

界面参数

字段名字	必选	类型	描述
GUI_ID	否	string	界面唯一ID
只有关闭所有界面时可以不传值
exportID	否	string	编辑器导出的文件名路径
只有关闭所有界面时可以不传值
GUIExport文件里面路径
page	否	int	多面板打开的页签ID
默认打开第一个
close	否	bool	是否关闭界面
GUI_ID传值时只关闭当前
否则关闭所有
showType	否	int	界面打开方式（1~6）
hideMain	否	bool	是否隐藏主界面
hideLast	否	bool	是否隐藏上一个界面
needVoice	否	bool	是否有音效
escClose	否	bool	是否按键盘ESC关闭界面
isRevmsg	否	bool	是否pc鼠标经过吞噬/触摸吞噬，默认true
npcID	否	int	绑定的NPCID
param	否	int	窗口创建层 0主界面层 1普通面板层 2通知层 默认1
[仅普通面板时 hideMain、hideLast、escClose参数生效]
例子

  关闭所有界面
  SENDCUSTMSG 9999 {"close":"true"}

  只关闭当前界面
  SENDCUSTMSG 9999 {"close":"true","GUI_ID":"Npc界面"}

  打开界面
  -- "GUIExport/npcs/npc_1.lua"
  SENDCUSTMSG 9999 {"GUI_ID":"Npc界面","exportID":"npcs/npc_1"}

  界面更新
  SENDCUSTMSG 9999 {"GUI_ID":"Npc界面","exportID":"npcs/npc_1"}
* 重复打开同一个界面被视为更新界面
客户端工具
客户端自带工具(UI编辑、模型特效查看、面板编辑)
登录游戏界面进行快捷键呼出：

CTRL+F4 UI界面

CTRL+F10 面板脚本可视化编辑

CTRL+F11 面板脚本可视化编辑

设置头盔分体
操作方式：CTRL+F10—角色装备—(点击左下方切换)

下方所有选项可见性进行勾选

头盔点击框 :Panel_1#Panel_pos4
头盔背景框:Panel_1#Panel_pos4#Image_icon
头盔位显示位置调整框:Panel_1#Node_4

设置斗笠分体
操作方式：CTRL+F10—角色装备—(点击左下方切换)

下方所有选项可见性进行勾选

斗笠点击框 :Panel_1#Panel_pos13
斗笠背景框:Panel_1#Panel_pos13#Image_icon
斗笠位显示位置调整框:Panel_1#Node_13

以上操作点击角色面板中的容器框选择对应的位置ID进行拖动到指定位置即可！

移动端资源结构图
移动端_客户端资源结构图：

初次运行客户端讲在目录中自动生成DEV文件夹，所有自定义素材及资源请放置在DEV目录中。

DEV目录等同于mod_fgcq\stab目录（注：DEV\scripts文件目录为读取表配置及前端LUA脚本目录与\mod_fgcq\stab\scripts不同，请不要将\mod_fgcq\stab\scripts复制到DEV下）

DEV(scripts目录)

客户端资源说明
客户端资源说明
初次运行客户端讲在目录中自动生成DEV文件夹，所有自定义素材及资源请放置在DEV目录中。
DEV目录等同于mod_fgcq\stab目录

mod_fgcq\stab\anim\effect 特效资源目录
mod_fgcq\stab\anim\player 角色装备外观目录
mod_fgcq\stab\anim\weapon 武器外观目录
mod_fgcq\stab\anim\hair 头发外观目录

mod_fgcq\stab\scene\map 客户端地图目录


规则说明:
item\item_0 官方背包资源从0开始
item_ground\item_ground_0 官方地面资源从0开始
player_show\player_show_0 官方内观资源从0开始
;——————————————————————————————————————————————
item\item_1———item\item_9 扩展背包资源 从10000开始
item_ground\item_ground_1———item_ground\item_ground_9 扩展地面资源 从10000开始
player_showplayer_show_1———player_show\player_show_9 扩展内观资源 从10000开始


mod_fgcq\stab\res\item\item_0 官方物品背包物品目录
mod_fgcq\stab\res\item\item_1 自定义背包物品目录 10000开始 对应装备表和物品表 对应GOM引擎的 Items.pak
注意 没特殊需求 地图上展示 可以通用一个目录下的资源就可以了

mod_fgcq\stab\res\player_show\player_show_0 官方角色栏内观目录
mod_fgcq\stab\res\player_show\player_show_1 自定义角色栏内观目录 对应GOM引擎的 StateItem1.pak
注意 该目录下 只需要放置 武器 衣服 头盔 的角色栏内观即可

mod_fgcq\stab\res\custom 自定义资源目录 当前目录放置 各种自定义美术资源 比如NPC面板等
注意 所有目录必须 小写 禁止出现汉字

;=========================================================================================

装备栏内观、发型 X,Y偏移数据调整
路径：mod_fgcq\stab\res\player_show

装备栏内观：equip_offest.txt
发型内观：hair_offest.txt

mod_fgcq\stab\res

包裹 item
地上 item_ground
内观 player_show

itemground_0 数据库Looks字段：0~9999
item_ground_1 数据库Looks字段：10000~19999
;————————————————————-
;item 文件夹如果有的，这里可以不用放

item0 数据库Looks字段：0~9999
item_1 数据库Looks字段：10000~19999
;————————————————————-
;item icon图标，首饰只需要放这里就行

player_show_0 数据库Looks字段：0~9999
player_show_1 数据库Looks字段：10000~19999
;————————————————————-
;只放装备栏衣服，武器，头盔等偏移数据内观

…..依次类推

素材文件名六位，如：001000.png,就是 1000

使用资源工具，需要将wil或wzl导出的素材文件转换即可。



自定义资源脚本路径：mod_fgcq\stab\res\custom
规定所有脚本资源存于此目录下，并以自定义取名方式取名读取

随意取文件夹名称，如：996

文件夹名和资源素材名称不要以中文命名，敏感，切记！！！

脚本写法为：

<Img|img=custom/996/****.png>
客户端相关设置
进游戏随机创建角色

客户端目录dev/data_config/gameopt_996.txt
如果没有gameopt_996.txt请手动创建或者直接下载说明书这个

{
    "isShowAttributeTips":true, 
    "buttonSmall":"0",
    "isHideAuctionGuild":false, 
    "isSingleJob":false, 
    "isSingleSex":"false",
    "playerInfoMode":"1", 
    "syshero":"1"
}
isShowAttributeTips 是否显示属性飘字
buttonSmall 小退倒计时毫秒
isHideAuctionGuild 隐藏行会拍卖
isSingleJob 是否单职业
isRandomJob 标识开启随机职业
isRandomSex 随机性别
isSingleSex 双性别 false 只允许性别男boy 只允许性别女 girl
playerInfoMode 英雄单界面”playerInfoMode”:”1”
syshero 英雄客户端”syshero”:”1”

isHideAuctionGuild 拍卖行是否显示行会拍卖栏

false= 关闭 true= 开启
控制需满足标准json格式，否则游戏进不去，可在bejson.com检测

下载文本
客户端敏感字符过滤
客户端敏感字符过滤
示范文本下载
说明：sensitive_words.txt 放到客户端目录stab\data_config 可以过滤创建角色 聊天 创建行会 等所有需要过滤字符的地方,仔细查看格式 一行一个

按照文本的格式设置，设置好以后打包上传到后台，前端txt文本只支持UTF8 无签名格式，如果没有过滤请检查文本格式是否对
静默下载设置
客户端静默下载
优先下载DEV目录资源

路径:stab/data_config/downloadpack.json ,注意:最后一个文件请不要加,逗号否则进不去游戏
排序越上,下载越优先.根据文本顺序来决定下载顺序

把静默工具下载这个文件放到客户端stab/下面执行一下，会生成一个downloadpack.json，将downloadpack.json这个文件放入stab/data_config/… 打包客户端即可


注意！！！！如果地图/特效/音效和官方资源重名，静默下载只下载官方的资源
静默工具下载
资源热更介绍
GM资源流程
资源下载分为两部分
1:热更新包
热更新是进入游戏前必须下载的

2:微端更新(优先使用DEV自定义资源)
微端更新是游戏内遇到该资源时下载，和官方资源重名时优先使用官方资源
资源打包工具会对比GM改动，将新增、修改的资源抽出，生成热更新资源包和即时边玩边下资源包

静默下载(优先使用DEV自定义资源)
热更新包太大玩家等待时间长，且存在网络波动需要重新下载的可能性。
热更新包放所有的UI资源，必要的前期特效/地图/音效等，其他资源放入静默下载清单
进入游戏后会在后台默默下载，下载顺序根据清单顺序来，下载时如果和官方资源名重复以官方资源有限
杀怪获得经验特效
杀怪获得经验特效

game_data配置字段:UseMonExpEffect

UseMonExpEffect	1	怪物死亡掉落经验特效开关(0=关闭 1=开启)(默认调用:图片路径res\public\lizi.png—特效ID5057—特效ID5058)
(服务端data目录同步读取该字段)

cfg_model_info配置特效ID(5057、5058)根据810以后的最新引擎包提供的cfg_model_info表对应移植































