传奇脚本命令详解
老传奇脚本命令详解

[@段] ;段用英文或数字表示

goto @段 ;跳转到指定段，开始执行相当于B中的goto语句

#say 语句 ;语句设定为字符，不用加任何定界符

#act 执行命令 ;符合3.0规定的任何系统已定义命令

give 物品 数量 ;给多少东西,除了物器数据库中有的物品，还有金币，
`take 物品 数量 ;同上，只是与上面相反，一个是给东西，一个是收回东西
`map 地图名 ;移动到这个地图的随机坐标，地图名为地图的数字人码
`mapmove 地图名 坐标A 坐标B ;同上，只是指定了坐标
`monclear 地图名 ;清除这个地图上刷的怪物
`MonGen 怪物名称 数量 时间 ;刷怪物，与刷怪角本用法相同
`TimeRecall 数值 ;数值为分钟，定义进入某地的时间限制。
`BreakTimeRecall ;中断上面那个语句设定的时间
`hairstyle 数值 ;改变头发类型
`haircolor 红值 绿值 蓝值 ;值域为0 ~ 255 设定头发颜色
`close ; 关闭对话框

======================**========================
——————————— 程 序 中 的 变 量 与 常 量 ————————————
======================**========================

变量 ;变量用字母表示，在程序中可以赋任何数据 名称只限于P0-P9,D0-D9
mov 变量 数值 ;给变量赋值
inc 变量 数值 ;让变量自动加指定数值到变量，相当于程序中的x=x+n
sum 变量A 变量B ;变量求和不要与int混淆,需要下面的组合语名才能实现
MOV 变量X 0 ;变量X，初值。
sum 变量A 变量B ;X=A+B
sum 变量C ;X=X+C 最后在程序中得到的是X值，实际X=A+B+C

;如果只写中间一句是无意义的，只能导致错误

movr 变量 数值 ;定义随机变量，变量值为 “0 到 数值”

random 数值 ;当数值=随机数时则为1否则为0

<$STR(变量)> ;显示变量时用，可以将变量值显示在游戏里，用在 #say后面。

=========================*========================
————————————- 程 序 中 的 逻 辑 判 断 语 句 ————————————
=========================*========================

[n] ;n为1-1024正整数，是逻辑变量，有0值和1值，初始0值

#IF
条件—执行
#elsesay 或者 #elseact
否定—执行 ;相当于程序中的条件判断

SET [n] 1 ;设置逻辑变量为真

——————————关于reset命令的详解——————————————————

reset [XXX] 7 意思是将从XXX开始的7个变量回复到原始值0

比如：reset [100] 7 就是把100 101 102 103 104 105 106 107这7个变量赋值为0。

它等同与：set [100] 0

set [101] 0
set [102] 0
set [103] 0
set [104] 0
set [105] 0
set [106] 0

Check [n] 1 ;测试逻辑变量是否为真，可以测试是否已经完成了任务
small 变量 数值 ;如果“变量 < 数值”则为1否则为0
large 变量 数值 ;如果“变量 > 数值”则为1否则为0
equal 变量 数值 ;如果“变量 = 数据”则为1否则为0
checkjob Warr(Wizard、Taos) ;测试职业 成功为1否则为0
checkgold 数值 ;拥有金币数>=数值为1否则为0
checklevel 数值 ;人物等级>=数值为1否则为0
checkitem 物品 数值 ;测试拥用物品的数量
genderman ;测试性别为男，如果为男则为1否则为0
checkbaggage ;测试背包是否已满，满时为1否则为0
checkpkpoint 数值 ;数值为PK值，PK值数>值时为1否则为0
checkluckypoint 数值 ;同上，只是测的是幸运值
checkmonmap 地图名 数值 ;同上，只是测的是怪物数量
checkduraeva 物品名 数值 ;同上，只是测试有品质的物品的品质
checkhum 地图名 数值 ;同上，测试这个地图的人数
checkitemw 物品 检测身上所带的物品
takew 物品 直接从身上回收物品
checkmagic 技能名称 检测已经修炼的技能

脚本大全 [喜欢脚本的来]
传奇商用NPC开头解释(部分,补足请补足)
%100 代表买东西是原价格还是双倍价格
+40 买肉
+1 卖肉
+43 武器有关(修)
+15 头盔
+10 买衣服
+11 修衣服
+26 修手镯类
+0 买各种药水
+42 卖各种药水
+30 蜡烛等.
+25 特殊水
+3 买卷轴,书类
+4 卖书类
+19 项链
+20 项链
+21 项链
+22 买戒指
+23 卖戒指
+24 买手镯
+26 卖手镯
+5 修炼武器或买武器

+6 修炼武器或卖武器
checkjob (Warr, Wizard, Taos) ;测试职业
checkgold (金币数) ;测试金币
checklevel (等级) ;测试等级
checkitem (物品名) (数量) ;测试物品及数量
give gold (金币数) ;给钱
give (物品名) (数量) ;给物及数量
take gold (金币数) ;拿走钱
take (物品名) (数量) ;拿走物及数量
checkpkpoint (pk值) ;测试PK值
checkluckypoint (幸运值) ;幸运值正值为好,负值为差
checkduraeva (物品名) (数值) ;一般测试矿物等物品的品质
checkhum (地图名) (数值) ;测试这个地图的人数
checkmonmap (地图名) (数值) ;测试这个地图的怪物数
map (地图名) ;移动到这个地图
mapmove (地图名) (坐标A) (坐标B) ;移动到这个地图指定坐标
monclear 地图清除
close 关闭对话框
TimeRecall (设定时间值) ;分钟,一般指进入地图时间限制
BreakTimeRecall ;中断设定时间
ExchangeMap (地图名) ;与指定地图里的人交换位置
daytime sunset ;一天时间
checkbaggage ;测试背包满没
small (变量) (数值) ;测试变量是不是小于指定数值
large (变量) (数值) ;测试变量是不是大于指定数值
equal (变量) (数值) ;测试变量是不是等于指定数值
mov (变量) (数值) ;让变量等于指定数值
sum (变量A) (变量B) ;A+B 注意,如果还要家第3个数直接换行写sum (变量C)
注:关于SUM的详解
首先有MOV (变量X) 0 ;(变量X)清0
sum (变量A) (变量B) ;X=A+B
sum (变量C) ;X=X+C
movr (变量) (数值) ;随机把指定数值以下的数(正数)给变量
inc (变量) (数值) ;让变量自动加指定数值到变量
playdice (骰子数) @xxx ;玩骰子,跳转到标签[@xxx]
random (随机数) ;一般用在#IF语句中作为触发#IF机率,有时随机数=并列#IF语句数用 于随机多项选择,
例如:

#IF RANDOM 3 
#SAY
#ELSEACT
Check [条件数] 1 ;测试[条件数]触发与否 1(触发)
SET [条件数] 1 ;设置[条件数]触发
Monclear 地图 清理这个地图！
Param1 地图 地图名
Param2 横坐标 坐标
Param3 纵坐标 坐标
MonGen 怪物名称 数量 时间
TimeRecall 时间 时间限制

二。脚本变量：
<$USERNAME> 当前用户名
<$GUILDWARFEE>行会战金币数
<$LORD>沙巴克行会头名
<$OWNERGUILD>沙巴克行会名
<$UPGRADEWEAPONFEE>升级武器价格
<$USERWEAPON> 放在对话框里的武器名字
<$STR(变量)> 把变量转换为字符型 random (随机数) ;一般用在#IF语句中作为触发#IF机率,有时随机数=并列
#IF语句数用 于随机多项选择,
例如:

#IF 
RANDOM 3 
#SAY
#ELSEACT
自定义常量
自定义常量功能
方法1:

默认路径:Envir\Defines\自定义测试常量.ini

自定义测试常量.ini 里面内容
#DEFINE $(996m2) 欢迎光临，你需要点什么？
#DEFINE $(MAINREPAIR_SMSG) 你小子运气好，使用了996M2。

测试 -3.txt

[@Main]
#IF
#ACT
#INCLUDE 自定义测试常量.ini
#SAY
显示内容：$(996m2)\
显示内容：$(MAINREPAIR_SMSG)\
方法2:

测试-3.txt 里面内容

[@MAIN]
#IF
#SAY
显示内容：$(996m2)\
显示内容：$(MAINREPAIR_SMSG)\

[@自定义常量]
#CALL [\定义常量.ini] @常量控制
定义常量.ini 里面内容

[@常量控制]
{
#DEFINE $(996m2) 欢迎光临，你需要点什么？
#DEFINE $(MAINREPAIR_SMSG) 你小子运气好，使用了996M2。
}
客户端常量
客户端常量(原变量)
此功能只能放到自定义面板显示实时显示数量
不能做其他操作类的功能
可以支持很多种显示

显示物品格式:$STM(ITEMCOUNT_xx)
显示人物信息格式:$STM(xx)
如:$STM(ITEMCOUNT_木剑) 显示背包有多少把木剑 (木剑=数据库物品名称)
如:$STM(ITEMCOUNT_1) 显示有多少金币(1=数据库物品ID)
如:$STM(LEVEL) 显示多少级 (LEVEL=人物等级)
如:$STM(USERNAME) 显示名称 (USERNAME=人物名称)
如:$STM(HP) 显示血量 (HP=人物血量)
如:$STM(WEAPON) 显示身上武器 (WEAPON=身上武器)

特殊说明:<$ARMRING_R> <$ARMRING_L> <$RING_R> <$RING_L> <$SARMRING_L> <$SARMRING_R> <$SRING_L> <$SRING_R> 这几个需要去掉_换成下面的

需要换成如下:<$ARMRINGR> <$ARMRINGL> <$RINGR> <$RINGL> <$SARMRINGL> <$SARMRINGR> <$SRINGL> <$SRINGR>

案例：

#IF
Equal <$CLIENTFLAG> 2     ;移动端
#ACT

MOV S$图标1<Img|x=70|y=-3|img= item/item_0/000123.png>
INC S$图标1<Text|text=$STM(ITEMCOUNT_金币)|x=120|y=1|size=20>

INC S$图标1<Img|x=230|y=-3|img=item/item_0/000124.png>
INC S$图标1<Text|text=$STM(ITEMCOUNT_元宝)|x=280|y=1|size=20>

addbutton 101 1 <$STR(S$图标1)>
装备常量(物品位置)
物品位置和相关常量:
996引擎装备常量: 唯一ID<$USEITEM[XX]>;IDX<$USEITEMID[XX]>;名字<$USEITEMNAME[XX]>

XX表示M2设置的装备位置支持（0-100)

英雄常量在原来常量基础上增加H. 如：<$H.DRESS>
改名字后常量在原来基础加G_ 如：<$G_DRESS>

道具类型	数据库stdmode	穿戴位置	位置常量	位置唯一ID常量(取下保留对应唯一ID)
道具类型	数据库stdmode	穿戴位置	位置常量	位置唯一ID常量(取下保留对应唯一ID)
衣服(男)	10	0	<$DRESS>	<$DRESSID>
衣服(女)	11	0	<$DRESS>	<$DRESSID>
武器(男)	5、6	1	<$WEAPON>	<$WEAPONID>
武器(女)	5、6	1	<$WEAPON>	<$WEAPONID>
勋章	30	2	<$RIGHTHAND>	<$RIGHTHANDID>
项链	19、20、21	3	<$NECKLACE>	<$NECKLACEID>
头盔	15	4	<$HELMET>	<$HELMETID>
右手镯	24、26	5	<$ARMRING_R>	<$ARMRING_RID>
左手镯	24、26	6	<$ARMRING_L>	<$ARMRING_LID>
右戒指	22、23	7	<$RING_R>	<$RING_RID>
左戒指	22、23	8	<$RING_L>	<$RING_LID>
符、毒药	25	9	<$BUJUK>	<$BUJUKID>
腰带	54、64	10	<$BELT>	<$BELTID>
靴子	52、62	11	<$BOOTS>	<$BOOTSID>
宝石、血石	53、63、7	12	<$CHARM>	<$CHARMID>
斗笠	16	13	<$HAT>	<$HATID>
军鼓	65	14	<$DRUM>	<$DRUMID>
马牌	28	15	<$HORSE>	<$HORSEID>
盾牌	48	16	<$SHIELD>	<$SHIELDID>
面巾	50	55	<$FTOWEL>	<$FTOWELID>
时装衣服(男)	66	17	<$SDRESS>	<$SDRESSID>
时装衣服(女)	67	17	<$SDRESS>	<$SDRESSID>
时装武器(男)	68	18	<$SWEAPON>	<$SWEAPONID>
时装武器(女)	69	18	<$SWEAPON>	<$SWEAPONID>
时装斗笠	71	19	<$SHAT>	<$SHATID>
时装项链	75、76、77	20	<$SNECKLACE>	<$SNECKLACEID>
时装头盔	78	21	<$SHELMET>	<$SHELMETID>
时装左手镯	79、80	22	<$SARMRING_L>	<$SARMRING_LID>
时装右手镯	79、80	23	<$SARMRING_R>	<$SARMRING_RID>
时装左戒指	81、82	24	<$SRING_L>	<$SRING_LID>
时装右戒指	81、82	25	<$SRING_R>	<$SRING_RID>
时装勋章	83	26	<$SRIGHTHAND>	<$SRIGHTHANDID>
时装腰带	84、85	27	<$SBELT>	<$SBELTID>
时装靴子	86、87	28	<$SBOOTS>	<$SBOOTSID>
时装宝石	88、89	29	<$SCHARM>	<$SCHARMID>
时装马牌	90	42	<$SHORSE>	<$SHORSEID>
时装符印	91	43	<$SBUJUK>	<$SBUJUKID>
时装军鼓	92	44	<$SDRUM>	<$SDRUMID>
时装盾牌	93	45	<$SSHIELD>	<$SSHIELDID>
时装面巾	94	46	<$SFTOWEL>	<$SFTOWELID>
首饰盒位置1	100	30	<$GODBLESSITEM1>	<$GODBLESSITEM1ID>
首饰盒位置2	101	31	<$GODBLESSITEM2>	<$GODBLESSITEM2ID>
首饰盒位置3	102	32	<$GODBLESSITEM3>	<$GODBLESSITEM3ID>
首饰盒位置4	103	33	<$GODBLESSITEM4>	<$GODBLESSITEM4ID>
首饰盒位置5	104	34	<$GODBLESSITEM5>	<$GODBLESSITEM5ID>
首饰盒位置6	105	35	<$GODBLESSITEM6>	<$GODBLESSITEM6ID>
首饰盒位置7	106	36	<$GODBLESSITEM7>	<$GODBLESSITEM7ID>
首饰盒位置8	107	37	<$GODBLESSITEM8>	<$GODBLESSITEM8ID>
首饰盒位置9	108	38	<$GODBLESSITEM9>	<$GODBLESSITEM9ID>
首饰盒位置10	109	39	<$GODBLESSITEM10>	<$GODBLESSITEM10ID>
首饰盒位置11	110	40	<$GODBLESSITEM11>	<$GODBLESSITEM11ID>
首饰盒位置12	111	41	<$GODBLESSITEM12>	<$GODBLESSITEM12ID>
自定义装备配置方式：
脚本常量
游戏脚本常量
英雄相关常量直接再人物常量上面增加H. 如：<$H.DRESS>

变量名称	说明
<$USERNAME>	人物名称
<$USERACCOUNT>	登录帐号ID
<$USERID>	人物唯一UID(合区不变)
<$KFDAY>	开服天数，> 0则开服了 正式服生效 特殊设置说明
<$KFTIME>	开服的 年-月-日 YYYY-M-D格式 正式服生效
<$KFTIMEEX>	开服的 时-分-秒 hh:mm:nn格式 正式服生效
<$HFDAYS>	合服天数,未合服为0, 每次合服会初始化为1
<$SERVERIDX>	每个区的服务器ID
<$GAMEID>	游戏的GAMEID（一个版本的ID包括所有区都是一个ID）
<$OFFLINEDAYS>	人物离线时间
<$LOGINSTATE>	登陆状态的常量 （0是正常登陆，1是重连后登录）
<$CLIENTFLAG>	客户端载体常量 （为1 = PC端 为2 = 移动端）
<$UTCNOW>	时间戳(世界时间)
<$UTCNOW8>	时间戳(北京时间)
<$DIR>	当前方向 (上0 上右1 右2 右下3 下4 左下5 左6 左上7)
<$NPCNAME>	NPC名称
<$LEVEL>	等级
<$IPADDR>	IP地址
<$HP>	生命值
<$PKPOWER>	人物当前攻击威力(配合攻击前触发使用)
<$DAMAGEVALUE>	伤害值常量
<$PLAYERPOWER>	人物当前战斗力配合表：cfg_att_score.xls使用
<$JOB>	人物职业
<$GENDER>	人物性别
<$MP>	魔法值
<$AC>	防御力
<$MAXAC>	最高防御力
<$MAC>	魔法防御力
<$MAXMAC>	最高魔法防御力
<$DC>	物理攻击力
<$MAXDC>	最高物理攻击力
<$MC>	魔法力
<$MAXMC>	最高魔法力
<$SC>	道术
<$MAXSC>	最高道术
<$HIT>	准确
<$SPD>	敏捷
<$HITSPD>	武器攻速
<$MAXHP>	HP上限
<$MAXMP>	MP上限
<$EXP>	当前经验值
<$MAXEXP>	升级经验值
<$PKPOINT>	PK点数
<$HW>	腕力
<$MAXHW>	最高腕力
<$BW>	背包重量
<$MAXBW>	最高背包重量
<$WW>	负重力
<$MAXWW>	最高负重
<$HUNGER>	饥饿程度
<$LOGINTIME>	登录时间
<$LOGINLONG>	登录时长
<$WEAPONLUCKY>	身上武器基础幸运值
<$KILLMONNAME>	取怪物名字不带数字
<$KILLMONNAMEEX>	取怪物名字带数字
<$KILLMONX> <$KILLMONY>	杀死怪物的坐标
<$KILLMONEXPRATE>	杀怪经验倍数
<$KILLMONEXPRATETIME>	杀怪经验倍数时长
<$GROUPMEMBERCOUNT>	当前组队人数
<$TEAM0>..<$TEAM1>	用于显示组队成员,<$TEAM0>代表队长,成员从<$TEAM1>开始
<$SCREENWIDTH>	分辨率 宽
<$SCREENHEIGHT>	分辨率 高
<$RELEVEL>	转生等级
<$RecallRemainingTime>	显示延时TIMERECALL还剩多少秒
<$REVIVALTIME>	复活时间间隔
<$SIMULATOR>	模拟器识别常量 0=不是 1=模拟器
<$BabyHPXX>	获取宝宝最大血量 XX=第几只 如:<$BabyHP1> 就是第一只
<$SLAVECOUNT>	获取当前宝宝数量
<$ATTACTBBID>	宝宝唯一ID常量
<$GUILDNAMENOTICE>	编辑行会公告信息
<$ChiefName>	所在行会掌门名称
<$RANKNAME>	行会职位名称
<$GUILDNAME>	行会名称
<$RANK>	行会成员职位
<$HFCOUNT>	合区次数(合区以后才有效)
<$HFTIME>	合区时间(合区以后才有效)
<$SDKID>	注册包ID,注册个该账户与此ID绑定,不再更新,需要取实时登录ID使用<$BOXVAR>
<$PACKAGENAME>	获取客户端发来的包名称
<$DRANGONHEARTVALUE>	英雄当前怒气值
<$ToPointX> <$ToPointY>	小地图自动寻路终点坐标常量
<$DEARNAME>	配偶的名字常量
<$DEVICECODE>	虚拟机器码,清理缓存以后,客户端机器码就会改变
<$SUCKHP>	吸血值常量
<$TAKEOFFTOBAG>	从人物背包或英雄背包拿走物品常量 0=人物背包 1=英雄背包
<$CURREATEITEM>	31类型和2类型当前使用的物品IDX
<$CURREATEITEMCOUNT>	类叠加物品消耗数量的常量：<$CURREATEITEMCOUNT>,常量只在[@STDMODEFUNCxxx]有效
<$ATTACKMONSTER_X>	当前攻击目标X坐标
<$ATTACKMONSTER_Y>	当前攻击目标Y坐标
<$ATTACKMONSTER_XEX>	当前攻击(主目标)目标X坐标
<$ATTACKMONSTER_YEX>	当前攻击(主目标)目标Y坐标
<$ATTACKMONSTER_MAXHP>	当前攻击目标总血量
<$ATTACKMONSTER_HP>	当前攻击目标剩余血量
<$ATTACKMONSTER_MAXHPEX>	当前攻击(主目标)目标总血量
<$ATTACKMONSTER_HPEX>	当前攻击(主目标)目标剩余血量
<$ATTACKMONSTER_NAME>	当前击中目标的名称
<$ATTACKMONSTER_NAMEEX>	当前锁定攻击(主目标)目标的名称
<$SlaveX> <$SlaveY>	宝宝自身坐标（当有多个宝宝时，随便选一个）
<$SlaveTargetX> <$SlaveTargetY>	宝宝当前攻击目标坐标（优先锁定目标，多宝宝随机抽取）
<$GETMONID(怪物名称)>	通过怪物名称获取怪物IDX常量
<$TEMPMONUSERID> <$TEMPMONIDX>	怪物唯一id常量与IDX常量
<$CURRMONPARAM(X)>	获取怪物表Z列(zidingyi字段) 自定义字符串值 X=怪物名称
<$BABYCURHPX>	宝宝当前血量,X代表第几只宝宝
<$CART_MAP>	镖车所在地图编号
<$CART_X>	镖车所在X坐标
<$CART_Y>	镖车所在Y坐标
<$EXTBAGCLOSEITEMCOUNT>	剩余未开启的背包格子数
<$BAGNILCOUNT>	当前背包格子空格数量
<$BAGUSERCOUNT>	当前背包格子使用数量
<$EXTBAGCLOSEITEMCOUNT>	剩余未开启的背包格子数常量
<$ATTACKMONSTER_HPRATE>	当前目标血量百分比
<$ATTACKMONSTER_HPRATEEX>	当前主目标血量百分比
<$NATIONSWARTIME>	国家战争剩余时间常量(分钟)
<$CURRMONEYMSG>	货币改变时获取来源
线上与后台相关常量	
<$CLIENTVER2>	盒子版本号—该值小于1053不支持反外挂,只能在安卓端取值需延时取值(线上)
<$BOXVAR>	实时登录渠道ID,需延时取值(线上)
<$MODETYPE>	安卓=0
IOS=1,需延时取值(线上)
<$YUNPHONE>	996云手机判断(0=非996云手机,1=是996云手机)需延时取值(线上)
<$CREATESERVERTIME>	部署时间(线上)
<$TESTSERVERTIME>	测试时间(线上)
<$STARTSERVERTIME>	正式时间(线上)
<$showtime>	列表展示时间,后台修改后,该常量同步变动
H5常量	
<$CLIENTFLAGH5>	是否H5进入 常量值对应的终端 点击查看
<$OPENCHARGE>	是否开启充值，用于方便过审ios微信小游戏
沙巴克常量	
<$CASTLENAME>	沙巴克名称
<$OWNERGUILD>	沙巴克行会名称
<$LORD>	沙巴克(老大)管理员名称
<$LORDUSERID>	沙巴克(老大)管理员ID
元素属性常量	
<$VALUE0>	暴击几率
<$VALUE1>	攻击伤害
<$VALUE2>	物理伤害减少
<$VALUE3>	魔法伤害减少
<$VALUE4>	忽视目标防御
<$VALUE5>	所有伤害反弹
<$VALUE6>	目标爆率
<$VALUE7>	人物体力增加
<$VALUE8>	人物魔力增加
<$VALUE11>	暴击伤害!
穿戴位置装备唯一序列号	
<$USEITEM[0]>	序列号常量
<$USEITEM[1]>	序列号常量
<$USEITEM[2]>	序列号常量
<$USEITEM[3]>	序列号常量
<$USEITEM[4]>	序列号常量
<$USEITEM[5]>	序列号常量
<$USEITEM[6]>	序列号常量
<$USEITEM[7]>	序列号常量
<$USEITEM[8]>	序列号常量
<$USEITEM[12]>	序列号常量
获取星星数量	
<$Starcountall>	获取全身所有装备星星数量总和
<$StarcountX>	X代表身上的装备位置 如:<$Starcount0> 获取身上装备
地图信息	
<$MAPTITLE>	当前地图名称
<$oldmap>	过去地图代码，一般用于切换地图触发。
<$MAP>	当前地图代码
<$X>	当前 X 坐标
<$Y>	当前 Y 坐标
服务器信息	
<$SERVERNAME>	服务器名字 (正式开区以后有效)
<$SERVERIP>	服务器IP地址
<$WEBSITE>	游戏网址
<$BBSSITE>	论坛网址
<$CLIENTDOWNLOAD>	客户端程序下载地址
<$QQ>	联系QQ号
<$PHONE>	联系电话号码
<$BANKACCOUNT0>	银行帐号信息
<$BANKACCOUNT1>	银行帐号信息
<$BANKACCOUNT2>	银行帐号信息
<$BANKACCOUNT3>	银行帐号信息
<$BANKACCOUNT4>	银行帐号信息
<$BANKACCOUNT5>	银行帐号信息
<$BANKACCOUNT6>	银行帐号信息
<$BANKACCOUNT7>	银行帐号信息
<$BANKACCOUNT8>	银行帐号信息
<$BANKACCOUNT9>	银行帐号信息
<$USERCOUNT>	在线人数
<$DATETIME>	当前日期时间
<$STATSERVERTIME>	M2启动时间
<$YEAR>	年份
<$MONTH>	月份
<$DAY>	日期
<$HOUR>	小时
<$MINUTE>	分钟
<$SECOND>	秒
最高角色信息	GM号看不到此数据 请用普通玩家号查看
<$HIGHLEVELINFO>	最高等级人物信息
<$HIGHPKINFO>	最高PK点数人物信息
<$HIGHDCINFO>	最高攻击力人物信息
<$HIGHMCINFO>	最高魔法力人物信息
<$HIGHSCINFO>	最高道术人物信息
如果最高等级，最高PK点等不显示请检查String.ini 是否配置 不可以有<>双加尖括号

通区常量	
<$TONGVAR1>	
<$TONGVAR2>	
<$TONGVAR3>	
……	
<$TONGVAR50>	通区常量一共50个
MyInfo=『人物名称』: %name 『当前位置』: %map(%x:%y)\『当前等级』: %level 『金 币 数』: %gold 『PK 点 数』:%pk\『生 命 值』: %minhp/%maxhp 『魔 法 值』: %minmp/%maxmp\『攻 击 力』: %mindc/%maxdc 『魔 法 力』: %minmc/%maxmc 『道 术 力』: %minsc/%maxsc\『登录时间』: %logontime 『在线时长』: %logonlong 分钟\

系统变量
引擎变量说明
注意：自定义变量不要以P、G、M、I、D、N、S、A开头
字符型变量使用键值对方式存储，控制5000字符以内(中文2500)

变量	解释
A	字符型全局变量.重启服务器保存.500个(A0 - A499) 存放在Mir200/GlobalVal.ini文件里面
G	数字型全局变量.重启服务器保存.500个(G0 - G499) 存放在Mir200/GlobalVal.ini文件里面
I	数字型全局变量.重启服务器不保存.100个(I0 - I99)
S	字符型个人变量.下线不保存.100个(S0 - S99)
P	数字型个人变量.仅在当前NPC有效.当Close对话时.所有P变量归零.100个(P0 - P99)
D	数字型个人变量.下线不保存.100个(D0 - D99)摇骰子变量
N	数字型个人变量.下线不保存.100个(N0 - N99)
M	数字型个人变量.下线不保存.100个(M0 - M99)切换地图清空
U	数字型个人变量.可保存.255个(U0 - U254)（存放在SQL角色数据库）最大值21亿
T	字符型个人变量.可保存.255个(T0 - T254)（存放在SQL角色数据库）最大长度8000字符串以内
J	数字型个人变量.可保存.每晚自动12点重置,合区或关停服务器请错开00:00点.500个(J0 - J499)（存放在SQL角色数据库）
Z	字符型个人变量.可保存.每晚自动12点重置,合区或关停服务器请错开00:00点.500个(Z0 - Z499)（存放在SQL角色数据库）
B	数字型个人变量.可保存.最高支持19位数,适用大数值操作.100个(B0 - B99)（存放在SQL角色数据库）
个人标记	整数型个人变量可存储型,该变量只有0和1的两种状态
变量特性计算说明：

数字型计算例子(支持公式计算)：(G,I,P,D,N,M,U,J)

#IF
#ACT
mov U1 1
inc U1 1
sendmsg 7 <$str(U1)>---------打印结果为U1变量=“2”
字符型计算例子(不支持公式计算)：(A,S,T,Z)

#IF
#ACT
mov T1 1
inc T1 1
sendmsg 7 <$str(T1)>---------打印结果为T1变量=“11”字符型其他计算方式不要用，会导致变量出问题
A 变量：
类型：
字符型 全局变量
数量：500个 ( A0 - A499 )
保存路径：GlobalVal.ini
使用方法：

可以使用 Mov 对其进行赋值，也可以用 EQUAL 对他进行检测这个变量全局变量
G 变量：
类型：
数字型 全局变量
数量：500个 ( G0 - G499 )
属性：
保存路径：GlobalVal.ini
可以使用 Mov 对其进行赋值，也可以用 EQUAL 对他进行检测这个变量全局变量

U 变量：
类型：
字符型 个人变量(数字型，可进行公式计算)
数量：255个 ( U0 - U254 )
保存路径：SQL角色数据库中
使用方法：

可以使用 Mov 对其进行赋值，也可以用 EQUAL 对他进行检测这个变量个人变量，最大值21亿
T 变量：
类型：
字符型 个人变量(字符型，不可进行公式计算)
数量：255个 ( T0 - T254 )
保存路径：SQL角色数据库中
使用方法：
可以使用 Mov 对其进行赋值，也可以用 EQUAL 对他进行检测这个变量个人变量，最大长度8000个字节

S 变量：
类型：
字符型 个人变量 通用传递 临时变量：下线不保存
数量：
100个 ( S0 - S99 )
属性：
取值范围S0-S99，存放字符型数据！人物下线消失。

P 变量：
类型：
数字型 个人变量 NPC内有效果
数量：
100个 ( P0 - P99 )
属性：
该变量只对当前对话NPC内有效果。如果中途点其他NPC或者对话产生close、
关闭时所有P变量均归0。该变量取值范围：（0-65375）
使用方法：该变量没有NPC间传递性作为临时变量多重复使用效果十分好。
而且因为脚本命令有对该变量进行加/减/赋值/随机取值等运算，
他和goto的配合可以使脚本中出现仿for循环的效果。
并且因为他不传递的性质其随机取值也能与RANDOM媲美。

D 变量：
类型：
数字型 个人变量 通用传递 临时变量：下线不保存，摇骰子
数量：
100个 ( D0 - D99 )
属性：
该变量在人物不下线时对全局NPC通用传递该变量取值范围：（0-65375）
人物属性私有的变量，可以像P变量一样的进行各种运算。
使用方法：
唯一不足就是下线后该变量会被清空。
可是如果配合上[000]变量或者namelist变量的记录性。
实在是功能强大的个人隐私属性！

I 变量：
类型：
数字型 全局变量 通用传递 重启服务器不保存
数量：
100个 ( I0 - I99 )
属性：
该变量不属于人物属性范围，对于全服务器内该变量唯一并且全局NPC通用传递
使用方法：
但是需要注意服务器关闭后该变量清空，其他与G变量完全一样
该变量通过任何人的运算均产生效果
这个变量是唯一的一个不属于任何人物而属于服务器的变量，

M 变量：
类型：
数字型 个人变量 通用传递 临时变量：下线不保存（切换地图清空）
数量：
100个 ( M0 -M99 )
属性：
取值范围M0-M99，存放字符型数据！人物下线消失（切换地图清空）。

个人标识变量：
类型：
个人变量 通用传递 下线保存
数量：
800个 ( 000 - 799 )
属性：
该变量只有2种状态：1 和 0！
使用方法：
因为该变量记录性比较强。而且如果产生读写操作时服务器的操作不是很大。
所以作为记录一些人物的下线后需要保留的数据的话作用十分大，
大部分任务时常用到他。该变量值只有1和0的两种状态。

举例：

#IF
CHECK [008] 0
#ACT
SET [008] 1
Break
标识不支持表格式常量嵌套如：
check [<$cfg_biaoming(1_1)>] 0
set [<$cfg_biaoming(1_1)>] 1

P,G,M,I,D,N,S,A变量使用说明

检测相等:EQUAL变量名数值
检测大于:LARGE变量名数值
检测小于:SMALL变量名数值
赋予数值:MOV变量名数值
加上指定数值:INC变量名数值
减去指定数值:DEC变量名数值
变量相加:SUM变量名A变量名B
两个数相除:Div变量A除数B被除数C
两个数相乘:MUL变量A乘数B被乘数C
变量赋予小于指定数值的随机非负数:MOVR数值
把变量转为字符串:<$STR(变量)>

变量是用详细说明：

P,G,M,I,D,N,S,A变量使用方法详细说明

MOV命令使用说明：
增加MOV命令可以 直接在2个变量之间操作 。
假设已经定义自定义字符变量Name和数字型自定义变量TEST
以下是MOV的几种使用方法
MOV HUMAN Name S0 这句的意思就是把S0值 传给自定义变量Name
MOV S0 HUMAN Name 把自定义变量Name值 传给变量S0
MOV S0 你好 把“你好”传给变量S0
MOV HUMAN Name 你好 把“你好”传给自定义变量Name
MOV S0 S1 把S1值传给S0
MOV D1 1 把1传给变量D1 （这个是最常见的使用方法）
MOV HUMAN TEST D1 把变量D1值传给自定义变量TEST
MOV D1 HUMAN TEST 把自定义变量TEST传给变量D1
MOV HUMAN TEST 1 把1传给自定义变量TEST

EQUAL命令使用说明:
EQUAL可以 直接在2个变量之间操作 。
EQUAL S1 1 检测S1值是否等于数字1值 （这个是最常见的使用方法）
EQUAL S1 小达 检测S1值是否等于字符小达
EQUAL S1 G1 检测S1值是否等于G1.该命令也支持2个变量之间的检测

SMALL和LARGE命令使用说明：
增加SMALL和LARGE命令可以 直接在2个变量之间操作 。
假设已经定义数字型自定义变量TEST
以SMALL为例以下是SMALL的几种使用方法
SMALL D0 1 检测D0值是否小于1值 （这个是最常见的使用方法）
SMALL HUMAN TEST D0 检测自定义变量TEST值是否小于D0值
SMALL D0 HUMAN TEST 检测D0值是否小于自定义变量TEST值
SMALL HUMAN TEST 1 检测自定义变量TEST值是否小于1值
LARGE和SMALL用法完全一样

DEC和INC命令使用说明：

增加DEC和INC命令可以直接在2个变量之间操作 。
假设已经定义自定义数字型自定义变量TEST
以DEC为例，以下是DEC的几种使用方法
DEC D0 1 意思是 D0 = D0 - 1 （这个是最常见的使用方法）
DEC D0 D1 意思是 D0 = D0 - D1
DEC HUMAN TEST D0 意思是 TEST = TEST - D0
DEC D0 HUMAN TEST 意思是 D1 = TEST - D0
INC命令使用和DEC一样

Div命令使用说明：

Div可以直接在2个变量之间操作 。DivN10 100 2 意思是 N10=100/2 100除于2就等于50.那么N10就等于50拉Div` N10 <$STR(N20)> <$STR(N21)> 意思是 N10=N20/N21

MUL命令使用说明:
MUL可以直接在2个变量之间操作 。
MUL N10 100 2 意思是 N10=1002 100乘于2就等于200.那么N10就等于200拉.
MUL N10 <$STR(N20)> <$STR(N21)> 意思是 N10=N20N21

同时修改了脚本参数。目前可以使用
<$STR(变量)>用于任何脚本参数中
同时使用<$STR(变量)>（全局变量、自定义变量和其他系统变量）都可以用于[任何脚本]参数中。

例如：

checkgold <$STR(变量)>
CHECKITEM <$STR(变量)> <$STR(变量)>
changeexp = <$STR(变量)>
changelevel = <$STR(变量)>
`CheckOnline <$STR(变量)>
CHECKMAPNAME <$STR(变量)>
TAKE <$STR(变量)> <$STR(变量)>
TAKEW <$STR(变量)> <$STR(变量)>
GIVE <$STR(变量)> <$STR(变量)>

DEC对字符型变量操作命令。
MOV命令做了一些改进。

[@Main]
#ACT
MOV S1 GameOfMir引擎M2
MOV S2 GameOfMir引擎M2
DEC S1 GameOfMir引擎;删除S1中的“GameOfMir引擎”字符串
DEC S2 1 3 ;删除S2中的第1至第3个字符串 这个要注意，一个汉字是2个字节长度，不要删除半个汉字的情况，否则会乱码。
结果 S1=M2
S2=引擎M2
自定义变量
制作功能时尽量少用自定义变量，使用过多可能会造成保存不及时造成变量丢失！推荐使用键值对功能
清理自定义私人变量格式：ClearHumCustVar 参数1 参数2
参数1= 支持多个一起清理 |分割
参数2= 0或者为空清理全服 1清理自己

清理自定义全局变量格式:ClearGlobalCustVar 参数1
参数1=* 清理全部 支持多个一起清理 |分割

清理自定义行会变量格式:ClearGuildCustVar参数1 参数2
格式：ClearGuildCustVar 行会名字 行会变量名
参数1= 清理全部 支持多个一起清理 |分割
参数2= 清理全部 支持多个一起清理 |分割
注意：参数1、参数2，均为必填

自定义临时变量

功能：扩展字符变量S和数字变量N
格式：无
说明：扩展字符变量S和数字变量N，除了支持0~499以外，可以在S$变量或N$变量后面增加任意字符，人物基础变量不需要加$。

例子：

[@test]
#ACT
MOV S$我的人物名称 <$USERNAME>
SENDMSG 0 <$STR(S$我的人物名称)> 255 253

[@test1]
#ACT
MOV N$我的杀怪总数 100
INC <$STR(N$我的当前杀怪数)> 1
SENDMSG6【杀怪总数=<$STR(N$我的杀怪总数)>】【当前杀怪数=<$STR(N$我的当前杀怪数)>】 255 253
注意:以下的人物基础变量。不需要在S变量或N变量的后加$，当然你也可以加，加上后就属于扩展变量，例如 S1和S$1 这样的2个变量完全是2个不同的变量。

N (私人变量，数字型) 下线不保存.小退归0.
S (私人变量，字符型) 下线不保存.小退归0.

老模式自定义变量是存到文本的里面读取的（不支持合区合并，只能本区使用）

后面加 ..\xxxx\xxx.txt 路径的就会写道文本里面，否则就会存到数据库

想要优先读取文本里面的变量，使用LOADVAR（HUMAN、GLOBAL）去读取

如果没有读取文本，引擎会读取数据库里面的变量值

读取文本存的变量值
LOADVAR HUMAN 文本私人数字 ..\QuestDiary\私人变量.txt

操作变量
CALCVAR HUMAN 文本私人数字 + 100

保存变量值到文本路径
SAVEVAR HUMAN 文本私人数字 ..\QuestDiary\私人变量.txt

自定义保存变量

功能说明：
自定义变量功能，不再受固定几个变量限制

使用方法：
自定义个人变量 自定义全局变量 自定义行会变量,变量使用前需要申明变量类型
个人自定义变量保存在数据库时合区自动合并,全局自定义变量合区以主区为主

自定义私人变量运用:
申明整数型私人变量 VAR Integer HUMAN 变量名
检测整数型私人变量 CHECKVAR HUMAN 变量名 ? 大于等于
检测整数型私人变量 CHECKVAR HUMAN 变量名 = 等于
检测整数型私人变量 CHECKVAR HUMAN 变量名 > 大于
检测整数型私人变量 CHECKVAR HUMAN 变量名 < 小于
操作整数型私人变量 CALCVAR HUMAN 变量名 + - = * /
保存整数型私人变量 SAVEVAR HUMAN 变量名

申明字符型私人变量 VAR String HUMAN 变量名
检测字符型私人变量 CHECKVAR HUMAN 变量名 = 等于
操作字符型私人变量 CALCVAR HUMAN 变量名 =

保存字符型私人变量 SAVEVAR HUMAN 变量名
自定义全局变量运用:
申明整数型全局变量 VAR Integer GLOBAL 变量名
检测整数型全局变量 CHECKVAR GLOBAL 变量名 ? 大于等于
检测整数型全局变量 CHECKVAR GLOBAL 变量名 = 等于
检测整数型全局变量 CHECKVAR GLOBAL 变量名 > 大于
检测整数型全局变量 CHECKVAR GLOBAL 变量名 < 小于
操作整数型全局变量 CALCVAR GLOBAL 变量名 + - = * /
保存整数型全局变量 SAVEVAR GLOBAL 变量名

申明字符型全局变量 VAR String GLOBAL 变量名
检测字符型全局变量 CHECKVAR GLOBAL 变量名 = 等于
操作字符型全局变量 CALCVAR GLOBAL 变量名 =

保存字符型全局变量 SAVEVAR GLOBAL 变量名
申明字符型行会变量 VAR String GUILD 变量名
申明整数型行会变量 VAR Integer GUILD 变量名

查看私人变量:<$HUMAN(XXXX)>
查看全局变量:<$GLOBAL(XXXX)>
查看行会变量:<$GUILD(XXXX)>

修改指定行会自定义变量格式：REVGuildVAR 行会名字 行会变量名 + - = * /

保存指定行会自定义变量格式：SAVEGuildVAR 行会名字 行会变量名

;声明全局变量

[@Startup]
#IF
#ACT
VAR Integer GLOBAL 奔跑次数
;申明行会变量(放置QM中)

[@LoadGuild]
#IF
#ACT
VAR Integer GUILD 行会等级
;声明个人变量
QManage.txt

[@Login]
#If
CHECKLEVELEX > 0
#Act
VAR Integer HUMAN 押镖次数
自定义变量排序

说明:排序自定义数字变量名
格式:SortHumVar 参数1 参数2 参数3 参数4 参数5 参数6

参数1:排序变量名
参数2:写入到字符型变量
参数3:写入到数字型变量
参数4:0=所有玩家 1=在线玩家 2=行会变量
参数5:0升序，1降序
参数6:为空或0取所有，取前几名

例子:

[@排序变量N]
#IF
#act
SortHumVar 变量数字 S$变量排序 N$变量排序 0 1 10
SENDMSG 0 -<$str(S$变量排序1)>:<$STR(N$变量排序1)>
SENDMSG 0 -<$str(S$变量排序2)>:<$STR(N$变量排序2)>
SENDMSG 0 -<$str(S$变量排序3)>:<$STR(N$变量排序3)>
说明:取自定义数字变量名位置
格式:HumVarRank 参数1 参数2 参数3 参数4

参数1:排序变量名
参数2:写入变量名
参数3:0=所有玩家 1=在线玩家 2=行会变量
参数4:0升序，1降序

例子:

[@最大排序10个]
#IF
#act
SortHumVar 变量数字 S$排序写入变量 N$排序写入变量 0 1 10
SENDMSG 0 -<$str(S$排序写入变量1)>:<$STR(N$排序写入变量1)>
SENDMSG 0 -<$str(S$排序写入变量2)>:<$STR(N$排序写入变量2)>
SENDMSG 0 -<$str(S$排序写入变量3)>:<$STR(N$排序写入变量3)>
例子:

[@获取变量位置N]
#if
#ACT
HumVarRank 变量数字 N$变量位置 0 1
SENDMSG 0 -<$STR(N$变量位置)>
新脚本详细说明(通用格式)
面板通用参数：

针对目前拼图的脚本做了一些优化。功能性的脚本还是PC端一样 。
比如 mapmove..equal small ..等等全都一样

原脚本内容如下做优化修改：

;————————————————————————前端新脚本标签

元素类型	类型说明	原传奇脚本写法
Text	文字	<字体颜色/FCOLOR=69>、可以触发字段颜色{FCOLOR=250}/@跳转1……..
Img	图片,背景图	Img:N:F:X:Y:D/@Label,包括OPENMERCHANTBIGDLG在内
Button	按钮	ImgEx:F:U:H:D:X:Y:P/@Label
Effect	动画，特效	PlayImg 播放图片，特效…..
Input	自定义输入框	INPUTTEXT、INPUTNUM (GEE输入框),扩展输入*号显示为密码项
COUNTDOWN	NPC内容倒计时	COUNTDOWN:10:3:251:0:0/@倒计时结束 (GEE，NPC对话框内倒计时)
ItemShow	物品信息显示	ItemShow:D:F:X:Y:Z/@Label (GEE调用物品信息显示)
CheckBox	勾选,复选框	无 新脚本案例_下载
Layout	点击范围区域	无 新脚本案例_下载
layerid	NPC面板窗口ID	定义ID，可实现窗口是否开启或关闭状态
;————————————————————————

针对以前老脚本,界面显示脚本做一些优化，以前老脚本 位置被固定死。没有这个灵活。想到什么就可以写什么

;————————————————————————

简单例子：

<Text|text=<$NPCNAME>|x=30|y=20|size=18|color=1005>
;依次是，显示的NPC名称变量，X,Y坐标，字体大小，颜色，任意参数可加

不固定位置：

<Text|y=20|size=18|text=<$NPCNAME>|x=30|color=1005>
可写可不写：

<Text|y=20|text=<$NPCNAME>|x=30>
字体大小不要的话，可以不写
颜色不要的话，也可以不写

;————————————————————————

新脚本需要认识的参数：

— 字段1为元素类型,必须. ！！禁止使用 default_x (x为数字 1 2 3)
— 字段可任意缺省

参数	参数说明
通用属性 id(元素ID)	id=, 为数字任填，唯一，不能有重复
children(子节点)	children={1,2,3…} 绑定写有 id=1段的内容
link	响应事件(@触发)
a	显示位置(0=左上角,1=右上角,2=左下角,3=右下角,4=居中)
ax	锚点X
ay	锚点Y
x	坐标X
Y	坐标Y
percentx	坐标X 百分比
pencenty	坐标Y 百分比
width	宽度
height	高度
percentwidth	宽度 百分比
percentheight	高度 百分比
color	X颜色 0-255,颜色 服务端可自定义颜色表 cfg_colour_style.xls
支持闪烁，格式为color=255,254,253，闪烁间隔1s
size	字体大小
圆形进度条
圆形进度条
圆形进度条标签 <CircleBar>

参数
— loadingbg :进度条底图
— loadingbar:进度条bar图
— startper :进度条起始进度 默认为0
— endper :进度条结束进度 默认为100
— time :播放耗时 默认1s播放完
— offsetX、offsetY:进度条bar中心点相对于进度条底图的偏移坐标
— link:跳转

例子:

[@main]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<CircleBar|loadingbg=private/treasure_map_ui/bg_xbzy_02.png|loadingbar=private/treasure_map_ui/bg_xbzy_03.png|startper=0|endper=100|time=1|offsetX=0|offsetY=0|x=50|y=50|link= @跳转>

[@跳转]
#if
#act
SENDMSG 6 圆形进度条读取完毕
面板显示角色内观部件位
面板显示角色内观部件位

— <UIModel>

角色内观UIModel	 
sex	性别0男1女
scale	1默认大小
clothID	衣服内观Looks
clothEffectID	衣服特效ID
格式:(特效ID#模式(0前面;1在后面)#X坐标#Y坐标)多个特效用&隔开
weaponID	武器内观Looks
weaponEffectID	武器特效ID
格式:(特效ID#模式(0前面;1在后面)#X坐标#Y坐标)多个特效用&隔开
headID	头盔内观Looks
headEffectID	头盔特效ID
capID	斗笠内观Looks
capEffectID	斗笠特效ID
shieldID	盾牌
shieldEffectID	盾牌特效ID
veilID	面巾
veilEffectID	面巾特效
hairID	发型
notShowMold	true则不显示裸模
notShowHair	true则不显示头发
百分比显示图片
百分比显示图片
—-百分比图片 <PercentImg>

参数
direction 方向 0从左到右 1从右到左 2从上至下 3从下至上
img 图片路径
minValue 显示图片进度值
maxValue 定义图片最大值

[@百分比显示图片]
#IF
#SAY
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<PercentImg|direction=0|x=44.0|y=57.0|minValue=143|maxValue=143|img=public/bg_szjm_02.png|esc= 0>
自定义进度条百分比读取
自定义进度条百分比显示

进度条
<LoadingBar>
size 文本字体大小
color 文本字体颜色
outline、outlinecolor 描边宽度 描边颜色
direction 方向 0从左到右 1从右到左
loadingbg 进度条底图
loadingbar 进度条滚动图
startper 进度条起始进度
interval 进度条滚动间隔 默认0.05
loadvalue 每个时间间隔滚动的进度值 默认10 (即0.5s滚动到百分百)
offsetX、offsetY 进度条bar中心点相对于进度条底图的偏移坐标
link 跳转
endper 进度条结束进度 默认为100
;例子

[@main]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<LoadingBar|percent=1|size=18|color=253|outline=1|outlinecolor=1|direction=0|loadingbg=public/bg_szjm_03_1.png|loadingbar=public/bg_szjm_03_2.png|startper=0|interval=0.1|loadvalue=1|x=44|y=57|img=public/cuilian/2.png|esc=0|link=@11>


[@11]
#IF
#ACT
SENDMSG 6 进度条读取完毕
自定义列表容器(下滑,左滑动)
自定义列表容器(下滑,左滑动)
自定义列表容器(左右滑动,上下滑动)

— 列表容器
—<ListView>
—<ListView|children={1,2}|direction=xx|bounce=xx|margin=xx|>
— 物品放入框
— direction 方向 1竖向 2横向
— bounce 是否弹性 1是 0否
— margin 子控件间隔
— reload 刷新面板=1 不刷新=0
— default 索引跳转第几个容器
— cantouch 是否可滑动 1默认 0不可
— 例子:

<ListView|children={2,3,4,5,6,7,8,9}|x=33|y=55|width=220|height=440|direction=1|bounce=0|margin=1|reload=0>
— 我想跳转到第ID：9的容器 default=8 因为children= {2,3,4,5,6,7,8,9}里面的ID：9在第8个顺序
— loadStep=3 默认加载容器ID层数 写大型界面有卡顿可以3个配合一起使用效果更佳
— loadCount=4 逐步加载容器ID层数
— loadDelay=1 是否延迟加载 0=取消延迟 1= 延迟加载并刷新

同一脚本ID不可以重复,背景默认ID为1,自己定义ID从2开始
如果容器脚本非常大,导致单页面加载脚本卡,需要用延迟加载功能就不卡了

例子:

[@main]
#IF
#ACT
MOVS$锁定<Img|id=26|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面

[@显示页面]
<Img|bg=1|move=1|reset=0|img=public/1900000610.png>
<Layout|x=775.0|y=1.0|width=80|height=80|link=@exit>
<Button|x=782.0|y=2.0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Img|x=255|y=52|width=2|height=446|img=public/bg_yyxsz_02.png>
<Img|x=270|y=70|img=public/word_sxbt_04.png>
<Img|ax=0|ay=1|x=300.0|y=260.0|width=400|height=120|img=public/bg_hhzy_01_1.png>
<Text|x=363.0|y=400.0|color=255|size=16|text=活动说明：开区一周双倍，开区暴率双倍\活动说明：开区一周双倍，开区暴率双倍\活动说明：开区一周双倍，开区暴率双倍\>
<Img|x=302|y=110|img=public/1900000651.png>
<ItemShow|x=300|y=108|itemid=1|showtips=1|color=1003>
<Img|x=382|y=110|img=public/1900000651.png>
<ItemShow|x=380|y=108|itemid=1|showtips=1>
<Img|x=462|y=110|img=public/1900000651.png>
<ItemShow|x=460|y=108|itemid=1|showtips=1>
<Img|x=542|y=110|img=public/1900000651.png>
<ItemShow|x=540|y=108|itemid=1|showtips=1>
<Img|x=622|y=110|img=public/1900000651.png>
<ItemShow|x=620|y=108|itemid=1|showtips=1>
<Img|x=302|y=180|img=public/1900000651.png>
<ItemShow|x=300|y=178|itemid=1|showtips=1>
<Img|x=382|y=180|img=public/1900000651.png>
<ItemShow|x=380|y=178|itemid=1|showtips=1>
<Img|x=462|y=180|img=public/1900000651.png>
<ItemShow|x=460|y=178|itemid=1|showtips=1>
<Img|x=542|y=180|img=public/1900000651.png>
<ItemShow|x=540|y=178|itemid=1|showtips=1>
<Img|x=622|y=180|img=public/1900000651.png>
<ItemShow|x=619|y=177|itemid=1|showtips=1>

<ListView|children={2,3,4,5,6,7,8,9}|x=33|y=55|width=220|height=440|direction=1|bounce=0|margin=1|reload=0|default=8>

<Img|id=2|children={20}|x=33.0|y=55.0|img=custom/challenge_boss/bg_bosstz_01.png|link=@首领B1>
<Img|id=20|children={21}|x=13|y=10|img=custom/challenge_boss/icon_bosstz_01.png>
<Img|id=21|children={22}||x=2|y=55|img=custom/challenge_boss/bg_bosstz_02.png>
<Text|id=22|children={23}|text=容器案例1|x=110|y=-10|size=18|color=1003>
<Text|id=23|children={24}|text=1/3|x=-90|y=11|size=16|color=255>
<Text|id=24|children={25}|text=等级60|x=100|y=-50|size=16|color=255>
<Img|id=25|children={26}|x=-112|y=5|img=monster_icon/00139.png>



<Img|id=3|children={30}|x=33.0|y=150.0|img=custom/challenge_boss/bg_bosstz_01.png|link=@首领B2>
<Img|id=30|children={31}|x=13|y=10|img=custom/challenge_boss/icon_bosstz_01.png>
<Img|id=31|children={32}||x=2|y=55|img=custom/challenge_boss/bg_bosstz_02.png>
<Text|id=32|children={33}|text=容器案例2|x=110|y=-10|size=18|color=1003>
<Text|id=33|children={34}|text=1/3|x=-90|y=11|size=16|color=255>
<Text|id=34|children={35}|text=等级60|x=100|y=-50|size=16|color=255>
<Img|id=35|children={36}|x=-112|y=5|img=monster_icon/00134.png>


<Img|id=4|children={40}|x=33.0|y=150.0|img=custom/challenge_boss/bg_bosstz_01.png|link=@首领B3>
<Img|id=40|children={41}|x=13|y=10|img=custom/challenge_boss/icon_bosstz_01.png>
<Img|id=41|children={42}||x=2|y=55|img=custom/challenge_boss/bg_bosstz_02.png>
<Text|id=42|children={43}|text=容器案例3|x=110|y=-10|size=18|color=1003>
<Text|id=43|children={44}|text=1/3|x=-90|y=11|size=16|color=255>
<Text|id=44|children={45}|text=等级60|x=100|y=-50|size=16|color=255>
<Img|id=45|children={46}|x=-112|y=5|img=monster_icon/00135.png>


<Img|id=5|children={50}|x=33.0|y=150.0|img=custom/challenge_boss/bg_bosstz_01.png|link=@首领B4>
<Img|id=50|children={51}|x=13|y=10|img=custom/challenge_boss/icon_bosstz_01.png>
<Img|id=51|children={52}||x=2|y=55|img=custom/challenge_boss/bg_bosstz_02.png>
<Text|id=52|children={53}|text=容器案例4|x=110|y=-10|size=18|color=1003>
<Text|id=53|children={54}|text=1/3|x=-90|y=11|size=16|color=255>
<Text|id=54|children={55}|text=等级60|x=100|y=-50|size=16|color=255>
<Img|id=55|children={56}|x=-112|y=5|img=monster_icon/00136.png>


<Img|id=6|children={60}|x=33.0|y=150.0|img=custom/challenge_boss/bg_bosstz_01.png|link=@首领B5>
<Img|id=60|children={61}|x=13|y=10|img=custom/challenge_boss/icon_bosstz_01.png>
<Img|id=61|children={62}||x=2|y=55|img=custom/challenge_boss/bg_bosstz_02.png>
<Text|id=62|children={63}|text=容器案例5|x=110|y=-10|size=18|color=1003>
<Text|id=63|children={64}|text=1/3|x=-90|y=11|size=16|color=255>
<Text|id=64|children={65}|text=等级60|x=100|y=-50|size=16|color=255>
<Img|id=65|children={66}|x=-112|y=5|img=monster_icon/00137.png>


<Img|id=7|children={70}|x=33.0|y=150.0|img=custom/challenge_boss/bg_bosstz_01.png|link=@首领B6>
<Img|id=70|children={71}|x=13|y=10|img=custom/challenge_boss/icon_bosstz_01.png>
<Img|id=71|children={72}||x=2|y=55|img=custom/challenge_boss/bg_bosstz_02.png>
<Text|id=72|children={73}|text=容器案例6|x=110|y=-10|size=18|color=1003>
<Text|id=73|children={74}|text=1/3|x=-90|y=11|size=16|color=255>
<Text|id=74|children={75}|text=等级60|x=100|y=-50|size=16|color=255>
<Img|id=75|children={76}|x=-112|y=5|img=monster_icon/00138.png>


<Img|id=8|children={80}|x=33.0|y=150.0|img=custom/challenge_boss/bg_bosstz_01.png|link=@首领B7>
<Img|id=80|children={81}|x=13|y=10|img=custom/challenge_boss/icon_bosstz_01.png>
<Img|id=81|children={82}||x=2|y=55|img=custom/challenge_boss/bg_bosstz_02.png>
<Text|id=82|children={83}|text=容器案例7|x=110|y=-10|size=18|color=1003>
<Text|id=83|children={84}|text=1/3|x=-90|y=11|size=16|color=255>
<Text|id=84|children={85}|text=等级60|x=100|y=-50|size=16|color=255>
<Img|id=85|children={86}|x=-112|y=5|img=monster_icon/00140.png>


<Img|id=9|children={90}|x=33.0|y=150.0|img=custom/challenge_boss/bg_bosstz_01.png|link=@首领B8>
<Img|id=90|children={91}|x=13|y=10|img=custom/challenge_boss/icon_bosstz_01.png>
<Img|id=91|children={92}||x=2|y=55|img=custom/challenge_boss/bg_bosstz_02.png>
<Text|id=92|children={93}|text=容器案例8|x=110|y=-10|size=18|color=1003>
<Text|id=93|children={94}|text=1/3|x=-90|y=11|size=16|color=255>
<Text|id=94|children={95}|text=等级60|x=100|y=-50|size=16|color=255>
<Img|id=95|children={96}|x=-112|y=5|img=monster_icon/00130.png>


<$STR(S$锁定)>


[@首领B1]
#IF
#ACT
MOV S$锁定 <Img|id=26|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面


[@首领B2]
#IF
#ACT
MOV S$锁定 <Img|id=36|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面
SENDMSG 0 AAAAAAAAAA


[@首领B3]
#IF
#ACT
MOV S$锁定 <Img|id=46|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面

[@首领B4]
#IF
#ACT
MOV S$锁定 <Img|id=56|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面

[@首领B5]
#IF
#ACT
MOVS $锁定 <Img|id=66|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面

[@首领B6]
#IF
#ACT
MOVS$锁定<Img|id=76|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面

[@首领B7]
#IF
#ACT
MOV S$锁定 <Img|id=86|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面

[@首领B8]
#IF
#ACT
MOV S$锁定 <Img|id=96|x=-29|y=-20|width=230|height=90|img=public/1900000678_1.png|scale9b=0|scale9t=10|scale9r=0>
GOTO @显示页面
NPC调用装备信息
NPC调用装备信息
ItemShow物品显示 把物品放到NPC面板上显示
下面参数重要说明:不要随便改变字符大小写,参数的前后位置可以任意

<ItemShow|itemid=10598|itemcount=1|showtips=1|x=479.0|y=326.0|link=@跳转>
支持ItemShow @跳转

ItemShow=参数1 不要修改他的大小写否则出错
itemid=物品表物品ID 匹配道具表或装备表的IDX 如:XX\Mir200\Envir\Data\cfg_item.xls 或cfg_equip.xls 表的Idx列编号
itemcount=显示数量 0=不显示数量 1=显示数量
showtips=显示属性 0=不显示属性 1=显示属性
bgtype=显示外框 0＝不显示外框 1＝显示外框
grey=灰色显示 0＝正常显示 1＝灰色显示
lock=显示锁图标 0＝不显示 1＝显示
color 数量文本颜色
dblink 双击触发
NPC对话框内倒计时
NPC对话框内倒计时

<COUNTDOWN|a=0|x=0|y=0|time=xx|count=xx|size=xx|color=xx|link=@触发>
标签1： COUNTDOWN 秒数
标签2： TIMETIPS 天数+小时+分钟+秒

支持参数
— — 倒计时
— — time 倒计时时间
— — link 脚本命令
— — count 循环次数
— — size 文本大小
— — color 文本颜色

COUNTDOWN新增参数
— showWay 参数(0,1)
0=[xx秒]
1=[小于1天 xx:xx:xx 大于1天 xx天xx时xx分]


例子
[@main]
#IF
#SAY
<Img|children={0,1,2,3,4,5,6,7}|a=1|x=737.0|y=201.0|reset=1|move=1|img=private/revive/bg_swfh_1.png|bg=1>
<Layout|id=0|width=348|height=200>
<Text|id=1|x=163|y=73|size=16|color=1006|text=消耗：　　x2>
<Text|id=2|x=110|y=15|size=18|color=1001|text=死亡复活>
<Text|id=3|x=77.0|y=45.0|size=16|color=1006|text=你被 牛魔王 杀死了！>
<Img|id=4|x=204.0|y=70.0|width=35|height=28|img=item/item_0/000124.png>
<COUNTDOWN|id=5|x=70|y=73|time=30|count=1|size=16|color=249|link=@复活1>
<Button|id=6|x=45|y=100|pimg=public/1900000652.png|nimg=public/1900000653.png|color=1020|size=17|text=免费复活|link=@复活1>
<Button|id=7|x=170|y=100|pimg=public/1900000652.png|nimg=public/1900000653.png|color=1020|size=17|text=原地复活|link=@复活2>
范围大小点击区域
范围大小点击区域

<Layout|width=50|height=50|color=xx|link=@触发>
— — 容器
— — width 容器宽度
— — height 容器高度
— — color 容器颜色 (不写颜色为透明，0-255为专用调整颜色)



图上所示：只要是红色区域都能触发！
复选框组件
复选框组件
—“CheckBox|id=0|children={1,2,3...}|checkboxid=xx|nimg=xx|pimg=xx|default=xx|submit=xx|delay=xx|count=xx|link=@触发“

— — 复选框
— — checkboxid 复选框ID 用于提交数据,ID用数字变量名,返回变量值0和1,0表示没有勾选1表示勾选
— — nimg 未选择时显示的图片
— — pimg 选择时显示的图片
— — default 默认选择状态 1显示 0不显示
— — delay 自动提交时间(执行link=@触发间隔时间)
— — count 自动提交次数(点击后执行link=@触发次数)

说明:checkboxid参数支持返回勾选状态 0 1 ,设置方式 checkboxid=变量 (必须是N变量)
例如:N4变量不勾选状态=0 勾选后N4变量=1

范例:

[@main]
<CheckBox|x=50.0|y=50.0|nimg=public/1900000550.png|pimg=public/1900000551.png|checkboxid=1|default=1|count=3|delay=1|checkboxid=N4|default=0|link=@勾选触发>


[@勾选触发]
#if
#act
sendmsg 6 无效变量：<$str(N4)>
;常量：<$npcparams(类型,变量)>
;类型：1=输入框，2=勾选框，3=滑动条，4=下拉框
;返回值常量只在当前触发接口下有效！
SENDMSG 6 有效常量：<$NPCPARAMS(2,N4)>
获取身上物品显示到格子里面
EquipShow获取身上物品显示到格子里面
—<EquipShow>

<EquipShow|index=xx|showtips=xx|link=@脚本命令>
— index 物品位置(0-55)
— showtips 是否显示tips 0=不显示 1=显示(移动端生效,PC端无效)

— bgtype 是否显示背景图 0=不显示 1=显示

— scale 缩放比例

— link 单击触发 @脚本命令

— dblink 双击触发 @脚本命令
— reload 刷新面板=1 不刷新=0

//;EquipShow例子

[@main]
#IF
#SAY
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show= 0>
<Layout|x=545|y=0|width=80|height=80|link= @exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<EquipShow|index=1|showtips=1|link=@脚本命令>
;—————————————————————————————————————————————

ItemShow按物品IDX显示到格子里面
—<ItemShow>

<ItemShow|itemid=xx|itemcount|showtips=xx|link=@脚本命令>
—itemname 装备名字，按装备名字显示
— itemid 物品id
— itemcount 物品数量
— color 数量颜色
— showtips 是否显示tips
— link 单击触发 @脚本命令
— dblink 双击触发 @脚本命令
— grey 灰化显示
— lock 1/0 显示锁图标

//;ItemShow例子

[@main]
#IF
#SAY
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show= 0>
<Layout|x=545|y=0|width=80|height=80|link= @exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<ItemShow|x=48.0|y=37.0|width=70|height=70|itemid=20000|itemcount=99|showtips=1|bgtype=1|color=250>
;—————————————————————————————————————————————

DBItemShow 按物品的唯一ID显示到格子里面
— <DBItemShow>

<DBItemShow|x=0|y=0|makeindex=22125|link=@跳转触发>
— makeindex 唯一ID
— showtips 是否显示tips
— link 单击触发 @脚本命令
— dblink 双击触发 @脚本命令
— grey 灰化显示
— showstar 显示星级 1=显示 0=不显示

//;DBItemShow例子

[@main]
#IF
#SAY
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<DBItemShow|x=0|y=0|makeindex=22125|link=@跳转触发>
;—————————————————————————————————————————————

背包道具显示到格子后,点击产生勾选效果
—双击触发link=@标签 其他参数一样
—<DLINKITEMS>

<DLINKITEMS|id=3|condition=*|select=<$STR(S0)>|count=16|row=4|x=240|y=15|link=@双击穿戴>
—<BAGITEMS>

<BAGITEMS|condition=xx#xx,xx#xx,|select=1,2,3|count=xx|row=1|link=@脚本命令>
— condition StdMode#Shape,StdMode#Shape
— select 已经选择的道具唯一ID
— count 格子数量
— row 显示行数
— link 单击触发 @脚本命令

— dblink 双击触发 @脚本命令

— selecttype 选择类型 0=多选 1=单选
— showstar 星级显示 1=显示 0=不显示
— conditionEx (注意大小写) 过滤星级 0=不过滤 1=过滤
— conditionParam (注意大小写) 过滤星级等级
— conditionOnOff (注意大小写) 显示星级条件 0=为星级小于设定条件值不显示 1=为大于设定条件值不显示
— exclude 勾选完物品唯一ID 不显示在当前同一组件内 格式:exclude=<$str(s0)>
— filter1 排除道具ID,排除道具ID(多个,逗号分隔)
— filter2 排除道具名,排除道具名(多个,逗号分隔)
— filter3 只显示道具ID或道具名,道具ID或道具名 (多个,逗号分隔;支持ID和道具名同时用)

//;BAGITEMS例子

[@MAIN]
#IF
#ACT
#SAY
<BAGITEMS|id=3|condition=*|select=<$STR(S0)>|count=12|row=2|x=0|y=0|link=@选择物品2>

[@选择物品2]
#IF
#ACT
SendMsg 0 --【】--<$STR(S0)>
GOTO @MAIN
说明
变量S0 是返回被点选的物品的唯一ID 点选多个物品就会返回多个ID 用;号分割
跳转回显示界面 会出现勾选效果

;—————————————————————————————————————————————

获取身上装备并显示到格子里
—<EQUIPITEMS>

<EQUIPITEMS|positions=*|select=<$STR(S0)>|count=xx|row=1|link=@脚本命令>
— positions 装备位置
— select 已经选择的道具唯一ID
— count 格子数量
— selecttype 选择类型 0=多选 1=单选
— showstar 显示星级 1=显示 0=不显示
— row 显示行数

— iwidth 元素宽

— iheight 元素高

— iimg 元素背景图
— link 脚本命令
— <$STR(S0)> 物品唯一ID写入变量

//;EQUIPITEMS例子

[@MAIN]
#IF
#SAY
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<EQUIPITEMS|x=85.0|y=42.0|select=<$STR(S0)>|positions=*|count=4|row=1|link= @脚本命令>

[@脚本命令]
#IF
#ACT
SendMsg 0 --【】--<$STR(S0)>
GOTO @MAIN
;—————————————————————————————————————————————

MKItemShow 按唯一ID显示物品到物品框 (人物数据加英雄数据)

—<MKItemShow> 其他参数和DBItemShow一致

<MKItemShow|x=700|y=320|makeindex=2610456|count=100|showtips=1|bgtype=1|canmove=1|link=@tttt>
— link 双击触发和拖动到背包触发@脚本命令

— canmove 可拖动参数 0不可拖动 1可拖动

;—————————————————————————————————————————————

英雄相关

—<HEROEquipShow> 参数等同 EquipShow

—<HEROEQUIPITEMS> 参数等同 EQUIPITEMS

—<HERODBItemShow> 参数等同 DBItemShow

—<HEROBAGITEMS> 参数等同 BAGITEMS

宠物相关

—<PETEQUIPSHOW> : 宠物装备图标 参数等同EquipShow
自定义播放(特效)
自定义播放(特效)
<Effect|effectid=xxxx|effecttype=xx|scale=xx>
— — 特效
— — effectid 特效id
— — effecttype 特效类型 0.特效 1.npc 2.怪物 3.技能 4.人物 5.武器 6.翅膀 7.发型 8.盾牌
— — count 播放次数
— — act 特效动作 0.待机 1.走 2.攻击…
— — dir 特效方向 0.上 1.右上 2.右 …
— — speed 特效速度 1.正常速度
— — scale 缩放比例 1.正常缩放
自定义输入框
自定义输入框
<Input|inputid=xx|type=xx|width=xx|height=xx|color=xx|size=xx|mincount=xx|maxcount=xx|errortips=xx>
— — Input 输入框
— — inputid(1~9) 输入框ID 用于提交数据
— — type 输入类型 0任意文本 1数字 2密码
— — place 空着时提醒文本
— — placecolor 空着时提醒文本颜色
— — width 输入框宽度
— — height 输入框高度
— — color 输入文本颜色
— — size 输入文本大小
— — mincount 最小输入字符数
— — maxcount 最大输入字符数
— — errortips 输入类型不符提醒
— — isChatInput 开启输入内容敏感字符库过滤,适用喊话敏感字屏蔽
— — onlyCh 输入仅能中文 1仅中文
— — submitInput (1~9) 提交输入框内容可以提交多个(格式：submitInput=3,4,5)
— — 输入的字符常量<$NPCINPUT(X)> X= 1~9

;例子

[@自定义输入框]
#IF
#ACT
#SAY
<Img|x=-503.0|y=-168.0|width=2000|height=2000|bg=1|img=public/1900000651_1.png>
<Img|x=-503.0|y=-168.0|width=2000|height=2000|img=public/1900000651_1.png>
<Img|x=-503.0|y=-168.0|width=2000|height=2000|img=public/1900000651_1.png>
<Img|x=446.0|y=179.0|img=public/lock_2.png>
<Text|x=484.0|y=230.0|color=255|size=40|text=限制登录>
<Img|x=486.0|y=294.0|img=public/1900000668.png>
<Img|x=486.0|y=294.0|img=public/1900000668.png>
<Img|x=486.0|y=294.0|img=public/1900000668.png>
<Input|x=492.0|y=297.0|width=145|height=25|size=18|errortips=1|mincount=6|color=255|maxcount=12|inputid=1|type=1>
<Button|x=513.0|y=341.0|nimg=public/1900000660.png|submitInput=1|pimg=public/1900000661.png|size=18|color=1003|text=密码登录|link=@sig>
<Text|x=25|y=20|color=255|size=22|text=Ver 1.0.0>
<Layout|width=2000|height=2000>

[@sig]
#IF
CHECKTEXTLIST ..\QuestDiary\代理登录\密码设定.txt <$NPCINPUT(1)>
#ACT
Mov U0 1
SENDMOVEMSG 1 224 162 350 1 密码正确！欢迎您登录<$SERVERNAME>区！
#ELSEACT
SendCenterMsg 249 255 密码错误！ 0 3
自定义图片Img
自定义图片Img
<Img|img=xxx.png|bg=1|move=1|reset=1|show=0|layerid=0|width=xx|height=xx|scale9l=xx|scale9r=xx|scale9t=xx|scale9b=xx|link=@脚本命令>
— img 图片路径
— bg 是背景图
— esc ESC关闭
— move 可移动
— reset 重置界面坐标
— show 显示位置 0左上 1右上 2左下 3右下 4中间
— layerid 界面ID
— loadDelay 延迟加载剩余界面 1=延迟 0=不延迟
— hideMain=1 隐藏UI界面
— forbidBagEquip=1 禁止打开背包装备栏
— scale9l 九宫拉伸 距左侧距离
— scale9r 九宫拉伸 距右侧距离
— scale9t 九宫拉伸 距上方距离
— scale9b 九宫拉伸 距下方距离
— grey 灰化显示 0默认 1灰色
— bagPos 背包位置 1左边 0右边
— flip 翻转显示 0默认 1翻转
自定义文字按钮
自定义文字按钮
<Button|nimg=xx|pimg=xx|text=按钮文字|color=255|size=12|width=xx|height=xx|link=@触发>"
— — 按钮
— — nimg 正常图片路径
— — pimg 按下图片路径
— — text 按钮文字
— — color 文本颜色
— — size 文本大小
— — grey 显示颜色 0.默认 1.灰色
— — tips 鼠标悬停提醒文字备注
— — tipsx 鼠标悬停提醒文本X偏移
— — tipsy 鼠标悬停提醒文本Y偏移
— — tipWidth 鼠标悬停提醒文本宽度设置
— — textwidth 文本最大宽度
— — clickInterval 点击间隔 单位:毫秒

官方提供的按钮资源：

<Button|nimg=public/1900000652.png|pimg=public/1900000653.png|text=按钮文字|color=255|size=12|link=@触发>
<Button|nimg=public/1900000660.png|pimg=public/1900000661.png|text=按钮文字|color=255|size=12|link=@触发>
<Button|nimg=public/1900000662.png|pimg=public/1900000663.png|text=按钮文字|color=255|size=12|link=@触发>
<Button|nimg=public/1900000663_1.png|pimg=public/1900000663_2.png|text=按钮文字|color=255|size=12|link=@触发>
<Button|nimg=public/1900000673.png|pimg=public/1900000674.png|text=按钮文字|color=255|size=12|link=@触发>
<Button|nimg=public/1900000679.png|pimg=public/1900000679_1.png|text=按钮文字|color=255|size=12|link=@触发>
<Button|nimg=public/1900000680.png|pimg=public/1900000680_1.png|text=按钮文字|color=255|size=12|link=@触发>
自定义文字信息
自定义文字信息
;触发

"<Text|id=1|children={1,2,3...}|a=0|x=0|y=0|text=测试文本|color=255|size=12|link=脚本命令>"
"<Text|id=0|children={1,2,3...}|a=0|x=0|y=0|text=测试文本|color={255,254,253}|size=12|link=脚本命令>"
"<Text|text=测试文本|color=xx|size=12|scrollWidth=50|link=@脚本命令>"
;显示内容不触发

—<Text|text=测试文本|color=255|size=12>< BR>—<Text|text=测试文本|color=255,254,253|size=12>
— — 显示文本
— — text 文本
— — color 文本颜色 支持闪烁，格式为{255,254,253}，闪烁间隔1s
— — size 文本大小
— — scrollWidth 滚动区域宽度
— — scrollWay 滚动方式 — 0 从右到左 1 从下到上
— — scrollTime 滚动时间
— — scrollHeight 滚动区域高度
— — clickInterval 点击间隔 单位:毫秒
— — auto 自动执行秒数 （配合platform参数使用)
— — platform 平台 1 PC端 2 手机端
— — simplenum 简化数值 1 （超万显示万为单位 超亿显示亿为单位）
— — tips 鼠标经过提醒文字备注
— — tipsx 鼠标经过提醒文本X偏移
— — tipsy 鼠标经过提醒文本Y偏移
— — outline 描边大小
— — outlinecolor 描边颜色
自定义序列帧播放
自定义序列帧播放
"<Frames id=0 children={1,2,3...} a=0 x=0 y=0 width=xx height=xx prefix=xx suffix=xx count=xx speed=xx loop=xx>"
— — 序列帧
— — prefix 前缀
— — suffix 后缀
— — count 图片数量
— — speed 播放速度 毫秒
— — loop 是否循环 -1.循环 1.播放1次 2.播放2次
— — finishframe 停留哪个帧
— — finishhide 完成是否隐藏

<Frames|suffix=.png|prefix=public/word_fubentg_|count=10|loop=-1|speed=100>
NPC文字按钮显示备注
NPC文字按钮备注显示
tips=内容
tipsx=显示坐标X
tipsy=显示坐标Y
^=换行符

注意:内容必须放到{}里面 如果使用<>点击触发不接触
例子:

[@main]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Text|x=25|y=20|color=255|size=20|tips={欢迎你查看/FCOLOR=251}^{996引擎/FCOLOR=254}|tipsx=10|tipsy=70|text=www.996m2.com>
<Button|x=386.0|y=102.0|color=255|size=18|tips={欢迎你查看/FCOLOR=251}^{996引擎/FCOLOR=254}|tipsx=10|tipsy=70|mimg=public/00000363.png|pimg=public/00000362.png|nimg=public/00000361.png>
<Img|x=71.0|y=81.0|tips={欢迎你查看/FCOLOR=251}^{996引擎/FCOLOR=254}|tipsx=10|tipsy=70|img=public/1900000651_3.png>

自定义富文本信息
自定义富文本信息

— 富文本
— <RText>

<RText|text='<我是富文本/FCOLOR=254>'|text=>
— text 内容
— size 字体大小
— color 字体颜色
— width 富文本宽度
— scrollWidth 滚动区域宽度
— scrollWay 滚动方式 — 0 从右到左 1 从下到上
— scrollTime 滚动时间
— scrollHeight 滚动区域高度
— outline 描边大小
— outlinecolor 描边颜色
刮刮乐面板控件
刮刮乐面板控件
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<ScrapePic|x=123.0|y=50.0|showimg=public/word_fubentg_11.png|clearhei=20|movetime=1|link=@exit>
刮图
参数	解释
<ScrapePic>	
showimg	展示图片资源
maskimg	遮罩图片资源 默认 “public/mask_1.png”
clearhei	刮除高度（橡皮擦大小）
movetime	移动橡皮擦的触发时间
begintime	开始点击到结束触发间隔（移动橡皮就开始计时）
link	结束触发
begintime movetime	两个只能用一个
滑动拉杆
滑动拉杆

— Slider: 滑动拉杆
— sliderid：滑动条ID 用于提交数据 //只支持 N变量(例如:N10)； 其他类型变量 包含自定义N变量 都不支持
例1：sliderid=N10 滑动获取返回值常量<$npcparams(3,N10)> 客户端常量：$STM(SLIDERV_N10)
<$npcparams(3,N10)>只在当前触发接口下有效，
$STM(SLIDERV_N10) 客户端常量只能显示在面板上，
— bgimg：拖动背景资源 为空时,默认路径public/bg_szjm_01.png
— barimg：拖动条资源 为空时,默认路径public/bg_szjm_02.png
— ballimg：拖动球资源 为空时,默认路径public/bg_szjm_02_1.png
— width：宽度 为空时,默认素材的宽度
— height：高度 为空时,默认素材的高度
— defvalue：默认展示值 为空时,默认为0
— maxvalue：拖动最大值 为空时,默认为100
— link：跳转触发

<Slider|sliderid=N0|x=50.0|y=60.0|width=400|height=14|maxvalue=10000|defvalue=3000|bgimg=public/bg_szjm_01.png|barimg=public/bg_szjm_02.png|ballimg=public/bg_szjm_02_1.png>
脚本示例：

[@main]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<ItemShow|x=26.0|y=18.0|width=70|height=70|itemid=10005|itemcount=1|showtips=1|bgtype=1>
<ItemShow|x=24.0|y=97.0|width=70|height=70|itemid=10006|itemcount=1|showtips=1|bgtype=1>
<Text|x=150.0|y=22.0|size=18|text=购买数量:$STM(SLIDERV_N1)瓶>
<Text|x=335.0|y=43.0|size=20|text=$STM(SLIDERV_N1)%>
<Text|x=150.0|y=109.0|size=18|text=购买数量:$STM(SLIDERV_N2)瓶>
<Text|x=335.0|y=130.0|size=20|text=$STM(SLIDERV_N2)%>
<Button|x=394.0|y=37.0|color=255|size=18|pimg=public/1900000674.png|nimg=public/1900000673.png|text=购买|link=@购买1>
<Button|x=394.0|y=119.0|color=255|size=18|pimg=public/1900000674.png|nimg=public/1900000673.png|text=购买|link=@购买2>
<Slider|sliderid=N1|x=122.0|y=50.0|width=200|maxvalue=100|defvalue=0|link=@滑动触发1>
<Slider|sliderid=N2|x=122.0|y=135.0|width=200|maxvalue=100|defvalue=0|link=@滑动触发2>


[@滑动触发1]
#act
;常量：<$npcparams(类型_变量)>
;类型：1=输入框，2=勾选框，3=滑动条，4=下拉框
;返回值常量只在当前触发接口下有效！、
sendmsg 7 无效变量：<$str(N1)>
sendmsg 7 有效变量：<$npcparams(3,N1)>

sendmsg 6 选择购买强效金创药【<$npcparams(3,N1)>】瓶！
mov N$临时赋值变量1 <$npcparams(3,N1)>


[@滑动触发2]
#act
sendmsg 6 选择购买强效魔法药【<$npcparams(3,N2)>】瓶！
mov N$临时赋值变量2 <$npcparams(3,N2)>



[@购买1]
#if
LARGE N$临时赋值变量1 0
#act
give 强效金创药 <$str(N$临时赋值变量1)>
sendmsg 6 免费购买了<$str(N$临时赋值变量1)>瓶强效金创药！
mov N$临时赋值变量1 0
break
#elseact
sendmsg 9 请先选择购买的数量！

[@购买2]
#if
LARGE N$临时赋值变量2 0
#act
give 强效魔法药 <$str(N$临时赋值变量2)>
sendmsg 6 免费购买了<$str(N$临时赋值变量2)>瓶强效魔法药！
mov N$临时赋值变量2 0
break
#elseact
sendmsg 9 请先选择购买的数量！
菜单拉选项
菜单拉选项
菜单拉选项标签：<menuid>

参数
— menuid：下拉菜单ID 用于提交数据 //只支持S变量 如S1 ；—其他类型变量,包含S自定义变量 都不支持
例2：sliderid=S1 返回变量值<$npcparams(4,S1)>

— img：展示底资源 为空时,默认路径public/1900000668.png
— arrowimg：箭头图资源 为空时,默认路径public/btn_szjm_01.png
— selectimg：选中图片资源 为空时,默认路径public/1900000678.png
— listimg：菜单列表底图资源 为空时,默认路径public/1900000668.png
— width：宽度 为空时,默认素材的宽度
— height：高度 为空时,默认素材的高度
— itemname：菜单列表文本 #分隔
— select：默认选择文本
— direction：方向 0下拉 1上拉
— itemhei：单条菜单列表项高
— fontsize：字体大小
— fontcolor：字体颜色值
— selectcolor：选中的字体颜色值
—-maxhei: 下拉内容高于这个参数则可以上下滑动

— link：跳转触发

 <MenuItem|menuid=S0|x=300|y=50|itemname=刘德华#张学友#黎明#郭富城|select=刘德华|a=3|direction=0|fontcolor=250|selectcolor=254|fontsize=20|select=选择人物|itemhei=30|img=public/1900000668.png|arrowimg=public/btn_szjm_01.png|selectimg=public/1900000678.png|listimg=public/1900000668.png>
例:

[@main]
#say
<Text|x=22.0|y=69.0|color=251|size=18|text=福利多多：免费领取物品！>
<MenuItem|menuid=S1|x=180|y=166|itemname=裁决之杖#骨玉权杖#龙纹剑#1000元宝|a=3|direction=1|fontcolor=255|selectcolor=254|fontsize=20|select=选择物品|itemhei=30|link=@菜单触发1>
<Button|x=202.0|y=134.0|color=255|size=18|pimg=public/1900000674.png|nimg=public/1900000673.png|text=免费领取|link=@领取>


[@菜单触发1]
#act
sendmsg 6 无效变量：<$str(S1)>
;常量：<$npcparams(类型,变量)>
;类型：1=输入框，2=勾选框，3=滑动条，4=下拉框
;返回值常量只在当前触发接口下有效！
sendmsg 6 有效常量：<$npcparams(4,S1)>
MOV S$临时赋值 <$npcparams(4,S1)>

[@领取]
#if
not equal S$临时赋值
#act
GIVE <$str(S$临时赋值)> 1
sendmsg 6 免费领取了【<$str(S$临时赋值)>】物品！
mov S$临时赋值
break
#elseact
sendmsg 9 请先选择物品！
前端物品货币展示
前端物品货币需求展示
标签CostItem
—-itemscale 缩放参数
—-fontsiz 字号
—-itemid 物品IDX
—-itemcount 物品数量
—-title 标题文本(未配置则默认显示)

范例：

<CostItem|x=166.0|y=120.0|itemid=1|itemcount=200000|title=进入扣除>
检测是否为面对面
面对面设置
;例子

[@面对面交易]
#IF
EQUAL <$DEALFTF> 1
#act
SENDMSG 6 你开启了面对面交易
break

#IF
EQUAL <$DEALFTF> 0
#act
SENDMSG 6 你没有开启面对面交易
break
检测当前攻击或者死亡目标类型
检测当前攻击或者死亡目标类型
格式: CHECKCURRTARGETRACE 控制符(= ,>,<)数据库Race值

该命令只有在死亡触发和攻击触发中使用

[@MagicStruck]
#IF
CHECKCURRTARGETRACE = 0
#SAY
当前是人物
BREAK

#IF
CHECKCURRTARGETRACE = 1
#SAY
当前是怪物
BREAK

#IF
CHECKCURRTARGETRACE = 2
#SAY
当前是英雄
BREAK


#IF
CHECKCURRTARGETRACE = 60
#SAY
当前是人形怪
BREAK
#OR检测命令
OR脚本处理
比如:

#OR
CHECKLEVEL 85
checkgamegold > 49999
#ACT
SendMsg 5 检测通过
两个条件只有一个符合.即可往下继续执行
检测背包矿石品质
检测背包矿石品质

检测格式:CheckMine 矿石名字 数量 操作符 (+ - =) 品质0-99
回收格式:TakeMine 矿石名字 数量 操作符 (+ - =) 品质0-99

例子:

[@检测背包矿石]
#IF
CheckMine 黑铁矿石 5 > 10
#ACT
TakeMine 黑铁矿石 5 > 10
SENDMSG 0 背包中有5个纯度大于10的黑铁矿石.
#ELSEACT
SENDMSG 0 你背包没有5个纯度大于10的黑铁矿石.
检测当前人物是否佩带指定物品
检测当前人物是否佩带指定物品
格式:
CHECKITEMW 物品名 数量

============================

[@TEST]
#IF
CHECKITEMW 力量戒指 1
#elsesay
你身上没有力量戒指\ \
#elseact
break
检测地图范围怪物数量
检测地图范围怪物数量

格式: CHECKRANGEMONCOUNTEX 地图名称 怪物名称 X坐标 Y坐标 范围 控制符(=,>,<) 数量

例子:

[@main]
#IF
CHECKRANGEMONCOUNTEX 3 稻草人 333 333 10 = 10
#ACT
SENDMSG 0 土城稻草人等于10个
#ELSEACT
SENDMSG 6 土城稻草人小于10个
检测极品装备功能
检测极品装备功能

格式:CHECKITEM 物品名称 数量 是否为极品 为空检测全部 1检测极品

例子:

[@检测背包全部]
#IF
CHECKITEM 屠龙 1
#ACT
SENDMSG 6 你背包种有一把屠龙

[@检测背包极品]
#IF
CHECKITEM 屠龙 1 1
#ACT
SENDMSG 6 你背包种有一把极品屠龙
检测命令取反NOT[!]
检测命令取反NOT

格式:NOT 命令 > 50 //检测人物物品算不大于50

例子:

[@main]
#IF
NOT CHECKGAMEGOLD > 50 //检测人物元宝算不大于50
#ACT
SENDMSG 5 你身上没有50元宝

[@main_1]
#IF
NOT CHECKLEVELEX > 80 //检测人物等级不大于80级
#ACT
SENDMSG 5 你的等级不足80级

[@main_2]
#IF
NOT EQUAL P0 5 //检测变量P0是否不等于5
#ACT
SENDMSG 5 <$STR(P0)>变量不等于5

[@main_3]
#IF
NOT H.CHECKLEVELEX > 80 //检测英雄等级不大于80级
#ACT
SENDMSG 5 你的英雄等级不足80级
检测人物身上物品持久
检测人物身上物品持久
格式:CheckItemDura 位置(0-55) 操作法(> = <) 持久(1-65000) 模式(0,1)
说明:默认模式=0表示检测物品持久下限,模式=1时检测物品持久上限.

例子:检测物品持久下限

[@Main]
#IF
CheckItemDura 1 > 30000 0
#SAY
武器持久下限大于30.
例子:检测物品持久上限

[@Main]
#IF
CheckItemDura 1 > 30000 1
#SAY
武器持久上限大于30.
检测人物是否是离线挂机
检测人物是否是离线挂机
格式:CheckOffline
检测人物是否在线
检测人物是否在线

Checkonline

例子:

[@main]
#IF
Checkonline
#SAY
在线

[@main]
#IF
996.Checkonline
#SAY
996在线

[@main]
#IF
S1.Checkonline
#SAY
<$STR(S1)>在线
检测人物是否在指定范围之内
功能: 检测人物是否在指定范围之内
格式: CheckHumInRange 地图 坐标X 坐标Y 范围(0 — 500)
说明: 地图=Self时表示当前地图.

例子: 检测人物是否在盟重安全区.

#IF
CheckHumInRange 3 330 330 5
#SAY
你在盟重安全区发呆呢..
检测人物是否重叠
格式: IsDupMode 模式(0检测所有对象(包括人物、怪物、NPC)，1只检测是否有人物)

[@Main]
#IF
IsDupMode 1
#SAY
不要和其他人站在一起

[@Main]
#IF
IsDupMode 0
#SAY
不要和其他人或怪物站在一起
检测人物幸运值
功能：检测人物幸运值。

格式：CheckLuckPoint 控制符(=,>,<) 数量

[@Main]
#IF
CheckLuckPoint > 1
#SAY
幸运值大于 1
#ELSESAY
幸运值小于 1
检测人物在线时长[!]
功能：
可以检查人物在线时间长度。

格式：
ONLINELONGMIN (> < =) 支持变量操作

#if
ONLINELONGMIN > 10
#say
在线时间大于 10分钟
检测是否进入攻城范围
格式: CHECKCASTLEWARAREA 城堡名称

[@Main]
#IF
CHECKCASTLEWARAREA 沙巴克
#SAY
你已经进入进入攻城的范围
检测是否是本月的第几天
功能: 检测是否是本月的第几天.
格式: DAYOFMONTH 天数(1-31) 天数(1-31)
说明: 第二个参数可省略.

例子: 检测是否本月的前7天

[@main]
#IF
DAYOFMONTH 1 10
#SAY
本月10号之前.
例子: 检测是否是本月的第一天

[@main]
#IF
DAYOFMONTH 1
#SAY
今天是1号,新的一个月又开始了.
检测行会名称
检测行会名称
CHECKOFGUILD功能：检查行会名称

格式：

#if
CHECKOFGUILD 行会名称
#say
行会正确
检测是否在摆摊
摆摊
格式: CHECKSHOPSTALLSTATUS

[@main]
#IF
CHECKSHOPSTALLSTATUS
#SAY
正在摆摊
#ELSE
没有摆摊
检测是否正在攻城
格式: CHECKUNDERWAR 城堡名称

[@Main]
#IF
CHECKUNDERWAR 沙巴克
#SAY
沙巴克正在攻击战
检测现在是几月
功能: 检测现在是几月
格式: MONTHOFYEAR 月份(1-12) 月份(1-12)
说明: 第二个参数可省略.

例子: 检测是否7月—8月

[@main]
#IF
MONTHOFYEAR 7 8
#SAY
暑假期间大家玩的开心点.
例子: 检测是否1月

[@main]
#IF
MONTHOFYEAR 1
#SAY
新的一年开始了.
检测行会成员人数
功能: 检测行会成员人数
格式:
CheckGuildMemberCount 控制符 <.=.> 数量

#IF
CheckGuildMemberCount > 100
#SAY
行会成员大于100人.
检测血量，魔法百分比
检测血量，魔法百分比
格式：
CHECKHPPER 控制符(=,>,<) 百分比(0-100)
CHECKMPPER 控制符(=,>,<) 百分比(0-100)

;==========================================
例子：

#IF
CheckHpPer > 30
#ACT
#SAY
你的血量在总血量的30%以上
#IF
#ACT
AddhpPer + 30
GuildNoticeMsg 250 0 你的血增加了30% self
检测自身MP百分比
例子：

#IF
CheckMpPer > 30
#ACT
#SAY
你当前的MP在总mp量的30%以上
检测在安全区
检测在安全区
#if
INSAFEZONE
#say
你当前在安全区\ \
<退出/@exit>
#elsesay
你当前不在安全区\ \
<退出/@exit>
检测指定范围内人物数量
检测指定范围内人物数量
格式: 格式: CheckRangeHumCount 地图 坐标X 坐标Y 范围 操作符(>= <) 数量
说明: 地图=Self时表示当前地图 坐标=0时表示当前坐标

例子: 检测盟重省安全区的人物数量

#IF
CheckRangeHumCount 3 330 330 10 > 100
#SAY
盟重土城当前人数超过100.
检测字符串长度命令
功能：检测字符串长度命令
格式：CheckStringlength 字符串 操作符(<,>,=) 位数

说明：一个汉字位数为2, “》”也为2个字符

[@test]
#IF
CheckStringlength 996m2 > 3
#SAY
996m2大于3个字符
#ELSESAY
996m2小于3个字符
检查当前地图中的人物是否属于同一行会
检查当前地图中的人物是否属于同一行会
格式: MapHumIsSameGuild 是否忽略没有加人行会的人物(0-1)

#IF
MapHumIsSameGuild 1
#SAY
当前地图中的人物属于同一个行会,不包涵没有加入行会的人物.
检查当前所在地图的名字
功能：检查当前所在地图的名字
格式：CHECKMAPNAME 地图名称

#if

CHECKMAPNAME 3

#say

你当前在地图3上\ \

<退出/@exit>

#elsesay

你当前不在地图3上\ \

<退出/@exit>
检查地图内的人物数量
功能：可以检查一个地图内的人物数量。
格式：CheckMapHumanCount地图号 (‘<’ ‘>’ ‘=’)数量

[@Main]
#if
CheckMapHumanCount 3 < 100
#say
地图3内人数小于100人
#elsesay
地图3内人数多于100人
检查登陆状态
检查登陆状态
登陆状态的常量，<$LoginState>，0是正常登陆，1是重连后登录

例子:
QManage.txt

[@Login]
#IF
EQUAL <$LoginState> 0
#act
SENDMSG 0 你是正常登陆
break

#IF
EQUAL <$LoginState> 1
#act
SENDMSG 0 你是重连后登录
break
检查客户端载体
常量：<$CLIENTFLAG>

1=PC端
2=移动端

例子：

;1 电脑端
[@main]
#IF
Equal <$CLIENTFLAG> 1
#ACT
#CALL [\Computer\白日门\NPC\8Wtt-11.txt] @Script
;2 移动端
#IF
Equal <$CLIENTFLAG> 2
#ACT
#CALL [\Mobile\白日门\NPC\8Wtt-11.txt] @Settings
检查人物HP值的上限及下限值
功能：用来检查人物HP值的上限及下限值
命令格式：

CHECKHP 控制符(<、>、 =) 攻击下限 控制符(<、>、 = ) 攻击上限

#if
CHECKHP > 29 < 41
#say
你的HP值大于30-40
#if
CHECKDC = 10 = 50
#say
你的DC值等于10-50
#if
CHECKMC > 5 > 10
#say
你的MC值大于5-10
检查人物背包空格数
检查人物背包空格数
功能：检查人物背包空格数
命令：CheckBagSize 数量

例：

[@checkbagsize]
#if
CHECKBAGSIZE 5
#say
身上有5个空格
#elsesay
身上的空格不够。
功能：检测指定人物背包空格数量
#IF
CheckHumBag <$STR(S$1)> > 5
#SAY
<$STR(S$1)>的背包有5个以上的空格.
检查人物的转生等级
功能：检查人物的转生等级
CHECKRENEWLEVEL 控制符(=,>,<) 转生等级数(1 - 255)

检查人物的转生等级是否等于指定级别

[@checklevel0]
#IF
  CHECKRENEWLEVEL = 5
#SAY
您的转生等级等于5级。
#ELSESAY
您的转生等级不等于5级。
检查人物的转生等级是否大于指定级别

[@checklevel1]
#IF
  CHECKRENEWLEVEL > 5
#SAY
您的转生等级大于5级。
#ELSESAY
您的转生等级不大于5级。
检查人物的转生等级是否小于指定级别
[@checkposelevel2]
#IF
  CHECKRENEWLEVEL < 5
#SAY
您的转生等级小于5级。
#ELSESAY
您的转生等级不小于5级。
检查人物登录IP
功能：检查人物登录IP.
格式：CHECKIPLIST 会员.txt

;按IP检查
[@checkiplist0]
#IF
CHECKIPLIST IP会员.txt
#SAY
你是会员
#ELSESAY
你不是会员
检查人物等级
功能：可以更为方便地检查玩家等级。
格式：
CHECKLEVELEX 控制符(=,>,<) 等级数(1 - 65535)< /FONT>

;==========================================
;检查人物的等级是否等于指定级别

[@checklevel0]
#IF
  CHECKLEVELEX = 50
#SAY
您的等级等于50级。
#ELSESAY
您的等级不等于50级。
;==========================================
;检查人物的等级是否大于指定级别

[@checklevel1]
#IF
  CHECKLEVELEX > 50
#SAY
您的等级大于50级。
#ELSESAY
您的等级不大于50级。
;==========================================
;检查人物的等级是否小于指定级别

[@checkposelevel2]
#IF
  CHECKLEVELEX < 50
#SAY
您的等级小于50级。
#ELSESAY
您的等级不小于50级。
检查人物杀死怪物的名字
功能:检查人物杀死怪物的名字
格式:CheckKillMonName 名字 是否清除(0,1)
说明:是否清除参数可以不需要默认0,为了避免杀死某个怪物可重复执行脚本是设置1.

[@main]
#IF
CheckKillMonName 白野猪
#SAY
你把白野猪干掉了!
;检测后立即清除人物内置变量.

[@main]
#IF
CheckKillMonName 白野猪 1
#SAY
你把白野猪干掉了!
检查人物身上指定位置是否戴物品
功能：检查人物身上指定位置是否戴物品
命令：CHECKUSEITEM 装备位置/物品位置(0-55)

[@checkUseItem]
#if
CHECKUSEITEM 0
#say
你身上穿了衣服。
#elsesay
你还没穿衣服呢。
检查人物是否为管理员
功能：检查人物是否为管理员
格式：

;检查人物是否为系统管理员
[@IsSysOp]
#IF
ISADMIN
#SAY
你是系统管理员。
#ELSESAY
你不是系统管理员。
检查人物是否为新人
功能：可以检查玩家是否为新人（即刚注册进入游戏的人，退出后再进就不是新人了）。
格式：

#IF
ISNEWHUMAN
#SAY
你是新人！
#ELSESAY
你不是新人！
检查人物是否在攻城区域
功能: 检查人物是否在攻城区域
格式: CheckInWarArea

#IF
CheckInWarArea
#SAY
在攻城区域.
检查人物游戏点数
功能：用于配合泡点功能，检查当前人物身上有多少点数。
格式：
CHECKGAMEPOINT 控制符(<、>、 =) 点数

#IF
CHECKGAMEPOINT > 50
#SAY
你的游戏点超过50点
#ELSESAY
你的游戏点少于50点
功能：检查当前人物身上有多少游戏币。
格式：
CHECKGAMEGOLD 控制符(<、>、 =) 点数

#IF
CHECKGAMEGOLD > 50
#SAY
你的游戏币超过50点
#ELSESAY
你的游戏币少于50点
检查人物组队人数
功能：检查人物组队人数
格式：
CHECKGROUPMEMBERCOUNT (<,>,=) 数量

#if
CHECKGROUPMEMBERCOUNT > 10
#say
组队人数大于10个人
检查沙巴克成员-老大
功能：检查玩家是否为沙城成员。
例子：

[@检查沙巴克成员]
#IF
ISCASTLEGUILD
#SAY
你是沙城成员！
#ELSESAY
你不是沙城成员！
功能：检查是否为沙巴克老大
例子：

[@检查沙巴克老大]
#IF
ISCASTLEMASTER
#SAY
你是沙城老大！
#ELSESAY
你不是沙城老大！
检查沙巴克占领天数
功能：检查沙巴克占领天数
格式：

;需要放到皇宫专属系列NPC运行

#IF
CASTLECHANGEDAY > 7
#say
你已经占领沙城7天以上.
检查是被怪物还是人物杀死的
检查是被怪物还是人物杀死的.
#IF
KillByHum
#ACT
SendMsg 5 玩家 <$KILLER> 在%m 把你干死了!
#ELSEACT
SendMsg 5 怪物 <$MONKILLER> 在%m 把你干死了!
检查是否为组长
检查是否为组长
功能：检查人物是否为编组的组长
格式：ISGROUPMASTER

[@checkgroup]
#if
ISGROUPMASTER
#say
你是组长
#elsesay
你不是组长
检查玩家当前经验值
功能：检查玩家当前经验值。
格式：CHECKEXP 控制符(=,>,<) 经验值(1 - 4000000000)

;检查人物的经验值是否等于指定值

[@checkexp2]
#IF
CHECKEXP = 5000
#SAY
您的经验值等于5000。
#ELSESAY
您的经验值不等于5000。
;检查人物的经验值是否大于指定值

[@checkexp2]
#IFcss
CHECKEXP > 5000
#SAY
您的经验值大于5000级。
#ELSESAY
您的经验值不大于5000。
;检查人物的经验值是否小于指定值

[@checkexp2]
#IF
CHECKEXP < 5000
#SAY
您的经验值小于5000级。
#ELSESAY
您的经验值不小于5000。
检查玩家是否加入行会
检查玩家是否加入行会
功能：可以检查玩家是否加入行会。
格式：HAVEGUILD

;例子
[@是否加入行会]
#IF
HAVEGUILD
#SAY
你已经加入了行会！
#ELSESAY
你没加入行会！
检查玩家是否为行会老大
功能：检查玩家是否为行会老大
格式：

#IF
ISGUILDMASTER
#SAY
你是行会老大！
#ELSESAY
你不是行会老大！
检查一个地图内的怪物数量
功能：可以检查一个地图内的怪物数量。
格式：CheckMonMap 地图号 数量

[@Main]
#IF
CheckMonMap 3 30
#SAY
地图3的内怪物多于100只
#ELSESAY
地图3的怪物少于100只
检查一个坐标范围内怪物数量
检查一个坐标范围内怪物数量
CheckRangeMonCount 地图号 X坐标 Y坐标 范围 控制符(=,>,<) 数量

例：

[@Main]
#IF
CheckRangeMonCount 3 330 330 10 < 100
#SAY
地图3的X330 Y330十的范围内怪物少于100只
#ELSESAY
地图3的X330 Y330十的范围内怪物多于100只
检查正在被自己攻击的怪物的名字
功能: 检查正在被自己攻击的怪物的名字.
说明: 地图参数中加入 HITMON(@996m2) 每个地图只支持1个

[@996m2]
#IF
CHECKHITMONNAME 经验白野猪
#ACT
SENDMSG 0 你在攻击经验白野猪
检查正在穿身上装备的名字
检查正在穿身上装备的名字
格式:CheckTakeOnItem 物品名字

#IF
CheckTakeOnItem 布衣(男)
#SAY
你正在穿布衣！.
检查正在脱身上装备的名字
检查正在脱身上装备的名字
格式: CheckTakeOffItem 物品名字

#IF
CheckTakeOffItem 布衣(男)
#SAY
你的布衣是不是该扔掉了?
检测RANDOMEX
RANDOMEX 随机数(子) 随机数(母)
随机数(子)，数值越大几率越高，如果和随机数(母)数值一样大，就是百分百几率

[@main]
#IF
RANDOMEX 50 100
#ACT
SENDMSG 6 你触发了百分之五十的几率
检测地图相同怪物数量
检测地图相同怪物数量
格式: CheckMapSameMonCount 地图名称 怪物名称 控制符(<,>,= )数量是否忽略怪物名称后面的数字(0=检测数字,1=不检测数字)

[@Main]
#IF
CheckMapSameMonCount 3 稻草人 > 10
#SAY
土城的稻草人大于10个
检测当前被攻击者身上状态
检测当前被攻击者身上状态
格式：checkHumanState 状态
状态代码：1.魔法盾 2.护体神盾 3.无极真气 4.幽灵盾 5.神圣战甲术 6.隐身术 7.冰冻 8.麻痹 9.锁定 10.蛛网 11.中毒
备注：此命令支持多级脚本！

[@test]
#IF
CheckHumanState 1
#SAY
当前攻击目标魔法盾持续中

[@test1]
#IF
P.CheckHumanState 1
#SAY
当前目标魔法盾持续中
检测当前是星期几
检测星期命令
功能：DAYOFWEEK 测试星期(MON\TUE\WED\THU\FRI\SAT\SUN)

[@MAIN]
<星期一/@星期一> <星期二/@星期二> <星期三/@星期三> <星期四/@星期四>\

<星期五/@星期五> <星期六/@星期六> <星期天/@星期天>\

[@星期六]
#If
DAYOFWEEK SAT
#SAY
今天是星期六！
#ELSESAY
今天不是星期六！

[@星期五]
#If
DAYOFWEEK FRI
#SAY
今天是星期五！
#ELSESAY
今天不是星期五！


[@星期四]
#If
DAYOFWEEK THU
#SAY
今天是星期四！
#ELSESAY
今天不是星期四！

[@星期三]
#If
DAYOFWEEK WED
#SAY
今天是星期三！
#ELSESAY
今天不是星期三！

[@星期二]
#If
DAYOFWEEK TUE
#SAY
今天是星期二！
#ELSESAY
今天不是星期二！

[@星期一]
#If
DAYOFWEEK MON
#SAY
今天是星期一！
#ELSESAY
今天不是星期一！

[@星期天]
#If
DAYOFWEEK SUN
#SAY
今天是星期天！
#ELSESAY
今天不是星期天！
批量检测背包唯一ID或者IDX物品是否存在
一批量检测背包唯一ID或者IDX物品是否存在
格式:CheckBagItem 参数1 参数2 参数3

参数1:物品唯一ID或者IDX (多个物品请用逗号,分开)
参数2:存入变量
参数3:模式 (0或者空物品唯一IDX 1=物品的IDX)

例子:

[@检测背包唯一ID物品]
#IF
CheckBagItem 3395,3393,3391,9920 S10
#ACT
SENDMSG 6 当前背包唯一ID物品有:<$STR(S10)>
#ELSEACT
SENDMSG 6 当前一个不存在
[@检测背包IDX物品]
#IF
CheckBagItem 30026,30027,30031,30042,30041 S10 1
#ACT
SENDMSG 6 当前背包存在的IDX物品有:<$STR(S10)>
#ELSEACT
SENDMSG 6 当前一个不存在
批量检测背包物品唯一ID字段值是否存在
检测背包物品唯一ID或者IDX的字段值是否存在
格式:Checkfield 参数1 参数2 参数3 参数4

参数1:物品唯一ID(多个物品请用,逗号分开)
参数1:装备表或者道具表字段
参数3:对比的值
参数4:接收存入变量

例子:

[@背包物品唯一ID的类型是否存在]
#IF
Checkfield 3395,3393,3391,9920 NeedLevel 30 S10
#ACT
SENDMSG 6 当前背包存在物品NeedLevel等于30级的有:<$STR(S10)>
检测行会是否加入攻城列表命令
检测行会是否加入攻城列表命令
[@Main]
#IF
ISCASTLEATTACKGUILD 行会名
#ACT
存在
#ELSEACT
不存在
关联背包物品唯一ID
关联背包物品唯一ID
关联格式:LINKITEMBYMAKEINDEX 物品唯一ID
关联刷新:UpDateBoxItem-1

[@关联背包物品]
#IF
#ACT
#SAY
<BAGITEMS|positions=0|condition=*|select=<$STR(S0)>|count=12|row=2|x=0|y=0|selecttype=1|link=@关联物品唯一ID>
[@关联物品唯一ID]
#IF
#ACT
LINKITEMBYMAKEINDEX <$STR(S0)>
ChangeItemNameColor -1 253
UpDateBoxItem -1
SENDMSG 0 你的物品颜色变成了253
GOTO @关联背包物品
气泡引导
气泡引导功能
增加气泡格式:addbutshow ID 显示名称 @跳转QF
删除气泡格式:delbutshow ID

例子:

[@增加气泡]
#IF
#ACT
AddbutShow 1 测试气泡 @跳转QF
QFunction-0.txt

[@跳转QF]
#IF
#act
mapmove 3 333 333
OPENHYPERLINK 26
SENDMSG 6 你的气泡触发成功

[@删除气泡]
#IF
#ACT
DelbutShow 1
SENDMSG 6 你的气泡删除成功
增加和修改字符型变量主键值对应值
增加和修改字符型变量主键值对应值
高效率版键值对操作命令
;字符串引擎支持8000字符长度，建议控制在5000字符长度以内，主键值数量小于200组

;主要优化效率为读取常量时会大幅度增加效率,例：<$GETSTRVALUE(T1,1)>，<$GETSTRVALUE(T1,2)>

;高频触发类 如攻击触发 拾取触发等 不建议用键值对！！！

第一步：将需要的键值对变量配置在（M2-功能设置-其他设置-个人键值对申明）

配置好后引擎将自动在启动时将变量同步到缓存中

如需要在其他操作需要更新到缓存时请使用“UPGRIDEVARCACHE”命令进行同步

申明变量到缓存读取(高效率缓存版)
;将数据库中的变量同步到缓存中（按需使用）

;字符型变量 (A变量 T变量 S变量) 如果是自定义字符型变量 格式为:HUMAN(XXX) 不要带<$> 但是要带HUMAN、GLOBAL GUILD(自定义变量自动保存，无需SAVEVAR)

UPGRIDEVARCACHE

参数		类型
参数一	变量名称	str
增加和修改字符型变量主键值对应值(高效率缓存版)
;该命令同步：ADDSTRVALUE一致，但因考虑高效率操作单独开出的命令，有需要的请将其替换为高效率版相关命令(改变后自动存储数据库及缓存)
;字符型变量 (A变量 T变量 S变量) 如果是自定义字符型变量 格式为:HUMAN(XXX) 不要带<$> 但是要带HUMAN、GLOBAL GUILD(自定义变量自动保存，无需SAVEVAR)

ADDVARCACHE

参数		类型
参数一	变量名称	str
参数二	主键值	str
参数三	对应值	str
修改字符型变量(高效率缓存版)
;该命令同步：MOV用法一致，但如果使用MOV进行操作请配合“UPGRIDEVARCACHE”进行同步缓存！(改变后自动存储数据库及缓存)

;字符型变量 (A变量 T变量 S变量) 如果是自定义字符型变量 格式为:HUMAN(XXX) 不要带<$> 但是要带HUMAN、GLOBAL GUILD(自定义变量自动保存，无需SAVEVAR)

ADDVARCACHE

参数		类型
参数一	变量名称	str
参数二	改变值	str
删除键值对主键值(高效率缓存版)
DELVARCACHE

参数		类型
参数一	变量	str
参数二	主键	str
//例子：

[@main]

#IF
#ACT
MOV N50 183

;将变量写入缓存
UPGRIDEVARCACHE T<$str(N50)>
PRINTUSETIME 1

;赋值键值对字符串为空
MOVVARCACHE T<$str(N50)>
MOV N11 200
MOV N12 0
while N12 < <$str(N11)>
inc N12 1
ADDVARCACHE T<$str(N50)> <$str(N12)> 996m2.com
endwhile
MOV N14 500
MOV N13 0
PRINTUSETIME 2


;键值对常量取值耗时打印
PRINTUSETIME 1
while N13 < <$str(N14)>
INC N13 1
sendmsg 7 <$GETSTRVALUE(T<$str(N50)>,<$str(N13)>)>
endwhile
PRINTUSETIME 2
※注意事项：

如：涉及到自定义变量使用CALCVAR清理命令的，请注意需要使用UPGRIDEVARCACHE命令同步

键值对功能
注:不建议在面板上使用,会导致耗时很高(推荐使用上方高效率键值对操作命令)

增加和修改字符型变量主键值对应值
ADDSTRVALUE

参数		类型
参数一	字符型变量(A变量 T变量 S变量) 如果是自定义字符型变量 格式为:HUMAN(XXX) 不要带<$> 但是要带HUMAN、GLOBAL GUILD	str
参数二	主键值	str
参数三	对应值	str
写入例子：

[@main]
#IF
#ACT
MOV T10 1=999,2=888,3=777
增加例子：

[@main]
#IF
#ACT
ADDSTRVALUE T10 4 996M2
修改例子：

[@main]
#IF
#ACT
ADDSTRVALUE T10 1 996M2.COM
获取字符串主键值
GETSTRVALUE

参数		类型
参数一	字符型变量 (A变量 T变量 S变量) 如果是自定义字符型变量 格式为:HUMAN(XXX) 不要带<$> 但是要带HUMAN、GLOBAL GUILD(注意自定义变量需要保存)	str
参数二	主键值	str
参数三	存入变量	str
例子：

[@获取主键值对应值]
#IF
#ACT
GETSTRVALUE T10 1 S10
SENDMSG 6 获取出来的为：<$STR(S10)>
删除字符型变量主键值
DELSTRVALUE

参数		类型
参数一	字符型变量 (A变量 T变量 S变量) 如果是自定义字符型变量 格式为:HUMAN(XXX) 不要带<$> 但是要带HUMAN、GLOBAL GUILD(注意自定义变量需要保存)	str
参数二	主键值	str
例子：

[@删除主键值]

#IF

#ACT

DELSTRVALUE T10 1
键值对获取全部主键命令
GETSTRKEY

参数		类型
参数一	键值对变量名称	str
参数二	存入变量	str
//例子

#if
#ACT
mov T1 1=2,2=1,996=2,引擎=3
GETSTRKEY T1 S1
;取出主键值为逗号分割(1,2,996,引擎)
sendmsg 7 <$str(S1)>
;配合分割字符串使用功能强大
MOV N11 1
GETVALIDSTRSUPER <$str(S1)> , S$获取主键值 N$总主键数量
while N11 < <$str(N$总主键数量)>
sendmsg 7 <$str(S$获取主键值<$str(N11)>)>
endwhile
通过变量名称获取其中里面的主键对应的值常量

<$GETSTRVALUE(T1,1)>

//例子

#if
#ACT
mov T1 1=996M2,2=996M2.COM
sendmsg 7 <$GETSTRVALUE(T1,1)>，<$GETSTRVALUE(T1,2)>
;说明
常量中的T1不支持套用<$str()>，因为加这个括号服务端会把他解出来，解出来的变量值将无法获取！
变量套表方法，我们可以在<$cfg_bianliang(1_1)>这个表1行1列中写入T1即可

变量获取添加方式：
T1
A1
S1
S$XX
HUMAN(变量)

键值对排序
SORTVARSTR

参数		类型
参数一	变量名称（如：A1）	str
参数二	排序数量（1-100，如指拍前10名填10，最多支持排序100组键值）	str
参数三	0/1（升序/降序）	num
参数四	0/1（0：小于时间戳优先，1：大于时间戳优先）
;注：参数4可理解为，按捐献同等数量的情况下是让先捐献的排上面，还是后捐献的排上面	num
键值对排序格式：玩家名字=捐献数量#时间戳
排序主键常量：<$GETSTRKEY(变量名,第几个)>
排序值常量：<$GETSORTSTRVALUE(变量名,第几个)>

;//示例
;重要说明：务必按照下方脚本逻辑进行编写脚本

[@高效缓存键值对排序]
#act
sortvarstr  A81 3 1 1
;↓↓↓↓↓↓使用高效键值对排序时，将变量优先读取缓存中↓↓↓↓↓↓
UPGRIDEVARCACHE A81
sendmsg 6 排名第一名玩家名字：<$GETSTRKEY(A81,1)>。捐献数量：<$GETSORTSTRVALUE(A81,1)>
sendmsg 6 排名第二名玩家名字：<$GETSTRKEY(A81,2)>。捐献数量：<$GETSORTSTRVALUE(A81,2)>
sendmsg 6 排名第三名玩家名字：<$GETSTRKEY(A81,3)>。捐献数量：<$GETSORTSTRVALUE(A81,3)>
修改键值对
SETSTRVALUEKEY

参数		类型
参数一	变量名称	str
参数二	原主键	str
参数三	新主键	str
示例：

[@main]
#if
#ACT
mov T1 1=2,2=1,996=2,引擎=3

#if
#ACT
;修改主键“引擎”为“M2”
SETSTRVALUEKEY T1 引擎 M2
SENDMSG 6 <$STR(T1)>打印值：1=2,2=1,996=2,M2=3
高效键值对排序
SORTVARSTRCACHE

参数		类型
参数一	变量名称（如：A1）	str
参数二	排序数量（1-100，如指拍前10名填10，最多支持排序100组键值）	str
参数三	0/1（升序/降序）	str
参数四	0/1（0：小于时间戳优先，1：大于时间戳优先）
注：参数4可理解为，按捐献同等数量的情况下是让先捐献的排上面，还是后捐献的排上面	str
键值对排序格式：玩家名字=捐献数量#时间戳
排序主键常量：<$GETSTRKEY(变量名,第几个)>
排序值常量：<$GETSORTSTRVALUE(变量名,第几个)>
嘲讽怪物
嘲讽怪物
格式：DOTAUNT 参数1 参数2

参数1：距离人物格子数
参数2：受嘲讽影响的怪物等级上限（不大于指定等级均会被吸引）

例子：

[@Attack]
#IF
#ACT
DOTAUNT 5 100
自定义怪物
自定义怪物

自定义怪物表：cfg_monattack.xls

表格名称:cfg_monster.xls
AA列
自定义怪物配置(配套自定义怪物攻击表：cfg_monattack.xls)
格式：参数1|参数2|参数3
参数1：自定义怪物表ID (多个用#分割)
参数2：怪物走动模式 (1=不可移动 2=石化 3=瞬移)
表格名称:cfg_monattack.xls
A列	B列	C列
//自定义怪物ID
配合怪物表：cfg_monster.xlsAA列
Custommonster字段	绑定表：cfg_skill_present.xsl
技能表现特效ID	攻击生效规则：
参数1#参数2#参数3#参数4#参数5
参数1：使用间隔(毫秒)
参数2：怪物HP 小于多少%百分比生效
参数3：生效机率 数字越大生效机率越大（权重计算）
参数4：攻击规则可使用次数（0或默认 不限次数)
D列	E列	F列
怪物攻击伤害模式：
0=物理伤害
1=魔法伤害	攻击类型：
1=怪物近攻
2=怪物远攻
3=怪物回血	攻击目标模式：
0=单个目标攻击
1=群体攻击 (近攻自己为中心，远攻目标为中心）
2=直线攻击 (以自己为起点）
3=半月方式
G列	H列	I列
击中目标播放特效方式：
0=固定播放一个特效
1=被击中者每人播放一个特效	怪物可攻击到人物的距离(0~12)	群体攻击被击中目标范围(0~12)
J列	K列	L列
自定义怪物攻击威力配置：
参数1#参数2
参数1：DC百分比(为空默认100%)
参数2：附加威力(点数)
(如果D列=3 怪物回血 参数1=怪物最大血量的百分比回血 参数2：无效不需要配置)	是否真实伤害 或 是否百分比恢复血量：
真实伤害时 (0=否,1=是)
恢复血量时 (0=百分比，1=固定数值)	附加伤害1：
格式: 参数1#参数2#参数3#参数4 (多个用|分割)
参数1：附加类型(1=绿毒 2=红毒 )
参数2：成功机率 (0~100)
参数3：时间(秒)
参数4：点数
M列	N列	O列
附加伤害2：
格式: 参数1#参数2#参数3 (多个用|分割)
参数1：附加类型(1=麻痹 2=冰冻 3=蜘蛛网 4=0防御 5=0魔防)
参数2：成功机率 (0~100)
参数3：时间(秒)	附加伤害3：
格式: 参数1#参数2#参数3 (多个用|分割)
参数1：附加类型( 1=吸血 2=吸蓝)
参数2：成功机率 (0~100)
参数3：数值
参数4：计算方式（0=数值、1=当前值的百分比、2=最大值的百分比）	附加伤害4：
格式: 参数1#参数2#参数3
参数1：附加类型( 1=推动)
参数2：成功机率 (0~100)
参数3：推动格子数
参数4：是否推动高等级目标（0=否 1=是）
P列	Q列	R列
召唤术：
格式: 参数1#参数2 (多个用|分割)
参数1：怪物名称
参数2：单次召唤怪物数量	绑定属性表ID说明：
参数1#参数2#参数3#参数4
参数1：成功机率(0~100)
参数2：生效时长(秒)
参数3：绑定属性ID(伤害型模式给对方减少属性，辅助型模式对对方增加属性)
参数4：属性比例加成	绑定BuFF：
多个Buff用#连接
关联物品获取背包物品数量
关联物品获取背包物品数量
[@关联物品唯一ID]
#IF
#ACT
LINKITEMBYMAKEINDEX <$STR(S0)>
SENDMSG 0 你的物品是：<$LINKITEM.NAME>,数量是：<$LINKITEM.COUNT>，道具ID是：<$LINKITEM.INDEX>
调整人物属性点
调整人物属性点
格式：

复位属性点数：RESTBONUSPOINT

检查人物附加属性点数：CHECKBONUSPOINT 控制符(=,>,<) 点数

调整人物属性点：BONUSPOINT 控制符(=,+) 点数(0-1000)

[@BONUSPOINT1]
#IF
#ACT
BONUSPOINT + 1
#SAY
你的属性点已经加了1点。
减少技能CD冷却时间
减少技能CD冷却时间(英雄技能使用命令加H)
减免技能冷却时间: （在这个技能本身基础CD上做 + - 如果=0 就是还原技能CD）
比如：烈火剑法技能表中设置的是10秒 那么=1的情况下 烈火剑法就是9秒CD
比如+1 就是11秒 比如-1就是9秒

设置技能冷却时间格式:SetSkillDecCD 技能名称 操作符(+/-/=) 时间（秒)
获取技能初始冷却时间：GetSkillCSCD 技能名称 变量名
获取当前技能冷却时间：GetSkillDQCD 技能名称 变量名

注意：技能冷却时间减少只支持有CD的技能

英雄技能设置
cfg_magic.xls技能表与技能表现表cfg_magicinfo.xls修改为英雄技能名称(例:英雄烈火剑法)
注:涉及到英雄技能相关全部使用英雄技能名称,不统一设置可能出现教程不成功情况

英雄设置技能冷却时间格式：H.SetSkillDecCD 英雄烈火剑法 操作符(+/-/=) 时间（秒)
英雄获取技能初始冷却时间：H.GetSkillCSCD 英雄烈火剑法 变量名
英雄获取当前技能冷却时间：H.GetSkillDQCD 英雄烈火剑法 变量名

重置技能冷却
格式:skillrestcd 参数1 参数2

参数1:技能ID

参数2:0=重置全部cd，不为0=减去修改值的cd时间
[@IgnoreDef]

#act
skillrestcd 56 2
SENDMSG 5 56号技能cd时间减少2秒
例子：

[@获取技能初始冷却时间]

#IF

#ACT

GetSkillCSCD 野蛮冲撞 N10

SENDMSG 6 获取成功:<$STR(N10)>秒
[@获取当前技能冷却时间]

#IF

#ACT

GetSkillDQCD 野蛮冲撞 N20

SENDMSG 6 获取成功:<$STR(N20)>秒
[@设置技能冷却时间]

#IF

#ACT

SetSkillDecCD 野蛮冲撞 + 10

SENDMSG 6 野蛮冲撞增加10秒
获取指定地图玩家数量
获取指定地图玩家数量

格式：GetPlayCountInMap 参数1 参数2 参数3
参数1：地图编号
参数2：是否全部获取 0=全部获取 1=排除已死亡的
参数3：存入变量

例子：

[@main]
#IF
#ACT
GetPlayCountInMap 3 0 N0
SENDMSG 6 当前3地图一共有<$STR(N0)>人
获取指定地图指定怪物当前血量和最大血量
获取指定地图指定怪物当前血量和最大血量
说明：建议使用在活动或者当前地图就一只这个怪物的情况下
格式：FindMapMonsterHealth 地图编号 怪物名字 N1(当前血量) N2(最大血量)

例子:

[@main]
#IF
#ACT
FindMapMonsterHealth 0150 牛魔王 N1 N2
SENDMSG 6 当前0150地图的牛魔王当前血量<$STR(N1)>-最大血量<$STR(N2)>
调整游戏速度
调整游戏速度
格式: hangeSpeed速度类型 速度值 有效时间(秒，该参数为空时表示不限制时间)
速度类型 1为 移动速度 2为攻击速度 3为魔法速度
速度值(-10和10之间 小于0为减速 等于0不变速)

[@main]
#ACT
CHANGESPEED 1 5
#SAY
移动速度增加
强制掉线
人物强制掉线
该命令等同kick

[@强制掉线]
#ACT
LOGOUT
场景定时器
场景定时器
触发执行：放到QM里执行

添加定时器：SetEnvirOnTimer 参数1 参数2 参数3 参数4

删除定时器：SetEnvirOffTimer 参数1 参数2

参数1：地图编号
参数2：定时器ID
参数3：定时器间隔
参数4：调用QM的标签名
将人物行会名加入列表
将人物行会名加入列表
格式：

[@addguildList]
#if
#act
ADDGUILDLIST    ..\QuestDiary\guildlist.txt
脚本总耗时
脚本总耗时

格式:(需要角色游戏权限为10)
PRINTUSETIME 1 开始计时
PRINTUSETIME 2 结束计时，并打印耗时信息(起始行—-结束行进行打印)

例子:

[@耗时]
#IF
#ACT
PRINTUSETIME 1
TAKE 屠龙 10
TAKE 屠龙 10
TAKE 屠龙 10
TAKE 屠龙 10
TAKE 屠龙 10
PRINTUSETIME 2
说明:
打印机制为微妙
1000微妙=1毫秒
操作频繁脚本控制在10毫秒以内(打印为10000微妙以内)
非经常触发脚本控制在15毫秒以内(打印为15000微妙以内)
批量使用叠加消耗类型物品
批量使用叠加消耗类型物品(只支持叠加物品)
格式：EatItem 参数1 参数2
参数1：道具名称（支持200、31、2类型）

参数2：使用次数（0或空批量使用 1为使用1次）

批量使用
EatItem

参数		类型
参数一	道具名称	str
参数二	使用次数	number
例子：

[@使用物品]
#IF
#ACT
EatItem 10元宝 1

[@STDMODEFUNC138]
#IF
#ACT
GAMEGOLD + 10
SENDMSG 6 使用的道具IDX：<$CURREATEITEM>
英雄背包使用31类物品
Mir200\Envir\Data\cfg_item.xls表Anicount字段填写1001
;触发QFunction-0.txt

[@STDMODEFUNC1001]
#IF
#ACT
sendmsg 0 在人物背包使用物品

[@HeroSTDMODEFUNC1001]
#IF
#ACT
sendmsg 0 在英雄背包使用物品
CSV表格读取，全套使用方式
CSV表格读取，全套使用方式
（*）表格内禁止有空行，插入空行则无法继续读取

方式一：

功能1:加载csv表格内容
格式：NEWREADCSV 路径

功能2:读取表里面的第几行第几列内容(0行0列开始)
格式：NEWDQCSV 路径 行数 列数 存到变量

功能3:获取当前表格最大行数、和获取表格最大列数
格式：GetHLCSV 路径 0,1(0=行数 1= 列数) 存到变量

功能4:取字符串在csv表格中的行号
格式：GetGJCSV 参数1 参数2 参数3 参数4 参数5 参数6
参数1=路径
参数2=字符串
参数3=开始行号~结束行号(表内容太多,整张表取会慢,所以建议设定号开始行号和结束行号)
参数4=在表第几列查找
参数5=0,1(0=在开始哪行 1=在最后哪行)
参数6=存入变量

下面为全部例子：
;加载csv表格内容例子：

[@加载表格]
#IF
#ACT
NEWREADCSV ..\QuestDiary\test.csv
SENDMSG 6 加载成功
;读取表里面的第几行第几列内容例子：

[@读取表第几行第几列内容]
#IF
#ACT
NEWDQCSV ..\QuestDiary\test.csv 2 2 S0
SENDMSG 6 表里面的第二行第二列是：<$STR(S0)>
;获取当前表格最大行数、和获取表格最大列数例子：

[@取最大行号]
#if
#act
GetHLCSV ..\QuestDiary\test.csv 0 N0
SENDMSG 6 最大行数：<$STR(N0)>
;取字符串在csv表格中的行号例子：

[@取字符串在表位置]
#IF
#ACT
GetGJCSV ..\QuestDiary\test.csv 测试 0~10 2 0 N0
SENDMSG 6 [测试]字符串在表的<$STR(N0)>行第2列
方式二：

NEWREADCSV ..\Data\cfgguanzhi.csv 表格名字前面增加cfg读取时会已常量形式存放在内存中(如果不经常更改的情况下建议放在QM的[@Startup]启动触发执行)

我们通过以下去读相关内存中的表格常量值

1.<$cfg_guanzhi(1_1)> 读取行列（行列可套用任意变量） 行列默认从0开始

2.<$GetTypeBRow(cfg_guanzhi,4,11)> 起始行,检测关键字所在的行数 (取第4列的,关键字11所在的初始行 ) 行列默认从0开始

3.<$GetTypeERow(cfg_guanzhi,5,11)> 结束行 (取第5列的,关键字11所在的最后一行 ) 行列默认从0开始

4.<$Getcsv(cfg_文件名,Row)> 获取最大行数 建议启动获取，保存为变量 (行数默认从1开始)

5.<$GetCsv(cfg_文件名,Col)> 获取最大列数 按照第1行计算 同上 (默认从1开始)

(*)最大行数或表格行数不正确时，请使用TXT打开查看下方是否有存在多出来的空行”,”，一般存在这种情况都是未删干净导致的，所以通常做完表格一定要及时用TXT打开确认是否存在多余的空行！
获取字符串：等概率或按权重分配
等概率或者按权限随机获取分割字符串

格式：RANSJSTR 参数1 参数2 参数3 参数4 参数5

参数1：需要获取随机的字符串 字符串#权重|字符串#权重 |=分割符 (字符串顺序无要求)

参数2：0~1（0=系统权重随机,有几个字符串就是几份之一，1=按#位权重随机总权重为各项；位权重总和）

参数3：0~3（0=参数4和参数5；显示#权重数字 1=参数4和参数5；不显示#权重数字 2=参数4；显示权重 参数5；不显示权重 3=参数4；不显示权重 参数5；显示权重）

参数4：随机到的字符串保存变量

参数5：剩余的字符串保存变量

例子1:

[@随机分割字符串]
#IF
#ACT
RANSJSTR 测试1#2000|测试2#1000|测试3#5000 1 3 S0 S1
;总权重说明：总权重为2000+1000+5000=8000
SENDMSG 0 随机的字符串：<$str(S0)>
SENDMSG 0 剩余字符串值：<$str(S1)>
;假设分割出来的是:测试2#1000
;继续分割剩余的字符串   总权重为2000-1000+5000=7000
RANSJSTR <$str(S1)> 1 3 S2 S3 
SENDMSG 0 随机的字符串：<$str(S2)>
SENDMSG 0 剩余字符串值：<$str(S3)>
例子2:

[@随机分割字符串系统权重]
#IF
#ACT
RANSJSTR 木剑#3|铁剑#3|短剑#3 0 1 S0 S1
SENDMSG 0 随机的字符串：<$str(S0)>
SENDMSG 0 剩余字符串值：<$str(S1)>
;总权重说明：总权重为3(系统权重随机时,有几个字符串就是几份之一)
gives <$str(S0)>
SENDMSG 0 你获得了3把铁剑(假设分割出来的是铁剑)
权重规则解释：

如：RANSJSTR 测试2#300|测试1#100|测试3#200 1 3 S0 S1

那么总权重为：300+100+200=600 系统会从1~600随机出来一个数 如随机出来的是50，那么就和第一个字符串#权重|做对比 如果50比第一个字符串小于等于，那么就取第1个

如果随机出来的是400，那么就会用400-300=100 再和下面一个 测试1#100 对比然后小于等于100那么就取第二个，依次类推
批量检测\拿走\给予\背包物品
批量检测\拿走\给予\背包物品
功能1：批量检测背包物品
格式：CHECKITEMS 参数1 参数2 参数3
参数1：物品名称#物品数量&物品名称#物品数量 (&=和的意思)
参数2：0/1/2（0=不检测 1.非绑定 2.绑定）
参数3：参数1中的物品名称是ID还是道具名称（0，道具名称，1，道具ID）

功能2：批量拿走背包物品
格式：TAKES 参数1 参数2 参数3 参数4
参数1：物品名称#物品数量&物品名称#物品数量 (&=和的意思)
参数2：存入变量 判断拿走的物品是否有绑定的状态 0.非绑定 1.绑定
参数3：参数1中的物品名称是ID还是道具名称（0，道具名称，1，道具ID）
参数4：填空0或空按之前 填1表示优先收走绑定的

功能3：批量给予物品
格式：GIVES 参数1
参数1：物品名称#数量#绑定状态&物品名称#数量#绑定状态
参数1绑定状态说明：1=禁止扔 2=禁止交易 4=禁止存 8=禁止修 16=禁止出售 32=禁止爆出 64=丢弃消失 128=死亡必爆(死亡爆出来后，该属性就会删除，在捡起来戴上，就没有死亡必爆了) 256=禁止摆摊或上架拍卖行

;批量检测背包物品例子：

[@批量检测背包物品]
#IF
CHECKITEMS 屠龙#3&木剑#4&金条#5 0 0
#ACT
SENDMSG 6 你背包有:屠龙3件,木剑4件,金条5个.
;批量回收背包物品例子：

[@批量拿走背包物品]
#IF
#ACT
TAKES 屠龙#3&木剑#4&金条#5 N0 0
SENDMSG 0 回收的物品是否含有绑定状态：<$STR(N0)>
批量给予物品例子：
比如：我想给木剑绑定状态为，禁止仍，禁止交易，禁止出售 (1+2+16=19)

[@给绑定物品]
#IF
#ACT
GIVES 木剑#1#19
SENDMSG 6 你获得了木剑，绑定状态为禁止仍，禁止交易，禁止出售
增加调整当前行会的人数上限
增加调整当前行会的人数上限
说明: 新调整行会人数限制,之后不受!Setup.txt中行会人数限制参数的限制.
格式: AddGuildMemberCount SELF/行会名称 操作符(+ - = ) 数量

例子:

[@调整行会人数]
#IF
CheckItem 金条 1
#ACT
Take 金条 1
ADDGUILDMEMBERCOUNT SELF + 10
关闭指定装备对比提示
关闭指定装备对比提示
格式：NOTHINTITEM 参数1 参数2

参数1：1=物品唯一ID 2=物品IDX 3=物品名称
参数2：参数1的值

例子：
QFunction-0.txt

[@AddBag]
#IF
#ACT
NOTHINTITEM 3 屠龙
SendMsg 6 当前屠龙穿戴不提示
循环脚本
脚本循环
While 操作符说明: >大于 <小于 =等于 !不等于

尽可能不要用这种写法，递归调用容易产生栈溢出

[@MAIN]
<111/@111> <222/@222> <$STR(N1)>
[@111]
#IF
SMALL N1 2000
#ACT
Inc N1 1
SendMsg 6 > $STR(N1)>
GOTO @111
BREAK
;这种脚本递归调用产生的 Stack overflow，堆栈溢出，递归层次多时有可能产生这样的问题。换成新的写法，用 while / endwhile
★★★★★★★★★★★★★★★★★★★★★★★★★★★★★★★★推荐下面这种写法

[@222]
#IF
#ACT
;为方便测试每次执行脚本前将变量设置为1，本示例脚本可无视MOV
;MOV N1 1
;循环开始，While 变量/值 比较符号(> < =) 变量/值；循环写在 #ACT中
While N1 < 1000
SendMsg 6 <$STR(N1)>
Inc N1 1
EndWhile
;循环结束 EndWhile
SendMsg 6 aaaaaa
高速 文件 读写 LoadFileToMemory
高速 文件 读写 LoadFileToMemory

该命令作用是，把脚本用到的数据文件加载到内存里，脚本命令读取的时候就不用从硬盘读取该文件了

已经在启动的的时候加载到内存，直接在内存读写，读写速度快，用在读写比较频繁的文件，比如捡取触发等等，
引擎每隔一段时间，保存一次该文件，不会频繁读写硬盘。

———————————————————缺点———————————————————

不能手动修改该文件,只能通过脚本命令读写
[@Startup]
#ACT
LoadFileToMemory ..\QuestDiary\数据\名单.txt 0
[@main]
#IF
CHECKTEXTLIST ..\QuestDiary\数据\名单.txt <$USERNAME)>
#SAY
你的名字已经保存
#ELSEACT
AddTextList ..\QuestDiary\数据\名单.txt <$USERNAME)>
SENGMSG 6 写入后，已经在内存中，不会立即保存到文件里，引擎每隔一段时间自动保存，文件里可能看不见。
SENGMSG 6 不管是否保存，使用CHECKTEXTLIST命令检测是存在的，使用了LoadFileToMemory后，所有命令都是直接检测内存的
删除仓库物品
删除仓库物品
格式：DelStorageItem 参数1 参数2

参数1： 唯一ID或Idx
参数2: 0=删除所有Idx物品，1=删除唯一ID物品

[@main]
#IF
#ACT
DelStorageItem 30004 0
获取当前唯一ID物品的星星数量
获取当前唯一ID物品的星星数量
只支持脱下装备获取，不支持穿戴获取星星

例子：
;人物脱下装备获取当前星星

[@TakeOffEx]

#IF

EQUAL <$TAKEOFFTOBAG> 0

#ACT

LINKITEMBYMAKEINDEX <$CURRTEMMAKEINDEX>

ChangeItemNameColor -1 249

UpDateBoxItem -1

GetItemStars <$CURRTEMMAKEINDEX> N$星星数量

SENDMSG 7 当前唯一ID:<$CURRTEMMAKEINDEX>的物品，位置：<$CURRTAKETEMPOS>，物品名称：<$CURRTEMNAME>，星星数量为:<$STR(N$星星数量)>

#ELSEACT

H.LINKITEMBYMAKEINDEX <$CURRTEMMAKEINDEX>

H.ChangeItemNameColor -1 253

H.UpDateBoxItem -1

H.GetItemStars <$CURRTEMMAKEINDEX> N$星星数量

SENDMSG 0 当前唯一ID:<$H.CURRTEMMAKEINDEX>的物品，位置：<$H.CURRTAKETEMPOS>，物品名称：<$H.CURRTEMNAME>，星星数量为:<$STR(N$星星数量)>
;英雄脱下装备获取当前星星

[@HeroTakeOffEx]

#IF

EQUAL <$H.TAKEOFFTOBAG> 1

#ACT

H.LINKITEMBYMAKEINDEX <$H.CURRTEMMAKEINDEX>

H.ChangeItemNameColor -1 250

H.UpDateBoxItem -1

H.GetItemStars <$H.CURRTEMMAKEINDEX> N$星星数量

SENDMSG 7 当前唯一ID:<$H.CURRTEMMAKEINDEX>的物品，位置：<$H.CURRTAKETEMPOS>，物品名称：<$H.CURRTEMNAME>，星星数量为:<$STR(N$星星数量)>

#ELSEACT

LINKITEMBYMAKEINDEX <$H.CURRTEMMAKEINDEX>

ChangeItemNameColor -1 254

UpDateBoxItem -1

GetItemStars <$H.CURRTEMMAKEINDEX> N$星星数量

SENDMSG 0 当前唯一ID:<$H.CURRTEMMAKEINDEX>的物品，位置：<$H.CURRTAKETEMPOS>，物品名称：<$H.CURRTEMNAME>，星星数量为:<$STR(N$星星数量)>
修改装备内观Looks值
修改装备内观Looks值

格式：SetItemLooks 装备位置 (-1时是OK框中的装备0~16 17~46 55) 操作符(+ - =) 内观图片

例子：

[@main]

#IF

#ACT
SetItemLooks 0 = 85
SetItemLooks 8 = 167
SetItemLooks 7 = 171
设置装备发光
功能: 设置装备发光

说明: 衣服,武器和头盔不支持次功能.
格式: SetItemsLight 装备位置 (0-12) 值(1= 发光效果12=发光效果2 0=不发光).

发光效果1:

#IF
#ACT
SetItemsLight 3 1
发光效果2:
#IF
#ACT
SetItemsLight 3 2

取消发光:
#IF
#ACT
SetItemsLight 3 0
设置装备内观特效
功能：设置装备内观特效
格式: SETITEMEFFECT 装备位置(-1时是OK框中的装备) 背包特效编号(0-65535,0为清除特效) 内观特效编号(0-65535,0为清除特效) 背包特效层级(0前面，1后面) 内观特效层级(0前面，1后面)

例子：

[@main]

#IF

#ACT

SETITEMEFFECT 3 133 1

SENDMSG 6 你的项链增加了背包特效ID:133
延迟消息DelayMsgGoto
延迟消息DelayMsgGoto

例子：

QFunction-0.txt

[@KillMon]
#IF
EQUAL <$KILLMONNAME> 稻草人
#act
DELAYGOTO 2000 @稻草人



#IF
EQUAL <$KILLMONNAME> 黑野猪
#act
DELAYGOTO 3000 @黑野猪




[@稻草人]
#if
#ACT
MonItems 1
SENDMSG 6 当前死亡的怪物稻草人再爆一次


[@黑野猪]
#if
#ACT
MonItems 1
SENDMSG 6 当前死亡的怪物黑野猪再爆一次
设置人物当前模式
功能：设置人物当前模式。（1管理模式、2无敌模式、3隐身模式）
格式：CHANGEMODE 模式类型 开关（1为开，0为关）

[@test]
#IF
#ACT
CHANGEMODE 1 1
CHANGEMODE 2 1
CHANGEMODE 3 1
增加附加伤害效果RangeHarm
增加附加伤害效果RangeHarm
格式:RangeHarm 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8 参数9

命令	增加附加伤害效果RangeHarm
RangeHarm	
参数一	X坐标
参数二	Y坐标
参数三	范围
参数四	伤害值(计算防御)
参数五	附加效果0=无,1=击退,2=冻结,3=麻痹,4=吸血,5=吸蓝,6真实伤害数值,7蛛网效果,8红毒,9绿毒,10定身,11防禁锢,12最大hp百分比真实伤害,13当前hp百分比真实伤害
参数六	附加属性值 参数5=1;击退距离、2;冻结时间、3;麻痹时间、4;吸血值、5;吸蓝值、6;真实伤害值、7;蛛网时间、8;红毒时间、9;绿毒时间、10;定身时间(定身时间单位是毫秒)、11;防禁锢时间(秒) 12;最大hp百分比真实伤害的值 13;当前hp百分比真实伤害的值
参数七	是否检查防冻结/麻痹/石化/冰冻/蛛网/红毒/绿毒属性（0=直接设置状态;1=检查后设置状态)
参数八	目标(0或空=所有目标;1=仅人物;2=仅怪物)
参数九	特效ID，目标身上的特效
参数十	群体伤害目标个数
例子:

[@Attack]
#IF
#act
RangeHarm <$X> <$Y> 12 3000 1 2 0 0 56 2
SENDMSG 6 当前屏幕12格范围内，随机有2只怪物被击退3格
设置人物背包格子数量
设置人物背包格子数量
设置：EXTBAGOPENITEMCOUNT 格子数量(46~126)

当前背包格子数量常量：<$ADVBAGSIZE>
说明：快捷栏6格也算在角色背包格子内
大背包最多扩展到3页 (1页46格，2页86格，3页126格)
背包格子数量达到47格或以上，自动显示第二个背包切页按钮
背包格子数量达到87格或以上，自动显示第三个背包切页按钮

;例子

[@MAIN]
#IF
CHECKGAMEGOLD > 100
#ACT

EXTBAGOPENITEMCOUNT 50

SENDMSG 6 你的背包格子扩展到<$ADVBAGSIZE>格,当前背包格子空格数量常量：<$BAGNILCOUNT> 当前背包格子使用数量：<$BAGUSERCOUNT> ，剩余未开启的背包格子数：<$EXTBAGCLOSEITEMCOUNT>
点击背包锁头触发
QFunction-0.txt
[@ClosedBagItemClick]
设置和检测人物当前权限
设置和检测人物当前权限
检测格式：CHECKMISSION 操作符(< > = ? ) 权限(0~10)
设置格式：CHANGEPERMISSION 设置权限(0~10)

//;例子

[@设置人物权限10级]
#IF
#ACT
CHANGEPERMISSION 10
[@检测人物权限]
#IF
CHECKMISSION > 5
#ACT
SENDMSG 6 你当前权限大于5
绘制主界面的魔法球血球效果
绘制主界面的魔法球血球效果
格式：PLAYMAGICBALLEFFECT 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8 参数9

参数1：图片开始序号 图片路径：res\private\ 移动端：mhpui PC端：mhp_ui_win32 (图片前缀名字：fhp:HP整圆形 hp：HP半圆形 mp：MP半圆形)
参数2：播放张数
参数3：播放速度(毫秒)
参数4：有效时间(秒 -1时永久有效)
参数5：类型(0=HP 1=MP 2=FHP)
参数6：绘制高度(0=完整绘制 1=按照HP或者MP的高度绘制)
参数7：微调坐标X
参数8：微调坐标Y
参数9：显示缩放比例 (填写的数值除以100 如：50=0.5倍显示 110=1.1倍显示)

//;例子
//;QManage.txt

[@Login]
#IF
#ACT
PLAYMAGICBALLEFFECT 0 30 200 -1 0 1 0 0 100
PLAYMAGICBALLEFFECT 0 30 200 -1 1 1 0 0 100
PLAYMAGICBALLEFFECT 0 30 200 -1 2 1 0 0 100
获取当前地图指定怪物名称的数量
获取当前地图指定怪物名称的数量
格式：FindMapMonster 地图号 怪物名称(*号代表全部怪物) 存入变量 模式
模式=0或为空 （当前地图共存在的怪物数量，包含死亡怪物，尸体未清理掉的）
模式=1 当前地图存活的怪物数量
模式=2 当前地图死亡的怪物数量

//;例子

[@数羊羊]
#IF
#ACT
FindMapMonster 3 羊 N1

SendMsg 6 共有羊<$STR(N1)>只

FindMapMonster 3 羊 N1 1

SendMsg 6 活羊共<$STR(N1)>只

FindMapMonster 3 羊 N1 2

SendMsg 6 死羊共<$STR(N1)>只

装备改名
装备改名
功能: 装备改名
格式: ChangeItemName 装备位置/物品位置 名字

[@main]
#IF
#ACT
ChangeItemName 1 新名字
设置人物伤害吸收
设置人物伤害吸收
检测伤害吸收格式：CheckSuckDamage 操作符(> = <) 数量(1-2000000000)

设置伤害吸收格式：SetSuckDamage 操作符(+ - =) 总吸收值(1-2000000000) 吸收比例(1-1000) 成功率(1-100) 吸收比例 1= 0.1% 500 = 50% 1000= 100%

当前伤害吸收常量：<$SUCKDAMAGE>

QFunction-0.txt伤害吸收成功触发 [@DamageAbsorption]

说明：当人物设置伤害吸收后,收到攻击后会按照一定比例减少受到的伤害.
例子：当前拥有5000点伤害吸收,每次吸收20%,成功率100%.当前攻击受到100点伤害,那么本次攻击实际受到的伤害是80点.当前伤害吸收剩余4980点,此状态直到伤害吸收等于0时恢复,下线保存.

;如设置总共吸收1000点伤害,每次吸收20%伤害,成功率95%

[@设置伤害吸收]
#IF
#ACT
SetSuckDamage + 1000 200 95
SENDMSG 6 设置总共吸收1000点伤害,每次吸收20%伤害,成功率95%


[@检测伤害吸收]
#IF
CheckSuckDamage > 1000
#SAY
SendMsg 5 你当前拥有的伤害吸收大于1000点.
//;QFunction-0.txt触发

[@DamageAbsorption]
#IF
#ACT
SENDMSG 6 你当前设置伤害吸收值 :<$SUCKDAMAGE>

检测当前名字是否存在
检测当前名字是否存在
//;格式：ISHAVENAME 角色名称
//;例子

[@检测名称是否存在]
#IF
#ACT
MOV S$英雄名字 <$USERNAME>(英雄)
ISHAVENAME <$STR(S$英雄名字)>
//;QFunction-0.txt

//;名字可以取触发

[@CheckUserNameOk]
#IF
#ACT
CREATEMYHERO <$STR(S$英雄名字)> 0 0
SENDMSG 6 当前英雄[<$STR(S$英雄名字)>]创建成功

//;名字不可以取触发
[@CheckUserNameNO]
#IF
#ACT
SENDMSG 6 当前[<$STR(S$英雄名字)>]名字已经存在

杀死人物或英雄
杀死人物.杀死英雄前面加H. 如:H.Kill 0
格式：
Kill 类型(1为不显示凶手信息、2为不掉物品.不显示凶手信息、3为显示凶手信息为NPC、4为不掉物品.显示凶手信息为NPC)

;==========================================
;杀死人物
Kill 0 人物死亡.不显示凶手信息
Kill 1 人物死亡.不掉物品.不显示凶手信息
Kill 2 人物死亡.显示凶手信息为NPC
Kill 3 人物死亡.不掉物品.显示凶手信息为NPC
;==========================================

[@Kill]
#If
#Act
Kill 2
回收和检测聚灵珠
检测格式：CHECKITEMDURACOUNT物品名是否聚满(0=未满的，1=已满的) 操作符(> < =) 数量 //检查聚灵珠经验是否已满

回收格式：TAKEDURAITEM 物品名 是否聚满(0=未满的，1=已满的) 数量 //拿走背包指定条件物品(三个参数)

//;检测聚灵珠例子

[@main]
#IF
CHECKITEMDURACOUNT 聚灵珠(大) 1 > 9
#SAY
你的10个聚灵珠(大)已经都已经累积满了。
#ELSESAY
你没有足够已满经验的聚灵珠(大)。\
//;回收聚灵珠例子

[@main]
#IF
CHECKITEMDURACOUNT 聚灵珠(大) 1 > 10
#ACT
TAKEDURAITEM 聚灵珠(大) 1 10
#SAY
回收聚灵珠(大)成功。
#ELSESAY
没有可以回收的聚灵珠(大)。
自动吃聚灵珠命令

AUTOEATJLZ 0  关 
AUTOEATJLZ 1  开
将物品唯一ID转换成道具表里对应的IDX物品
将物品唯一ID转换成道具表里对应的IDX物品
该功能可以将唯一ID的全部属性(包括自定义属性)平移到新的装备中

//;格式：CHANGEITEMINDEX 唯一ID 道具ID

//;例子 我们把身上的武器转换成道具表里对应的ID物品！
//;其他获取相关装备道具唯一ID的命令请在说明书上查找

[@main]
#ACT
MOV N10 <$WEAPONID>              \\获取佩戴身上武器的唯一ID
CHANGEITEMINDEX <$str(N10)> 100  \\将N10唯一IDX转为道具表为100的物品
IncFileList批量增加文本内数值到指定变量
IncFileList 装备位置(多个位置以逗号隔开“,”) 保存变量 文件

[@Main]
#Act
IncFileList 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17 N$怪物伤害 ..\QuestDiary\切割装备.txt
“..\QuestDiary\切割装备.txt”文件格式如下：
;一行装备名字，一行数字，检测到身上的装备是文本里某一行的名字，就把那一行名字下面的数字加到变量“N$怪物伤害”里面

屠龙
100
木剑
20
金戒指
30
设置和获取当前行会人数
获取当前行会人数
格式：GETGuildsNumber 行会名称 存入变量

 [@获取行会人数]
#IF
#ACT
`GETGuildsNumber` 行会名称 S10
SENDMSG 0 当前行会人数为：<$STR(S10)>
设置自己行会人数
格式：SETGUILDINFO (操作符 + - = ) 数量

 [@获取行会人数]
#IF
ISGUILDMASTER
#ACT
SETGUILDINFO  = 100
#ELSEACT
SENDMSG 6 你不是行会老大
获取玩家行会名称
获取当前玩家行会名称
格式:GETGUILDINFO 玩家名称 存入变量

[@获取行会名称]
#IF
#ACT
GETGUILDINFO <$USERNAME> S10
SENDMSG 6 当前玩家行会名称为：<$STR(S10)>
人物变色
人物变色
格式: SETBODYCOLOR 颜色(0~255)255时清除颜色 -1;则为转生设置的颜色在人物身体上进行变色 改变时长(秒)

[@例子]
#IF

#ACT

SETBODYCOLOR 253 9999

SENDMSG 6 你身体的颜色变成253



[@自动变转生色]

#IF

#ACT

SETBODYCOLOR -1 9999

SENDMSG 6 你身体的颜色自动变色了
使用脚本命令解毒
功能： 使用脚本命令解毒（红绿毒）
格式：

[@main]
#if
#ACT
DETOXIFCATION
SENDMSG 6 提示：解毒成功！
技能威力和防御
增加技能威力和防御
技能威力格式：SetMagicPower 技能名字 威力值 计算方式(0按点数计算,1按百分比计算)

技能防御格式：SetMagicDefPower 技能名字 抵消威力值 计算方式(0按点数计算,1按百分比计算)

例子：

[@增加技能伤害]
#if
#act
SetMagicPower 雷电术 1000 0
SENDMSG 6 你的雷电术增加了1000点伤害

[@增加技能防御]
#IF
#ACT
SetMagicDefPower 雷电术 500 0
SENDMSG 6 别人使用雷电术打你抵消500点伤害
改变人物自己状态
改变人物自己状态
格式: MAKEPOSION 类型(0=绿毒 1=红毒 5=麻痹 12= 冰冻 13= 蛛网 其他无效)时间(秒) 威力

例：

[@绿毒]
#ACT
MAKEPOSION 0 10
#SAY
你被绿毒了

[@红毒]
#ACT
MAKEPOSION 1 10
#SAY
你被红毒了

[@麻痹]
#ACT
MAKEPOSION 5 10 10
#SAY
你被麻痹了

[@冰冻]
#ACT
MAKEPOSION 12 10
#SAY
你被冰冻了

[@蛛网]
#ACT
MAKEPOSION 13 10
#SAY
你被蛛网缠绕
获取技能等级功能
获取技能等级功能
格式：GetMagicLevel 参数1 参数2 参数3
参数1：技能名称
参数2：查询类型（0普通技能 1强化技能 2当前技能熟练度 3当前技能等级最大熟练度）
参数3：存入变量 ;例子

[@获取技能等级]
#IF
#ACT
GetMagicLevel 烈火剑法 0 N1
SENDMSG 0 你的烈火剑法等级为:<$STR(N1)>
防止秒杀
脚本设置防秒杀功能
说明：当前你血量100%的时候敌方第一刀伤害打掉你多少血量，如果你血量不是100%的时候防秒杀功能不生效

格式:KilledProtect 最多减少HP%

;例子

[@防止秒杀]
#IF
#ACT
KilledProtect 90
SENDMSG 6 你的血量满的时候,敌人第一刀最多砍你90%血量
M2设置全局防秒杀功能

说明：引擎设置了以后整个区所有人都生效，脚本和引擎优先生效脚本。
自动寻路打开指定NPC面板
自动寻路打开指定NPC面板
格式：OPENNPCSHOWEX NPC的ID 范围(如果不在同屏，或者超过这个范围自动传送到NPC附近) 传送NPC附近几格范围

;例子

[@打开ID100的NPC]
#IF
#ACT
OPENNPCSHOWEX 100
优先打指定打怪
优先打指定打怪,支持多个怪物一起
指定打怪格式:KILLMOBAPPOINT地图 坐标X 坐标Y 范围 怪物名称|怪物名称
停止打怪格式:STOPAUTOATTACK

;例子

[@批量打指定怪物]
#IF
#ACT
MAPMOVE H007 162 173
KILLMOBAPPOINT H007 162 173 20 祖玛雕像|祖玛弓箭手|槭蛾
SENDMSG 6 你当前在幻境七层优先选择打祖玛雕像,祖玛弓箭手,槭蛾


[@停止打指定怪物]
#IF
#ACT
STOPAUTOATTACK
SENDMSG 6 当前已经停止打怪
通过物品唯一ID获取该物品是否绑定
通过物品唯一ID获取该物品是否绑定
格式:Getitembindinfo 物品id 变量名

;例子

[@main]
#IF
#ACT
Getitembindinfo 22136 N$绑定状态
SENDMSG 0 当前物品状态为:<$str(N$绑定状态)>
聊天窗口信息前缀设置
聊天窗口信息前缀设置
格式:SetChatPrefix 前缀显示 颜色(0~255)

;例子

[@main]
#IF
#ACT
SetChatPrefix [专属会员] 251


[@恢复聊天]
#IF
#ACT
SetChatPrefix
用脚本命令释放技能
用脚本命令释放技能
有作施展格式：ReleaseMagic 参数1 参数2 参数3 参数4

无动作施展格式：ReleaseMagicEX 参数1 参数2 参数3 参数4

参数1:释放技能id

参数2:0=普通技能 1=强化技能

参数3:技能等级

参数4:1=攻击目标 2=自身

注:英雄使用时命令前面加H.

[@Attack]
#if
#act
ReleaseMagicEx 11 0 3 1
SENDMSG 6 你的物理攻击触发了1次3级雷电术


[@Magicattack]
#IF
Equal <$CURRRUSEMAGICID> 11
#ACT
ReleaseMagicEx 33 0 3 1
SENDMSG 6 你的雷电术触发了,1次3级雷电术冰咆哮


#IF
Equal <$CURRRUSEMAGICID> 11
#ACT
ReleaseMagicEx 2 0 3 2
SENDMSG 6 你的雷电术攻击为自己释放了一次3级治疗术
自定义人物面板按钮
自定义人物装备框按钮支持无限添加按钮
添加方法：ADDBUTTON 参数1 参数2 参数3
参数1：3001 表示给自己人物装备框添加按钮
参数1：3002 表示给对方人物装备框添加按钮
参数2：按钮ID
参数3：按钮图标路径
增加对方的名称常量:<$USERSTATENAME>

;例子

[@增加自己面板按钮]
#IF
#ACT
MOV S$珍宝按钮 <Button|x=180|y=250|pimg=custom/wmhl996/lgy_zb_22.png|mimg=custom/wmhl996/lgy_zb_21.png|color=255|nimg=custom/wmhl996/lgy_zb_20.png|link=@查看自己>
ADDBUTTON 3001 13 <$STR(S$珍宝按钮)>
SENDMSG 6 给自己按钮增加成功


[@增加对方面板按钮]
#IF
#ACT
MOV S$对方珍宝按钮 <Button|x=180|y=250|pimg=custom/wmhl996/lgy_zb_22.png|mimg=custom/wmhl996/lgy_zb_21.png|color=255|nimg=custom/wmhl996/lgy_zb_20.png|link=@查看别人>
ADDBUTTON 3002 14 <$STR(S$对方珍宝按钮)>
SENDMSG 6 给别人按钮增加成功
;————————-QF添加
;查看自己的自定义人物装备框界面

[@查看自己]
#IF
#ACT
#SAY
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Img|x=68.0|y=49.0|img=public/1900000651_3.png>
<Text|x=195.0|y=78.0|color=255|size=18|text=自己的展示>
;查看对方的自定义人物装备框界面 对方的名称常量 <$USERSTATENAME>

[@查看别人]
#IF
#ACT
#SAY
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Img|x=68.0|y=49.0|img=public/1900000651_3.png>
<Text|x=195.0|y=78.0|color=255|size=18|text=<$USERSTATENAME>别人的展示>
打开OK对话框
打开OK对话框
打开OK框格式: OPENUPGRADEDLG 显示的名称

回收OK框物品格式: TAKEDLGITEM 数量(叠加物品有效)

返回OK框物品到背包: RECLAIMITEM

例：

[@main]
#IF
#ACT
OPENUPGRADEDLG 装备升级(显示的名称)
;点击OK键后触发字段[@UpgradeDlgItem]

[@UpgradeDlgItem]
#SAY
OK框中物品的名称:<$DLGITEM.NAME>\
OK框中物品的StdMode:<$DLGITEM.STDMODE>\
OK框中物品的持久:<$DLGITEM.DURA>\
OK框中物品的最大持久:<$DLGITEM.DURAMAX>\
<升级/@升级>\

[@升级]
#ACT
SetNewItemValue -1 0 + 10
RECLAIMITEM

SetNewItemValue 位置(-1时是OK框中的装备, 0-12时是穿在身上的装备) 属性(0-10) 操作符(+,-,=) 值(1-100)
给予物品直接到指定位置
给予物品直接到指定位置
格式： GiveOnItem 参数1 参数2 参数3 参数4

参数1：位置 (-1 当前OK框; 0~55 装备位置; boxitem0~boxitem99 自定义OK框位置)
参数2：物品名称
参数3：数量 (默认写1 数量大于1时只对自定义OK框叠加物品有效)
参数4：属性位置

属性位置规则：
装备极品属性：1-14
防御|魔御|攻击|魔法|道术|幸运(诅咒)|准确|敏捷|攻击速度|魔法躲避|毒物躲避|魔法恢复|体力恢复|中毒恢复|
装备元素属性：15-24
暴击几率增加|增加攻击伤害|物理伤害减少|魔法伤害减少|忽视目标防御|所有伤害反弹|增加目标暴率|人物体力增加|人物魔力增加|暴击伤害增加

;例子

[@给予布衣]
#if
#act
GiveOnItem 0 布衣(男) 1 1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|22|24|
SENDMSG 6 你获得一件全属性布衣(男)


[@给物品到OK框]
#if
#act
GiveOnItem boxitem0 沃玛凭证 10
SENDMSG 6 你放入一个沃玛凭证到OK框中
读写ini配置项
读写ini配置项
写配置项格式：WriteConfigFileItem 路径 配置项区 配置项节 配置项值
读配置项格式：ReadConfigFileItem 路径 配置项区 配置项节 配置项值

删除配置项区：DelConfigFileSection 路径 配置项区
删除配置项节：DelConfigFileItem 路径 配置项区 配置项节

;=======================以下命令属高效率读写配置项(缓存,引擎关闭才会保存)======= ======================

缓存方式写配置项格式：WriteCacheConfigFileItem 路径 配置项区 配置项节 配置项值
缓存方式读配置项格式：ReadCacheConfigFileItem 路径 配置项区 配置项节 配置项值

删除配置项区：DelCacheConfigFileSection 路径 配置项区
删除配置项节：DelCacheConfigFileItem 路径 配置项区 配置项节

这4个是 Cache(缓存)，操作速度会比不带cache的快很多，问题就是，在M2运行过程中，只能用脚本操作，手动操作的无效。如果ini文件不存在手动操作的情况下，就用Cache
Cache的特点是，对ini的操作只打开一次，然后一直在内存缓存，所以只命令操作才有效，手动操作无效。关闭引擎时候才会保存到INI文件内，引擎运行期间一直内存中运行，所以启动引擎后手动修改INI文件信息是无效的

在没有手动操作ini的情况下，推荐用带cache的。不带cache的比较耗时。

比如提现：操作会删除提现记录属于手动操作，所以不能使用cache，但计算战斗力属于内部引擎操作无手动干预，可以使用带cache的！

此命令配合使用 就相当于变量保存操作

重读高效率缓存ini配置命令只支持ReadCacheConfigFileItem
LoadCacheIniFile

;//示例

[@MAIN]
#ACT
LoadCacheIniFile



[@写配置]
#IF
#ACT
WriteConfigFileItem ..\QuestDiary\KEY.txt <$USERNAME> 配置内容 996M2
SENDMSG 6 写入QuestDiary\KEY.txt <$USERNAME> 配置内容 996M2


[@读配置]
#if
#act
ReadConfigFileItem ..\QuestDiary\KEY.txt <$USERNAME> 配置内容 S1
SENDMSG 6 你读取的配置内容为:S1=<$STR(S1)>

[@删区]
#if
#act
DelConfigFileSection ..\QuestDiary\KEY.txt <$USERNAME>
SENDMSG 6 删区QuestDiary\KEY.txt <$USERNAME>

[@删节]
#if
#act
DelConfigFileItem ..\QuestDiary\KEY.txt <$USERNAME> 配置内容
SENDMSG 6 删节QuestDiary\KEY.txt <$USERNAME> 配置内容



[@写配置到缓存]
#IF
#ACT
WriteCacheConfigFileItem ..\QuestDiary\KEY.txt <$USERNAME> 配置内容 996M2
SENDMSG 6 写入QuestDiary\KEY.txt <$USERNAME> 配置内容 996M2


[@读配置到缓存]
#if
#act
ReadCacheConfigFileItem ..\QuestDiary\KEY.txt <$USERNAME> 配置内容 S1
SENDMSG 6 你读取的配置内容为:S1=<$STR(S1)>

[@删区到缓存]
#if
#act
DelCacheConfigFileSection ..\QuestDiary\KEY.txt <$USERNAME>
SENDMSG 6 删区QuestDiary\KEY.txt <$USERNAME>

[@删节到缓存]
#if
#act
DelCacheConfigFileItem ..\QuestDiary\KEY.txt <$USERNAME> 配置内容
SENDMSG 6 删节QuestDiary\KEY.txt <$USERNAME> 配置内容
屏幕播放特效
屏幕播放特效
增加格式：Screffects ID 特效IDX坐标 Y坐标播放速度 播放次数(0=永久播放) 播放模式(0=发送给自己 1= 发送所有人 )
删除格式：Deleffects ID

;例子

[@增加]
#IF
#ACT
Screffects 100 4004 600 600 1 0 0
SENDMSG 6 增加屏幕特效100

[@删除]
#IF
#ACT
Deleffects 100
SENDMSG 6 删除特效100成功
复制文件
复制文件
格式:CopyFile 原路径 新路径

;例子

[@复制文件]
#IF
#ACT
CopyFile ..\QuestDiary\战力数据.txt ..\QuestDiary\复制战力排行\复制战力数据.txt
自定义属性
自定义属性介绍
自定义属性分三类:0~5 每个分类可以定义10个属性

;增加和修改分类名称:
格式:CHANGECUSTOMITEMTEXT 位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 分类名称(-1为清空) 分类位置(0~5 ;为空默认为0)

;增加和修改分类名称颜色:
格式:CHANGECUSTOMITEMTEXTCOLOR 位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 分类颜色(0~255) 分类位置(0~5 ;为空默认为0)

;绑定自定义装备属性:
CHANGECUSTOMITEMABIL 参数1 参数2 参数3 参数4 参数5

;———————————————————————————————————————-
参数1:装备位置(-1时是OK框中的装备, 0-55时是穿在身上的装备)
;———————————————————————————————————————-
参数2:属性位置(0~9）每个装备可以自定义10个属性
;———————————————————————————————————————-
参数3:绑定类型(0~4)
0=标识该属性绑定的颜色值默认读取(属性表:cfg_custpro_caption.xls)里面的颜色
1=表示该绑定属性表(属性ID:cfg_att_score.xls的属性ID),必须绑定，否则该属性无效，游戏也不会显示
2=标示该属性绑定自定义属性表:cfg_custpro_caption.xls里面的属性ID
3=表示该属性是否是百分比属性(0,1) 0不是百分比 1是百分比
4=属性显示位置(0~9) 如果一行有多个属性,这里位置就写同一行
;———————————————————————————————————————-
参数4:绑定的值
参数3=0时 绑定属性颜色(0~255) 默认读取(属性表:cfg_custpro_caption.xls)里面的颜色
参数3=1时 绑定属性表:cfg_att_score.xls里面的属性ID
参数3=2时 绑定自定义属性表:cfg_custpro_caption.xls里面的属性ID
参数3=3时 绑定的值(0~1)
参数3=4时 显示位置(0~9)
;———————————————————————————————————————-
参数5:显示分类位置(0~5 ;为空默认为0)
;———————————————————————————————————————-

;修改自定义属性值：
CHANGECUSTOMITEMVALUE 位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 属性位置(0~9)每个装备可以自定义10 个属性 操作符(+ - =) 属性值 分类位置(0~5 ;为空默认为0)

;检测自定义装备属性值：
CHECKCUSTOMITEMVALUE (-1时是OK框中的装备, 0-55时是穿在身上的装备) 属性位置(0~9 每个装备可以自定义10个属性） 检测符(>,<,=) 属性值 分类位置(0~5 ;为空默认为0)

;检测自定义装备属性绑定类型：
CHECKCUSTOMITEMVALUETYPE (-1时是OK框中的装备, 0-55时是穿在身上的装备) 属性位置(0~9 每个装备可以自定义10个属性） 检测符(>,<,=) 自定义属性表:cfg_custpro_caption.xls里面的ID 分类位置(0~5 ;为空默认为0)

;获取物品自定义属性的值：
GETHUMCUSTOMITEMVALUE 位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 绑定属性ID (cfg_att_score.xls表里面的属性ID）变量1(保存属性值) 变量2(如果属性是百分比的，保存在这个变量) (0或为空获取单件;1为全身) 分类位置(0~5 ;为空默认为0)

;获取自定义属性cfg_att_score.xls绑定的ID：
GETCUSTOMPROPERTYVALUE 装备位置 属性位置(0~9)每个装备可以自定义10个属性 存入变量(cfg_att_score.xls表里面的属性ID) 分类位置(0~5 ;为空默认为0)

;获取自定义属性cfg_custpro_caption.xls表的ID：
GETCUSTOMPROPERTYPOS 装备位置 属性位置(0~9)每个装备可以自定义10个属性 存入变量(cfg_custpro_caption.xls表里的ID) 分类位置(0~5;为空默认为0)

获取装备的自定义属性指定组指定位置的值：

GetCustomItemValue 装备位置 分组（0-5） 属性位置(0~9) 变量1 变量2 ( 变量1为保存属性值 变量2是否为百分比，是为1，否为0)

自定义属性分类名称支持按图片路径按ID填

1.图片必须放在指定目录：res/custom/tiptitle/xx.png，图片ID为纯数字编号（建议3位数内）
2.脚本命令：ChangecustomItemText 1 <IMG:图片ID>\<IMG:图片ID>\<IMG:图片ID>\<IMG:图片ID> 分类位置

例子：

#IF
#ACT
ChangecustomItemText 位置 <IMG:1>\<IMG:2>\<IMG:3>\<IMG:4>\<IMG:5>\<IMG:6>\<IMG:7>\<IMG:8>\<IMG:9>\<IMG:10> 5
;例子1

[@增加武器自定义属性分类1个加图片特效显示]
#IF
#ACT
;绑定身上武器第1分类名称为[自定义属性]说明:<IMG:XX图片路径:X坐标:Y坐标>\<TEXIAO:特效ID:宽:高:X坐标:Y坐标>\文字和颜色
CHANGECUSTOMITEMTEXT 1 [自定义属性1]:\<IMG:res/public/word_fubentg_01.png>\<TEXIAO:94:10:10:180:-70>\<文字描述/FCOLOR=116> 0

;第1分类名称显示颜色为251
CHANGECUSTOMITEMTEXTCOLOR 1 251 0

;修改自定义属性颜色为250
CHANGECUSTOMITEMABIL  1 0 0 250 0

;绑定的属性伤害加成  对应真实属性表：cfg_att_score.xls ID10
CHANGECUSTOMITEMABIL  1 0 1 10 0

;显示自定义类名称 对应显示属性表：cfg_custpro_caption.xls ID3
CHANGECUSTOMITEMABIL  1 0 2 3 0

;是否显示百分比
CHANGECUSTOMITEMABIL  1 0 3 0 0

;属性排序位置
CHANGECUSTOMITEMABIL  1 0 4 0 0

;修改武器的自定义属性值
CHANGECUSTOMITEMVALUE 1 0 = 10 0
;例子2

[@增加武器自定义属性分类2个2个在一排]
#IF
#ACT
;绑定身上武器第2分类名称为[自定义属性2]
CHANGECUSTOMITEMTEXT 1 [自定义属性2]: 1

;第1分类名称显示颜色为251
CHANGECUSTOMITEMTEXTCOLOR 1 251 1

;修改自定义属性颜色为250
CHANGECUSTOMITEMABIL  1 0 0 250 1

;绑定的属性伤害加成  对应真实属性表：cfg_att_score.xls ID9
CHANGECUSTOMITEMABIL  1 0 1 9 1

;显示自定义类名称 对应显示属性表：cfg_custpro_caption.xls ID13
CHANGECUSTOMITEMABIL  1 0 2 13 1

;是否显示百分比
CHANGECUSTOMITEMABIL  1 0 3 0 1

;属性排序位置
CHANGECUSTOMITEMABIL  1 0 4 0 1

;修改武器的自定义属性值
CHANGECUSTOMITEMVALUE 1 0 = 10 1

;----------------------------------------------------------- 对应显示属性表：cfg_custpro_caption.xls 显示是一个就会显示一排

;绑定的属性伤害加成  对应真实属性表：cfg_att_score.xls ID10
CHANGECUSTOMITEMABIL  1 1 1 10 1

;显示自定义类名称 对应显示属性表：cfg_custpro_caption.xls ID13
CHANGECUSTOMITEMABIL  1 1 2 13 1

;是否显示百分比
CHANGECUSTOMITEMABIL  1 1 3 0 1

;属性排序位置
CHANGECUSTOMITEMABIL  1 1 4 0 1

;修改武器的自定义属性值
CHANGECUSTOMITEMVALUE 1 1 = 30 1
;例子3

[@显示第二分类一个属性为百分比]
#IF
#ACT
;绑定身上武器第1分类名称为[自定义属性3]
CHANGECUSTOMITEMTEXT 1 [自定义属性3]: 2

;第1分类名称显示颜色为250
CHANGECUSTOMITEMTEXTCOLOR 1 250 1

;修改自定义属性颜色为250
CHANGECUSTOMITEMABIL  1 0 0 250 1

;绑定的属性伤害加成  对应真实属性表：cfg_att_score.xls ID10
CHANGECUSTOMITEMABIL  1 0 1 10 1

;显示自定义类名称 对应显示属性表：cfg_custpro_caption.xls ID3
CHANGECUSTOMITEMABIL  1 0 2 3 1

;是否显示百分比
CHANGECUSTOMITEMABIL  1 0 3 1 1

;属性排序位置
CHANGECUSTOMITEMABIL  1 0 4 0 1

;修改武器的自定义属性值
CHANGECUSTOMITEMVALUE 1 0 = 10 1
;例子4

[@显示第三分类第一个属性为百分比]
#IF
#ACT
;绑定身上武器第1分类名称为[自定义属性3]
CHANGECUSTOMITEMTEXT 1 [自定义属性3]:  2

;第1分类名称显示颜色为250
CHANGECUSTOMITEMTEXTCOLOR 1 250 2

;修改自定义属性颜色为250
CHANGECUSTOMITEMABIL  1 0 0 250 2

;绑定的属性伤害加成  对应真实属性表：cfg_att_score.xls ID10
CHANGECUSTOMITEMABIL  1 0 1 10 2

;显示自定义类名称 对应显示属性表：cfg_custpro_caption.xls ID3
CHANGECUSTOMITEMABIL  1 0 2 3 2

;是否显示百分比
CHANGECUSTOMITEMABIL  1 0 3 1 2

;属性排序位置
CHANGECUSTOMITEMABIL  1 0 4 0 2

;修改武器的自定义属性值
CHANGECUSTOMITEMVALUE 1 0 = 10 2
;例子5

[@获取自定义属性的值]
#IF
#ACT
获取当前物品属性位置(cfg_att_score.xls表里面的属性ID:10的值)
GETHUMCUSTOMITEMVALUE 1 10 N$自定义1 N$自定义2 1 0
SENDMSG 0 当前获取的值为:<$STR(N$自定义1)>--<$STR(N$自定义2)>
;例子6

[@获取装备的自定义属性指定组指定位置的值]
#if
#act
GetCustomItemValue 1 2 0 N1 N2
SENDMSG 5 02组属性值是0号位置属性值是n1[<$STR(N1)>]，最后一位N2=<$STR(N2)>
GetCustomItemValue 1 2 1 N3 N4
SENDMSG 5 02组属性值是1号位置属性值是n3[<$STR(N3)>]，最后一位N4=<$STR(N4)>
GetCustomItemValue 1 2 2 N5 N6
SENDMSG 5 02组属性值是2号位置属性值是n5[<$STR(N5)>]，最后一位N6=<$STR(N6)>
GetCustomItemValue 1 2 3 N7 N8
SENDMSG 5 02组属性值是3号位置属性值是n7[<$STR(N7)>]，最后一位N8=<$STR(N8)>
SENDMSG 6 最后一位如果是0表示值是数值1则位百分比
删除文件夹里面所有内容
删除文件夹里面所有内容
格式:Emptyfolder 路径

例子:

[@删除文件夹]
#IF
#ACT
EMPTYFOLDER QuestDiary\天下第一
SENDMSG 6 你删除了天下第一文件夹里面所有内容
注:这里不支持..\
剔除离线挂机角色
剔除离线挂机角色
格式:Tdummy 地图号(等于全部地图) 剔除等级(不限制等级) 数量(*全部)

[@剔除所有离线挂机]
#IF
#ACT
Tdummy * * *
SENDMSG 6 你剔除了所有离线挂机角色

[@剔除35级以下的]
#IF
#ACT
Tdummy * 35 *
SENDMSG 6 你剔除了35级之下离线挂机角色
通过物品唯一ID获取物品名称
通过物品唯一ID获取物品名称
格式:GetItemNameByMakeIndex 物品唯一ID 存入变量

;例子

[@获取物品唯一ID的名称]
#IF
#ACT
GetItemNameByMakeIndex <$STR(S0)> S2
给按钮增加红点
给按钮增加红点
增加格式:Reddot 参数1 参数2 参数3 参数4 参数5 参数6
参数1：主窗口ID(NPC面板默认为0)
参数2：按钮ID(每个界面或者按钮都有ID)
参数3：X坐标
参数4：Y坐标
参数5：模式(空=原来模式 0=图片,1=特效)
参数6：图片路径或特效编号

删除格式:Reddel 主窗口ID(NPC面板默认为0) 按钮ID(每个界面或者按钮都有ID)

;例子

[@自定义图片红点]
#IF
#ACT
Reddot 104 333 15 15 0 res/public/btn_npcfh_04.png
SENDMSG 6 增加红点成功


[@增加默认红点]
#IF
#ACT
Reddot 104 333 15 15
SENDMSG 6 增加红点成功


[@增加特效红点]
#IF
#ACT
Reddot 104 333 15 15 1 7000
SENDMSG 6 增加红点成功

[@删除红点]
#IF
#act
Reddel 104 333
SENDMSG 6 删除红点成功

改变人物模式
功能：增加脚本命令ChangeModeEx
改变人物当前模式(无敌,隐身,生命,魔法,攻击力,魔法力,道术力,攻击速度,禁止攻击,锁定,禁锢,冰冻,蛛网,防麻痹,防禁锢,防冰冻,防蛛网,麻痹,护身，吸血,吸蓝,隐身(类似隐身戒指),复活,破复活)

//格式: ChangeModeEx 模式(1-24) 时间(1-65535) 附加值(1-21亿)
参数1
//说明: 1=无敌 2=隐身 3=HP 4=MP 5=攻击力 6=魔法力 7=道术力 8=攻击速度 9=禁止攻击 10=锁定
//第三个参数无敌,隐身,禁止攻击时没有使用.
//如果是禁锢时，第三个参数表示禁锢范围 禁锢新增参数4 ，1表示不禁锢自己 2表示禁锢自己 0或空按之前的
//11 禁锢(释放一个类似困魔咒的光圈，敌对人物或怪物只能在这个圈子里移动，无法走出圈子外面，所有传送失效，不能小退)
//12 冰冻
//13 蛛网
//14 防麻痹
//15 防禁锢
//16 防冰冻
//17 防蛛网
//18 麻痹
//19 护身
//20 吸血
//21 吸蓝
//22 隐身(类似隐身戒指)
//23 复活
//24 破复活
参数2
参数3
参数4

例子：

[@Test]
#IF
#ACT
ChangeModeEx 1 60
#SAY
给你1分钟的无敌时间,好好利用哦!

#if
#act
ChangeModeEx 3 60  100
#say
1分钟内，血上限增加100
[@Main]
#if
#act
ChangeModeEx 10 88
SENDMSG 6 锁定88秒.


#ACT
ChangeModeEx 11 10 3
SENDMSG 6 你被禁锢10秒 范围3格 

ChangeModeEx 11 20 2 1
sendmsg 5 你禁锢的是他人，没有禁锢自己

ChangeModeEx 12 10 5 3
;冰冻几率 N分之一 如果参数3是5 几率为5分之一，参数3是10，则记录是10分之一
SENDMSG 6 10秒内攻击目标，可以使目标冰冻，冰冻机率5(数字越大机率越低)，冰冻时长3秒 

ChangeModeEx 13 10 5 3
;蛛网几率 N分之一 如果参数3是5 几率为5分之一，参数3是10，则记录是10分之一
SENDMSG 6 10秒内攻击目标，可以使目标中蛛网，中蛛网机率5(数字越大机率越低)，中蛛网时长3秒 

ChangeModeEx 14 10
SENDMSG 6 10秒内可以防麻痹 

ChangeModeEx 15 10
SENDMSG 6 10秒内可以防禁锢 

ChangeModeEx 16 10
SENDMSG 6 10秒内可以防冰冻 

ChangeModeEx 17 10
SENDMSG 6 10秒内可以防蛛网 

ChangeModeEx 18 10 5 3
;麻痹几率
SENDMSG 6 10秒内攻击目标，可以使目标麻痹，麻痹机率5(数字越大机率越低)，麻痹时长3秒

ChangeModeEx 19 10
SENDMSG 6 护身，有效10秒 

ChangeModeEx 20 10 100 5000
;吸血几率 百分比
;吸血点数 万分比
SENDMSG 6 10秒内攻击目标，可以吸血，吸血机率100(数字越大机率越高 100表示每次都会吸血)，5000代表吸血百分比50%(比如攻击伤害值是10000，50%的吸血比例，可以吸血5000) 

ChangeModeEx 21 10 100 5000
;吸蓝几率 百分比
;吸蓝点数 万分比
SENDMSG 6 10秒内攻击目标，可以吸蓝，吸蓝机率100(数字越大机率越高 100表示每次都会吸蓝)，5000代表吸蓝百分比50%(比如攻击伤害值是10000，50%的吸蓝比例，可以吸蓝5000) 

ChangeModeEx 22 10
SENDMSG 6 10秒内对怪物隐身 

ChangeModeEx 23 3600 3
SENDMSG 6 一个小时内可以复活3次 

ChangeModeEx 24 3600
SENDMSG 6 一个小时内可以破复活
游戏面板调用
游戏面板调用
OPENHYPERLINK 参数1 参数2
参数1:面板ID
参数2:1= 打开面板重复点按钮不会关闭,除非主动点关闭按钮(一般做任务配合新手引导用到) 2=关闭当前面板

例子：

[@打开界面]
#IF
#ACT
OPENHYPERLINK 1
Sendmsg 6 打开了装备栏面板

[@任务状态打开界面]
#IF
#ACT
OPENHYPERLINK 1 1
Sendmsg 6 打开了装备栏面板

[@关闭界面]
#IF
#ACT
OPENHYPERLINK 1 2
Sendmsg 6 关闭了装备栏面板
;————————————————————

1 角色-装备
2 角色-状态
3 角色-属性
4 角色-技能
5 角色-称号
6 角色-首饰盒
7 背包
8 摆摊
9 商城-热销
10 商城-装饰
11 商城-功能
12 商城-节日
13 行会-主界面
14 行会-成员列表
15 行会-行会列表
16 邮件
17 组队
18 附近玩家
19 装扮
20 设置-保护
21 设置-拾取
22 设置-战斗
23 设置-基础
24 小地图
25 技能设置
26 充值
27 拍卖行
28 好友
29 退出
30 打开创建行会界面
31 打开行会(智能打开)
32 排行榜面板
33 面对面交易面板
34 强制小退
35 交易行
36 切换按钮
37 时装界面
110 1 展开任务栏
110 2 折叠任务栏
111 盒子礼包面板
112 1 展开小地图
112 2 折叠小地图
116 玩家/怪物显示面板
300 新内挂面板
;———————————-英雄面板
41 英雄-装备
42 英雄-状态
43 英雄-属性
44 英雄-技能
45 英雄-称号
46 英雄-首饰盒
47 英雄-背包
48 英雄-时装界面
50041 英雄-首饰盒
54101 英雄-查看他人英雄首饰盒
41 首饰盒
4101 英雄-查看他人首饰盒
新手界面引导功能
新手界面引导功能
主界面ID查询

格式:Navigation 参数1 参数2 参数3

参数1：界面ID(主界面ID;0=NPC面板;1=角色背包;2= 角色界面;3=英雄背包;40=英雄头像;200=PC端下方3个按钮;任务主窗口引导=任务的ID 9-12=商城面板 201=右下角切换按钮 202=玩家主面板 203=英雄主面板)
参数2：按钮ID(每个界面自己定义的ID) 例如：<Text|id=221|x=25|y=20|color=255|size=18|text=NPC面板提示|link=@NPC面板提示> id=221就是NPC按钮ID
当参数1=（9-12=商城面板） 参数2=商城序号ID
当参数1=（202=玩家主面板） 参数2=人物1-6装备界面页签
当参数1=（203=英雄主面板） 参数2=英雄1-6装备界面页签
参数3：文字内容 支持前端标签必须以widget:开头(范例:widget:<TIMETIPS|time=5>)

;———————————————————————————————-

前端标签例子:

Navigation 201 1 widget:<RText|text=这是一行\蓝色的引导|size=16|color=254|x=-60|y=-20><TIMETIPS|time=10|x=30|link=@删除引导>

[@删除引导]
#IF
#ACT
Navigation 200 999 可以用空的引导覆盖上一个引导
PC端下方3个按钮引导： (角色=100 背包=101 技能=102)
//;例子

[@PC角色按钮引导]
#IF
#ACT
Navigation 200 100 角色按钮引导

[@PC背包按钮引导]
#IF
#ACT
Navigation 200 101 背包按钮引导

[@PC背包按钮引导]
#IF
#ACT
Navigation 200 102 技能按钮引导
;———————————————————————————————-
存入英雄背包按钮引导: (-1 存入英雄背包/存入人物背包)
//;例子

[@存入英雄背包引导]
#IF
#ACT
OPENHYPERLINK 7 1
Navigation 1 -1 存入英雄背包

[@存入人物背包引导]
#IF
#ACT
OPENHYPERLINK 47 1
Navigation 3 -1 存入人物背包
;———————————————————————————————-
//;英雄新手头像引导：（1-英雄头像 2-状态 3-背包 4-召唤/收回）
//;例子

[@英雄头像引导]
#IF
#ACT
Navigation 40 1 头像引导

[@英雄状态引导]
#IF
#ACT
Navigation 40 2 状态引导

[@英雄背包引导]
#IF
#ACT
Navigation 40 3 英雄背包

[@英雄召唤引导]
#IF
#ACT
Navigation 40 4 英雄召唤-收回
;———————————————————————————————-
//;商城物品引导
//;例子

[@商城物品引导]
#IF
#ACT
OPENHYPERLINK 9 1
Navigation 9 1 一心一意

;---------------------------------------------------------------
//;右下角切换按钮引导
//;例子
[@右下角引导]
#IF
#ACT
OPENHYPERLINK 201 1
Navigation 201 -1 右下角切换按钮
;———————————————————————————————-
//;玩家装备栏界面引导
//;例子

[@玩家装备引导]
#IF
#ACT
OPENHYPERLINK 1 1
Navigation 202 1 玩家装备栏
//;英雄装备栏界面引导
//;例子

[@英雄装备引导]
#IF
#ACT
OPENHYPERLINK 41 1
Navigation 203 1 英雄装备栏
;———————————————————————————————-
//;NPC面板引导
//;例子

[@main]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Text|id=221|x=25|y=20|size=18|color=251|text=NPC面板提示|link=@NPC面板提示>
<Text|x=22.0|y=64.0|color=251|size=18|text=背包物品唯一ID指引提示|link=@背包物品唯一ID指引提示>
<Text|x=20.0|y=108.0|color=251|size=18|text=角色面板装备位置指引提示|link=@角色面板装备位置指引提示>

[@NPC面板提示]
#IF
#ACT
//;0代表为NPC主界面ID   222代表为NPC按钮
Navigation 0 221 NPC面板提示
SENDMSG 0 增加成功
BREAK

[@背包物品唯一ID指引提示]
#IF
#act
//;打开背包 7 1
OPENHYPERLINK 7 1
//;1代表引导背包ID    31601代表背包物品唯一ID
Navigation 1 31601 背包界面提示

[@角色面板装备位置指引提示]
#IF
#act
OPENHYPERLINK 1 1
//;2代表角色面板      0代表装备位置
Navigation 2 0 角色界面提示
;———————————————————————————————-
//;主界面按钮引导提示例子

[@main]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Text|x=237.0|y=17.0|color=255|size=18|text=主界面提示|link=@主界面提示>

[@主界面提示]
#IF
#act
//;103代表主界面左下的ID    333代表界面按钮ID
Navigation 103 333 主界面提示
//;QManage.txt

[@Login]
#IF
Equal <$CLIENTFLAG> 2
#ACT
MOV S$主界面按钮 <Button|id=333|x=328|y=65|pimg=private/main/Button_3/1900012059.png|mimg=private/main/Button_3/1900012058.png|color=255|nimg=private/main/Button_3/1900012058.png|link=@商城>
ADDBUTTON 103 7 <$STR(S$主界面按钮)>
修改衣服武器外观的Shape
修改衣服武器外观的Shape
;修改物品的Shape 只对衣服和武器有效,修改后只是物品的外观改变了，其他属性没有变化

ChangeItemShape 装备位置 (0~55,-1表示OK框里的物品) 操作符号(+,-,=) Shape值(0表示恢复为DB里的Shape，大于0表示修改, 0-65535)

修改衣服和武器外观特效

格式:CHANGEDRESSEFFECT 装备位置 (0衣服 1=武器) 特效ID(衣服或武器其他不支持 -1恢复初始状态) 显示模式(0=自己看到 1=所有人看到)

;例子

[@修改武器外观]
#IF
#ACT
ChangeItemShape 1 = 1
SENDMSG 0 你的武器修改了外观样子

[@修改衣服特效]
#IF
#ACT
ChangeDressEffect 0 3 1
SENDMSG 0 你的衣服外观特效已经被替换成特效:3

[@恢复衣服特效]
#IF
#ACT
ChangeDressEffect 0 -1
SENDMSG 0 你的衣服特效已经被恢复
取数值的百分比方式
取数值的百分比方式
格式:CalcPer 当前数值 百分比 保存变量

例子:取300的15%

[@百分比]
#IF
#ACT
CalcPer 300 15 N0
SENDMSG 6 300的百分之15为:<$STR(N0)>
通过物品的唯一ID删除物品
通过物品的唯一ID删除物品
格式:DelItemByMakeIndex 物品唯一ID,物品唯一ID,物品唯一ID (逗号可以串联,支持多个一起删除)

DelItemByMakeIndex 参数1 参数2 参数3

参数1：物品唯一ID (,逗号串联可以一起删除)
参数2：返回变量值 (大于0 代表绑定)
参数3：返回变量值 (大于0 代表删除失败)

[@main]
#IF
#ACT
LoopBagItems @获取当前背包所有物品 N$物品唯一ID S$物品的名称
MOV S$递增物品唯一ID
MOV S$递增物品名称



[@获取当前背包所有物品]
#IF
#ACT
INC S$递增物品唯一ID <$STR(N$物品唯一ID)>,
INC S$递增物品名称 <$STR(S$物品的名称)>,
DelItemByMakeIndex <$STR(S$递增物品唯一ID)>
SENDMSG 6 你当前背包所有物品ID:<$STR(S$递增物品唯一ID)>
SENDMSG 6 你当前背包所有物品名称:<$STR(S$递增物品名称)>
例子;

[@MAIN]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<RText|x=25|y=20|text=<遍历背包删除物品/@删除>>

#IF
#ACT
MOV S$递增物品唯一ID
MOV S$递增物品名称
LoopBagItems @获取当前背包所有物品 N$物品唯一ID S$物品的名称 N$物品的数量 S$物品的颜色 S$物品的标识 是否极品


[@获取当前背包所有物品]
#IF
#ACT
INC S$递增物品唯一ID <$STR(N$物品唯一ID)>,
INC S$递增物品名称 <$STR(S$物品的名称)>,
SelectBagItems <$STR(S$递增物品唯一ID)>
SENDMSG 6 你当前背包所有物品ID:<$STR(S$递增物品唯一ID)>
SENDMSG 6 你当前背包所有物品名称:<$STR(S$递增物品名称)>


[@删除]
#IF
#act
DelItemByMakeIndex <$STR(S$递增物品唯一ID)>
遍历背包勾选物品
遍历背包勾选物品
遍历背包格式：LoopBagItems 参数1 参数2 参数3 参数4 参数5 参数6 参数7

参数1：回调接口 @跳转
参数2：物品唯一ID存到变量
参数3：物品名字存到变量
参数4：物品数量存到变量
参数5：物品颜色存入到变量
参数6：物品标记存入到变量
参数7：当前物品，是否极品存入变量

勾选背包物品格式：SelectBagItems 物品唯一ID (逗号,为分割符号)

例子:

[@MAIN]
#IF

#ACT

LoopBagItems @获取当前背包所有物品 N$物品唯一ID S$物品的名称 S$物品的数量 S$物品的颜色 S$物品的标记 S$物品的极品

MOV S$递增物品唯一ID

MOV S$递增物品名称

MOV S$递增物品数量
[@获取当前背包所有物品]

#IF

#ACT

INC S$递增物品唯一ID <$STR(N$物品唯一ID)>,

INC S$递增物品名称 <$STR(S$物品的名称)>,

INC S$递增物品数量 <$STR(S$物品的数量)>,

SelectBagItems <$STR(S$递增物品唯一ID)>

SENDMSG 6 你当前背包所有物品ID：<$STR(S$递增物品唯一ID)>

SENDMSG 6 你当前背包所有物品名称：<$STR(S$递增物品名称)>

SENDMSG 7 你当前背包所有物品数量：<$STR(S$递增物品数量)>
拉起充值接口功能
拉起充值接口功能
Pullpay 参数1 参数2 参数3 参数4

参数1：金额
参数2：充值方式(1.支付宝 2.花呗 3.微信) 如果是上苹果商店充值就只能填写1 非苹果商店充值还是正常填写
参数3：货币ID(这里的货币ID必须后台已经配置好的ID)
参数4：上苹果商店拉起充值挡位 1 2 3 4 5 6 依次类推 根据你申请的苹果挡位来填写

比如:你后台配置的货币ID为 1:10元宝 那么元宝的ID为2 那么下面的拉起充值填写ID 必须为2

[@拉起安卓微信充值]
#IF
#ACT
Pullpay 10 3 2
SENDMSG 6 你拉起了微信充值


[@上苹果商店拉起充值挡位1]
#IF
#ACT
Pullpay 10 1 2 1
SENDMSG 6 你拉起了支付宝充值


;QFunction-0.txt 放到此文本下
[@ReCharge]
#IF
CHECKMONEY 10 > 9
#ACT
MONEY 10 - 1
GIVE 木剑 1
GIVE 金条 1
SENDMSG 0 恭喜<$USERNAME>获得了充值大礼包一
屏幕震动
屏幕震动
屏幕震动命令格式:
SCENEVIBRATION 模式(0~4，0仅自己，1在线所有人，2屏幕范围内人物，3.当前地图上所有人 4.指定地图上所有人) 震级(1~3) 次数 地图ID(模式等于4时，需要该参数)

[@main]
#IF
#ACT
SCENEVIBRATION 0 1 1
SENDMSG 6 你的屏幕开始震动

[@main]
#IF
#ACT
SCENEVIBRATION 1 1 1
SENDMSG 6 在线所有人的屏幕开始震动

[@main]
#IF
#ACT
SCENEVIBRATION 2 1 1
SENDMSG 6 当前屏幕范围内的所有人的屏幕开始震动

[@main]
#IF
#ACT
SCENEVIBRATION 3 1 1
SENDMSG 6 当前地图所有人的屏幕开始震动

[@main]
#IF
#ACT
SCENEVIBRATION 4 1 1 3
SENDMSG 6 土城所有人的屏幕开始震动
打开指定NPC面板
打开指定NPC面板
格式:OPENNPCSHOW ID 几格范围
ID=cfg_npclist.xls这个表里面的NPC ID

[@MAIN]
#IF
#ACT
OPENNPCSHOW 10 5
SENDMSG 6 你打开了NPC:[<$NPCNAME>]
移动端复制
移动复制
[@main]
#IF
#ACT
MIRCOPY 996M2.COM
SENDMSG 6 你当前复制的内容为:996M2.COM
MAPMOVE扩展范围传送
MAPMOVE扩展范围传送
格式:MAPMOVE 地图号 X坐标 Y坐标 范围 是否播放传送特效，填1表示不播放

例子:

[@main]
#IF
#Act
MAPMOVE 3 333 333 3 1
SENDMSG 6 你传送到盟重省坐标333:333 3格范围中
把某个地图中的玩家全部移动到另外一个地图
把某个地图中的玩家全部移动到另外一个地图.
#IF
#ACT
MoveMapPlay 0 3 333 333
#SAY
地图0中的人物已经全部移动到地图3中.
把人物加入行会
把人物加入行会
格式: ADDGUILDMEMBER 行会名称 人物名称(人物名称为空时把自己加入到行会)

[@main]
#ACT
ADDGUILDMEMBER 行会名称
把人物身上装备放入背包中
把人物身上装备放入背包中.

格式: TakeEx (0-51)

#IF
#ACT
TakeEx 1
把行会加入攻城列表
把行会加入攻城列表(攻城时间参照M2—参数设置—时间控制—申请攻城天数)
格式: ADDTOCASTLEWARLIST 城堡名称 行会名称(行会名称为*号时所有行会加入到攻城列表) 天数(几天后开始攻城，该参数可以为空，为空时按照引擎设置的天数)
注:建议使用其他攻城命令

[@main]
#ACT
ADDTOCASTLEWARLIST 沙巴克 1
SENDMSG 1 所有行会加入攻城列表
百分比计算
百分比计算
格式: PERCENT N1 N2 N3 即N1=(N2/N3)*100

[@百分比计算]
#IF
CHECKLEVELEX > 0
#act
MOV N1 0
MOV N2 100
MOV N3 10
PERCENT N1 <$str(n2)> <$str(n3)>
GuildNoticeMsg 250 0 -<$STR(N1)>
编组地图传送
编组地图传送
GROUPMAPMOVE 参数1 参数2 参数3 参数4 参数5 参数6

参数1：地图号
参数2：地图X坐标
参数3：地图Y坐标
参数4：可以传送最低等级(可以为空，为空时不检测队员的等级直接传送)
参数5：传送范围。（以队长为中心传送队友，0为不需要范围）
参数6：@触发字段(可以为空)

;例

[@组队固定传送]
#IF
#ACT
GROUPMAPMOVE 3 333 333 1 0 @GROUPMAPMOVE1

[@组队随机传送]
#IF
#ACT
GROUPMOVE 3 333 333 1 0 @GROUPMAPMOVE2
QFunction-0.txt触发：

[@GROUPMAPMOVE1]
#IF
#ACT
SENDMSG 6 组队固定坐标传送

[@GROUPMAPMOVE2]
#IF
#ACT
SENDMSG 6 组队随机坐标传送
变量获取和传递功能
变量获取和传递功能
传递命令格式:SetHumVar 角色名称 传递后存放的变量 传递的变量名称
获取命令格式:GetHumVar 角色名称 获取后存放的变量 获取的变量名称

例子:

[@main]
你要把你的防御力数值传给别人,让他知道你的防御力是多少吗\
请确保对方在线\
<请输入对方名字/@@InPutString1> \
对方名字：<$STR(S1)> \

你想知道对方防御力是多少吗,并且不让他知道\
请确保对方在线\
<请输入对方名字/@@InPutString3> \
对方名字：<$STR(S3)>
对方防御力：<$STR(S4)>\

;传递
[@InPutString1]
#IF
#ACT
SetHumVar S1 S2 <$MAXAC>
SENDMSG 6 成功把你的防御力数值传递给对方的S2变量，对方已知道你的防御力多少

;获取
[@InPutString3]
#IF
#ACT
GetHumVar S3 S4 <$MAXAC>
SENDMSG 6 你已成功取得对方防御力为<$STR(S4)>
变量数据传递MOVEX
MOVEX这个命令和MOV使用一样，不过在多级脚本使用中不一样

多级脚本触发，存在2个人物：

一个是执行脚本的人物，另外一个是触发这个脚本的人物，也就是说一个脚本是人物A执行的，但是这个脚本是由人物B触发后才开始运行的
看下面的例子:

[@main]

#ACT
MOV S1 神话
S1.MOVEX S2 <$USERNAME>
SENDMSG 6 使用的是<$STR(S1)>这个人物的，<$USERNAME>这个使用的是，谁点击这个脚本，就调用的谁的
SENDMSG 6 这个脚本存在2个人，执行脚本的人物S1和点击触发脚本的人物
播放光环效果
播放光环效果
GMexecute mobfireburn 3 348 334 12 600 0 0

3=地图编号
348=坐标X
334=坐标Y
12=光环类型 (1=僵尸钻的地洞 3=碎石块 4=困魔光 5=火墙 6=祖码教主裂开的石头 7=火 8=火 9=火 10=冰石块 11=地面一团火 12=禁锢光柱)
600=秒数
播放音乐声音
播放音乐声音
命令：PLAYSOUND 参数1 参数2 参数3

参数1:100 对应data目录下的表 cfg_sound.xls 第一列:id 路径为:(stab\mp3\XX.MP3) 文件名不可以用中文
参数2:1 循环次数次数
参数3:0 播放模式(0播放给自己,1播放给全服,2播放给同一地图,,4播放给同屏人物)
仓库开锁新格子
仓库开锁新格子

命令：CHANGESTORAGE 参数1

参数1：格子数 //;最大支持240格

例：

[@test]
#IF
#ACT
CHANGESTORAGE 1
sendmsg 6 仓库开启了一个格子存放。
设置方法：cfg_game_data.xls表 字段：warehouse_max_num
查看人物角色面板
查看人物角色面板
查看自己面板ID：101=装备 102=状态 103=属性 104=技能 105=生肖 106=称号 1011=时装

查看别人面板ID：101=装备 106=称号 1011=时装

查看自己格式:OPENWINDOWS 面板ID

查看别人面板:VIEWPLAYER 角色UID

例子如下:

[@查看别人面板]
#IF
#act
;因为人物ID比较长，不要写入到N变量
MOV S$角色ID <$USERID>
VIEWPLAYER <$STR(S$角色ID)> 101
SENDMSG 0 你打开了别人装备面板
例子如下:.

[@查看自己格式]
#IF
#ACT
OPENWINDOWS 101
SENDMSG 6 你打开了装备面板
拆解物品功能
拆解物品功能
功能: 可简单实现物品拆解,升级,回收等功能.
格式: OpenItemBoxEx 标号(1-1000) 是否回收(0,1) 提示信息
说明: 标号代表要执行的脚本编号,提示信息是登录器显示的简单提示.
放入的物品名字保存在人物的S0变量中.
放入的物品的持久放在人物的N0变量中.
N0中保存的持久1000=游戏中1点持久,20000=20点持久.

例如:实现装备拆解功能.

[@main]
是否要把圣战戒指拆解为3个力量戒指.\
是否要把天尊戒指拆解为3个泰坦戒指.\
是否要把法神戒指拆解为3个紫碧螺戒指.\
<开始拆解/@拆解_戒指>

[@拆解_戒指]
#IF
#ACT
OpenItemBoxEx 1 1 拆解戒指类物品

Q-Function.txt中脚本:

[@GetBoxItem1]
#IF
EQUAL S0 圣战戒指
#ACT
Give 力量戒指 3
Break

#IF
EQUAL S0 天尊戒指
#ACT
Give 泰坦戒指 3
Break

#IF
EQUAL S0 法神戒指
#ACT
Give 紫碧螺 3
#ELSEACT
ReclaimItem
#ELSESAY
请放入<圣战戒指> <天尊戒指> <法神戒指>
传送地图,到时间被传回原来地图
传送地图,到时间被传回原来地图
格式: TIMERECALL 时间(分钟)

[@自动传回]
#IF
#ACT
Timerecall 60
MAP 0
SENDMSG 0 你当前还剩余<$RecallRemainingTime>秒被传回.
创建临时NPC
创建临时NPC

;脚本引用 GM命令 NPC名字 NPC文件夹路径 NPC形象

通过脚本创建NPC： GMEXECUTE mobnpc 回收 其它NPC/回收专员 1

;GM命令 NPC名字 NPC文件夹路径 NPC形象

通过GM命令创建NPC：@mobnpc 回收 其它NPC/回收专员 1
创建新目录
功能: 创建新目录.
格式: ForceDirectories 目录

#IF
#ACT
ForceDirectories ..\QuestDiary\新目录\
打开NPC大窗口功能
打开NPC大窗口功能

打开格式:OPENMERCHANTBIGDLG 路径 显示位置 X坐标 Y坐标 高度 宽度 是否显示关闭按钮 关闭按钮X坐标 关闭按钮Y坐标 是否可以移动(0不移动 1移动)
关闭格式:CLOSEMERCHANTBIGDLG

;例子

[@main]
#IF
#ACT
MOV S$网站 <www.996m2.com/FCOLOR=251>
OPENMERCHANTBIGDLG public/1900000601.png 0 0 0 359 256 1 255 0 1
#SAY
<你好这里是996引擎/FCOLOR=249> <$STR(S$网站)>
打开大仓库面板
打开大仓库面板
(@storage @getback )

[@main]
#IF
#Act
OPENSTORAGE
#SAY
你打开了仓库
调整人物的HP或MP
功能：调整人物的HP(血量)或MP(蓝量)

命令：HUMANHP 参数1 参数2 参数3

参数1：控制符（+ - =）

参数2：数值

参数3：飘血调用ID（cfg_damage_number.xls表）

示例一：

[@增加自身血量]
#IF
#ACT
HUMANHP + 200
示例二：

[@Attack]

;攻击怪物时附加200点伤害并播放飘血类型数字
#IF

CHECKCURRTARGETRACE = 1
#ACT
M.HUMANHP - 200 8
;攻击人物时附加200点伤害并播放飘血类型数字

#IF

CHECKCURRTARGETRACE = 0
#ACT
P.HUMANHP - 200 8
调整人物所有属性 支持cfg_att_score.xls表里面所有属性
调整人物所有属性
支持cfg_att_score.xls表里面所有属性

临时的属性不会保存，自己用变量保存

ChangeHumNewValue 属性位置(cfg_att_score.xls属性ID) 属性值 有效时间(秒)

例子:

[@人物元素]
#IF
#ACT
ChangeHumNewValue 25 10 60
SENDMSG 6 增加攻击伤害10% 时间60秒
自定义属性ID（只支持64位引擎）

200~249为你们自己定义的属性ID 获取自定义属性常量：<$CUSTABIL[200~249]>

可以投在装备表里，强化这些只能通过自定义属性来做，如果附加到人物身上，需要用ChangeHumNewValue来设置
调整人物攻击模式
功能: 强制人物的攻击模式
格式: SetHumAttackMode 攻击模式(0-7) 时间(秒)
说明: 0-全体攻击(主动攻击) 1-和平攻击(不PK) 2-夫妻攻击 3-师徒攻击 4-编组攻击 5-行会攻击 6-红名攻击(不主动攻击，受攻击后反击)

例子: 强制人物和平模式

#IF
#ACT
SetHumAttackMode 1 3600
;——————————————————————————-

说明: 检测人物的攻击模式

格式: CheckAttackMode 模式(0-7)

#IF
CheckAttackMode 0
#SAY
全体攻击模式


#IF
CheckAttackMode 1
#SAY
和平攻击模式
调整人物经验点数
功能：调整人物经验点数。
格式：CHANGEEXP 参数1(=,+,-) 参数2(经验值) 参数3(为空或0时不增加聚灵珠经验 1时同时聚灵珠经验)

;将人物的经验点数设置为指定点数，不能为负数

[@changeexp0]
#IF
#ACT
CHANGEEXP = 20000
#SAY
你当前的经验点数为 20000。
;将人物的经验点数加1000点数，不能为负数

[@changeexp1]
#IF
#ACT
CHANGEEXP + 1000
#SAY
你的经验点数已经增加1000点。
;将人物的经验点数减1000点数，不能为负数，如果人物点数小于1000则指定为0

[@changeexp2]
#IF
#ACT
CHANGEEXP - 1000
#SAY
你的经验点数已经减少1000点。
调整人物属性
功能： 临时调整人物属性
格式：ChangeHumAbility 属性(1-20) 操作符(+ = -) 效果(1-21亿) 时间秒
说明: 属性1-20分别对应人物

1=防御下限
2=防御上限
3=魔御下限
4=魔御上限
5=攻击下限
6=攻击上限
7=魔法下限
8=魔法上限
9=道术下限
10=道术上限
11=MaxHP
12=MaxMP
13=HP恢复
14=MP恢复
15=毒恢复
16=毒躲避
17=魔法躲避
18=准确
19=敏捷
20= 幸运

例子：

[@Test]
#IF
#ACT
ChangeHumAbility 2 + 10 60
#SAY
你的防御上限增加10点.60秒后恢复
调整物品颜色和检测物品颜色
功能:调整人物身上物品装备名字颜色
格式:ChangeItemNameColor 装备位置/物品位置(0-55，-1位OK框物品) 颜色(0-255)
说明:颜色=0时恢复默认颜色.

例子:

[@main]
#IF
#ACT
ChangeItemNameColor 1 253
SENDMSG 6 你装备名字的颜色变成紫色了.
功能: 检测装备名字的颜色
格式: CheckItemNameColor 装备位置/物品位置(0-55) 颜色(0-255)

例子:

[@main]
#IF
CheckItemNameColor 1 253
#ACT
SENDMSG 6 武器名字紫色显示.
调整物品元素属性
调整物品元素属性

检测: CHECKNEWITEMVALUE 位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 属性(0-10) 检测符(>,<,=) 值(1-100)

执行: SetNewItemValue 位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 属性(0-10) 操作符(+,-,=) 值(1-100)

(0)暴击几率增加 1~100%
(1)增加攻击伤害 1~100%
(2)物理伤害减少 1~100%
(3)魔法伤害减少 1~100%
(4)忽视目标防御 1~100%
(5)所有伤害反弹 1~100%
(6)增加目标暴率 1~100%
(7)人物体力增加 1~100%
(8)人物魔力增加 1~100%
(11)暴击伤害增加 1~100%

[@main]
#IF
CHECKNEWITEMVALUE 0 0 > 10
#SAY
暴击几率大于10%
顶戴花翎功能
顶戴花翎功能
格式：SetIcon 参数1 参数2参数3 参数4 参数5 参数6 参数7

参数1：位置(0-9)
参数2：播放效果(0图片名称 1特效ID)
参数3：图片名或者特效ID
参数4：X坐标 (为空时默认X=0)
参数5：Y坐标 (为空时默认Y=0)
参数6：自动补全空白位置0,1(0=掉 1=不掉)
参数7：是否只有自己看见(0=所有人都可以看见 1=仅仅自己可以看见)
参数8：0=或空按之前的 1=在后面播放
普通效果顶戴花翎文件路径：res\Topwear\tupian.png
增加特效效果顶戴花翎文件路径：stab\anim\effect 特效需要打包好，然后到表里添加特效ID cfg_model_info.xls 增加特效ID

//;增加人物普通顶戴花翎

[@增加普通顶戴花翎]
#IF
#act
SetIcon 0 0 tupian 0 10 0 0
;xx=图片文件名不需要路径和后缀名
//;增加人物特效顶戴花翎

[@增加特效顶戴花翎]
#IF
#act
SetIcon 0 1 5003 0 10 0 0
;5003=特效ID
//;删除人物顶戴花翎

;SetIcon (位置(0-9) -1

[@删除]
#IF
#act
SETICON 0 -1
SETICON 1 -1
SETICON 2 -1
//;增加NPC顶戴花翎
参数介绍：(位置(0-9) 播放效果(0普通 1特效) (图片名，特效ID) X(为空时默认X=0) Y(为空时默认Y=0) 自动补全空白位置0,1(0=掉 1=不掉)

X:\MirServer\Mir200\Envir\NpcIcons*\xx.txt 没有文件自己新建
*=对应的NPC文件路径 xx=npc文件名 必须要和你MerChant.txt 配置的文件路径一样
如MerChant.txt文件中的装备回收要加顶戴花翎：996m2/装备回收 3 333 333 装备回收 0 15 0 0 0
那么新建文件 X:\MirServer\Mir200\Envir\NpcIcons\996m2\装备回收.txt ;填写下面参数到文本中保存
0 1 5002 0 0 0

//;增加怪物顶戴花翎
参数介绍：(位置(0-9) 播放效果(0普通 1特效) (图片名，特效ID) X(为空时默认X=0) Y(为空时默认Y=0) 自动补全空白位置0,1(0=掉 1=不掉)

X:\MirServer\Mir200\Envir\MonIcons\xx.txt 没有文件自己新建 ;填写下面参数到文本中保存
xx=怪物文件名
0 1 5001 0 0 0
动态地图连接
动态地图连接
增加动态地图连接命令
ADDMAPGATE 连接名称(为了区别其他连接) 地图号 X(小于0时随机坐标) Y(小于0时随机坐标) 范围 到达地图号 到达地图坐标X(小于0时随机坐标) 到达地图坐标Y(小于0时随机坐标) 有效时间秒(时间到了自动删除该连接,该参数为空时不限时间)

删除动态地图连接命令
DELMAPGATE 连接名称 地图号

获取动态地图连接坐标
GETMAPGATE 连接名称 地图号 变量1(保存X坐标) 变量2(保存Y坐标) 变量3(保存到达地图号) 变量4(保存到达地X坐标) 变量5((保存到达地Y坐标))

[@AddMapGate]
#ACT
AddMapGate 连接 3 335 330 1 0 335 268 30
GetMapGate 连接 3 <$STR(G10)> <$STR(G11)> <$STR(S$10)> <$STR(G12)> <$STR(G13)>
SENDMSG 6 增加地图新连接30秒后删除:[<$STR(G10)>:<$STR(G11)>]到达地图:<$STR(S$10)>到达坐标[<$STR(G12)>:<$STR(G13)>]
[@DelMapGate]
#ACT
DelMapGate 连接 3
读取表格功能
读取表格功能
读取格式:ReadExcel 表格路径 行号
变量:Excel+列 0列开始

例子:

[@读取表格第1行第1列]
#IF
#ACT
ReadExcel ..\QuestDiary\996m2.xls 1
SENDMSG 0 -<$GLOBAL(Excel0)>

[@读取表格第1行第2列]
#IF
#ACT
ReadExcel ..\QuestDiary\996m2.xls 1
SENDMSG 0 -<$GLOBAL(Excel1)>
ReadExcelEx,加载Excel文件到全局自定义变量中（免声明）。

存储方式：会按着行列的方式存储到变量里，具体的格式是，文件名行号列号

两个常量：总列数：<文件名_ColCount> ，总行数：<文件名_RowCount>
多级脚本
玩家A执行的脚本里，玩家B去执行某一段脚本，属于多级脚本
[@main]
#act
Mov S1 玩家B
<$STR(S1)>.goto @执行脚本段
多级脚本使用[!]
多级脚本使用
功能：多级脚本使用
格式：无
说明：本功能的实现突破执行脚本的唯一性，使脚本的使用更加灵活多变，使用方法为 任意人物名称.任意脚本命令。以下所使用的翎风网络名称等全部支持变量操作

H. 表示是英雄

O. 表示是主人

M. 表示是怪物

P. 表示是对面的角色

HM.英雄多级和M.一样，区别是英雄使用HM.

例如：

#if
996.Check [100] 1
check [100] 1
#act
996的变量值100为1
你自己的变量值100也为1
下面列举几种常用的使用方法，以下方法同样可以用在#ACT命令中

例如

#if
996.CheckLevel 51
CheckLevel 51
#act
996.GameGold + 10
GameGold + 10
#say
996的等级在50级以上，给予10元宝奖励
你的等级也在50级以上，给予10元宝奖励
上面脚本，如果996不在线，M2会提示出错，但脚本会继续执行并跳过该句做为无效检测处理
当做为无效检测处理后，只要996等级和自己的等级在50级以上，既执行#say和#act段，
并且，996.GameGold + 10 该句也无法执行，被跳过，继续执行下面的
所以在使用多级的时候请注意脚本的使用

#if
H.CheckLevelEx > 1
#say
你的英雄大于1级

#if
P.CheckLevelEx > 1
#say
你的对面的角色大于1级
;怪物操作，一般用在攻击触发里.

#if
#act
M.HumanHP + 100
改变人物攻击模式
改变人物攻击模式
ChangeAttatckMode (0~7)
;0-全体攻击(主动攻击) 1-和平攻击(不PK) 2-夫妻攻击 3-师徒攻击 4-编组攻击 5-行会攻击 6-红名攻击 7-国家攻击
个人定时器
功能：个人定时器。
格式：
SETONTIMER 定时器索引(0-255) 定时间隔（单位为秒） 执行次数（0=无限制） 跨服是否执行（1=玩家进跨服继续执行）
SETOFFTIMER 定时器索引(0-255) //停止定时器

(*)使用离线挂机功能，一定要在玩家退出游戏时候关闭所有定时器！
;==========================================
设置定时器

[@Test]
#IF
#ACT
SetOnTimer 0 20
停止定时器

[@Test]
#IF
#ACT
SetOffTimer 0
QManage.txt:

[@OnTimer0]
#ACT
SendMsg 5 你目前位于%m的(%x：%y)
给予带绑定物品规则装备
给予和回收带绑定物品规则装备
功能：
给予背包带绑定状态的物品。

给予格式：GiveStateItem 物品名称 数量 项目1 项目2 项目3 项目4 项目5 项目6 项目7 项目8 ;0为正常,1为绑定项目类型

回收格式：TakeStateItem 物品名称 数量 项目1 项目2 项目3 项目4 项目5 项目6 项目7 项目8 ;0为正常,1为绑定项目类型

绑定类型；项目1=禁止扔；项目2=禁止交易；项目3=禁止存；项目4=禁止修；项目5=禁止出售；项目6=禁止爆出的装备；项目7=丢弃消失；项目8=禁止摆摊或拍卖行

[@给予绑定的装备]
#ACT
GiveStateItem 木剑 1 1 0 0 0 0 0 0 1
SENDMSG 6 给你一个绑定木剑禁止扔，禁止上架拍卖行或摆摊


[@回收绑定的装备]
#ACT
TakeStateItem 木剑 1 1 0 0 0 0 0 0 1
SENDMSG 6 回收一个绑定木剑禁止扔，禁止上架拍卖行或摆摊
给予物品和GIVE扩展命令
给予物品和GIVE扩展命令
给物品到用户包裹
格式:GIVE 物品名称 数量

给物品到用户包裹扩展GIVE命令
GIVE 物品名称 数量 极品属性(14个参数，可以参考UPGRADEITEMEX命令 属性位置的介绍，或自己实际测试看效果) 元素属性(11个参数,从暴击机率开始) 改名名称(为空时，不改名)

例：

[@给物品1]
#IF
#ACT
GIVE 布衣(男) 1
sendmsg 6 获得一个"布衣(男)"

[@给物品2]
#act
GIVE 布衣(男) 1 0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|
sendmsg 6 获得一个带极品属性的"布衣(男)"
分割符号属性介绍:
装备极品属性:0-13
防御|魔御|攻击|魔法|道术|幸运(诅咒)|准确|敏捷|攻击速度|魔法躲避|毒物躲避|体力恢复|魔法恢复|中毒恢复|
装备元素属性:14-25
暴击几率增加|增加攻击伤害|物理伤害减少|魔法伤害减少|忽视目标防御|所有伤害反弹|增加目标暴率|人物体力增加|人物魔力增加|暴击伤害增加
给装备设置绑定状态
给装备设置绑定状态
功能：设置人物装备绑定状态。
格式：SetItemState 装备位置(0~12,-1时为OK框中物品) 绑定类型(0-7) 绑定状态(0为正常,1为绑定)

功能：检测物品绑定状态
格式:CheckItemBind 装备位置(0~12, -1时为OK框中物品) 绑定类型
绑定类型: 0=禁止扔 1=禁止交易 2=禁止存 3=禁止修 4=禁止出售 5=禁止爆出 6=丢弃消失 7=死亡必爆(死亡爆出来后，该属性就会删除，在捡起来戴上，就没有死亡必爆了) 8=禁止摆摊或上架拍卖行

;例

[@绑定武器禁止扔]
#IF
#ACT
SetItemState 1 0 1
SENDMSG 0 你的武器绑定了禁止扔

[@解除武器绑定]
#IF
#ACT
SetItemState 1 0 0
SENDMSG 0 你的武器已经解除禁止扔

;检测是否绑定
[@衣服已经绑定]
#IF
CheckItemState 0 8
#ACT
SENDMSG 0 你的衣服禁止上架拍卖行

;检测武器禁止扔
[@检测武器禁止扔]
#IF
CheckItemState 0 0
#ACT
SENDMSG 0 你的衣服已经绑定过禁止扔
给字符串增加空格
功能： 给字符串在前面或者后面增加指定个数的空格.
格式: SetStringBlank 变量(S,A) 长度(1-100) 格式(0, 1)?
说明:可支持人物S变量或者全局A变量,格式0=前面,1=后面
注意: 第二个参数长度是指增加空格后整个字符串的长度,例如字符串MirYQ引擎长度是9,
如果第二个参数设置1 那么实际增加6个空格.
注意: 英文字母和数字占用1个字节(长度),汉字占用2个字节(长度).

GOM例子：

[@Test]
#IF
#ACT
MOV S10 GOM引擎
SetStringBlank <$STR(S10)> 15 0
SendMsg 5 <$STR(S10)>

MOV S10 GOM引擎
SetStringBlank <$STR(S10)> 15 1
SendMsg 5 <$STR(S10)>


[@Test]
#IF
#ACT
MOV S10 996引擎
SetStringBlank S10 15 0
SendMsg 5 <$STR(S10)>

MOV S10 996引擎
SetStringBlank S10 15 1
SendMsg 5 <$STR(S10)>
更改人物颜色
功能：更改人物颜色
格式：CHANGENAMECOLOR 颜色代码(0-255)

服务端Mir200\Envir\Data

cfg_colour_style.xls (移动端)
cfg_colour_style-win32.xls (PC端)

可自定义设置颜色ID

;设置人物的名称颜色

[@changeexp0]
#IF
#ACT
CHANGENAMECOLOR 2
#SAY
你的颜色已改变。
更改头发类型
功能：更改头发类型
格式：

[@ChangeHair]
#if
#act
HAIRSTYLE 0
#say
你的头发已更改
更换性别
功能：检测性别
格式：

男：gender man

女：gender woman
[@man]
#IF
gender man
#SAY
你是男人。
#ELSESAY
你不是男人。

[@woman]
#IF
gender woman
#SAY
你是女人。
#ELSESAY
你不是女人。
功能：更换性别。

格式：CHANGEGENDER 性別(男 0 女 1)

[@toman]
#IF
#ACT
CHANGEGENDER 0
#SAY
呵呵，你已经变成一位猛男了。\ \

[@towoman]
#IF
#ACT
CHANGEGENDER 1
#SAY
呵呵，你已经变成一位淑女了。\ \
喊话公告信息
喊话公告信息
;——————————————————————————————————————

功能：利用NPC发送信息

格式：SENDMSG 信息类型代码 字体颜色(0-255) 背景颜色(0-255) %s信息内容%d

信息类型代码：
1、发送普通红色广播信息。
2、发送普通红色广播信息，并显示NPC名称。
3、发送普通红色广播信息，并显示人物名称。
4、在NPC头顶，显示普通说话信息。
5、发送红色信息给人物
6、发送绿色信息给人物
7、发送蓝色信息给人物

%s 代表人物名称
%d 代表NPC名称

命令格式：

[@test]
#IF
#ACT
SENDMSG 0 %s信息内容%d
SENDMSG 1 %s信息内容%d
SENDMSG 2 %s信息内容%d
SENDMSG 3 %s信息内容%d
SENDMSG 4 %s信息内容%d
SENDMSG 5 %s信息内容%d
SENDMSG 6 %s信息内容%d
SENDMSG 7 %s信息内容%d
SENDMSG 9 %s信息内容%d
;以下是自定义颜色

SENDMSG 0 249 47 %s信息内容%d
SENDMSG 1 249 255 %s信息内容%d
SENDMSG 2 249 253 %s信息内容%d
SENDMSG 3 249 47 %s信息内容%d
SENDMSG 4 249 47 %s信息内容%d
SENDMSG 5 249 47 %s信息内容%d
SENDMSG 6 249 47 %s信息内容%d
SENDMSG 7 249 47 %s信息内容%d
SENDMSG 8 249 47 %s信息内容%d
;——————————————————————————————————————

功能: 发送自定义颜色的文字信息.

格式: GuildNoticeMsg 255 233 发送自定义颜色的文字信息. Self

参数一是前景颜色,参数二是背景颜色,参数三是要发送的文字信息,参数四等于’Self’时只发送给自己, 等于’Group’时发送给组队,等于’Map’时发送到当前地图中的人物.如果省略参数四表示全服发送.

;——————————————————————————————————————

功能：过滤全服提示信息

格式：FILTERGLOBALMSG 是否过滤(0不过滤，1过滤)

[@main]
#IF
#ACT
FILTERGLOBALMSG 1
SENDMSG 6 开启过滤全服提示信息，你不在接受如SENDMSG、GuildNoticeMsg等等脚本命令发送的全服提示信息。
功能：发送聊天框固顶信息

格式：SENDTOPCHATBOARDMSG 发送模式(0发送给所有人,1发送给自己) 字体颜色 背景颜色 %d时间(秒) 信息 是否显示人物名称(0显示，1不显示)

[@Main]
#IF
#ACT
SENDTOPCHATBOARDMSG 0 149 235 30 聊天框固顶信息剩余[%d]秒
功能: 发送屏幕滚动信息

格式:
SENDMOVEMSG 信息类型代码(0全局发送，1发送给个人) 字体颜色(0-255) 背景颜色(0-255) Y坐标 滚动次数 信息内容

[@测试]
#if
#ACT
MOV S1 这个是屏幕滚动信息坐标在100
SENDMOVEMSG 1 253 255 100 3 <这个是屏幕滚动信息坐标在100/FCOLOR=250>{<$STR(S1)>/FCOLOR=253}{<$USERNAME>/FCOLOR=254}<这个是屏幕滚动信息坐标在100/FCOLOR=69>
SENDMOVEMSG 1 253 255 350 1 这个是屏幕滚动信息坐标在350
;——————————————————————————————————————

发送屏幕中间大字体信息

功能: 在专用登录器屏幕的中间显示公告.
格式: SendCenterMsg 前景色 背景色 消息文字 模式 显示时间 倒计时标签
模式: 0=发送给自己 1=发送所有人物 2=发送行会 3=发送国家 4=发送当前地图 5=替换模式 7=组队
说明: 设置倒计时标签时可执行自定义脚本功能.

发送屏幕中间大字体信息
格式: SendCenterMsg 前景色 背景色 消息文字 模式 显示时间 倒计时标签 X坐标 Y坐标

[@main]
#IF
#ACT
SendCenterMsg 0 251 欢迎玩家『<$USERNAME>』加入<$SERVERNAME>，大家鼓掌欢迎！ 1 12 0 150 150
例子:

[@main]
#IF
#ACT
SendCenterMsg 180 251 这是一个居中显示的公告. 0
例子:显示30秒.

[@main]
#IF
#ACT
SendCenterMsg 180 251 这是一个居中显示的公告. 0 30
执行倒计时标签(注意:文字提示中必须包含%d):

[@main]
#IF
#ACT
SendCenterMsg 180 251 还剩余%d发放新手奖励. 0 30 @GiveNewHumanItem
;需要放QFunction脚本中

[@GiveNewHumanItem]
#IF
#ACT
Give 金条 1
Give 裁决之杖 1
Give 圣战戒指 2
Give 圣战手镯 2
Give 圣战头盔 1
Give 圣战项链 1
Give 天魔神甲 1
例子:替换模式
替换模式只在有倒计时标签时有效.

;以下例子说明如何使倒计时从新开始.

[@main]
#IF
#ACT
SendCenterMsg 180 251 还剩余%d离开本地图. 0 600 @ExitMap
;执行替换模式使时间从新开始

[@main1]
#IF
#ACT
SendCenterMsg 180 251 还剩余%d离开本地图. 5 600 @ExitMap
;——————————————————————————————————————

清除SendCenterMsg

[@test]
#IF
#ACT
CLEARDELAYGOTO 1
sendmsg 6 SendCenterMsg倒计时清除
;——————————————————————————————————————

屏幕任意坐标发送公告信息 SendCustomMsg

SendCustomMsg 参数1 参数2 参数3 参数4 参数5 参数6 参数7
参数1：消息类型
参数2：消息内容
参数3：前景色
参数4：背景色
参数5：X
参数6：Y
参数7：PC(X)
参数8：PC(Y)

;例

[@公告显示]
#IF
#ACT
SendCustomMsg 0 当前是自定义坐标333,33显示0,249色显示 0 249 500 333
;——————————————————————————————————————

主屏幕弹出公告

SENDMSGNEW 前景色 背景色 公告信息 模式 秒数
模式:0=发送给自己 1=发送所有人物 2=发送行会 3=发送当前地图 4= 组队

[@新加功能]
#IF
#act
SENDMSGNEW 253 250 当前发言的人为:<$USERNAME> 1 30
;——————————————————————————————————————

显示倒计时信息提示

格式:
SENDDELAYMSG 信息内容 时间(秒) 字体颜色 换地图是否删除(0不删除 1删除) 跳转字段 X坐标

#if
#act
SENDDELAYMSG 你的礼物在%s后到达 300 255 0 @给礼物
;300秒倒计时结束后会执会当前脚本文件里的@给礼物
获取背包物品数量
获取背包物品数量
格式：GETBAGITEMCOUNT 物品名称 变量名
例子：

[@背包物品数量]
#IF
#ACT
GETBAGITEMCOUNT 木剑 N0
SENDMSG 0 你背包物品为:<$STR(N0)>个
获取当前物品的附加元素属性
功能：获取当前物品的附加元素属性
格式：GetNewItemAddValue 0 0 M10

参数1：装备位置/物品位置
参数2：元素属性
参数3：保存变量

0: //暴击几率
1: //攻击伤害
2: //物理伤害减少
3: //魔法伤害减少
4: //忽视目标防御
5: //所有伤害反弹
6: //目标爆率
7: //人物体力增加
8: //人物魔力增加
11: //暴击伤害
获取对面人物的名字
说明: 获取对面人物的名字
格式: GetOppositeHumName 变量

#IF
#ACT
GetOppositeHumName S0
SendMsg 5 你对面的人物是:<$STR(S0)>
获取物品原始各项数据库字段值参数
说明：获取物品原始各项数据库字段值参数
格式：通过物品名字取数据库字段值 GetDBItemFieldValue 物品名称 字段名 变量
格式：通过 IDX 字段取数据库字段值 GetDBIdxItemFieldValue idx 字段名 变量

注:不支持数值型变量,只支持字符型变量
示范脚本：

[@循环]
#ACT
GetDBItemFieldValue 屠龙 idx S$物品IDX
GetDBItemFieldValue 屠龙 stdmode S$物品类型
sendmsg 6 idx ：<$STR(S$物品IDX)> ,stdmode:<$STR(S$物品类型)>
建立新行会
增加一个新的行会.可以指定某人成为该行会掌门(必须在线)
说明: 第二个参数等于Self时掌门是自己.否则是在线玩家.

[@AddGuild]
#IF
#ACT
AddGuild 华山派 Self
脚本建立或删除临时NPC
建立或删除临时NPC
格式: CreateNPC 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8
参数1：NPC名字
参数2：地图编号
参数3：坐标X(-1时随机坐标)
参数4：坐标Y(-1时随机坐标)
参数5：外观
参数6：脚本文件名称
参数7：脚本文件是否要加上地图名称
参数8：NPCID(不要跟Cfg_npclist.xls表ID重复)

注意: 脚本文件必须在Market_Def目录中.
如:首先在Market_Def中建立一个叫测试-3.txt的脚本文件.

;例

[@固定坐标创建NPC]
#IF
#ACT
CreateNPC 测试 3 330 330 8 测试-3 0
#SAY
通过脚本建立了一个NPC.

[@随机坐标创建NPC]
#IF
#ACT
CreateNPC 测试 3 -1 -1 8 测试 1
#SAY
通过脚本建立了一个NPC 随机坐标
删除一个NPC
;—————————————————————————————————————————————-
格式: DELNPC NPC名字 地图文件名称(该参数可以为空，为空表示所有地图的)

;例

[@删除所有地图的]
#IF
#ACT
DelNpc 测试

[@删除某个地图的]
#IF
#ACT
DelNpc 测试 3
脚本控制怪物攻城
功能：实现由脚本控制怪物攻城
格式：
;怪物集中位置，怪物会自动向此位置集中
MISSION 地图名 座标X 座标Y

;刷新怪物座标X
`PARAM1 X

;刷新怪物座标Y
PARAM2 Y

;刷新怪物数量
PARAM3 数量

;刷新怪物范围
PARAM4 范围

;刷新怪物范围
PARAM8 怪物名字颜色

;刷新怪物名称
MobPlace 怪物名称

;例子
[@MobMission]
#if
#act
MISSION 3 330 330
PARAM1 360
PARAM2 340
PARAM3 10
PARAM4 5
PARAM8 255
MOBPLACE 半兽勇士
脚本命令刷怪
脚本命令刷怪
格式:

MonGenEx 地图文件名称 X Y 怪物名称 范围 数量 0 名称颜色(0~255) 怪物自定义名称 是否过滤数字（0不过滤，1过滤）

[@main]
#if
#act
MonGenEx 3 330 330 白野猪 12 10 0 255 白野猪\\(新) 1
扩展GIVE
扩展GIVE命令
格式:GIVE 物品名称 数量 附加极品属性
GIVE 物品名称 数量 极品属性 (装备极品属性:0-13 装备元素属性:14-25)

例：

[@给物品1]
#IF
#ACT
GIVE 布衣(男) 1
sendmsg 6 获得一个"布衣(男)"

[@给物品2]
#act
GIVE 布衣(男) 1 1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|22|24|
sendmsg 6 获得一个带极品属性的"布衣(男)"
分割符号属性介绍:
装备极品属性:1-14
防御|魔御|攻击|魔法|道术|幸运(诅咒)|准确|敏捷|攻击速度|魔法躲避|毒物躲避|体力恢复|魔法恢复|中毒恢复|
装备元素属性:15-24
暴击几率增加|增加攻击伤害|物理伤害减少|魔法伤害减少|忽视目标防御|所有伤害反弹|增加目标暴率|人物体力增加|人物魔力增加|暴击伤害增加
扩展TAKE
扩展TAKE命令
格式:TAKE 物品名称 数量 模式 为空拿走全部 1=只保留极品 2=只拿走极品

例子:

[@拿走全部]
#IF
CHECKITEM 木剑 1
#ACT
TAKE 木剑 1

[@保留极品]
#IF
CHECKITEM 木剑 1 1
#ACT
TAKE 木剑 1 1

[@拿走极品]
#IF
CHECKITEM 木剑 1 1
#ACT
TAKE 木剑 1 2
离线挂机[!]
离线挂机
离线挂机时间天,小时,分钟,秒常量
<$OFFLINEDAYS> 离线多少天
<$OFFLINEHOURS> 离线多少消失
<$OFFLINEMINS> 离线多少分钟
<$OFFLINESECS> 离线多少秒

(*)使用离线挂机功能，一定要在玩家退出游戏时候关闭所有定时器！
(@@offlinemsg)


[@main]
欢迎使用我提供的挂机功能，使用此功能可以让你不必开电脑，\
就可以进行泡点。\
点击开始挂机后，可输入一段留言信息给你的朋友。\
<开始挂机/@@offlinemsg>

[@@offlinemsg]
#if
ISDUPMODE
#say
请找一个空位置，不能与别人站在一起。\ \
<返回/@main>
#act
break

#if
INSAFEZONE
#elseact
break
#elsesay
请在安全区找一个位置站好，不能会被人杀的。\ \
<返回/@main>

#IF
checklevelex > 0
#act
OFFLINEPLAY 100 ;这100是说100分钟被踢下线！ 第一种离线命令

OFFLINEPLAY 12 5000 ;说明1分钟可以获得5000经验。可以获得12分钟时间
强化技能[!]
强化技能
检查人物技能

格式：CHECKSKILL 技能名称 检测符(<,>,=) 等级 是否检测强化技能(0或为空时为技能等级,1为强化技能等级)
官方客户端默认增加强化技能 4个对应的等级图标

PC端强化技能图标路径：stab\res\skill_icon
移动端强化技能图标路径：stab\res\skill_icon_c

功能：
脚本调整技能等级。
格式：
SKILLLEVEL 魔法名称 调整符(+,-,=) 等级 是否调整强化技能(0或为空时为技能等级,1为强化技能等级)

//;例子

[@skilllevel0]
#IF
#ACT
SKILLLEVEL 雷电术 = 3
#SAY
你的雷电术等级已经为3级。

[@skilllevel3]
#IF
CHECKSKILL 冰咆哮 = 0 1
#ACT
SKILLLEVEL 冰咆哮 = 1 1
SENDMSG 6 冰咆哮已修炼到强化一重
强化技能表配置详情:

技能表cfg_magic.xls AH列 新增字段为:QSkill

强化技能格式：技能等级#技能威力#技能图标|技能等级#技能威力#技能图标

例子：(技能顺序部分先后)
1级强化技能威力110 图标显示1
2级强化技能威力220 图标显示2
3级强化技能威力330 图标显示3

1#110#1|2#220#2|3#330#3|
清除地图物品
功能：清理地图上指定名字的物品.
格式：CLEARITEMMAP 地图 X Y 范围 物品名称 (清除地图物品，不带物品名称则清除所有)

说明：物品名字等于*时表示指定范围内的所有物品.

;清除盟重安全区内的回城卷

[@main]
#IF
#ACT
CLEARITEMMAP 3 330 330 10 回城卷
#SAY
盟重安全区内的回城卷都被清除了。
清除盟重安全区内所有物品

[@main]
#IF
#ACT
CLEARITEMMAP 3 330 330 10
#SAY
盟重安全区内的所有物品都被清除了。
清除地图中的怪物
清除地图中的怪物
功能：

用于清除指定地图里的怪物，人物的宝宝不在此范围以内，禁止清除怪物列表中的怪物不会被清除。
此功能一般用于动态刷怪方式，在有人的地图出现怪物，没人时地图上的怪物全部清除，以大大节约机器资源。

命令格式：
CLEARMAPMON 地图号

例子：

#ACT
CLEARMAPMON D717
#say
<返回/@main>
清除人物转生
功能：清除人物转生数据(即人物转生后恢复到未转生状态)
格式：

[@ClearRenewLevel]
#IF
#ACT
RestRenewLevel
清理地图上指定名字的物品
功能：清理地图上指定名字的物品.
格式：
CLEARITEMMAP 地图 X Y 范围 物品名称 (清除地图物品，不带物品名称则清除所有)

说明：物品名字等于*时表示指定范围内的所有物品.

;清除盟重安全区内的回城卷

[@main]
#IF
#ACT
CLEARITEMMAP 3 330 330 10 回城卷
#SAY
盟重安全区内的回城卷都被清除了。
;清除盟重安全区内所有物品

[@main]
#IF
#ACT
CLEARITEMMAP 3 330 330 10
#SAY
盟重安全区内的所有物品都被清除了。
取两个时间之间的天数或者秒数
取两个日期之间相差的天数

格式 DaysBetween 参数1：日期，参数2：日期，参数3：接收变量

例子：

[@Main]
#IF
#ACT
DaysBetween 2019-1-1 2020-1-1 S0
SendMsg 6 间隔的天数为【<$STR(S0)>】天
取两个日期之间的相差的秒数

脚本格式:Taketime 时间1 时间2
时间相差常量:<$Timeresult>

[@时间计算]
#IF
#ACT
Taketime 2021-01-01-10-00-00 2021-01-02-10-00-00
SENDMSG 0  2021年-01月-01日-10点-00分-00秒截止到2021年-01月-02日-10点-00分-00秒,一共相差<$Timeresult>秒
取指定位置的装备名字
取指定位置的装备名字
格式: GetUserItemName 位置(0-12) S变量(0-99)
说明: S变量是人物私有变量(0-99)

例子: 把武器的名字放如S10变量中

#IF
#ACT
GetUserItemName 1 10
SendMsg 5 武器的名字: <$STR(S10)>
全局定时器
仿照个人定时器的全局定时器
[用于操作全局变量等用途]

开启格式：SetOnTimerEx 定时器索引(0-4) 定时间隔（单位为秒）
停止格式：SetOfftimerEx 定时器索引(0-4)

例子:
开启全局定时器

[@全局定时器]
#IF
#act
SetOnTimerEx 0 1
停止全局定时器

[@OnTimerEx0]
#If
#Act
Inc G1 1
SendMsg 0 当前G1值为：<$Str(G1)>
停止全局定时器

[@Test]
#IF
#ACT
SetOffTimerEx 0
人物PK值
功能：检测人物PK值
格式：CHECKPKPOINTEX 控制符(=,>,<) 数量

[@Main]
#IF
CHECKPKPOINTEX > 100
#SAY
PK值大于 100
#ELSESAY
PK值小于 100
功能：调整人物PK点数。

格式：CHANGEPKPOINT 控制符(=,+,-) PK点数
;将人物的PK点数设置为指定点数，不能为负数

[@changepkpoint0]
#IF
#ACT
CHANGEPKPOINT = 0
#SAY
你的PK点数已经清除。
;将人物的PK点数加100点数，不能为负数


[@changepkpoint1]
#IF
#ACT
CHANGEPKPOINT + 100
#SAY
你的PK点数已经增加100点。
;将人物的PK点数减100点数，不能为负数，如果人物点数小于100则指定为0

[@changepkpoint2]
#IF
#ACT
CHANGEPKPOINT - 100
#SAY
你的PK点数已经减少100点。
人物杀怪爆率倍数
人物杀怪爆率倍数 (不同步到跨服)
格式：KILLMONBURSTRATE 倍率 时间

倍率常量：<$KILLMONBURSTRATE>

(不一样看下面列子)

例子:
#IF
#ACT
KILLMONBURSTRATE 500 600

SENDMSG 7 当前杀怪物爆率为：<$KILLMONBURSTRATE>倍，时长：600秒
人物身上装备修改持久
人物身上装备修改持久
格式:ChangeItemDura 装备位置 操作符号(+ - =) 数值 修改模式0,1 (为空或为0 修改当前持久 1为修改当前最大持久)

例子:

[@修改衣服当前持久]
#IF
#act
ChangeItemDura 0 = 10000 0

[@修改衣服最大持久]
#IF
#act
ChangeItemDura 0 = 60000 1
人物在线改名
人物在线改名
[@Main]
<我要改名/@@InputString1(请输入新的名称：)>\


[@InputString1]
#IF
Equal S2
#ACT
SENDMSG 6 请输入一个正确的名称
Break

#OR
CheckStringlength S2 > 20
CheckStringlength S2 < 4
#ACT
SENDMSG 6 输入名称长度不正确
Break

#IF
#ACT
CHANGEHUMNAME <$str(S2)>
QFunction-0.txt脚本相关触发

[@QueryingHumName]
正在查询请稍后。。。\ \
<关闭/@exit>\

[@QueryHumNameOK]
查询成功，该名称可以使用\ \
<关闭/@exit>\

[@ChangeingHumName]
正在修改请稍后。。。\ \
<关闭/@exit>\

[@ChangeHumNameOK]
#ACT
#SAY
你的名字修改成功，旧名称：<$USERNAME> 新名称：<$USERNEWNAME>！\ \
<关闭/@exit>\

[@NameLengthFail]
名字长度不允许超过30个字符！\ \
<关闭/@exit>\

[@HumNameFilter]
该名字存在非法字符！\ \
<关闭/@exit>\

[@HumNameExists]
该名字已经被其他玩家占用，请选择其他名字\ \
<关闭/@exit>\

[@ChangeHumNameFail]
改名失败！\ \
<关闭/@exit>\
人物职业
功能：转换职业
格式：CHANGEJOB 职业名称(Warrior,Wizard,Taoist)

;转职业为武士

[@changejob0]
#IF
#ACT
CHANGEJOB Warrior
#SAY
你的职业已经变成武士了。
;转职业为法师

[@changejob1]
#IF
#ACT
CHANGEJOB Wizard
#SAY
你的职业已经变成法师了。
;转职业为道士

[@changejob2]
#IF
#ACT
CHANGEJOB Taoist
#SAY
你的职业已经变成道士了。
功能：检测职业

格式：CHECKJOB职业名称(Warrior,Wizard,Taoist)

[@test]
#IF
CHECKJOB Warrior
#SAY
你是战士

#IF
CHECKJOB Wizard
#SAY
你是法师

#IF
CHECKJOB Taoist
#SAY
你是道士
人物转生
功能：人物转生控制
格式：

RENEWLEVEL 转次数 转后等级 分配点数
转次数 代表一次转多少级(数值范围为 1 - 255)
转后等级 代表转生后人物的等级，0为不改变人物当前等级。
分配点数 代表转生后可以得到的点数，此点数可能按比例换成人物属性点(数值范围 1 - 20000)。

;将人物转生一次，后等级设为 28级，分配100点属性

[@RenewLevel]
#IF
#ACT
RENEWLEVEL 1 28 100
#SAY
转生成功。
功能：
检测转生等级

格式：
控制符(=,>,<)

[@ViewRenLevel]
#IF
checkrenewlevel = 0
#act
break
#say
你还没转生！！！\ \
〖<返回/@ReNewLevel>〗 〖<关闭/@exit>〗
#IF
checkrenewlevel = 1
#act
break
#say
你的转生等级为第一重转生！！！\ \
〖<返回/@ReNewLevel>〗 〖<关闭/@exit>〗
功能：
清除人物转生数据(即人物转生后恢复到未转生状态)

格式：

[@ClearRenewLevel]
#IF
#ACT
RestRenewLevel
转生变色设置
设置地图的杀怪经验倍数
功能：设置地图的杀怪经验倍数
格式：
MAPKILLMONEXPRATE 地图文件名称(*号表示所有地图) 倍率
倍率 为杀怪经验倍数，倍数除以100为真正的倍率(200 为 2 倍经验，150 为1.5倍,0表示关闭地图的杀怪经验倍数)

[@MAPKILLMONEXPRATE]
#IF
#ACT
MAPKILLMONEXPRATE 0 1000
#SAY
您在比奇的杀怪经验倍数为 10倍



[@MAPKILLMONEXPRATE]
#IF
#ACT
MAPKILLMONEXPRATE * 1000
#SAY
所有地图杀怪经验倍数为 10倍
经验计算公式

66号属性 * (脚本命令杀怪经验 + 脚本命令地图杀怪经验)
设置攻击力倍数
功能：设置攻击力倍数
格式：
POWERRATE 倍率 有效时间
倍率 为杀攻击力倍数，倍数除以100为真正的倍率(200为2倍攻击，150为1.5倍攻击)支持变量操作

[@POWERRATE]
#IF
#ACT
POWERRATE 1000 600
~~SENDMSG 0 您当前攻击力倍数为 10倍，有效时间 600秒。~~
SENDMSG 0 复当前攻击力倍数<$POWERRATE>,当前攻击力倍数剩余时间<$POWERRATETIME>
设置杀怪经验倍数
功能：设置杀怪经验倍数.
格式：
KILLMONEXPRATE 倍率 有效时间
倍率 为杀怪经验倍数，倍数除以100为真正的倍率(200 为 2 倍经验，150 为1.5倍)

[@KILLMONEXPRATE]
#IF
#ACT
KILLMONEXPRATE 1000 600
SENDMSG 6 您当前杀怪经验倍数为<$KILLMONEXPRATE>倍，有效时间<$KILLMONEXPRATETIME>秒。
经验计算公式

66号属性 * (脚本命令杀怪经验 + 脚本命令地图杀怪经验)
设置物品来源
设置物品来源
格式:SetThrowItemLy 参数1 参数2 参数3 参数4 参数5 参数6
参数1=来源1GM制造,2Npc制造, (5怪物爆出;可以任意填写)
参数2=地图名称 (没有可以用“”号，不能为空)
参数3=怪物名称 (没有可以用“”号，不能为空)
参数4=人物名称 (没有可以用“*”号，不能为空)
参数5=年-月-日(也可以使用“DATE”表示使用当前日期)
参数6=时:分:秒(也可以使用“TIME”表示使用当前时间)



;例

[@设置GM制造]
#IF
#ACT
SetThrowItemLy 1 *
Give 木剑 1

[@设置NPC制造]
#IF
#ACT
SetThrowItemLy 2 <$MAP> * <$USERNAME> <$YEAR>-<$MONTH>-<$DAY> <$HOUR>:<$MINUTE>:<$SECOND>
Give 木剑 1
;参数1=5,可以随意设置来源

[@设置怪物爆出]
#IF
#ACT
SetThrowItemLy 5 <$MAP> 稻草人 <$USERNAME> <$YEAR>-<$MONTH>-<$DAY> <$HOUR>:<$MINUTE>:<$SECOND>
Give 木剑 1

[@设置其他爆出]
#IF
#ACT
SetThrowItemLy 5 <$MAP> 夺宝活动 <$USERNAME> <$YEAR>-<$MONTH>-<$DAY> <$HOUR>:<$MINUTE>:<$SECOND>
Give 木剑 1
;支持使用SetThrowItemLy设置来源,CHANGEMAKEITEMINFO只要有第一个参数就可以

[@修改衣服的物品来源]
#ACT
SetThrowItemLy 5 <$MAP> 白野猪 <$USERNAME> <$YEAR>-<$MONTH>-<$DAY> <$HOUR>:<$MINUTE>:<$SECOND>
SENDMSG 6 衣服的来源已经修改为白野猪
设置装备和人物绑定状态
设置装备和人物绑定状态
格式:SetItemBind 装备位置(0~55,-1时为OK框中物品) 绑定(0-1)
说明:参数2 0=取消 1=绑定
格式:CheckItemBind 装备位置(0~55,-1时为OK框中物品)

;例

[@检测物品是否绑定]
#IF
CheckItemBind 1
#ACT
SendMsg 6 您的武器已经和角色绑定过了

[@绑定物品]
#IF
#ACT
SetItemBind 1 1
SendMsg 6 已经设置您的武器和您的角色绑定了

[@取消绑定]
#IF
#ACT
SetItemBind 1 0
SendMsg 6 你的武器已经和角色解绑

刷新包裹
功能：刷新包裹
例子：

[@Test]
#IF
#ACT
REFRESHBAG
随机杀死地图中的怪物
功能: 随机杀死地图中的怪物.
格式: RandomKillMon地图 怪物名字 数量(1-255) 掉落物品(0,1) 0=掉落 1=不掉落
说明: 地图=Self时表示当前地图.

例子:

[@main]
#IF
#ACT
RandomKillMon Self 稻草人 5
随机输入验证码
随机输入验证码
[@Main]
#If
CheckLevelEx > 0
#Act
SetRandomNo
#Say
<输入验证码/@@CheckNo>:<$RANDOMNO >

[@@CheckNo]
#If
CheckRandomNo
#SAY
输入正确.
#ELSESAY
输入不正确.
所有行会在当晚同时攻城
所有行会在当晚同时攻城
注:需在M2—参数设置—时间控制—攻城开始时间之前执行此命令
时间顺序必须:创建行会—>执行攻城命令—>到达攻城开始时间
AddAttackSabukAll 城堡号(0)

[@main]
#IF
#ACT
AddAttackSabukAll 0
SENDMSG 1 所有行会已加入0号城堡列表中,当天将进行攻城!
特修身上装备
特修身上装备
#IF
CHECKMONEY 金币 > <$STR(N99)>
#ACT
MONEY 金币 - <$STR(N99)>
RepairAll
#SAY
你的装备修好了.
#ELSESAY
你是不是没有钱啊.修理需要<$STR(N99)>金币
特修装备
功能：特修装备,在物品规则列表中限制物品的不会被修理
格式：RepairAll
该命令是检测命令，会自动扣除金币。

ActRepairAll
该命令是操作命令，不会扣金币

如果无法修理：
1.金币不够
2.需要修理的物品设置不允许修理的物品规则
3.该NPC文件头没有加上允许修理的代码.例如修理衣服需要加上 +10 +11

;特修装备

(@repair @s_repair )
+10
+11
+15
+27
+28
+5
+6
+22
+24
+26

[@main]
#IF
RepairAll
#SAY
你的装备修好了.
#ELSESAY
你是不是没有钱啊.

#IF
#ACT
ACTREPAIRALL
#SAY
你的装备修好了.
停止执行下面脚本
停止执行下面脚本
说明:如果你使用双击解包物品,背包满了返回的物品会掉在地面就可以用这个写法

例子:

[@StdModeFunc253]
#if
NOT CHECKBAGSIZE 4
#ACT
MESSAGEBOX 你背包满了
stop
#ELSEACT
GIVE 金条 1
文本操作类
文本操作类
;—————————————————————————————————————-
功能：创建文本文件

在指定位置建立一个文本文件.
注意：文件保存在\Envir目录中.

例子:

[@main]
#IF
#ACT
CreateFile ..\QuestDiary\NewFile.txt
#SAY
在Envir\QuestDiary目录中建立了一个文件.
功能：写入指定文本文件

功能：把字符串写入到指定的文本文件中,可以指定写入行.
格式：AddTextListEx 路径 字符串 行(0-65535)

例子:

[@main]
#IF
#ACT
AddTextListEx ..\TestList.txt <$USERNAME> 0
;—————————————————————————————————————-
功能：从文件中随机取文本

格式：GETRANDOMLINETEXT 文件 字符串变量 指定行(0或空是随机一行，大于0是取指定行)

例子:

[@Main]
#If
#Act
GETRANDOMLINETEXT ..\QuestDiary\装备列表.txt S0
#Say
取回的文本是： <$STR(S0)>
功能: 读取文本文件中的内容到变量中.

格式：GetListString 文件路径 行号(行号从0开始) 变量1 变量2
说明：变量2可以不需要,当读取变量2时文本单行的内容必须是以下格式:
人物1:10
人物2:20

例子:

[@main]
#IF
#ACT
GetListString ..\QuestDiary\测试.txt 5 A10 N10
功能: 取字符串在列表中的下标.

格式：GetStringPos 路径 字符串

说明：返回值放在人物的N0变量中,如果值= 9999999说明没有找到
其他：返回值可以通过EQUAL做条件检测

[@main]
#IF
#ACT
GetStringPos ..\QuestDiary\测试.txt 管理员
SendMsg 5 字符串在列表中的位置:<$STR(N0)>
功能: 从文件中随机获取一行字符串

格式：GetRandomText 文件路径 变量(S0—S99) 指定行(0-10000)
说明：没有指定行时随机取某一行的字符串.

例如:随机取一行字符串到S10中.

[@Main]
#IF
#ACT
GetRandomText ..\QuestDiary\测试.txt S10
SendMsg 5 取出的字符串是:<$STR(S10)>
例如:取特定行的字符串.

[@Main]
#IF
#ACT
GetRandomText ..\QuestDiary\测试.txt S10 5
SendMsg 5 取出的字符串是:<$STR(S10)>
功能：清除列表内容

命令格式：CLEARNAMELIST namelist.txt

;清除列表

[@Clearnamelist]
#IF
#ACT
CLEARNAMELIST ..\QuestDiary\namelist.txt
#SAY
列表已被清除
功能：删除文本某一行，保留行号

格式：DelText 文本路径 行数 删除模式(0=不保留删除行 1=保留删除行为空行)

功能：从指定文件中删除字符串和从指定文件中增加字符串，新格式老格式都可以使用。

格式：
AddTextList 文件位置 字符串
DelTextList 文件位置字符串

;增加字符串

[@Test老格式]
#IF
#ACT
AddTextList ..\TestList.txt 您的名字

[@Test新格式]
#IF
#ACT
AddTextList ..\TestList.txt 您的名字您的性别
;删除字符串

[@Test老格式]
#IF
#ACT
DelTextList ..\TestList.txt 您的名字

[@Test1新格式]
#IF
#ACT
DelTextList ..\TestList.txt 您的名字 您的性别
;————————————————————————————————————-
功能：检查字符串是否在指定文件中

[@旧格式_不区分大小写]
#IF
CHECKTEXTLIST ..\QuestDiary\充值系统\10元卡号.txt <$STR(S$2)>
#SAY
<$STR(S$2)>在列表中
#ELSESAY
<$STR(S$2)>不在列表中


[@新格式_区分大小写]
#IF
CHECKTEXTLIST ..\QuestDiary\充值系统\10元卡号.txt <$STR(S$2)> <$STR(S$3)>
#SAY
卡号密码正确
#ELSESAY
卡号密码错误
S$2和S$3的值在“10元卡号.txt”文本中以空格分开

检查字符串是否在指定文件中 包含检测 检测的字符串不需要完全相同，文件里的字符包含检测的字符，就会成功

[@CheckContainsTextList]
#IF
CheckContainsTextList ..\QuestDiary\充值系统\10元卡号.txt <$STR(S2)>
#ACT
SENDMSG 6 列表文件中某一行字符包含<$STR(S2)>
#ELSEACT
SENDMSG 6 列表文件中某一行字符不包含<$STR(S2)>


[@CheckContainsTextListEx]
#IF
CheckContainsTextListEx ..\QuestDiary\充值系统\10元卡号.txt <$STR(S2)>
#ACT
SENDMSG 6 列表文件中某一行字符完全匹配<$STR(S2)>
#ELSEACT
SENDMSG 6 列表文件中某一行字符不匹配<$STR(S2)>
CheckContainsTextList 和 CheckContainsTextListEx 区别

CheckContainsTextList 列表中，是否包含相关字符

CheckContainsTextListEx 列表中，是否完全匹配相关字符

;—————————————————————————————————————-

功能：读取文本单行多列
格式:GetListStringEx 文本路径 行号 写入变量 符号(默认为空)

例子:

[@读文本多列]
#IF
#ACT
AddTextListEx ..\QuestDiary\测试.txt 战士*100*法师*200*道士*300 0
GetListStringEx ..\QuestDiary\测试.txt 0 S$读取列 *
SENDMSG 0 ---<$STR(S$读取列0)>---<$STR(S$读取列1)>----<$STR(S$读取列2)>--<$STR(S$读取列3)>--<$STR(S$读取列4)>--<$STR(S$读取列5)>
人物操作类
功能：检测人物名单

[@检测名字在文本]
#IF
CHECKNAMELIST ..\QuestDiary\测试.txt
#ACT
SendMsg 0 名字在文本
#ELSEACT
SendMsg 0 名字不在文本
功能：增加人物ID在列表中

CHECKACCOUNTLIST 检测账号唯一ID (非登录账号ID)
ADDACCOUNTLIST 增加账号唯一ID (非登录账号ID)

例子:

#IF
CHECKACCOUNTLIST ..\QUESTDIARY\测试.TXT
#act
SENDMSG 0 在里面
#ELSEACT
SENDMSG 0 不在里面

#IF
#Act
ADDACCOUNTLIST ..\QUESTDIARY\测试.TXT
功能：删除人物ID在列表中

例子：

[@DelAccountList]
#IF
#Act
DELACCOUNTLIST AccountList.txt
功能：增加人物名在列表中

格式：

[@AddNameList]
#IF
#Act
ADDNAMELIST NameList.txt
功能：删除人物名在列表中

格式：

[@DelNameList]
#IF
#Act
DELNAMELIST NameList.txt
功能：增加人物IP在列表中

例子：

[@AddIPList]
#IF
#Act
ADDIPLIST IPList.txt
功能：删除人物IP在列表中

例子：

[@DelIPList]
#IF
#Act
DELIPLIST IPList.txt
物品添加标记
物品添加标记
位置介绍:(-1时是OK框中的装备, 0-55时是穿在身上的装备)
检测标记格式:CheckItemFlag 装备位置/物品位置 标识(1-32)
添加标记格式:SetItemFlag 装备位置/物品位置 标识(1-32) 状态(0,1) 0或为空=清除 1= 添加

物品位置

[@检测标记]
#IF
CheckItemFlag 0 32
#ACT
SENDMSG 6 你的衣服有32的标识
BREAK

[@添加标记]
#IF
#ACT
SetItemFlag 0 32 1
SENDMSG 6 你的衣服添加了32标识

[@清除标记]
#IF
#ACT
SetItemFlag 0 32
SENDMSG 6 你把衣服清除了32标记
显示封号
功能：完美封号系统
格式：
SETRANKLEVELNAME %s封号
想人物名字与封号分行显示，只需在%s后面加上\，如：%s\封号

[@NAME]
#IF
#ACT
SETRANKLEVELNAME %s\[封号]
#SAY
你的名字后面已经加上[封号]了
增加限次使用物品的次数
增加限次使用物品的次数
格式:AddFunItemDura 次数
说明: 只对刚刚使用过的类型(StdItem=2)的物品有效.

;例

[@StdModeFunc11]
#IF
#ACT
AddFunItemDura 1000
;当前试用物品持久增加1000.
修改物品的附加属性值
功能： 修改物品的附加属性值/无属性
修改格式：CHANGEITEMADDVALUE 装备位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 属性位置(0-13、40-45) (符号 + - = ) 值

检测格式：CHECKITEMADDVALUE 装备位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 属性位置(0-13、40-45) (符号 < > =) 值 保存变量

获取格式：GETITEMADDVALUE 装备位置(-1时是OK框中的装备, 0-55时是穿在身上的装备) 属性位置(0-13、40-45) 存放变量 获取方式(0获取附加属性 1=基础属性+附加属性)

//;属性位置:
0.AC
1.MAC
2.DC
3.MC
4.SC
5.幸运(诅咒)
6.准确
7.敏捷
8.攻击速度
9.魔法躲避
10.毒物躲避
11.体力恢复
12.魔法恢复
13.中毒恢复

40-44.无属性(不显示在Tips中)可用于做隐形装备特殊等级

[@修改衣服AC值]
#IF
#ACT
ChangeitemaddvaLue 0 0 + 10
SENDMSG 6 你的衣服增加了10点防御

[@检测衣服AC值]
#IF
CheckItemAddValue 0 0 > 1
#ACT
SENDMSG 6 你的衣服AC值大于1

[@获取衣服AC值]
#IF
#ACT
GETITEMADDVALUE 0 0 M10
SENDMSG 6 你的衣服附加了<$STR(M10)>点防御属性.
学习技能
功能：脚本增加技能
[@addskill]
#IF
#ACT
ADDSKILL 雷电术
#SAY
你已经练习雷电术了。
功能：清除人物非本职业的所有技能

[@clearskill]
#IF
#ACT
DELNOJOBSKILL
#SAY
你的非法技能已经清除了。
功能：清除人物的所有技能

[@clearskill]
#IF
#ACT
CLEARSKILL
#SAY
你的所有技能已经清除了。
功能：脚本删除指定技能

[@delskill]
#IF
#ACT
DELSKILL 雷电术
#SAY
你的雷电术已删除了。

`
功能：脚本调整技能点数

格式：CHANGETRANPOINT 控制符(+,-,=) 点数

[@CHANGETRANPOINT]
#IF
#ACT
CHANGETRANPOINT 雷电术 = 100
功能：检查人物技能

格式：CHECKSKILL技能名称 检测符(<,>,=) 等级

例：

[@main]
#IF
CHECKSKILL 雷电术 = 1
#ACT
ADDSKILL 雷电术
#ELSEACT
SENDMSG 6 你已经学习了雷电术。
功能：检查人物是否学习了某项魔法

[@main]
#IF
CheckMagicName 烈火剑法
#SAY
你已经学会了烈火剑法.
烟花效果
烟花效果
SHOWEFFECT 类型(79~86)

QFunction-0 下增加如下：

[@StdModeFunc79]
#IF
#ACT
Gmexecute showeffect 79
SENDMSG 0 <$USERNAME>在:%m%x:%y处放烟花咯、大家快去欣赏哦。

[@StdModeFunc80]
#IF
#ACT
Gmexecute showeffect 80
SENDMSG 0 <$USERNAME>在:%m%x:%y处放烟花咯、大家快去欣赏哦。

[@StdModeFunc81]
#IF
#ACT
Gmexecute showeffect 81
SENDMSG 0 <$USERNAME>在:%m%x:%y处放烟花咯、大家快去欣赏哦。

[@StdModeFunc82]
#IF
#ACT
Gmexecute showeffect 82
SENDMSG 0 <$USERNAME>在:%m%x:%y处放烟花咯、大家快去欣赏哦。

[@StdModeFunc83]
#IF
#ACT
Gmexecute showeffect 83
SENDMSG 0 <$USERNAME>在:%m%x:%y处放烟花咯、大家快去欣赏哦。

[@StdModeFunc84]
#IF
#ACT
Gmexecute showeffect 84
SENDMSG 0 <$USERNAME>在:%m%x:%y处放烟花咯、大家快去欣赏哦。

[@StdModeFunc85]
#IF
#ACT
Gmexecute showeffect 85
SENDMSG 0 <$USERNAME>在:%m%x:%y处放烟花咯、大家快去欣赏哦。

[@StdModeFunc86]
#IF
#ACT
Gmexecute showeffect 86
SENDMSG 0 <$USERNAME>在:%m%x:%y处放烟花咯、大家快去欣赏哦。


[@StdModeFunc87]
#IF
#ACT
Gmexecute showeffect 87
SENDMSG 0 <$USERNAME>在:%m%x:%y处放庆典蛋糕了!大家快去看拉
延时，跳转
延迟跳转
延迟跳转命令:DELAYGOTO 时间(毫秒) 触发字段 换地图是否删除此延时(0或为空时=不删除 1=删除)
例子:DELAYGOTO 20 @火龙珠 表示20毫秒
清除延迟跳转:CLEARDELAYGOTO 参数1：空为清楚全部 @XXX清除指定跳转字段

实例：

[@main]
<延迟跳转/@DelayGoto> <清除指定延迟/@ClearDelayGoto> <清除全部延迟/@ClearDelayGoto1>\ \


[@DelayGoto]
#if
#act
DELAYGOTO 3000 @DelayLabel1
DELAYGOTO 3000 @DelayLabel2
DELAYGOTO 3000 @DelayLabel3
#say
<清除延迟/@ClearDelayGoto>

[@DelayLabel]
#say
延迟跳转测试成功！\ \
<返回/@next>

[@ClearDelayGoto]
#if
#act
CLEARDELAYGOTO @DelayLabel1
#say
延迟跳转已清除.\ \
<返回/@next>

[@ClearDelayGoto1]
#if
#act
CLEARDELAYGOTO
#say
延迟跳转已清除.\ \
<返回/@next>
一键回收包裹物品的脚本命令
一键回收包裹物品的脚本命令
格式：TakeBagItem 参数1 参数2 参数3 参数4 参数5 参数6

参数1：物品名称(支持多个物品)
参数2：回收数量
参数3：变量(保存实际回收的物品数量)
参数4：为空或0全部回收；1不回收有极品的装备；2只回收极品装备)
参数5：颜色值(空或回收所有；0-255回收对应颜色物品)
参数6：是否按照IDX回收 默认物品名称 1=IDX

[@回收1]
#IF
#ACT
TakeBagItem 木剑|屠龙 10 N10 0
SENDMSG 6 成功回收<$STR(N10)>个木剑

[@回收2]
#IF
#ACT
TakeBagItem 木剑|屠龙 20 N10 1
SENDMSG 6 成功回收<$STR(N10)>个木剑,并且保留了有极品属性的木剑

[@回收3]
#IF
#ACT
TakeBagItem 木剑|屠龙 30 N10 2
SENDMSG 6 成功回收<$STR(N10)>个极品木剑
移动到回城点
功能: 回到最近经过的城市安全区.
说明: 可方便制作回城石
格式: GoHome

[@main]
#if
#act
GoHome
#say
你已经回城了
永久增加人物属性点
永久增加人物属性点
格式：USEBONUSPOINT 属性位置（1-14） 控制符（+,-,=） 点数 模式(0或空=上下限都加 1=下限 2=上限)
1-攻击力 2-魔法力 3-道术力 4-防御力 5-魔防力 6-生命值 7-魔法值 8- 准确 9-躲避 10-防御下限 11-防御上限 12-魔御下限 13-魔御上限

例子:

[@Main]
#ACT
USEBONUSPOINT 1 + 20
SENDMSG 7 你的攻击力上下限增加20点.

[@Main]
#ACT
USEBONUSPOINT 1 + 20 1
SENDMSG 7 你的攻击力下限增加20点.

[@Main]
#ACT
USEBONUSPOINT 1 + 20 2
SENDMSG 7 你的攻击力上限增加20点.
游戏中打开网站
功能: 游戏中打开网站.
格式: OpenWebSite 网站

#IF
#ACT
OpenWebSite http://www.996m2.com
在地图上播放魔法
在地图上播放魔法
添加格式：MAPEFFECT 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8
参数1:ID
参数2:地图号
参数3:X坐标
参数4:Y坐标
参数5:特效ID(data/cfg_model_info.xls表格里的ID )
参数6:播放时间(0/-1不限时间)
参数7:模式:(0~4，0所有人可见，1自己可见，2组队可见，3行会成员可见，4敌对可见)
参数8:0或空特效在人物怪物后面播放 1在前面 2特效层级在人怪之后，地图挂件之前

删除格式：DELMAPEFFECT ID

;//脚本例子如下：

[@添加地图特效]
#IF
#act
MAPEFFECT 1 3 333 333 10088 -1 1
SENDMSG 0 增加成功
;//QM启动例子如下：

[@Startup]
#IF
#act
MAPEFFECT 1 3 333 333 10088 -1 0
SENDMSG 0 增加成功,，启动时模式必须为0或空(因在引擎启动时无法获得其他参数对象)

[@删除地图特效]
#IF
#act
DELMAPEFFECT 1
SENDMSG 0 删除成功
在地图上放置物品
在地图上放置物品
格式: THROWITEM 地图名称 X坐标 Y坐标 范围 物品名称 数量|时间(秒) 是否掉落提示(0不提示,1提示) 是否可以立即捡取(0不能立即捡取,1可以立即捡取) 是否只有自己或自己的队友捡取其他人需要等待(1只有自己，0所有人)

;例

[@main]
#IF
Random 100
#ACT
ThrowItem 3 330 330 10 回城卷 5|60 1 0 1
在人物身上播放魔法效果
在人物身上播放魔法效果
增加格式:PLAYEFFECT 特效ID X坐标 Y坐标 播放次数 模式(0是前面 1是后面)

删除格式:CLEARPLAYEFFECT 特效ID
特效ID:data/cfg_model_info.xls` 你新配特效的ID
播放次数:1-99999 ； 0 不限制
;//例子如下：

[@增加人物特效]
#IF
#ACT
PLAYEFFECT 10086 10 10 0 0


[@删除人物特效]
#IF
#ACT
CLEARPLAYEFFECT 10086
客户端数字转换图片功能
客户端数字转换图片功能
例子:
;默认路径

[@main]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<TextAtlas|x=101.0|y=62.0|text=0123456789>
;自定义图标路径

[@main]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<TextAtlas|x=151.0|y=79.0|img=public/word_tywz_01.png|schar=0|iheight=28|iwidth=18|text=0123456789>
在线泡点经验
在线泡点经验
例：（等级30级以上，地图3安全区内每1秒种得到10个经验点 泡经验时间为60秒 50级以下才可以泡经验）

#IF
CheckLevelex > 30
#ACT
setautogetexp 1 10 1 3 1 60 50
命令 时间 经验 是否安全区（0为任何地方） 地图号（任何地图使用*号） 聚灵珠是否能获取经验(0=不可以 1= 可以) 时间：秒（泡点获得经验的时间） 等级（多少级以下可以获得经验）
装备加星(星星)
装备加星(星星)
功能: 用来检测通过宝石升级装备的次数. 或 星星数量
格式：CheckItemupgradeCount 方式(0,1) 位置(0~55时身上装备,-1时为OK框里的物品) 操作符(> = <) 次数(0-255)
说明:方式=0时检测正在升级的装备,方式=1时检测人物身上的装备.

例子: 检测武器是否已经升级10次.

#IF
CheckItemUpgradeCount 1 1 > 10
#SAY
你的武器已经升级了10次以上.
;————————————————————————————————————

功能: 调整装备升级次数或星星数量.

格式: ChangeItemUpgradeCount 装备位置(0~55时身上装备,-1时为OK框里的物品) (+,-,=) 次数(0~255)

#IF
#ACT
ChangeItemUpgradeCount 0 + 10
SendMsg 5 盔甲升级次数增加10次
装备位置

获取人物身上位置物品星星数量

格式：GetItemWhereStars 位置(0~55时身上装备,-1时为OK框里的物品) 存入变量

例子：

[@main]
#IF
#ACT
GetItemWhereStars 1 N10
SENDMSG 6 当前武器星星数量为：<$STR(N10)>
给人物装备面板加特效
给人物装备面板加特效
格式:UpdateEquipEffect 参数1 参数2
参数1：特效ID，0~65535 (0是删除特效)
参数2，位置（0~1） 0在前面 1在后面

例子:

[@挂到角色面板]
#IF
#ACT
UpdateEquipEffect 10086 1


[@删除前面特效]
#IF
#ACT
UpdateEquipEffect 0 0


[@删除后面特效]
#IF
#ACT
UpdateEquipEffect 0 1
装备属性升级
装备升级
装备升级功能可以指定升级物品及属性，按指定机率得到结果。
需要升级的装备物品必须放在身上。

命令格式

UPGRADEITEMEX 物品位置(0-55) 属性位置(0-14) 成功机率(0-100) 点数机率(0-255) 是否破碎(0,1) 是否显示文字信息(0,1)

属性位置:
不同类型的物品属性位置不一样，以后补充这些资料，自行可以进行测试得到。

成功机率:
升级成功机率，数字越大机率越小。

点数机率:
升级成功后得到的点数，数值在 0 -255之间。

是否破碎:
升级失败后装备是否破碎，数值为0或1，1为失败后破碎。

装备极品属性的位置

0.AC
1.MAC
2.DC
3.MC
4.SC
5.幸运(诅咒）
6.准确
7.敏捷
8.攻击速度
9.魔法躲避
10.毒物躲避
11.体力恢复
12.魔法恢复
13.中毒恢复
自定义OK框
自定义OK框
//;把包裹中的物品放入OK框中
BAGITEMINTOBOX 物品名称 OK框编号(0~99)

//;把包裹中的唯一ID物品放入OK框中
BAGITEMMAKEINDEX 物品唯一ID OK框编号(0~99)

//;禁止放入命令，在OK框里放入物品时触发使用
UNALLOWITEMINTOBOX

//;检测OK框中是否有物品
CheckBoxItemCount OK框编号(0~99) 物品数量(该参数只有是叠加物品时才会有效)

//;OK框物品返回到包裹
ReturnBoxItem OK框编号(0~99)

//;删除OK框物品
DELBOXITEM OK框编号(0~99) 删除数量(该参数只有是叠加物品时才会有效，如果该参数为空时，表示该OK框里的叠加物品不管有多少数量，都全部删除)

//;关联到OK框物品 所有操作或检测自定义OK框的脚本命令才能正常使用
SetUpgradeItem 0

//;刷新自定义OK框
UpDateBoxItem OK框编号(0~99)

//;自定义OK框放入物品后在当前NPC脚本中触发，X值为0~99
//;禁止放入命令，可以检测是否可以升级的物品，可以使用此命令禁止放入

[@ItemIntoBoxX]
#ACT
UNALLOWITEMINTOBOX
//;把自定义OK框中的物品放入包裹后，在当前NPC脚本中触发，X值为0~99

[@ItemOutBoxX]

<$BOXITEM[X].NAME> 当前自定义OK框中的物品名称
<$BOXITEM[X].INDEX> DB里的IDX字段
<$BOXITEM[X].NAME> 当前自定义OK框中的物品名称
<$BOXITEM[X].NAME_G> 当前自定义OK框中的物品改名名称
<$BOXITEM[X].DURA> 当前自定义OK框中的物品持久
<$BOXITEM[X].DURAMAX> 当前自定义OK框中的物品最大持久
<$BOXITEM[X].MAKEINDEX> 当前自定义OK框中的物品序列号
<$BOXITEM[X].STDMODE> 当前自定义OK框中的物品StdMode字段值
<$BOXITEM[X].SHAPE> 当前自定义OK框中的物品Shape字段值
<$BOXITEM[X].LOOKS> 当前自定义OK框中的物品Looks字段值
<$BOXITEM[X].COLOR> 当前自定义OK框中的物品Color字段值
<$BOXITEM[X].UPGRADECOUNT> 当前自定义OK框中的物品星星数(等待更新)
<$BOXITEM[X].HP> 当前自定义OK框中的物品HP字段值
<$BOXITEM[X].MP> 当前自定义OK框中的物品MP字段值
<$BOXITEM[X].LAC> 当前自定义OK框中的物品的防御下限
<$BOXITEM[X].HAC> 当前自定义OK框中的物品的防御上限
<$BOXITEM[X].LMAC> 当前自定义OK框中的物品的魔防下限
<$BOXITEM[X].HMAC> 当前自定义OK框中的物品的魔防上限
<$BOXITEM[X].LDC> 当前自定义OK框中的物品的攻击下限
<$BOXITEM[X].HDC> 当前自定义OK框中的物品的攻击上限
<$BOXITEM[X].LMC> 当前自定义OK框中的物品的魔法下限
<$BOXITEM[X].HMC> 当前自定义OK框中的物品的魔法上限
<$BOXITEM[X].LSC> 当前自定义OK框中的物品的道术下限
<$BOXITEM[X].HSC> 当前自定义OK框中的物品的道术上限
<$BOXITEM[X].COUNT> 当前自定义OK框中叠加物品数量的功能

<$BOXITEM[X].VALUE0> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE1> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE2> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE3> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE4> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE5> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE6> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE7> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE8> 当前自定义OK框中的物品 元素属性值
<$BOXITEM[X].VALUE11> 当前自定义OK框中的物品 元素属性值

[@OK框例子]
#IF
CHECKLEVELEX > 0
#ACT
#SAY
<Img|a=0|x=0.0|y=0.0|width=600|height=450|scale9t=100|scale9r=220|img=public/bg_npc_11.jpg|scale9l=10|scale9b=100|bg=1>
<Button|a=0|x=596.0|y=1.0|size=18|color=255|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Text|a=0|x=385.0|y=169.0|size=16|color=251|text=删除OK框1内物品|link=@删除1>
<Text|a=0|x=493.0|y=169.0|size=16|color=251|text=删除OK框2内物品|link=@删除2>
<Text|a=0|x=377.0|y=131.0|size=16|color=251|text=删除OK框1内物品名字|link=@取名字1>
<Text|a=0|x=490.0|y=127.0|size=16|color=251|text=删除OK框2内物品名字|link=@取名字2>
<Text|a=0|x=358.0|y=89.0|size=16|color=251|text=返回OK框1内物品到包裹|link=@返回包裹1>
<Text|a=0|x=481.0|y=89.0|size=16|color=251|text=返回OK框2内物品到包裹|link=@返回包裹2>
<Text|a=0|x=346.0|y=52.0|size=16|color=251|text=自动放入屠龙到OK框1|link=@自动放入屠龙1>
<Text|a=0|x=461.0|y=51.0|size=16|color=251|text=自动放入屠龙到OK框2|link=@自动放入屠龙2>
<Text|a=0|x=310.0|y=247.0|size=16|color=251|text=检查OK框1内是否有物品1|link=@检查是否有物品1>
<Text|a=0|x=443.0|y=248.0|size=16|color=251|text=检查OK框2内是否有物品2|link=@检查是否有物品2>
<ITEMBOX|x=49.0|y=50.0|width=70|height=70|tips=<只能放入\武器/FCOLOR=249>|boxindex=1|stdmode=*|tipsx=4|tipsy=100|img=public/1900000651_3.png>
<ITEMBOX|x=191.0|y=50.0|width=70|height=70|tips=<只能放入\衣服/FCOLOR=249>|boxindex=2|stdmode=*|tipsx=4|tipsy=100|img=public/1900000651_3.png>


[@检查是否有物品1]
#IF
CHECKBOXITEMCOUNT 1 1
#ACT
SENDMSG 0 --【1号框内有物品】--
#ELSEACT
SENDMSG 0 --【1号框内没有物品】--

[@检查是否有物品2]
#IF
CHECKBOXITEMCOUNT 2 31
#ACT
SENDMSG 0 --【2号框内有物品】--
#ELSEACT
SENDMSG 0 --【2号框内没有物品】--

[@自动放入屠龙1]
#IF
#ACT
BAGITEMINTOBOX 屠龙 1

[@自动放入屠龙2]
#IF
#ACT
BAGITEMINTOBOX 屠龙 2

[@返回包裹1]
#IF
#ACT
RETURNBOXITEM 1

[@返回包裹2]
#IF
#ACT
RETURNBOXITEM 2


[@删除叠加1]
#IF
#ACT
DELBOXITEM 1 2

[@删除叠加2]
#IF
#ACT
DELBOXITEM 2 2

[@删除1]
#IF
#ACT
DELBOXITEM 1

[@删除2]
#IF
#ACT
DELBOXITEM 2

自定义按钮
自定义按钮
ADDBUTTON 参数1:主窗口ID 参数2:图标ID 参数3:图标路径

DELBUTTON 参数1:主窗口ID 参数2:图标ID

参数1:主窗口ID
101 主界面左上 建议开始微调坐标 0 0
102 主界面右上 建议开始微调坐标 -65 0
103 主界面左下 建议开始微调坐标 0 -92
104 主界面右下 建议开始微调坐标 -62 -92
105 主界面左中 建议开始微调坐标 0 0
106 主界面上中 建议开始微调坐标 0 0
107 主界面右中 建议开始微调坐标 -62 0
108 主界面下中 建议开始微调坐标 0 -92
109 主界面切换按钮
110 主界面任务界面

2 角色-外框主面板-(切换页签按钮也会在)

3 角色-装备-上层
3001 角色-装备-下层

301 别人装备界面-上层
3002 别人装备界面-下层

4 角色-状态
5 角色-属性
6 角色-技能
7 角色-背包
8 小地图
9 行会 行会列表
10 行会 行会创建
11 行会 主面板
12 行会 行会成员
14 邮件
15 好友
19 设置 保护
20 设置 拾取
21 设置 战斗
22 设置 操作
23 角色-称号
24 角色-脚本面板2
25 角色-脚本面板3
26 角色-脚本面板4
27 角色-脚本面板5
28 角色-脚本面板6
29 拍卖行 主面板
30 拍卖行 世界拍卖
31 拍卖行 行会拍卖
32 拍卖行 我的竞拍
33 拍卖行 我的上架
34 拍卖行 竞价
35 拍卖行 一口价
36 拍卖行 上架
37 拍卖行 下架
38 拍卖行 超时
39 角色-时装
3901 角色-查看别人时装
40 充值界面
41 首饰盒
42 合成面板
43 怪物大血条
44 答题验证界面
45 自定义排行榜
46 图形验证界面

300 新内挂-基础
305 新内挂-视距
302 新内挂-战斗
303 新内挂-保护
304 新内挂-挂机

701 商城-装饰
702 商城-补给
703 商城-强化
704 商城-好友

2301 他人称号
4101 查看他人首饰盒

7001 背包第一页
7002 背包第二页
7003 背包第三页

50002 英雄-角色外框主面板(切换页签按钮也会在)
50003 英雄-装备 上层
53001 英雄-装备 下层
50301 英雄-查看别人装备-上层
53002 英雄-查看别人装备-下层
50004 英雄-状态
50005 英雄-属性
50006 英雄-技能
50007 英雄-背包
50023 英雄-称号
52301 查看他人英雄称号
50024 英雄角色面板 脚本面板2
50025 英雄角色面板 脚本面板3
50026 英雄角色面板 脚本面板4
50027 英雄角色面板 脚本面板5
50028 英雄角色面板 脚本面板6
50039 英雄-时装
53901 查看他人英雄时装
50041 英雄-首饰盒
54101 查看他人英雄首饰盒

参数2:图标ID (1~XX不限制,不可重复)

参数3:图标路径

<Button|a=0|x=180.0|y=2.0|tips={点击查看【金钻服务】/FCOLOR=250}|tipsx=10|tipsy=110|nimg=custom/zdy/tubiao/jzhuiyuan1.png|color=255|size=18|pimg=custom/zdy/tubiao/jzhuiyuan1.png|link=@会员服务>
增加图标实际例子如下:

#IF
#ACT
MOV S$图标 <Button|a=0|x=180.0|y=2.0|tips={点击查看【金钻服务】/FCOLOR=250}|tipsx=10|tipsy=110|nimg=custom/zdy/tubiao/jzhuiyuan1.png|color=255|size=18|pimg=custom/zdy/tubiao/jzhuiyuan1.png|link=@会员服务>
INC S$图标 <Button|a=0|x=260.0|y=2.0|tips=点击查看【在线奖励】|tipsx=10|tipsy=110|nimg=custom/zdy/tubiao/zxjiangli1.png|color=255|size=18|pimg=custom/zdy/tubiao/zxjiangli1.png|link=@在线奖励>
ADDBUTTON 101 1 <$STR(S$图标)>
QFunction-0.txt 触发可以随意定义,不可有重复

[@会员服务]
#IF
#ACT
SENDMSG 6 你的图标正常

[@在线奖励]
#IF
#ACT
SENDMSG 6 你的图标正常
DELBUTTON 101 1
删除主窗口ID:101 图标ID:1
自定义命令
自定义游戏命令详解
自定义命令，是通过调用功能脚本里的相应脚本实现。

新增加可以获取用户输入的信息

配置文件：UserCmd.txt
配置文件格式：
;========================
;命令名称 对应编号
命令1 1
命令2 2
命令3 3
;========================

功能脚本格式：QFunction-0.txt

[@UserCmd1]
#if
#act
MESSAGEBOX 命令1，调用成功...

[@UserCmd2]
#if
#act
MESSAGEBOX 命令2，调用成功...

[@UserCmd3]
#if
#act
SENDMSG 0 你输入的是<$STR(S0)>
自定义命令输入参数
获取用户自定义命令输入参数
<$PARAM(0)> <$PARAM(1)> <$PARAM(2)> <$PARAM(3)> <$PARAM(4)> <$PARAM(5)> <$PARAM(6)>
自定义输入内容
自定义输入

@@InPutString 用法 @InPutInteger 类似
22要和后面的变量一样<$NPCPARAMS(1,S22)>

;返回值常量：<$npcparams(类型,变量)>
;类型：1=输入框，2=勾选框，3=滑动条，4=下拉框
;常量只在当前触发接口下有效！

自定义输入 @@InPutString22_X X=1开启敏感字过滤 X=2昵称敏感字检测(更加严格)
比如 @@InPutString22_1表示输入的内容开启敏感字过滤
@@InPutString22_2表示输入的内容开启昵称敏感字检测(更加严格)

举例说明：

[@main]
<请输入充值卡卡号/@@InPutString22>\

[@InPutString22]
#IF
CHECKTEXTLIST ..\QuestDiary\元宝充值\50000.txt <$NPCPARAMS(1,S22)>
;这个命令是检测你输入的卡号和50000.txt这里面的某行卡号是否相同
#ACT
DELTEXTLIST ..\QuestDiary\元宝充值\50000.txt <$NPCPARAMS(1,S22)>
;这个命令是将你输入的那行卡号在50000.txt这个文档里删除掉
GAMEGOLD + 50000
SENDMSG 7 充值成功：增加[50000元宝]，你当前帐户里元宝数为：<$GAMEGOLD>
SENDMOVEMSG 0 251 249 350 1 [『<$USERNAME>』使用在线充值卡--充值成功：增加[50000元宝]，感谢您的支持希望您玩的开心:-)]
GOTO @充值元宝
#ELSEACT
SENDMSG 7 您输入的卡号不正确或已被他人使用，请重新输入！
GOTO @充值元宝
[@main]

支持自定义对话框标题，弹出来的对话框上面显示的信息，括号里的信息就是对话框上显示的信息
<请输入充值卡卡号/@@InPutString22(请输入充值卡卡号：)>\

[@InPutString22]
#IF
CHECKTEXTLIST ..\QuestDiary\元宝充值\50000.txt <$NPCPARAMS(1,S22)>
;这个命令是检测你输入的卡号和50000.txt这里面的某行卡号是否相同
#ACT
DELTEXTLIST ..\QuestDiary\元宝充值\50000.txt <$NPCPARAMS(1,S22)>
;这个命令是将你输入的那行卡号在50000.txt这个文档里删除掉
GAMEGOLD + 50000
SENDMSG 7 充值成功：增加[50000元宝]，你当前帐户里元宝数为：<$GAMEGOLD>
SENDMOVEMSG 0 251 249 350 1 [『<$USERNAME>』使用在线充值卡--充值成功：增加[50000元宝]，感谢您的支持希望您玩的开心:-)]
GOTO @充值元宝
#ELSEACT
SENDMSG 7 您输入的卡号不正确或已被他人使用，请重新输入！
GOTO @充值元宝 
自动穿背包中的装备
功能：自动穿背包中的装备
TakeOn 物品名称 装备位置

示例：

#IF
#ACT
give 逍遥扇 1
give 天尊戒指 2
give 天尊手镯 2
give 天尊项链 1
give 天尊头盔 1
give 天师长袍 1
give 天尊道袍 1
give 兽皮腰带 1
give 布鞋 1
give 红宝石 1
TakeOn 逍遥扇 1
TakeOn 天尊项链 3
TakeOn 天尊头盔 4
TakeOn 天尊手镯 5
TakeOn 天尊手镯 6
TakeOn 天尊戒指 7
TakeOn 天尊戒指 8
TakeOn 兽皮腰带 10
TakeOn 布鞋 11
TakeOn 红宝石 12
messagebox 提示：新手<$USERNAME>装备已经领取\成不成气候全看你自己!
BREAK
自动穿取装备
功能：自动穿戴装备
格式：
穿装备 TakeOnItem 装备名称 装备位置/物品位置
脱装备 TakeOffItem 装备位置/物品位置(0-55)

;==========================================
;穿装备

[@TakeOnItem]
#IF
#ACT
TakeOnItem 天魔神甲 0
#SAY
已经帮你穿上衣服了。
;脱装备

[@TakeOffItem]
#IF
#ACT
TakeOffItem 0
#SAY
已经帮你把衣服脱下来了。
增加通过物品唯一ID穿戴装备
格式：TAKEONMAKEINDEX 装备位置 物品唯一ID

例子：

[@唯一ID穿戴装备]
#IF
#ACT
TAKEONMAKEINDEX 1 2610491
增加通过物品IDX穿戴装备
格式：TAKEONIDX 装备位置 物品IDX

例子：

[@IDX穿戴装备]
#IF
#ACT
TAKEONIDX  4 50080
SENDMSG 0 穿戴成功
自动穿装备和取装备
装自动穿装备和取装备.新人出生就无需手动穿装备了.
例子:

;自动穿装备
AutoTakeOnItem 装备名称 装备位置/物品位置(0-55)

;自动脱装备
AutoTakeOffItem 装备位置/物品位置(0-55)

装自动穿装备和取装备.新人出生就无需手动穿装备了.
例子:

;自动穿装备
AutoTakeOnItem 装备名称 装备位置/物品位置(0-55)

;自动脱装备
AutoTakeOffItem 装备位置/物品位置(0-55)
自动寻路
功能: 自动移动到指定坐标,专用登录器.
格式: GotoNow X Y

例子: 在盟重时自动移动到330 330

#IF
IsOnMap 3
#ACT
GotoNow 330 330
;寻路开启

[@FindPathBegin]
#act
sendmsg 7 正在自动寻路
;寻路中断

[@FindPathStop]
#act
sendmsg 7 寻路中断
;寻路结束

[@FindPathEnd]
#act
sendmsg 7 寻路结束
字符串比较处理
功能：字符串比较/包含/对比处理
格式：
CheckContainsText 字符 字符串检查 //检查字符串是否包涵在另外一个字符串中.
CompareText 字符 字符 // 比较两个字符串是否一样

;==========================================
检查字符串是否包涵在另外一个字符串中

[@Test]
#IF
CheckContainsText www.996m2.com 996m2.com
#Say
包涵
#elsesay
不包涵
比较两个字符串是否一样，不区分大小写

[@Test]
#IF
CompareText www.996m2.com www.996m2.com
#Say
一样
#elsesay
不一样
字符串分割
字符串分割方式1
格式: GetValidstr 源字符串 分割符 保存变量

#IF
#ACT
MOV S1 刘德华|张学友|郭富城|黎明
GetValidstr <$STR(S1)> | S2 S1
SENDMSG 0 分割出来的字符：<$STR(S2)>
SENDMSG 0 剩余出来的字符：<$STR(S1)>
字符分割方式2
格式：GETVALIDSTRSUPER 参数1 参数2 参数3 参数4
参数1：分割内容|分割内容|分割内容|
参数2：分割符号
参数3：存入变量 只支持临时变量N$XX S$XX支持到9999
参数4：分割数量存入变量

//;例子
装备列表.txt 里面的内容为
战神盔甲(男):裁决之杖:绿色项链:黑铁头盔:骑士手镯:骑士手镯:力量戒指:力量戒指

[@分割]
#IF
gender man
checkjob warrior
#ACT
GetRandomText ..\QuestDiary\装备列表.txt <$STR(S$装备数据)> 0
GETVALIDSTRSUPER <$STR(S$装备数据)> : S$变量 N$数量
GIVE <$STR(S$变量1)> 1
GIVE <$STR(S$变量2)> 1
GIVE <$STR(S$变量3)> 1
GIVE <$STR(S$变量4)> 1
GIVE <$STR(S$变量5)> 1
GIVE <$STR(S$变量6)> 1
GIVE <$STR(S$变量7)> 1
GIVE <$STR(S$变量8)> 1
TakeOn <$STR(S$变量1)> 0
TakeOn <$STR(S$变量2)> 1
TakeOn <$STR(S$变量3)> 3
TakeOn <$STR(S$变量4)> 4
TakeOn <$STR(S$变量5)> 5
TakeOn <$STR(S$变量6)> 6
TakeOn <$STR(S$变量7)> 7
TakeOn <$STR(S$变量8)> 8

sendmsg 7  分割出来的数量<$str(N$数量)>
BREAK
字符串替换
字符串替换
格式：
ANSIREPLACETEXT 字符串变量 旧字符串 新字符串

;==========================================
;==========================================
;把www.996m2.com替换成www.qq.com

[@main]
#IF
#ACT
mov S0 www.996m2.com
AnsiReplaceText S0 996m2 qq
sendmsg 0 --<$STR(S0)>
骰子功能
骰子功能
playdice (出现几个骰子动画 比如 3 就是会出现 3个骰子转动) @xxx

骰子的显示顺序和点数 对应 私人变量 D0 D1 D2 D3 D4 D5

例子

[@开始摇骰子]
#IF
#ACT
MOV D0 1
MOV D1 2
MOV D2 3
MOV D3 4
MOV D4 5
MOV D5 6
playdice 6 @动画结束触发

[@动画结束触发]
#IF
#ACT
messagebox 【提示】当前动画出现骰子数量为6个，点数依次为：1 2 3 4 5 6
只用于制作 飞行棋类游戏功能

严禁用于赌博类脚本的制作
修改角色外观(武器、衣服、特效)
修改角色外观(武器、衣服、特效)
无需穿戴剑甲，可直接对外观进行修改(特效参数可用于做翅膀)
命令：
SetFeature 参数1 参数2 参数3 参数4 参数5
参数1=0表示衣服 1表示武器 2衣服特效 3武器特效 4表示盾牌 5表示盾牌特效
参数2=外观的shape(角色模型ID),-1表示清除
参数3=时间 (秒)
参数4=0或空覆盖时装外观，1表示时装外观优先(参数四仅当参数1位置为0时有效)
参数5=0-斗笠、头发不变，1-隐藏斗笠，2-隐藏头发，3-隐藏斗笠和头发 4-隐藏盾牌和盾牌特效(参数五仅当参数1位置为0时有效)

//例子：

[@main]
#IF
#ACT
SetFeature 0 2 65535 0 3
复活人物
复活人物
格式: REALIVE

[@main]
#ACT
REALIVE
移动内挂按钮到主界面
移动内挂按钮到游戏主界面
data\cfg_setup.xls表中增加字段



                                  `L`列
(图标坐标)主界面位置103#移动端坐标X#移动端坐标Y#职业(0=战 1=法 2= 道3=三职业)|主界面位置103#PC端坐标X#PC端坐标Y#职业(0=战 1=法 2= 道 3=三职业)< /FONT> < /FONT>
mainpos
例子:103#900#500#3|103#150#150#3

                                 `M`列
(图标路径)移动端默认图标路径#移动端按下图标路径|PC端默认图标路径#PC端按下图标路径
imgpath
public/1900000550.png#public/1900000551.png|public/1900000550.png#public/1900000551.png
脚本调用LUA
脚本调用LUA
切记：调用LUA时一般涉及到系统功能，比如某某排行榜需要做一些特殊的排序功能的脚本不太好计算的情况下调用一下，不要写在如:杀怪触发及切换地图触发等经常调用的功能里

另外调用时可在TXT里面上下位置写入打印耗时的命令，查看该调用的实际耗时，调用Lua时耗时大于20000微妙的全部需要优化
格式：CALLLUA 参数1 参数2

参数1：LUA文件名(文件必须放在Market_Def目录下，更新LUA文件重读NPC即可)

参数2：@调用LUA函数,向LUA脚本发送数据

注：向LUA发送数据用小写逗号,支持变量。保存LUA文件格式必须为(GB2312、ANSI)否则含有中文会乱码

示例一：
;调用script.lua中的message函数

[@Main]
#IF
#ACT
CallLua script @message
;LUA脚本示例

function message(player)
        sendmsg(player,1,'{"Msg":"打印测试","FColor":255,"BColor":0,"Type":1,"Time":3,"SendName":"xxx","SendId":"123"}')
end
示例二：
;调用script.lua中的message函数

[@Main]
#IF
#ACT
MOV S$lua文件 script
MOV S$lua函数 message
MOV S$发送数据 1000
CallLua <$str(S$lua文件)> @<$str(S$lua函数)>,<$str(S$发送数据)>
;LUA脚本示例

function message(player,ss)
    for i = 1, 100 do
ss = ss + 1
        sendmsg(player,1,'{"Msg":"'..ss..'","FColor":255,"BColor":0,"Type":1,"Time":3,"SendName":"xxx","SendId":"123"}')
    end
end
脚本调用Lua新读取方式
配置文件：格式必须为GB2312(ANSI)
LuaCondList.txt，LuaFuncList.txt，LuaFunc-0.lua，LuaCond-0.lua，文件存放在 Envir\Market_Def 下。
LuaFunc-0.lua 为lua代码文件(功能执行)
LuaCond-0.lua 为lua代码文件(判断条件)
LuaFuncList.txt 调用方法自定义的执行命令(不可与服务端提供的脚本接口重复)
LuaCondList.txt 调用方法自定义的检测命令(不可与服务端提供的脚本接口重复)
执行后的结果传递到脚本中的常量 <$LUARESULT>

[@LUA函数]
#act
addnumber 2000000 403435
sendmsg 6 <$LUARESULT>
LuaFunc-0.lua文件:

function addnumber(actor, aa, bb)
   return aa+ bb
end
LuaFuncList.txt文件：
addnumber

[@LUA判断]
#if
checkbig 10000
#act
sendmsg 6 比1000大
#elseact
sendmsg 6 比1000小
LuaCond-0.lua文件:

function checkbig(actor, aa)
   if tonumber(aa)>1000 then
      return true
   else
      return false
   end
end

LuaFuncList.txt文件：
checkbig
设置颜色发型[!]
人物颜色发型
[@main]
请选择美容项目....\ \
『<名称颜色/@changcolor>』\
『<换 发 型/@ChangHair>』\ \
〖<返回/@main>〗

[@ChangColor]
是不是觉得自己名称的颜色太单调了，换换试试！\ \
『<复原/@Color255>』\
『<蓝色/@Color0>』 『<绿色/@Color1>』 『<黄色/@Color2>』 『<橙色/@Color3>』\
『<土黄/@Color4>』 『<红色/@Color5>』 『<淡兰/@Color6>』 『<淡绿/@Color7>』\ \
〖<返回/@MemberFace>〗 〖<关闭/@exit>〗

[@Color255]
#ACT
CHANGENAMECOLOR 255
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗 〖<关闭/@exit>〗
[@Color0]
#ACT
CHANGENAMECOLOR 252
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗 〖<关闭/@exit>〗
[@Color1]
#ACT
CHANGENAMECOLOR 217
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗 〖<关闭/@exit>〗
[@Color2]
#ACT
CHANGENAMECOLOR 251
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗 〖<关闭/@exit>〗
[@Color3]
#ACT
CHANGENAMECOLOR 253
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗 〖<关闭/@exit>〗

[@Color4]
#ACT
CHANGENAMECOLOR 125
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗

[@Color5]
#ACT
CHANGENAMECOLOR 249
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗
[@Color6]
#ACT
CHANGENAMECOLOR 254
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗
[@Color7]
#ACT
CHANGENAMECOLOR 250
#SAY
呵呵，你的颜色已经改变。\ \
〖<返回/@ChangColor>〗
[@ChangHair]
#IF
gender man
#ACT
goto @ChangHairMan
#ELSEACT
goto @ChangHairWoman
[@ChangHairMan]
想不想来个光头呀，酷呆了！！！\ \
『<光头/@hairman0>』\
『<长头发/@hairman1>』\ \
〖<返回/@MemberFace>〗 〖<关闭/@exit>〗
[@hairman0]
#ACT
HAIRSTYLE 0
#SAY
呵呵，光头是不是很酷呀！！！ \ \
〖<返回/@ChangHairMan>〗
[@hairman1]
#ACT
HAIRSTYLE 1
#SAY
呵呵，你的发型已经改变了... \ \
〖<返回/@ChangHairMan>〗

[@ChangHairWoman]
『<短发型/@hairWoman0>』\
『<长发型/@hairWoman1>』\ \
〖<返回/@MemberFace>〗 〖<关闭/@exit>〗
[@hairWoman0]
#ACT
HAIRSTYLE 0
#SAY
呵呵，你的发型已经改变了... \ \
〖<返回/@ChangHairWoman>〗 〖<关闭/@Exit>〗
[@hairWoman1]
#ACT
HAIRSTYLE 1
#SAY
呵呵，你的发型已经改变了... \ \
〖<返回/@ChangHairWoman>〗 〖<关闭/@Exit>〗
脚本控制一键拾取
脚本控制一键拾取

使用说明:CTRL+F10 用脚本调用保存的时候 不要勾选可见性 如果默认开启勾选可见性即可

开启格式:AUTOPICKITEMBYBTN

关闭格式:STOPAUTOPICKITEMBYBTN

;例子

[@开启]
#IF
#act
AUTOPICKITEMBYBTN
SENDMSG 6 你开启了一键捡取功能


[@关闭]
#IF
#act
STOPAUTOPICKITEMBYBTN
SENDMSG 6 你关闭了一键捡取功能
调整HP或mp的百分比
调整HP(血量)或MP(蓝量)的百分比
命令：AddhpPer 参数1 参数2

参数1:控制符(=,+,-)

参数2：值

例：

#IF
#ACT
AddhpPer + 30
sendmsg 7 你的血增加了30%
批量使用道具
批量使用叠加消耗类型物品(只支持叠加物品)
格式：EatItem 参数1 参数2
参数1：道具名称（支持200、31、2类型）
参数2：使用次数（0或空批量使用 1为使用1次)

使用道具获取唯一ID常量<$CURREATMAKEINDEX>
获取人物身上属性值
增加获取人物身上属性值
格式：GETABILVALUE 参数1 参数2

参数1：属性ID

参数2：存入变量(超过21E用字符串变量接收)

例子：

[@获取属性值]
#IF
#ACT
GETABILVALUE 4 S10
SENDMSG 6 你的属性值为:<$STR(S10)>
通过物品IDX/唯一ID穿戴装备
通过物品IDX/唯一ID穿戴装备
通过物品唯一ID穿戴装备

格式：TAKEONMAKEINDEX 参数1 参数2

参数1：装备位置

参数2：物品唯一ID

例子：

[@唯一ID穿戴装备]
#IF
#ACT
TAKEONMAKEINDEX 1 2610491
通过物品IDX穿戴装备

格式：TAKEONIDX 参数1 参数2

参数1：装备位置

参数2：物品唯一ID

例子：

[@唯一ID穿戴装备]
#IF
#ACT
TAKEONIDX 4 50080
通过字符串增加对应属性值
通过字符串增加对应属性值(参照cfg_equip.xls属性字段)
格式：ADDATTLIST 参数1 参数2 参数3 参数4
参数1：自定义属性组名称
参数2：操作符（+、-、=)
参数3：属性字符串(3#1#100|3#2#100|3#3#10|3#4#10)
参数4：0或为空=计算套装属性增加 1=增加固定值;不计算套装属性(属性加成类无效) 2=全部属性计算完后最后增加属性

清除属性格式：DELATTLIST 参数1
参数1：空=清除所有自定义属性组，否则输入对应的自定义属性组名称

例子：

[@计算套装属性加成]
#IF
#ACT
ADDATTLIST 属性组1 + 3#1#100|3#2#100|3#3#10|3#4#10
;参照ChangeHumAbility使用

[@不计算套装属性]
#IF
#ACT
;参数4为1时，百分比增幅属性无效
ADDATTLIST 属性组2 + 3#1#100|3#2#100|3#3#10|3#4#10 1
;清除例子

[@清除属性组]
#IF
#ACT
DELATTLIST 属性组1
[@最后增加属性]
#act 
ADDATTLIST 加血啊 + 3#1#100 2
sendmsg 5 当前血量增加100点
强制开启沙巴克攻城
强制开启沙巴克攻城
将需要攻城的行会强制加入列表并开启攻城

加入攻城列表
AddToCastleWarListEx 参数1 参数2
参数1：占领名称(例：沙巴克)
参数2：行会名称(*所有行会)

//例子：将需要加入的行会加入列表并配合GM命令开启攻城

#if
#ACT
;开启全部行会攻城
AddToCastleWarListEx 沙巴克 *
GMEXECUTE ForcedWallQuestwar
#if
#ACT
;关闭攻城
GMEXECUTE ForcedWallConQuestwar
GMEXECUTE 参数1
参数1：GM指令根据M2-选项-游戏命令对应设置进行填写
获取指定长度字符串
获取指定长度字符串
LeftStr 参数1 参数2 参数3
参数1：字符串
参数2：长度
参数3：写入变量

//例子

#if
#ACT
mov S$字符串 996引擎
LeftStr <$str(S$字符串)> 3 S$获取字符串
sendmsg 7 当前获取的字符串为[<$str(S$获取字符串)>]！！
隐藏斗笠
隐藏角色全部斗笠
SEThatHIDE 参数1
参数1：0/1 （0=显示，1=隐藏)

//例子：

#if
#ACT
SEThatHIDE 1
sendmsg 7 你的斗笠已经隐藏了(包括时装斗笠)

#if
#ACT
SEThatHIDE 0
sendmsg 7 你的斗笠已经显示了

拾取物品播放动画效果
拾取物品进背包动画效果
;PC端需要自己增加一个空的自定义按钮ID

SETPICKITEMTOBAG 参数1 参数2
参数1：界面id
参数2：按钮ID

//例子：

#if
Equal <$CLIENTFLAG> 2
#ACT
;手机面板按钮
 MOV S$主界面按钮 <Button|id=10000|x=-63|y=-445|mimg=private/main/bottom/1900013011.png|color=255|nimg=private/main/bottom/1900013011.png|link=@背包>
ADDBUTTON 104 5 <$STR(S$主界面按钮)>
;逐一拾取及小精灵同步支持
SETPICKITEMTOBAG 104 10000

#if
Equal <$CLIENTFLAG> 1
#ACT
;PC面板按钮
 MOV S$主界面按钮 <Button|id=10000|x=-63|y=-445|mimg=private/main/bottom/1900013011.png|color=255|nimg=private/main/bottom/1900013011.png|link=@背包>
ADDBUTTON 104 5 <$STR(S$主界面按钮)>
;逐一拾取及小精灵同步支持
SETPICKITEMTOBAG 104 10000
地图增加天气效果
地图增加天气效果
增加天气
SETWEATHEREFFECT 参数1 参数2 参数3 参数4
参数1：地图号
参数2：天气效果(1=黄沙效果 2=花瓣效果 3=下雪效果)
参数3：有效时间(秒)

删除天气
DELWEATHEREFFECT 参数1 参数2
参数1：地图号
参数2：Idx(0=关闭所有效果 1=黄沙效果 2=花瓣效果 3=下雪效果)

//例子：

[@增加黄沙天气]
#if
#act
SETWEATHEREFFECT 3 1 1000
sendmsg 6 盟重省开启黄沙天气有效时间1000秒！

[@删除黄沙天气]
#if
#act
DELWEATHEREFFECT 3 1
sendmsg 6 盟重省的黄沙天气已关闭！
字符串排序
字符串排序
JZSortString 参数1 参数2 参数3 参数4
参数1：字符串
参数2：分隔符
参数3：存入变量
参数4：0/1(0=降序，1=升序)

//例子：
;升序排列

#if
#ACT
MOV S$三号位置 10
MOV S$四号位置 7
MOV S$五号位置 3
MOV S$排序 <$STR(S$三号位置)>|<$STR(S$四号位置)>|<$STR(S$五号位置)>
JZSortString <$STR(S$排序)> | <$STR(S$整理后)> 0
sendmsg 7 <$STR(S$整理后)>
;分割出独立变量
GETVALIDSTRSUPER <$STR(S$整理后)> | S$分割获取
sendmsg 7 <$STR(S$分割获取1)>，<$STR(S$分割获取2)>，<$STR(S$分割获取3)>
例子2：
;降序排列

#IF
#ACT
MOV S$三号位置 14
MOV S$四号位置 5
MOV S$五号位置 8
MOV S$排序 <$STR(S$三号位置)>|<$STR(S$四号位置)>|<$STR(S$五号位置)>
JZSortString <$STR(S$排序)> | <$STR(S$整理后)> 1
sendmsg 7 <$STR(S$整理后)>
;分割出独立变量
GETVALIDSTRSUPER <$STR(S$整理后)> | S$分割获取
sendmsg 7 <$STR(S$分割获取1)>，<$STR(S$分割获取2)>，<$STR(S$分割获取3)>
数学表达式计算(四则运算)
四则运算计算命令
注:/代表除 *代表乘 +代表加 -代表减 %为取余数 ()优先计算括号
FORMULATION

参数		类型
参数一	计算公式	str
参数二	存入变量	number
参数三	0或不填=结果四舍五入，1=丢弃掉小数	number
常量:<$formulation[四则公式]>
范例：<$formulation[(<$STR(U8)>+2)*(2+2)/(1+1)]>

;例子一：

#if
#act
FORMULATION 2/(100+20)*100+100 N$切割值
sendmsg 6 提示:您的切割值为<$STR(N$切割值)>
;例子二：

#if
#act
FORMULATION (10+20%9)%5 N$测试
sendmsg 6 <$STR(N$测试)>
[@运算1]
#if
#act
MOV n$数字100 100
MOV G50 50
MOV I99 10
MOV N80 80
MOV U200 200
MOV p80 80
MOV m100 10
FORMULATION (<$STR(n$数字100)>+<$STR(G50)>)/((<$STR(I99)>+<$STR(N80)>)*<$STR(U200)>*(<$STR(p80)>-12))+<$STR(m100)> N$结果是4
SENDMSG 5 4运算的结果是<$STR(N$结果是4)>
FORMULATION 2/(100+20)*100+100 U249
SENDMSG 5 1运算的结果是<$STR(U249)>
FORMULATION <$STR(N80)>*<$STR(U200)> N$结果是
SENDMSG 5 2变量相乘运算的结果是<$STR(N$结果是)>
如果运算符号书写错误 返回-1
吸怪功能
吸怪功能
说明: 吸引指定范围内的怪物对自己攻击

格式: monmove 参数1 参数2 参数3 参数4 参数5 参数6
参数1：最大范围
参数2：最小范围
参数3：怪物等级，留空0 则可以嘲讽\吸引所以级别怪物
参数4：0=不包含玩家 1=包括玩家在内
参数5：0=怪物漂移到人物身边 1=怪物瞬移到目前人物坐标 2=怪物瞬移到目前人物面前
参数6：0=无限制，1=怪物/人物攻击目标不归属自己的不可被吸

//例子：

[@main]
#IF
#ACT
monmove 10 2 0 0 2 1
人物显示一个放大的虚影
人物显示一个放大的虚影
格式：SHOWPHANTOM 透明度值越小越透明(0~255) 显示时间(秒)
例子：

[@MAIN]
#IF
#ACT
SHOWPHANTOM 255 10
SENDMSG 6 人物放大透明度255,10秒后恢复正常
全服提问
全服提问
GMEXECUTE 参数1 参数2 参数3
参数1:关联M2—选项—游戏命令设置—管理命令—StartQuest
参数2:触发QM标签
参数3:0=单个触发 1=触发多个

示例说明1：

#ACT
GMEXECUTE 开始提问 @XXX1
示例说明2：同时调用时只会调用XXX3

#ACT
GMEXECUTE 开始提问 @XXX1 
GMEXECUTE 开始提问 @XXX2
GMEXECUTE 开始提问 @XXX3
示例说明3：连续读取xxx1，xxx2，xxx3

#ACT
GMEXECUTE 开始提问 @XXX1 1
GMEXECUTE 开始提问 @XXX2 1
GMEXECUTE 开始提问 @XXX3 1
前端勾选面板控制命令
前端勾选面板控制命令
CLIENTSWITCH 参数1 参数2
参数1： 0-允许组队，1-允许添加好友，2-允许交易，3-允许挑战，4-允许查看，5-允许添加为行会成员
参数2： 1-允许(勾选)，0-不允许(不勾选)

[@允许勾选]
#act
CLIENTSWITCH 0 1
CLIENTSWITCH 1 1
CLIENTSWITCH 2 1
CLIENTSWITCH 3 1
CLIENTSWITCH 4 1
CLIENTSWITCH 5 1
sendmsg 9 全部勾选


[@取消勾选]
#act
CLIENTSWITCH 0 0
CLIENTSWITCH 1 0
CLIENTSWITCH 2 0
CLIENTSWITCH 3 0
CLIENTSWITCH 4 0
CLIENTSWITCH 5 0
sendmsg 9 全部取消勾选
获取当前地图BOSS状态
获取当前地图BOSS状态
MapBoss 参数1 参数2 参数3 参数4
参数1： 地图编号
参数2： 怪物名称，*表示所有怪物
参数3： 怪物名字格式，0-默认名称，带数字，1-显示名称，去掉名字末尾的数字
参数4： 结果存入的变量名（字符串变量）

结果存入:
字符串格式，多个怪物用&符号分隔
怪物名称#剩余HP百分比#归属玩家名#剩余刷新时间（秒，存在的怪物刷新时间为0）
例如: 白野猪#90#玩家1#0&黑野猪#0##300
表示白野猪剩余90%HP,归属啊玩家1,已刷新, 黑野猪,0血,无归属,300秒后刷新
*刷怪表cfg_mongen.xls按死亡计时字段和显示刷怪时间字段要填1

范例:

[@获取当前地图BOSS状态]
#if
#act
MapBoss 3 大僵尸 1 S2
SendMsg 5 地图信息:<$STR(S2)>
怪物掉落前必爆物品命令
怪物掉落前必爆物品命令
设置方法 AddMonDrop 物品名称 ,多个物品用 | 分隔

范例:

[@Attack]
#if
EQUAL <$CURRRTARGETNAME> 鸡
#act
AddMonDrop 屠龙|木剑
SENDMSG 5 杀鸡必爆屠龙和木剑
部位万分比属性加成到人物
部位万分比属性加成到人物
SETEQUIPADDVALUE 部位(装备位置) 控制符(<>=) 倍数(万分比)
GETEQUIPADDVALUE 部位(装备位置) 变量(倍数存入到变量)

[@设置部位属性]
#ACT
SETEQUIPADDVALUE 0 + 15000
sendmsg 6 衣服的基础属性1.5倍增加到人物上！


[@获取部位属性倍数]
#ACT
GETEQUIPADDVALUE 0 S1
SendMsg 6 获取衣服属性加成倍数是：<$str(S1)>
行会建设相关
行会建设相关
说明:(建筑度，人气度，安定度，繁荣度）

修改行会建筑度:
格式： GUILDBUILDPOINT 控制符（+-=）数字
修改行会人气度:
格式： GUILDAURAEPOINT控制符（+-=）数字

修改行会安定度:
格式： GUILDSTABILITYPOINT控制符（+-=）数字

修改行会繁荣度:
格式：GUILDFLOURISHPOINT控制符（+-=）数字

检测行会建筑度：
格式： CHECKGUILDBUILDPOINT 控制符（<>=）数字

检测行会行会人气度:
格式： CHECKGUILDAURAEPOINT 控制符（<>=）数字

检测行会安定度:
格式： CHECKGUILDSTABILITYPOINT 控制符（<>=）数字

检测行会繁荣度：
格式: CHECKGUILDFLOURISHPOINT 控制符（<>=）数字

变量：
<$GUILDBUILDPOINT> 行会建筑度
<$GUILDAURAEPOINT> 行会人气度
<$GUILDSTABILITYPOINT> 行会安定度
<$GUILDFLOURISHPOINT> 行会繁荣度
移动指定坐标的怪物到新的位置
移动指定坐标的怪物到新的位置
MoveMonToPos 参数1 参数2 参数3 参数4 参数5 参数6
参数1：怪物名字
参数2：地图编号
参数3：老坐标X
参数4：老坐标Y
参数5：新坐标X:
参数6：新坐标Y

//例子:

#IF
CheckRangeMonCountEx K004 魔王弓箭手 51 43 5 > 0
#ACT
MoveMonToPos 魔王弓箭手 K004 51 43 48 47

改变技能特效
改变技能特效
SETMAGICSKILLEFFT 参数1 参数2 参数3
参数1：技能名称
参数2：cfg_skill_present.xls表id(ID=0时，为关闭)
参数3：持续性ID(魔法盾BUFF表id/火墙特效id/-其他的技能无效-)

[@改变技能外显]
#act
SETMAGICSKILLEFFT 雷电术 33
sendmsg 6 雷电术改变成冰咆哮特效了！

[@改变技能魔法盾]
#act
SETMAGICSKILLEFFT 魔法盾 50 14
sendmsg 6 魔法盾技能特效改变成skill表ID50，播放在人物身上持续特效的改变成buffID14
[@改变技能火墙]
#act
SETMAGICSKILLEFFT 火墙 50 10086
sendmsg 6 火墙技能特效改变成skill表ID50，播放在地图上的持续特效的改变成特效ID10086



[@关闭技能特效]
#act
SETMAGICSKILLEFFT 雷电术 0
sendmsg 6 改变特效的雷电术已被恢复原始特效！

设置当前怪物标记内容
设置当前怪物标记内容
SETACTORFLAG 参数1
参数1：变量（<$str(S$设置标记数据)>）

获取标记内容常量“<$ACTORFLAG>”

//示例：

[@Attack]
#if
CHECKCURRTARGETRACE = 1
#ACT
mov S$设置标记数据 <$username>|测试
SETACTORFLAG <$str(S$设置标记数据)>


#if
CHECKCURRTARGETRACE = 1
#ACT
sendmsg 7 当前怪物标记内容为“<$ACTORFLAG>”
修改行会职位
修改行会职位命令
功能：修改行会职位命令
命令：SETRANKSGUILD 参数1
参数1：职位名称（M2-功能设置-其他设置-行会设置）对应的封号名称

;//示例

[@main]
#if
#ACT
MOV S$成员名称 电饭锅
<$ChiefName>.SETRANKSGUILD 行会成员
<$str(S$成员名称)>.SETRANKSGUILD 会长
sendmsg 7 [<$str(S$成员名称)>]成为了会长，[<$str(S$成员名称)>]变更为行会成员
时间戳转换月日年时分秒
时间戳转换月日年时分秒
;格式：UNIXTOSTR 时间戳 变量1 变量2

[@MAIN]
#if
#act
UNIXTOSTR 1669705167 S1 S2
sendmsg 6 <$str(S1)>   //获取到的变量格式为：2022/11/29 14:59:27
sendmsg 6 <$str(S2)>   //获取到的变量格式为：2022-11-29-14-59-27
自定义变量排序存入文本
定义变量按变量值大小排序
;自定义变量按变量值大小排序，并把排序后变量值对应的人物名存放到指定列表文件中(制作排行榜用)
SortVarToList 参数1 参数2 参数3 参数4 参数5
参数1：自定义变量名
参数2：自定义变量文件路径
参数3：排序后列表的保存路径
参数4：0/1(0=升序，1=降序)
参数5：0/1(0=只保存人物名,1=人物名 变量值)

例子：

[@test2]
#if
#act
SortVarToList LJSQZS ..\QuestDiary\数据文件\Test.txt ..\QuestDiary\数据文件\排序的文件.txt 0 1
break
;排序人物自定义变量.

SortHumVarToListEx 参数1 参数2 参数3 参数4 参数5
参数1：变量名
参数2：变量路径
参数3：0/1(0=升序,1=降序)
参数4：保存路径
参数5：0/1(0=只保存人物名,1=人物名 变量值)
//例子升序排序人物变量QQQQ:

[@main]
#IF
#ACT
SortHumVarToListEx QQQQ ..\QuestDiary\测试.txt 0 ..\QuestDiary\测试A.txt 0
升序排序人物变量QQQQ,不保存人物变量:

[@main]
#IF
#ACT
SortHumVarToListEx QQQQ ..\QuestDiary\测试.txt 0 ..\QuestDiary\测试A.txt 1
装备批量增加附加属性命令
装备批量增加附加属性命令
*说明:不支持获取极品属性与自定义属性的值,只支持装备表里填的基础属性和SETADDNEWABIL命令增加的附加属性
SETADDNEWABIL

参数		类型
参数一	装备位置	number
参数二	运算符(+,-,=)	str
参数三	属性组(3#3#4)	str
例子：

[@附加属性]
;身上武器增加附加属性
#IF
#ACT
SETADDNEWABIL 1 = 3#3#2|3#4#10|3#4#2|3#5#10|3#23#2|3#74#10
获取人物身上装备属性值命令
*说明:不支持获取极品属性与自定义属性的值,只支持装备表里填的基础属性和SETADDNEWABIL命令增加的附加属性
GETITEMATTIDVALUE

参数		类型
参数一	（1，装备表里基础数据 2，附加属性）	number
参数二	属性ID	number
参数三	装备位置（支持-1）	number
参数三	保存变量	str
范例：

[@获取身上装备属性]
#if
#act
GETITEMATTIDVALUE 1 3 1 N1
GETITEMATTIDVALUE 1 4 1 N2
SENDMSG 5 武器攻击上限是<$STR(N1)>，下限是<$STR(N2)>
GETITEMATTIDVALUE 1 201 1 N3
GETITEMATTIDVALUE 1 30 1 N4
SENDMSG 5 武器201属性值是<$STR(N3)>，30体力加成值是<$STR(N4)>

GETITEMATTIDVALUE 2 3 1 N11
GETITEMATTIDVALUE 2 4 1 N22
SENDMSG 6 武器附加攻击上限是<$STR(N11)>，下限是<$STR(N22)>
GETITEMATTIDVALUE 2 74 1 N33
GETITEMATTIDVALUE 2 23 1 N44
SENDMSG 6 武器附加74属性值是<$STR(N33)>，24暴击抵抗值是<$STR(N44)>
当前地图自动挖矿命令
当前地图自动挖矿命令
格式：AUTOPILESTONEXY 参数1 参数2
参数1：坐标X
参数2：坐标Y

例子：

[@挖矿命令]
#IF
#ACT
Mapmove D401  52 156
AUTOPILESTONEXY 54 153
sendmsg 5 玩家携带鹤嘴锄自动挖矿去了
召唤自己分身命令
召唤自己分身命令
功能：召唤自己分身
命令：RecallSelf 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8
参数1:分身有效时间(秒)
参数2:数量
参数3:继承人物属性百分比
参数4:分身颜色(0-255;0不改变颜色)
参数5:改变分身衣服外观(0或空为不改变)
参数6:改变分身武器外观(0或空为不改变)
参数7:改变分身衣服外观特效(0或空为不改变)
参数8:改变分身武器外观特效(0或空为不改变)

示列：

 [@召唤自己分身]
 #IF
 #ACT
 RecallSelf 60 3 1000 0 6 24 0 0
 sendmsg 6 召唤3个分身帮助自己作战1分钟.继承人物全部属性1000%（6天魔神甲 24裁决）
杀死自己分身命令
格式：KILLCOPYSELF

例子：

[@杀死分身]
#act
KILLCOPYSELF
sendmsg 6 杀死自己的分身！
检测唯一ID装备是否穿戴命令
检测唯一ID装备是否穿戴命令
格式：CHECKMAKEINDEXBYBODY 参数1
参数1：唯一ID

//例子：

[@main]
#if
CHECKMAKEINDEXBYBODY <$USEITEM[0]>
#act
sendmsg 6 穿戴了唯一ID：<$USEITEM[0]>
#elseact
sendmsg 6 没有穿戴
穿人穿怪
穿人穿怪
人物格式: THROUGHHUM 参数1 参数2 参数3
英雄格式: H.THROUGHHUM 参数1 参数2 参数3

人物穿怪
THROUGHHUM

参数		类型
参数一	0=恢复，1=穿人，2=穿怪，3=穿人穿怪	number
参数二	时间(秒)	number
参数三	对象 (0当前人物 1自己宝宝)	number
英雄穿怪
H.THROUGHHUM

参数		类型
参数一	0=恢复，1=穿人，2=穿怪，3=穿人穿怪	number
参数二	时间(秒)	number
参数三	对象 (0当前人物 1自己宝宝)	number
//;例子

[@MAIN]
#IF
#ACT
ThroughHum 3 60 0
SendMsg 5 人物60秒之内可随意穿人穿怪.
清掉地图某范围的怪物
清掉地图某范围的怪物
KillMapMon

参数		类型
参数一	地图名	str
参数二	坐标X	number
参数三	坐标Y	number
参数四	范围	number
参数五	怪物名(*表示不判断名称)	str
参数六	是否爆物品(0：不爆，1：爆)	number
参数七	是否清尸体(0或空:不清; 1:清)	number
示列：
[@mail]

#ACT
KillMapMon 3 333 333 10 * 0
SENDMSG 6 地图3，坐标333,333范围10以内怪物被成功清理，不爆物品
获取当前地图怪物状态命令
获取当前地图怪物状态命令
mapBossinfo

参数		类型
参数一	地图编号	number
参数二	怪物名称，*表示所有怪物	str
参数三	怪物名字格式，0=默认名称带数字，1=显示名称去掉名字末尾的数字	number
参数三	结果存入的变量名（字符串变量）	str
参数三	填空或者0表示只获取表格里刷的怪，填1表示包含表格和脚本命令刷的	number
结果存入:
字符串格式，多个怪物用&符号分隔
怪物名称#剩余HP百分比#剩余刷新时间（单位秒，存在的怪物刷新时间为0）#当前X坐标#当前Y坐标#归属玩家名字(如果没有归属则获取为“无”)
例如: 白野猪#90#0#玩家1&黑野猪#0#300#
表示白野猪剩余90%血,已刷新, 归属啊玩家1
黑野猪,0血,300秒后刷新，归属无,

*刷怪表cfg_mongen.xls 第7列第10列字段必须填1，（脚本命令刷的怪可以不用填），老的bossmap命令第7列必须填1 ，第10列可以不填
脚本命令刷的怪 剩余刷新时间都为0，

范例:

[@获取当前地图怪物状态]
#if
#act
MapBossinfo 3 散财猪 0 s2 1
sendmsg 6 获取的是[<$STR(s1)>]
sendmsg 6 获取的是[<$STR(s2)>]
开启关闭地图参数命令
开启关闭地图参数命令
SetMapMode

参数		类型
参数一	地图编号	str
参数二	地图参数	str
参数三	填空表示关闭此地图参数，填1或其它表示开启此地图参数，填其它表示地图参数里的参数	number
参数三	地图参数里的参数	number
*1 重启M2后命令无效，2.带参数的地图配置仅支持一部分，不是所有的都支持！

[@开启地图参数]
#act
SetMapMode 3 INCHP 1 100
SENDMSG 5 设置3号地图全局每秒加100点血，
SENDMSG 6 3表示地图编号，INCHP表示地图参数，1表示INCHP里的参数，100表示INCHP里的参数

SetMapMode 3 NORECALLHERO 1
SENDMSG 5 设置3号地图全局禁止召唤英雄

SetMapMode 3 PETNOATTACKHUMAN 1
SENDMSG 5 设置3号地图全局宠物不攻击人物


[@关闭地图参数]
#act
SetMapMode 3 INCHP
SENDMSG 5 关闭3号地图参数INCHP

SetMapMode 3 NORECALLHERO 
SENDMSG 5 设置3号地图全局禁止召唤英雄

SetMapMode 3 PETNOATTACKHUMAN 
SENDMSG 5 设置3号地图全局宠物不攻击人物
获取当前地图行会成员数量
获取当前地图行会成员数量
MaphanghcyGuild

参数		类型
参数一	地图名称	str
参数二	行会名字或(等于未加入行会人物)	str
参数三	保存变量	str
例子:

[@Main]
#IF
#ACT
MaphanghcyGuild 3 <$GUILDNAME> N0
sendmsg 5 盟重省当前<$GUILDNAME>行会成员数量:<$STR(N0)>人
时间戳转北京时间
时间戳转北京时间
UNIXTOSTREX

参数		类型
参数一	时间戳	str
参数二	保存变量	str
参数三	保存变量	str
例子:

[@Main]
#act
UNIXTOSTREX <$UTCNOW8> S1 S2
sendmsg 6 时间戳转北京时间<$str(S1)> 
sendmsg 6 时间戳转北京时间<$str(S2)>
批量设定绑定规则
批量设定绑定规则
SETALLITEMSBIND

参数		类型
参数一	1=禁止扔
2=禁止交易
4=禁止存
8=禁止修
16=禁止出售
32=禁止爆出
64=丢弃消失
128=死亡必爆(死亡爆出来后，该属性就会删除，在捡起来戴上，就没有死亡必爆了)
256=禁止摆摊或上架拍卖行]	Num
//示例：

[@main]
#IF
EQUAL U1 1
#act
;设定禁止扔、禁止交易、禁止存规则（1+2+4）
SETALLITEMSBIND 7
#elseact
;取消所有绑定状态设置为0即可
SETALLITEMSBIND 0
新方式给装备设置绑定状态
新方式给装备设置绑定状态
SETITEMBINDSTATE

参数		类型
参数一	装备位置(0~12,-1时为OK框中物品)	Num
参数二	1=禁止扔
2=禁止交易
4=禁止存
8=禁止修
16=禁止出售
32=禁止爆出
64=丢弃消失
128=死亡必爆(死亡爆出来后，该属性就会删除，在捡起来戴上，就没有死亡必爆了)
256=禁止摆摊或上架拍卖行	Num
[@main]
#IF
#act
;设定衣服禁止扔、禁止交易、禁止存规则（1+2+4）
SETITEMBINDSTATE 0 7
#elseact
;取消衣服绑定状态设置为0即可
SETITEMBINDSTATE 0
检测背包是否存在当前IDX物品
检测背包是否存在当前IDX物品
CHECKBAGITEMIDX

参数		类型
参数一	物品IDX	Num
参数二	数量	Num
;例子:

[@main]
#if
CHECKBAGITEMIDX 50015 1
#act
sendmsg 9  背包有IDX50015的道具
`
检测身上是否存在当前IDX物品
CHECKITEMIDX

参数		类型
参数一	物品IDX	Num
参数二	数量	Num
CHECKITEMIDX  物品IDX 数量
;例子:
[@main]
#if
CHECKITEMIDX 50015 1
#act
sendmsg 9  身上有IDX50015的道具
删除身上唯一ID物品
删除身上唯一ID物品
DELBODYBYMAKEINDEX

参数		类型
参数一	物品唯一ID
(,逗号串联可以一起删除，串联起来的必须同时拥有否则无法删除)	Num
参数二	返回变量值(大于0 代表绑定)	str
参数三	返回变量值(大于0 代表删除失败)	str
//示例：

[@main]
#IF
#act
;删除身上唯一ID物品(衣服、武器)
DELBODYBYMAKEINDEX <$DRESSID>,<$WEAPONID>
设置足迹特效
设置足迹特效
SetMoveEff

参数		类型
参数一	特效ID	Num
[@设置足迹]
#if
#act
SetMoveEff 256
SENDMSG 5 添加足迹脚印成功！
行会战宣战命令
行会战宣战命令
SETGUILDWAR

参数		类型
参数一	宣战行会名字	str
参数二	敌对行会名字	str
参数三	时间分钟	num
例子:

[@设置行会宣战]
#ACT
SETGUILDWAR 红方 蓝方 30
清理沙巴克归属
清理沙巴克归属
;例子

[@清理]
#IF
#ACT
RESETCASTLE
sendmsg 0 沙巴克归属已清理
BREAK
定义变量按变量值大小排序
定义变量按变量值大小排序
SortVarToList自定义变量按变量值大小排序，并把排序后变量值对应的人物名存放到指定列表文件中(制作排行榜用)

参数		类型
参数一	自定义变量名	str
参数二	自定义变量文件路径	str
参数三	排序后列表的保存路径	str
参数四	0/1(0=升序，1=降序)	num
参数五	0/1(0=只保存人物名,1=人物名 变量值)	num
例子:

[@test2]
#if
#act
SortVarToList LJSQZS ..\QuestDiary\数据文件\Test.txt ..\QuestDiary\数据文件\排序的文件.txt 0 1
break
排序人物自定义变量
SortHumVarToListEx自定义变量按变量值大小排序，并把排序后变量值对应的人物名存放到指定列表文件中(制作排行榜用)

参数		类型
参数一	变量名	str
参数二	变量路径	str
参数三	排序后列表的保存路径	str
参数四	保存路径	str
参数五	0/1(0=只保存人物名,1=人物名 变量值)	num
//例子升序排序人物变量QQQQ:

[@main]
#IF
#ACT
SortHumVarToListEx QQQQ ..\QuestDiary\测试.txt 0 ..\QuestDiary\测试A.txt 0
升序排序人物变量QQQQ,不保存人物变量:

[@main]
#IF
#ACT
SortHumVarToListEx QQQQ ..\QuestDiary\测试.txt 0 ..\QuestDiary\测试A.txt 1
指定人物身上掉落装备
指定人物身上掉落装备
HumanDropUseItem功能：指定人物身上掉落装备

参数		类型
参数一	装备位置
-1表示随机位置
0~120为指定装备位置
0~16 身上物品
17~18 时装
19~30 十二生肖	num
参数二	爆出物品后记录物品名字符串变量	str
参数三	1=禁止扔
2=禁止交易
4=禁止存 8=禁止修
16=禁止出售
32=禁止爆出
64=丢弃消失
128=死亡必爆(死亡爆出来后，该属性就会删除，在捡起来戴上，就没有死亡必爆了)
256=禁止摆摊或上架拍卖行	Num
示例：

[@killplay]
#IF
#ACT
HumanDropUseItem -1 S0
sendmsg 6 你杀人了，指定爆出对方身上装备：<$str(s0)>一件
字符全匹配删除命令
SETVARDECSTRBYMOD字符全匹配删除命令

参数		类型
参数一	原字符	str
参数二	需要删除的字符	str
参数三	分割符号	str
[@删除指定内容]
#act
MOV S1 物伤减免提升20%|魔伤减免提升20%|物伤减免提升20%\魔伤减免提升20%|
SETVARDECSTRBYMOD <$str(S1)> 物伤减免提升20% S1 |
SENDMSG 7 测试<$str(S1)>
;此命令不区分大小写
从文本里随机获取一组不相同的字符命令
GetRandomTexts从文本里随机获取一组不相同的字符命令

参数		类型
参数一	文件路径	str
参数二	获取数量	num
参数三	保存变量(不输入括号的变量，非自定义变量，如:S1)	str
参数四	保存实际获取数量的变量	str
参数五	是否是绝对路径（最后加个参数 1为绝对路径，，0或者留空为默认的相对路径)	num
[@Main]
#IF
#ACT
GetRandomTexts ..\QuestDiary\测试.txt 10 S1 N1
SENDMSG 6 在“测试.txt”文件里，随机获取10个不相同的字符，保存在变量S1~S10或S$变量1~999里面，实际获取到字符数量为:<$STR(N1)>或N$数量
SENDMSG 6 S1=<$STR(S1)>
SENDMSG 6 S2=<$STR(S2)>
SENDMSG 6 S3=<$STR(S3)>
SENDMSG 6 S4=<$STR(S4)>
SENDMSG 6 S5=<$STR(S5)>
SENDMSG 6 S6=<$STR(S6)>
SENDMSG 6 S7=<$STR(S7)>
SENDMSG 6 S8=<$STR(S8)>
SENDMSG 6 S9=<$STR(S9)>
SENDMSG 6 S10=<$STR(S10)>
;如果文本中只有9行字符,S10则为空,实际获取字符数量为:9
命令释放buff表状态
TestStatus命令释放buff表状态

参数	解释	类型
参数一	buffID	num
参数二	时间	num
参数三	参数2不等于0时候 提示时间 【只支持官方buff状态】	num
#ACT
Gmexecute TestStatus 11 10 1
sendmsg 5 你的魔法盾10秒后消失
检测获取地图NPC坐标命令
检测获取地图NPC坐标命令
FindNpcPoint命令释放buff表状态

参数	解释	类型
参数一	地图名	str
参数二	NPC名称	str
参数三	X坐标变量	num
参数四	Y坐标变量	num
注：在ACT下面执行将会报错,需要在IF下面
说明：如果同一地图拥有相同名称的NPC，只会获取第一个找到的NPC，支持自定义NPC获取

[@测试]
#if
FindNpcPoint 3 盟重老兵 N1 N2
#act
SendMsg 0 盟重省中npc盟重老兵的坐标为<$STR(N1)>--<$STR(N2)>-
获取IP地址下所有的在线角色名称列表
获取IP地址下所有的在线角色名称列表
格式:getplaylistbyip 参数1 参数2 参数3
参数1=IP
参数2=保存变量名字（变量保存内容是此ip下在线玩家名字，多个名字用，号分割）
参数3=0 取出的名字总长度限制1000个字符内 ，=1不限制长度（本地测试，IP在M2-查看-在线人数-登陆IP列里）

[@获取角色名称列表]
#ACT
getplaylistbyip <$IPADDR> s22 1
SENDMSG  0 此IP的在线角色名字是<$STR(s22)>
取消上次关联命令
格式:CLEARCURRBOXID //防止关联后，道具自动出现在其它OK框

[@PickUpItemEx] 
#ACT
LINKPICKUPITEM
CLEARCURRBOXID
CHANGEITEMNAMECOLOR -1 253
UpDateBoxItem -1
break
设置等级锁命令
格式:setlocklevel 参数1
参数1: 1=锁定等级，0=解除锁定(设置后经验会累加但等级不提升，解除锁定后可以升级)
范例：

#if
checklevel 44
#act
setlocklevel 1
SENDMSG 5 45级后经验累加，但等级不提升
黑夜模式下人物范围亮度
格式:setcandlevalue 参数1
参数1:亮度格子数，-1=表示清除
范例：

#if
CHECKITEMW 火把 1
#act
setcandlevalue 6
盒子称号功能
盒子称号
盒子常量：
<$BOXTILE> 称号ID 1-9 称号特效ID5100-5108
<$BOXTILEOPEN> 盒子称号是否开启 0=未开启 1=已开启
<$BOXLOGIN> 盒子登录状态 0=非盒子登录 1=盒子登录

称号属性常量：
<$BOXTILEADVVALUE1~5> 称号属性值1~5
<$BOXTILEADVDESC1~5> 称号属性描述1~5

取礼包内容常量：
1、每日礼包取值
<$ARRGIFTITEMNAME[1,0~9]>每日礼包1~9物品名字
<$ARRGIFTITEMIDX[1,0~9]>每日礼包1~9物品IDX
<$ARRGIFTITECOUNT[1,0~9]>每日礼包1~9物品数量

POSTGIFTTYPE 1 发送每日礼包领取请求 参数1 = 1 为每日礼包请求

2、超级礼包取值：
<$ARRGIFTITEMNAME[3,0~9]>超级礼包1~9物品名字
<$ARRGIFTITEMIDX[3,0~9]>超级礼包1~9物品IDX
<$ARRGIFTITECOUNT[3,0~9]>超级礼包1~9物品数量

POSTGIFTTYPE 3 参数2 发送超级礼包领取请求 参数1 = 3 为超级礼包请求 参数2=验证码串
SENDBOXTYPE 参数1 上报后台下载发起界面 参数1 = 发起界面ID 天天省钱按钮=7100 称号界面=7101 每日礼包界面=7102 超级礼包界面=7103

触发说明：
[@GiftStatusOk]礼包领取成功触发
[@GiftStatusFail]礼包领取失败触发
<$USERGIFTSTATUS>失败返回状态常量
[@BOXTILECLOSE]称号下架触发
[@REBOXTILE]断线重连触发

盒子称号位置错乱解决办法:
顶戴资源透明边过大与SetIcon命令X坐标Y坐标非默认
适配时都会导致盒子称号位置错乱(根据透明边与命令坐标适配)
1.重新打包顶戴称号素材,打包时切割透明边
2.使用资源调整工具把顶戴坐标全部调整到正确位置
3.脚本SetIcon命令X坐标Y坐标还原默认0坐标
注:盒子称号顶戴X坐标Y坐标为默认不能修改
商城物品添加绑定功能
商城物品添加绑定功能
商城表：cfg_store.xls 第14列 增加BindRules字段

//;商城物品绑定功能规则:

1.禁止扔 2.禁止交易 4.禁止存 8.禁止修 16.禁止出售 32.禁止爆出 64.丢弃消失128.死亡必爆 256.禁止拍卖 512.禁止挑战

设置方法：

单个规则填编号，多个规则填每个规则编号相加的结果

例如：设置禁止扔、禁止交易 BindRules字段填3 禁止出售、禁止爆出BindRules字段填48
游戏盒子礼包相关
礼包相关配置：
!Setup.txt文件:

Gift_DomainName=http://www.xqhuyu.com
Gift_Key=7PZJImoeAE5Dnjb6pCYu8Ja5Buhb2urL
Gift_PathDocument0=/api/GameApi/getGiftList
Gift_PathDocument1=/api/GameApi/sendGift
;<$ARRGIFTITEMIDX[X,X]> 获取礼包IDX
;<$ARRGIFTITEMNAME[X,X]> 获取礼包名称
;<$ARRGIFTITECOUNT[X,X]> 获取礼包数量

第一个X=礼包类型 (1=登录礼包 3=礼包码)
第二个X=礼包物品0~99

QF触发：

[@GiftStatusOk]
#if
#act
SendMsg 6 成功了

[@GiftStatusFail]
#If
#Act
SendMsg 6 失败了
NPC脚本命令:

<重载礼包/@重载礼包> <领取礼包/@领取礼包> <领取状态/@领取状态> <获取礼包物品/@获取礼包物品>

[@领取状态]
#IF
#ACT
获取领取礼包的状态: 0=从未请求过领取 1=请求发起等待中 2=领取成功 3=领取失败 4=发生错误收到的返回为空 5=收到信息为空 6=已领取过该礼包 7=对不起礼包码填写错误 8=无法使用该礼包码 9=未从盒子登录，无法领取该礼包 10=账号不存在 11= 对不起，小号无法领取游戏礼包< /FONT>
SendMsg 6 <$USERGIFTSTATUS>

[@获取礼包物品]
#IF
#ACT
sendmsg6类型1第一个礼包IDX=;<$ARRGIFTITEMIDX[1,0]>,礼包名称=;<$ARRGIFTITEMNAME[1,0]>,礼包数量=;<$ARRGIFTITECOUNT[0,0]>
sendmsg6类型1第二个礼包IDX=;<$ARRGIFTITEMIDX[1,1]>,礼包名称=;<$ARRGIFTITEMNAME[1,1]>,礼包数量=;<$ARRGIFTITECOUNT[0,1]>
sendmsg6类型1第三个礼包IDX=;<$ARRGIFTITEMIDX[1,2]>,礼包名称=;<$ARRGIFTITEMNAME[1,2]>,礼包数量=;<$ARRGIFTITECOUNT[0,2]>

sendmsg6类型2第一个个礼包IDX=;<$ARRGIFTITEMIDX[3,0]>,礼包名称=;<$ARRGIFTITEMNAME[3,0]>,礼包数量=;<$ARRGIFTITECOUNT[3,0]>
sendmsg6类型2第二个个礼包IDX=;<$ARRGIFTITEMIDX[3,1]>,礼包名称=;<$ARRGIFTITEMNAME[3,1]>,礼包数量=;<$ARRGIFTITECOUNT[3,1]>
sendmsg6类型2第三个个礼包IDX=;<$ARRGIFTITEMIDX[3,2]>,礼包名称=;<$ARRGIFTITEMNAME[3,2]>,礼包数量=;<$ARRGIFTITECOUNT[3,2]>

[@重载礼包]
#IF
#ACT
;REGETGIFTLIST 重新加载礼包:无参数
REGETGIFTLIST

[@领取礼包]
#IF
#ACT
;POSTGIFTTYPE 获取礼包: 参数1=类型整型 参数2= 礼包码字符(参数1等于3时才生效)< /FONT>
POSTGIFTTYPE 1 礼包码

多货币关联使用功能
多货币关联使用功能

表：cfg_item.xls表

设置方法：Reserved字段 货币组分类(数字)#优先扣除顺序 如：22#1



图介绍：22#3 22#1 22#2 22=这3个货币是一个类别的 后面的1 2 3 代表扣除的顺序 数字越小越优先扣除

检测多货币关联格式：CheckBindMoney 货币名称 检测符(> < =) 数量
获取多货币数量格式：GetBindMoney 货币名称 存入变量
扣除多货币数量格式：ChangeBindMoney 货币名称 数量
显示多货币常量格式:$STM(MONEY_4,5)
说明：多货币只支持扣除，不支持增加，如果要增加请用其他命令 如：GAMEGOLD MONEY

[@扣除关联货币]
#IF
#ACT
ChangeBindMoney 元宝 300
SENDMSG 6 你扣除了和元宝关联的货币300个

[@获取多货币]
#IF
#ACT
GetBindMoney 元宝 S1
SENDMSG 6 你当前关联元宝的货币有:<$STR(S1)>个。


[@多货币]
#IF
CheckBindMoney 元宝 > 300
#ACT
SENDMSG 6 你的元宝关联货币足够
#ELSEACT
SENDMSG 6 你的元宝关联货币不足够
[多货币面板关联显示]
<Text|x=225.0|y=264.0|color=255|submitInput=2|size=18|text=$STM(MONEY_4,5)|link=@执行>

复活间隔和复活传送设置
复活间隔设置
脚本初始化
脚本初始化
格式：[@Startup]

说明：
登陆脚本QManage.txt
当M2启动后[@Startup]下的脚本会自动加载一次，而且只加载一次。
适用于全局变量读取。

示例：

[@Startup]
#IF
#ACT
INC G35 20
所有技能自定义威力计算公式
所有技能自定义威力计算公式
设置方法技能表 37列字段formula字段填写格式说明:

变量、常量均按照脚本格式书写，即用<>包围
保留字：<SKILLLV>——技能等级
保留字：<RAN>——0-1之间的随机小数，与幸运有关,运九随机<RAN>值=1,诅咒9随机<RAN>值=0
例如 <RAN>*300 表示在300内摇点,幸运9则必摇到300

范例1 直接填数值: 10000
范例2 直接填四则运算公式:(55*10000+50+9*9+4*300)*2
范例3 四则运算公式内套变量:<$Str(N$KK)>*10000+50+(<$HIT>*9+<RAN>*300)*<SkillLV>+<$Str(U12)>
装备掉落组设置
装备掉落组设置（item.xls 200类道具包配置）

StdMode=200物品，Shape=1为自动打开31类型物品，0为不打开

Anicount=触发QF字段

effectParam：宝箱道具ID#数量#权重#性别#职业#按开服天数开始掉落#按开服天数结束掉落

物品内分隔
; 前后的物品都会开到

| 前后的物品根据权重随机，随机的概率是当前物品权重/所有物品权重之和

性别 0是男 1是女 2是全部

职业 0是战士，1是法师，2是道士

30304#4#100;30402#4#100 这个表示30304这个物品会掉四个，303402这个物品也会掉4个

30304#4#100|30402#4#200 这个表示会在30304与30402这两种物品中随机掉落一个，其中掉30304的概率为100/(100+200)

30304#4#100|30402#4#200;30401#1# 这个表示开出2种物品，其中30401是必得

0#1#600|110107#1#400 这个表示0表示为空，随机到0时不会给任何东西

ANICOUNT字段例子:(非自动打开手动解包触发)

[@StdModeFunc119]
#IF
CHECKLEVELEX > 100
#ACT
STOP
Sendmsg 5 你的等级超过了100级禁止使用
类叠加物品消耗数量的常量：<$CURREATEITEMCOUNT>,常量只在[@STDMODEFUNCxxx]有效

[@STDMODEFUNC138]
#IF
#ACT
SENDMSG 6 使用的道具IDX：<$CURREATEITEM>，消耗数量：<$CURREATEITEMCOUNT>个.
附加参数使用工具

通区文本设置(新)
通区文本设置
后台开关服处切换到新通区
通区设置，需要在后台开启功能才可以使用(注:开通新通区后,将无法再使用老通区)

通区创建和删除文本
TongFile

参数		类型
参数一	(0创建文件 1删除文件)	number
参数二	文件名称 如：aaa.txt	str
通区同步文本
UpDateTongFile

参数		类型
参数一	文件名称 如：996m2.txt	str
通区同步文本
UpDateTongFile

参数		类型
参数一	远程文件名称—远程 如：bbb.txt	str
参数二	同步的文件名—本地 (如：996m2.txt)	str
更改文件内容
ChangeTongFile

参数		类型
参数一	文本路径(最大200字符)	str
参数二	内容(最大64中文字符)	str
参数三	指定操作行	number
参数四	0 =文件尾追加内容(快)
1 =插入内容到指定行
2=替换内容到指定行
3=删除指定行内容
4=清空整个文件内容	number
通区变量同步
UpdateTongVar

参数		类型
参数一	全局变量名，如果是全局自定义变量，这么写：GLOBAL(变量名)，如果是G，A变量，就正常写即可	str
设置通区数值 只支持 + - =
SETTONGVAR

参数		类型
参数一	通区变量1-50	number
参数二	+ - =	str
参数三	数值(可超过21亿)	number
批量初始化通区变量 将1-50个通区变量初始化为0(通区变量常量<$TONGVAR1> — <$TONGVAR50>)
SETTONGVAR

参数		类型
参数一	-1	number
例:

[@通区变量1增加10]
#IF
#act
SETTONGVAR 1 + 10
例:

[@清空所有通区变量]
#IF
#act
SETTONGVAR -1
;操作成功后 QF触发

[@CHANGETONGVAR]
#IF
#ACT
SendMsg 0 IDX:<$PARAM1>-------修改前：<$PARAM2>-------修改后：<$PARAM3>
新增命令 主区常量<$MAINTONGSERVER>如果未设置主区,常量为0
增加创建文件(带主区功能)
MAINTONGFILE

参数		类型
参数一	通区主区ID(<$MAINTONGSERVER>)	number
参数二	类别（类别 0创建文件 1删除文件）	number
参数三	文件（..\QuestDiary\996m2.txt）	str
写入指定 区服 配置(带主区功能) 如果是主区自己执行,请看下面例子如何写
WRITETONGKEY

参数		类型
参数一	通区主区ID(<$MAINTONGSERVER>)	number
参数二	文件路径（..\QuestDiary\996m2.txt）	str
参数三	key(字段)	str
参数四	value(值)	str
读取指定 区服 配置 读取后由QF触发(带主区功能)
READTONGKEY

参数		类型
参数一	通区主区ID(<$MAINTONGSERVER>)	number
参数二	文件路径（..\QuestDiary\996m2.txt）	str
参数三	key(字段)	str
参数四	变量(GLOBAL(变量名) 或 G100 或 A100)	str
执行查询通区主服 执行后触发QF 在线 @MAINTONGLINE 离线 @MAINTONGOFF(带主区功能)
CHECKTONGSVR

参数		类型
参数一	通区主区ID(<$MAINTONGSERVER>)	number
执行后触发QF
在线 @MAINTONGLINE
离线 @MAINTONGOFF

主区执行 同步文件 将本地文件路径同步到服务器路径(带主区功能)
UPDATEMAINTONGFILE

参数		类型
参数一	通区主区ID(<$MAINTONGSERVER>)	number
参数二	文件路径（..\QuestDiary\996m2.txt）	str
主区执行 同步文件 将本地文件路径同步到服务器路径(带主区功能)
UPDATEMAINTONGFILE

参数		类型
参数一	通区主区ID(<$MAINTONGSERVER>)	number
参数二	远程文件路径（..\QuestDiary\996m2.txt）	str
参数三	本地文件路径（..\QuestDiary\996m2.txt）	str
拉取文件(带主区功能)
GETMAINTONGFILE

参数		类型
参数一	通区主区ID(<$MAINTONGSERVER>)	number
参数二	本地文件路径（..\QuestDiary\bbb.txt）	str
参数三	远程路径（..\QuestDiary\996m2.txt）	str
;例子

[@新建文件]
#IF
#ACT
TongFile 0 ..\QuestDiary\996m2.txt

[@删除文件]
#IF
#ACT
TongFile 1 ..\QuestDiary\996m2.txt

[@同步目标文件]
#IF
#ACT
UpDateTongFile ..\QuestDiary\bbb.txt ..\QuestDiary\996m2.txt


[@同步当前文件]
#IF
#ACT
UpDateTongFile ..\QuestDiary\996m2.txt


[@InPutString22]
#IF
#ACT
ChangeTongFile ..\QuestDiary\996m2.txt <$STR(S22)> 1 0


[@同步通区变量]
#act
MOV G100 200
UpdateTongVar G100
新增命令
[@主区创建文件]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请勿使用通区命令
break
#if
LARGE <$MAINTONGSERVER> 0
#act
MAINTONGFILE <$MAINTONGSERVER> 0 ..\QuestDiary\<$USERACCOUNT>.txt
#elseact
messagebox 主区不存在


[@主区删除文件]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请勿使用通区命令
break
#if
LARGE <$MAINTONGSERVER> 0
#act
MAINTONGFILE <$MAINTONGSERVER> 1 ..\QuestDiary\<$USERACCOUNT>.txt
#elseact
messagebox 主区不存在
[@同步文件1]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请勿使用通区命令,由于本区就是主区,写入本地即可
AddTextListEx ..\QuestDiary\996m2.txt <$str(S66)> 0
break
#if
LARGE <$MAINTONGSERVER> 0
#act
mov S66 <$UTCNOW8>
AddTextListEx ..\QuestDiary\996m2.txt <$str(S66)> 0
UPDATEMAINTONGFILE <$MAINTONGSERVER> ..\QuestDiary\996m2.txt
#elseact
messagebox 主区不存在

[@读取同步文件1]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请勿使用通区命令,由于本区就是主区,本地读取即可
GetListString ..\QuestDiary\996m2.txt 0 S66
break
#if
LARGE <$MAINTONGSERVER> 0
Equal N$等待时间 0
#act
mov N$等待时间 1
GETMAINTONGFILE <$MAINTONGSERVER> ..\QuestDiary\bbb.txt ..\QuestDiary\996m2.txt
sendmsg 6 延时3秒跳转结果
DELAYGOTO 3000 @读取同步文件1s
#elseact
sendmsg 6 延时等待,出结果

[@读取同步文件1s]
#act
mov S66
mov N$等待时间 0
GetListString ..\QuestDiary\bbb.txt 0 S66
sendmsg 6 读取远程服务器996m2到本地bbb通区值<$str(S66)>
[@同步文件2]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请勿使用通区命令,由于本区就是主区,本地读取即可
AddTextListEx ..\QuestDiary\bbb.txt <$str(S66)> 0
break
#if
LARGE <$MAINTONGSERVER> 0
#act
mov S66 <$UTCNOW8>
AddTextListEx ..\QuestDiary\996m2.txt <$str(S66)> 0
UPDATEMAINTONGFILE <$MAINTONGSERVER> ..\QuestDiary\bbb.txt ..\QuestDiary\996m2.txt
#elseact
messagebox 主区不存在


[@读取同步文件2]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请勿使用通区命令,由于本区就是主区,本地读取即可
GetListString ..\QuestDiary\bbb.txt 0 S66
break
#if
LARGE <$MAINTONGSERVER> 0
Equal N$等待时间2 0
#act
mov N$等待时间2 1
GETMAINTONGFILE <$MAINTONGSERVER> ..\QuestDiary\996m2.txt ..\QuestDiary\bbb.txt
sendmsg 6 延时3秒跳转结果
DELAYGOTO 3000 @读取同步文件2S
#elseact
sendmsg 6 延时等待,出结果

[@读取同步文件2S]
#act
mov S66
mov N$等待时间2 0
GetListString ..\QuestDiary\996m2.txt 0 S66
sendmsg 6 读取远程服务器bbb到本地996m2通区值<$str(S66)>
[@向服务器写入S]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请使用以下命令替代,正式使用,请屏蔽本提示
WriteConfigFileItem ..\QuestDiary\aaa.txt Setup 通区配置 <$UTCNOW8>
break
#if
LARGE <$MAINTONGSERVER> 0
#act
WRITETONGKEY <$MAINTONGSERVER> ..\QuestDiary\aaa.txt 通区配置 <$UTCNOW8>
#elseact
messagebox 主区不存在
如果你是主区自身写配置文件

[@主区写配置]
#act
WriteConfigFileItem ..\QuestDiary\aaa.txt Setup 通区配置 <$UTCNOW8>
[@读取服务器内容S]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请使用以下命令替代,正式使用,请屏蔽本提示
ReadConfigFileItem ..\QuestDiary\aaa.txt Setup 通区配置 A100
break
#if
LARGE <$MAINTONGSERVER> 0
#act
READTONGKEY <$MAINTONGSERVER> ..\QuestDiary\aaa.txt 通区配置 A100
;由QF触发反馈结果`@READTONGOK`
#elseact
messagebox 主区不存在
[@检测服务器是否可用]
#if
EQUAL <$MAINTONGSERVER> <$SERVERIDX>
#act
messagebox 主区为本区或工具服时,请勿使用通区命令
break
#if
LARGE <$MAINTONGSERVER> 0
#act
CHECKTONGSVR <$MAINTONGSERVER>
sendmsg 6 当前服务器ID是<$MAINTONGSERVER>,等待触发反馈结果
#elseact
messagebox 主区不存在
;————————————————通区触发QF

[@READTONGOK]
#act
sendmsg 0 QF触发:当前读取服务器<$MAINTONGSERVER>--时间戳--<$UTCNOW8>--读取值<$str(A100)>

[@MAINTONGLINE]
#act
sendmsg 0 QF触发:<$MAINTONGSERVER>服务器在线<$UTCNOW8>

[@MAINTONGOFF]
#act
sendmsg 0 QF触发:<$UTCNOW8>服务器断开
礼包卡/礼包码功能
礼包卡/礼包码功能(配合后台使用)
[@使用礼包码]
<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Text|x=25|y=20|color=255|size=18|text=输入礼包码>
<Img|x=25.0|y=48.0|img=public/1900000668.png>
<Img|x=26.0|y=48.0|img=public/1900000668.png>
<Img|x=25.0|y=47.0|img=public/1900000668.png>
<Input|x=30.0|y=51.0|width=145|height=25|size=18|errortips=1|mincount=6|color=255|maxcount=12|inputid=1|isChatInput=1|type=0>
<Button|x=26.0|y=90.0|submitInput=1|color=255|size=18|mimg=public/00000363.png|nimg=public/00000361.png|pimg=public/00000362.png|link=@确认礼包码>

[@确认礼包码]
#IF
CHECK [008] 0
#ACT
Sendsn <$NPCINPUT(1)>
SET [008] 1
Break
#Elseact
sendmsg 6 请勿重复领取
后台填写多个物品组合使用;分割
例:
2000#1;20001#2

;同时也可以让引擎帮忙记录该礼包码,同一个ID的礼包码只能领取一次

[@确认礼包码]
#IF
#ACT
Sendsn <$NPCINPUT(1)>
命令把行会赋予沙巴克 
命令把行会赋予沙巴克
格式: SETCASTLEGUILD 行会名字 是否触发沙巴克触发
范例：

[@设置沙巴克]
#if
#act
SETCASTLEGUILD  比奇工会 1
SENDMSG 0 [比奇工会]变成沙巴克行会！
暴击触发
暴击触发

可修改暴击触发后的伤害值

修改暴击伤害值：Return 伤害值

<$PARAM1>伤害参数

<$PARAM2>技能ID

例子：
QFunction-0.txt

[@CritTrigger]
#IF
#ACT
MOV N$暴击 0
MOV N$暴击 10000
INC N$暴击 <$PARAM1>
Return <$STR(N$暴击)>
sendmsg 0 人物本身暴击伤害值：<$PARAM1>
sendmsg 0 人物使用技能ID：<$PARAM2>
行会触发相关
行会触发相关
;QFunction-0.txt

//;创建行会前触发

[@CheckBuildGuild]
#IF
#ACT
SENDMSG 7 禁止<$USERNAME>创建行会
Stop
//;加入行会前触发例子

[@GuildAddMember]
#IF
LARGE U30 0
#ACT
SENDMSG 7 [<$STR(U30)>]秒后你才可以加入行会
Stop
//;加入行会触发
[@GuildAddMemberAfter]

#if
checklevelex > 30
#ACT
sendmsg 7 允许加入行会,加入的行会名字是<$param1>
#elseact
sendmsg 7 禁止加入行会
//;退出行会触发

[@GuildDelMember]
#IF
#ACT
MOV U30 120
SENDMSG 7 <$USERNAME>退出行会
;//掌门踢出行会成员前触发

[@GuildChiefDelMember]
#IF
#act
stop
sendmsg 7 禁止踢出行会
//;编辑行会公告前触发

[@UpdateGuildNotice]
//;行会编辑封号前触发
QF触发@SetRankNameXX（XX：1-5个行会封号）

[@SetRankName1]
#act
stop
sendmsg 6 不允许编辑行会掌门封号！
//;退出行会前触发

[@GuildDelMemberBefore]
//;解散行会前

[@GuildCloseBefore]
//;解散行会

[@GuildClose]
[@SetGuildRank1]
#IF
#act
Sendmsg 6 任命掌门人前触发
Stop

[@SetGuildRank2]
#IF
#act
sendmsg 6 任命副掌门前触发
Stop

[@SetGuildRank3]
#IF
#act
sendmsg 6 任命成员3前触发
Stop

[@SetGuildRank4]
#IF
#act
sendmsg 6 任命成员4前触发
Stop

[@SetGuildRank5]
#IF
#act
sendmsg 6 任命成员5前触发
Stop

[@InivitGuild]
#IF
#act
Stop
sendmsg 6 邀请入会前触发
进背包前触发
进背包前触发
QFunction-0.txt

;下面是穿戴自动转移星星的例子QFunction-0.txt

;人物任意装备从身上脱下来,进入背包前触发

[@TakeOffExchange]
#IF
#ACT
MOV N$脱下星星数量 0
LINKPICKUPITEM

#IF
CHECKUSEITEM 1
#act
GetItemWhereStars -1 N$脱下星星数量
MOV N$装备位置 <$CURRTAKETEMPOS>
MOV N$唯一ID <$CURRTEMMAKEINDEX>
;人物穿戴任意装备触发

[@TakeOnEx]
#IF
#ACT
MOV N$穿上星星数量 0
GetItemWhereStars <$STR(N$装备位置)> N$穿上星星数量
LINKITEMBYMAKEINDEX <$str(N$唯一ID)> 

#IF
LARGE <$STR(N$脱下星星数量)> <$STR(N$穿上星星数量)>
#ACT
ChangeItemNameColor -1 250
ChangeItemUpgradeCount -1 = <$STR(N$穿上星星数量)>
ChangeItemUpgradeCount <$STR(N$装备位置)> = <$STR(N$脱下星星数量)>
UpDateBoxItem -1
BREAK
;———————————————————————————————————————————————————————————-

;英雄任意装备从身上脱下来,进入背包前触发

[@HeroTakeOffExchange]
#IF
#ACT
MOV N$脱下星星数量 0
H.LINKPICKUPITEM

#IF
H.CHECKUSEITEM 1
#act
H.GetItemWhereStars -1 N$脱下星星数量
MOV N$装备位置 <$H.CURRTAKETEMPOS>
MOV N$唯一ID <$H.CURRTEMMAKEINDEX>
;英雄穿戴任意装备触发

[@HeroTakeOnEx]
#IF
#ACT
MOV N$穿上星星数量 0
H.GetItemWhereStars <$STR(N$装备位置)> N$穿上星星数量
H.LINKITEMBYMAKEINDEX <$str(N$唯一ID)>

#IF
LARGE <$STR(N$脱下星星数量)> <$STR(N$穿上星星数量)>
#ACT
H.ChangeItemNameColor -1 254
H.ChangeItemUpgradeCount -1 = <$STR(N$穿上星星数量)>
H.ChangeItemUpgradeCount <$STR(N$装备位置)> = <$STR(N$脱下星星数量)>
H.UpDateBoxItem -1
BREAK
套装触发功能
套装触发功能
@GroupItemOn @GroupItemOff

例如：

[@GroupItemOn0]
#IF
#ACT
SENDMSG 0 圣战套装隐藏属性被激发:攻击上限增加5点!

[@GroupItemOn1]
#IF
#ACT
SENDMSG 0 法神套装隐藏属性被激发:魔法上限增加5点!

[@GroupItemOn2]
#IF
#ACT
SENDMSG 0 天尊套装隐藏属性被激发:道术上限增加5点!
套装生效触发[@GroupItemOnX],套装失效触发[@GroupItemOffX],英雄对应[@HeroGroupItemOnX],[@HeroGroupItemOffX] X表示套装编号
让怪物再爆一次
让怪物再爆一次
格式：MonItems 可爆次数(最大20次)
格式：MonItemsex 怪物名称 可爆次数(最大20次) 延迟毫秒数(默认不延迟)

例子：
QFunction-0.txt

[@KillMon]
#IF
#act
MonItems 1
SENDMSG 6 当前死亡的怪物再爆一次
查看别人装备触发
查看别人装备触发
[@LookHumInfo]
#IF
#ACT
SENDMSG 6 你查看了<$LOOKHUMNAME>装备

NPC标签触发回调可以加参数功能
NPC标签触发回调可以加参数功能
格式：link=@回调标签#变量名1=变量值#变量名2=变量值 参数值保存在人物变量<$STR(S$变量名1)>和<$STR(S$变量名2)>里多个参数用#号分割 变量名可以随意设置

;例

[@main]
<Img|move=0|img=public/bg_npc_01.png|bg=1|reset=1|show=0>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Button|a=0|x=217.0|y=65.0|pimg=public/1900000661.png|nimg=public/1900000660.png|size=18|color=249|text=装备合成|link=@回调标签#材料1=绿色项链#材料2=圣战项链>

[@回调标签]
#IF
#ACT
SendMsg 6 带下来的参数是-<$STR(S$材料1)>---<$STR(S$材料2)>
GOTO @MAIN
;GOTO不带GOTO返回到当前界面修改(#材料1=法神项链#材料2=天尊项链) NPC窗口不关闭修改变量不会变动
人物攻击触发
QFunction-0.txt
;所有触发只有攻击到怪物才会触发，有些魔法不会触发，如魔法盾

//;======================魔法攻击触发==========================

[@MagicAttack]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 255 249 你攻击了人物【<$CURRRTARGETNAME>】。使用魔法ID=<$CURRRUSEMAGICID>
BREAK

#IF
CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 255 249 你攻击了怪物【<$CURRRTARGETNAME>】。使用魔法ID=<$CURRRUSEMAGICID>
BREAK

#IF
CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 255 249 你攻击了英雄【<$CURRRTARGETNAME>】。使用魔法ID=<$CURRRUSEMAGICID>
BREAK
//;======================物理攻击触发==========================

[@Attack]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 255 249 你攻击了人物【<$CURRRTARGETNAME>】。使用魔法ID=<$CURRRUSEMAGICID>
BREAK

#IF
CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 255 249 你攻击了怪物【<$CURRRTARGETNAME>】。使用魔法ID=<$CURRRUSEMAGICID>
BREAK

#IF
CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 255 249 你攻击了英雄【<$CURRRTARGETNAME>】。使用魔法ID=<$CURRRUSEMAGICID>
BREAK
//;======================被物理攻击触发==========================

[@Struck]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 255 253 你被人物【<$CURRRTARGETNAME>】攻击了。使用魔法ID=<$CURRRUSEMAGICID>
BREAK

#IF
CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 255 253 你被怪物【<$CURRRTARGETNAME>】攻击了。使用魔法ID=<$CURRRUSEMAGICID>
BREAK

#IF
CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 255 253 你被英雄【<$CURRRTARGETNAME>】攻击了。使用魔法ID=<$CURRRUSEMAGICID>
BREAK
//;======================被魔法攻击触发==========================

[@MagicStruck]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 255 253 你被人物【<$CURRRTARGETNAME>】攻击了。使用魔法ID=<$CURRRUSEMAGICID>
BREAK

#IF
CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 255 253 你被怪物【<$CURRRTARGETNAME>】攻击了。使用魔法ID=<$CURRRUSEMAGICID>
BREAK

#IF
CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 255 253 你被英雄【<$CURRRTARGETNAME>】攻击了。使用魔法ID=<$CURRRUSEMAGICID>
BREAK
;======================下面变量获取怪物完整名字==========================

增加变量以显示完整名（不去数字）：<$CURRRTARGETFULLNAME>

上面演示脚本中变量不获取怪物名字后面的数字：<$CURRRTARGETNAME>

提供2种变量大家自己按需使用！
人物攻击掉血前触发
人物攻击掉血前触发
ChangeDamageValue类型(0=值,1=百分比) 操作符(+,-,=) 值

放到文本:QFunction-0.txt

//;攻击掉血前触发

[@AttackDamage]
#IF
CHECKCURRTARGETRACE = 0
#act
ChangeDamageValue 0 = 10
SENDMSG 6 你攻击了人物【<$CURRRTARGETNAME>】。使用魔法ID=<$CURRRUSEMAGICID>--掉血值：<$DAMAGEVALUE>
BREAK

#IF
#act
ChangeDamageValue 0 = 10
SENDMSG 6 你攻击了怪物【<$CURRRTARGETNAME>】。使用魔法ID=<$CURRRUSEMAGICID>--掉血值：<$DAMAGEVALUE>
//;被攻击掉血前触发

[@StruckDamage]
#IF
CHECKCURRTARGETRACE = 0
#act
ChangeDamageValue 0 = 10
SENDMSG 6你被人物【<$CURRRTARGETNAME>】攻击了。使用魔法ID= <$CURRRUSEMAGICID>--掉血值：<$DAMAGEVALUE>
BREAK

#IF
#act
ChangeDamageValue 0 = 10
SENDMSG 6 你被怪物【<$CURRRTARGETNAME>】攻击了。使用魔法ID=<$CURRRUSEMAGICID>--掉血值：<$DAMAGEVALUE>
人物宝宝攻击触发
人物宝宝攻击触发
//;====================宝宝物理攻击触发===================
//;QFunction-0.txt触发 [@attackPet]

[@attackPet]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝物理攻击了人物:<$CURRRTARGETNAME>
BREAK

#IF
CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝物理攻击了怪物:<$CURRRTARGETNAME>
BREAK

#IF
CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝物理攻击了英雄:<$CURRRTARGETNAME>
BREAK
//;====================宝宝魔法攻击触发===================
//;QFunction-0.txt触发 [@MagicAttackPet]

[@MagicAttackPet]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝魔法攻击了人物:[<$CURRRTARGETNAME>]
BREAK

#IF
CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝魔法攻击了怪物:[<$CURRRTARGETNAME>]
BREAK

#IF
CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝魔法攻击了英雄:[<$CURRRTARGETNAME>]
BREAK
//;====================宝宝被物理攻击触发===================
//;QFunction-0.txt触发 [@StruckPet]

[@StruckPet]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝被人物[<$CURRRTARGETNAME>]物理攻击了
BREAK

#IF
CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝被英雄[<$CURRRTARGETNAME>]物理攻击了
BREAK
//;====================宝宝被魔法攻击触发===================
//;QFunction-0.txt触发 [@MagicStruckPet]

[@MagicStruckPet]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝被人物[<$CURRRTARGETNAME>]魔法攻击了
BREAK

#IF
CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 [<$USERNAME>]你的宝宝被英雄[<$CURRRTARGETNAME>]魔法攻击了
BREAK
人物宝宝攻击前触发
人物宝宝攻击前触发
;====================宝宝被攻击前触发===================
//;QFunction-0.txt触发 [@StruckDamageBB]

[@StruckDamageBB]
#IF
CHECKCURRTARGETRACE = 0
#ACT
ChangeDamageValue 0 = 1000
SENDMSG 6 [<$USERNAME>]你的宝宝被人物【<$CURRRTARGETNAME>】攻击了。掉血值：<$DAMAGEVALUE>
BREAK


#IF
CHECKCURRTARGETRACE = 2
#ACT
ChangeDamageValue 0 = 1000
SENDMSG 6 [<$USERNAME>]你的宝宝被英雄【<$CURRRTARGETNAME>】攻击了。掉血值：<$DAMAGEVALUE>
//;====================宝宝攻击前触发===================
//;QFunction-0.txt触发 [@AttackDamageBB]

[@AttackDamageBB]
#IF
CHECKCURRTARGETRACE = 0
#ACT
ChangeDamageValue 0 = 1000
SENDMSG 6 [<$USERNAME>]你的宝宝攻击了人物【<$CURRRTARGETNAME>】。掉血值：<$DAMAGEVALUE>
BREAK


#IF
CHECKCURRTARGETRACE = 1
#ACT
ChangeDamageValue 0 = 1000
SENDMSG 6 [<$USERNAME>]你的宝宝攻击了怪物【<$CURRRTARGETNAME>】。掉血值：<$DAMAGEVALUE>
BREAK



#IF
CHECKCURRTARGETRACE = 2
#ACT
ChangeDamageValue 0 = 1000
SENDMSG 6 [<$USERNAME>]你的宝宝攻击了英雄【<$CURRRTARGETNAME>】。掉血值：<$DAMAGEVALUE>
货币改变触发
货币改变触发
触发格式：[@MoneyChangeX] X=货币ID

当前身上货币常量：<$OLDMONEY>

改变后的货币常量：<$CURRMONEY>

[@MoneyChange1]
#if
#ACT
SENDMSG 6 当前货币:<$OLDMONEY>,改变后货币:<$CURRMONEY>
BREAK

[@MoneyChange2]
#if
#ACT
SENDMSG 6 当前货币:<$OLDMONEY>,改变后货币:<$CURRMONEY>
BREAK
默认页面
自定快捷键触发
路径:Data\cfg_KeyFunc.xls



1:ID不可以重复
2:快捷键不可以设置F1-F12
3:触发QFunction-0.txt字段 NPCid填写 -1
4:触发QManage.txt字段 NPCid填写 -2
5:触发NPC字段 填写cfg_npclist.xls 里面的NPC的ID 和触发字段
6:右键的CTRL触发 要填写LEFT_CTRL+键盘按键
GOTOLABEL触发
GOTOLABEL 模式(0,1,2,3) 触发字段 范围(模式等于3时有效)
模式=0 小组成员触发
模式=1 行会成员触发
模式=2 当前地图的人物触发
模式=3 以自己坐标为中心指定范围人物触发

[@main]
#IF
#ACT
GOTOLABEL 0 @小组成员触发
GOTOLABEL 1 @行会成员触发
GOTOLABEL 2 @当前地图的人物触发
GOTOLABEL 3 @指定范围人物触发 12
QFunction-0.txt 增加

[@小组成员触发]
#IF
#ACT
sendmsg 5 小组成员触发成功！
扩展GOTOLABELEX命令多重调用时依次执行
示例说明1：

#ACT
GOTOLABEL 0 @xxx1
GOTOLABEL 0 @xxx2
GOTOLABEL 0 @xxx3
;以上为覆盖调用，同时调用时只会调用xxx3
示例说明2：

#ACT
GOTOLABELEX 0 @xxx1
GOTOLABELEX 0 @xxx2
GOTOLABELEX 0 @xxx3
;以上为连续读取xxx1，xxx2，xxx3
初始化行会触发
初始化行会触发
只能用于行会自定义变量的申请

在登陆脚本QManage.txt里触发

[@LoadGuild]
#IF
#ACT
VAR Integer GUILD QQQQ
NPC窗口面板触发
NPC窗口面板触发
layerid NPC面板窗口ID

<Img|move=0|img=public/bg_npc_01.png|bg=1|reset=1|show=0|layerid=1000>

[@OpenLayerXX]
[@CloseLayerXX]
;//例子如下：

[@OpenLayer1000]
#IF
#ACT
SENDMSG 7 面板打开

[@CloseLayer1000]
#IF
#ACT
SENDMSG 7 面板关闭
穿戴装备脱下时触发
穿戴装备/脱下时触发
人物穿戴装备触发[@TakeOnX] 人物脱下装备触发[@TakeOffX]

功能: 人物带上物品时触发 X=装备位置

[@TakeOn0]
#IF
CHECKLEVELEX > 0
#SAY
穿上衣服真漂亮！!


[@TakeOff0]
#IF
CHECKLEVELEX > 0
#SAY
不穿衣服小心感冒!
人物穿戴/脱下任意装备触发

;触发顺序为先触发脱,后触发穿

[@TakeOnEx]
#ACT
SENDMSG 6 人物穿装备，位置：<$CURRTAKETEMPOS>，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>

[@TakeOffEx]
#ACT
SENDMSG 0 人物脱装备，位置：<$CURRTAKETEMPOS>，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>
人物穿戴/脱下前触发

[@TakeOnBeforeX] [@TakeOffBeforeX]

说明：X代表装备位置

[@TakeOnBefore0]
#ACT
SENDMSG 6 当前即将穿上的是衣服，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>

[@TakeOffBefore0]
#ACT
SENDMSG 6 当前即将脱下来的是衣服，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>
人物穿戴/脱下任意装备前触发

[@TakeOnBeforeEX] [@TakeOffBeforeEX]

[@TakeOnBeforeEX]
#IF
EQUAL <$CURRTAKETEMPOS> 0
#ACT
SENDMSG 6 当前即将穿上的是衣服，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>



[@TakeOffBeforeEX]
#IF
EQUAL <$CURRTAKETEMPOS> 0
#ACT
SENDMSG 6 当前即将脱下来的是衣服，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>
摆摊触发
摆摊触发
打开摆摊窗口之前首先执行Q-Function中的@StartMyShop脚本段.
脚本命令ForbidMyShop用于中断摆摊.

例子:以下脚本放在Q-Function中.

[@StartMyShop]
#if
ISDUPMODE
#say
请找一个空位置，不能与别人站在一起。
#ACT
ForbidMyShop
BREAK


#IF
CheckStringlength <$STALLNAME> > 20
#SAY
你的摊位名称长度超过10个字
#ACT
BREAK


#IF
NOT INSAFEZONE
#SAY
需要在安全区使用摆摊功能！
#ACT
ForbidMyShop
BREAK

#IF
NOT IsOnMap 3
#SAY
需要在盟重使用摆摊功能.
#ACT
ForbidMyShop
BREAK

#IF
CheckLevelEx < 40
#SAY
需要40级才可以使用摆摊功能！
#ACT
ForbidMyShop
摆摊成功触发Q-Function

[@StartMyShopOK]

STOPMYSHOP//取消摆摊命令

例子:

[@StartMyShopOK]
#act
sendmsg 9 摆摊成功触发了

[@按钮-取消摆摊]
#act
STOPMYSHOP
sendmsg 9 你取消了摆摊
人物死亡复活时触发
人物死亡复活时触发
功能: 复活时触发.
说明: QF脚本触发

[@Revival]
#IF
#ACT
SendMsg 5 你复活了继续折腾把！下次复活时间间隔<$REVIVALTIME>秒
进入场景地图时触发
进入场景地图时触发
功能：切换地图触发

;QFunction-0.txt触发

[@EnterMap]
#IF
#ACT
SENDMSG 5 你已更换地图....

[@HeroEnterMap]
#IF
#ACT
SENDMSG 5 英雄更换地图了....
离开景地地图时触发
;QFunction-0.txt触发

[@LeaveMap]
#IF
#ACT
SENDMSG 5 你已离开地图....
取下身上物品时触发
功能: 取下身上物品时触发,位置0-55

[@TakeOff0]
#IF
CheckLevelEx > 0
#SAY
不穿衣服小心感冒!
　

功能: 带上物品时触发,位置0-55

[@TakeOn0]
#IF
CheckLevelEx > 0
#SAY
穿上衣服真漂亮！!
人物大退小退触发
//;人物大退触发
[@PlayOffLine]

//;人物小退触发
[@PlayReconnection]
捡取扔掉触发
功能：对物品进行关联 捡取物品触发
LINKPICKUPITEM 关联脚本命令可以对当前捡取物品进行关联后进行操作

支持：
[@ScatterBagItems] [@TakeOffX] [@PickUpItemX] [@DropItemX] [@PickUpItemEx] [@DropItemEX]

[@PickUpItemfrontEx] [@DropItemfrontEX] [@PickUpItemfrontX] [@DropItemfrontX] [@MonDropItemXX] [@MonDropItemEX]

下面触发中的XX=物品数据库中对应的IDX

玩家捡取物品后按IDX触发： [@PickUpItemXX]
玩家捡取任意物品后触发： [@PickUpItemEX]
玩家捡取物品前按IDX触发： [@PickUpItemfrontXX]
玩家捡取任意物品前触发： [@PickUpItemfrontEX]

玩家仍掉物品后按IDX触发： [@DropItemXX]
玩家仍掉任意物品后触发： [@DropItemEX]
玩家仍掉物品前按IDX触发： [@DropItemfrontXX]
玩家仍掉任意物品前触发： [@DropItemfrontEX]物品名称【<$param1>】方式【<$param2>】 0-手动丢弃 1-死亡掉落

;——————————————————————————
英雄仍掉物品后按IDX触发： [@HeroDropItemXX]
英雄仍掉任意物品后触发：[@HeroDropItemEX]
英雄仍掉物品前按IDX触发： [@HeroDropItemfrontXX]
英雄仍掉任意物品前触发： [@HeroDropItemfrontEX]
;——————————————————————————
怪物掉落指定IDX物品前触发：[@MonDropItemXX]
怪物掉落任意物品前触发： [@MonDropItemEX]

;按照IDX扔物品

[@DropItem0]
#IF
#ACT
;关联后就可以使用其他脚本命令对刚刚扔的物品进行检测，或操作
LINKPICKUPITEM
;修改该物品的名称颜色
CHANGEITEMNAMECOLOR -1 253
;修改物品星星数量
CHANGEITEMUPGRADECOUNT -1 + 1
;按照IDX捡取物品

[@PickUpItem0]
#IF
#ACT
;关联后就可以使用其他脚本命令对刚刚捡取的物品进行检测，或操作
LINKPICKUPITEM
;修改该物品的名称颜色
CHANGEITEMNAMECOLOR -1 253
;修改物品星星数量
CHANGEITEMUPGRADECOUNT -1 + 1
;修改后的参数，刷新到客户端
SENDUPGRADEITEM
;捡取任意物品触发

[@PickUpItemEx]
#IF
#SAY
某某某捡到了一个<$CURRTEMNAME>

[@MonDropItem50026]
#IF
#ACT
SENDMSG 0 你杀了怪物:【<$CURRRTARGETNAME>】掉落了IDX:<$CURRTEMINDEX>物品名称：<$CURRTEMNAME>

[@MonDropItemEX]
#IF
#ACT
SENDMSG 0 你杀了怪物:【<$CURRRTARGETNAME>】掉落了物品名称：<$CURRTEMNAME>
<$CURRTEMNAME>	当前物品名称 指人物掉落、捡取、杀死怪物爆出来
<$CURRRTARGETNAME>	当前死亡的对象名称
<$G_CURRTEMNAME>	当前物品改名名称 指人物掉落、捡取、杀死怪物爆出来
<$CURRTEMSTDMODE>	当前物品DB字段StdMode值 指人物掉落、捡取、杀死怪物爆出来
<$CURRTEMSHAPE>	当前物品DB字段Shape值 指人物掉落、捡取、杀死怪物爆出来
<$CURRTEMANICOUNT>	当前物品DB字段AniCount值 指人物掉落、捡取、杀死怪物爆出来
<$CURRTEMLOOKS>	当前物品DB字段Looks值 指人物掉落、捡取、杀死怪物爆出来
<$CURRTEMDURA>	当前物品当前持久值 指人物掉落、捡取、杀死怪物爆出来
<$CURRTEMDURAMAX>	当前物品最大值 指人物掉落、捡取、杀死怪物爆出来
<$CURRTEMINDEX>	当前物品DB字段Idx值 指人物掉落、捡取、杀死怪物爆出来
<$CURRTEMCOLOR>	当前物品DB字段Color值 指人物掉落、捡取、杀死怪物爆出来
每天第一次登录触发
[@SetDay]
#IF
#ACT
SENDMSG 6 你当天第一次登陆
技能触发脚本功能
使用技能触发
自身使用技能触发 //Q-Function.txt中[@MagSelfFuncX]段,其中X表示要触发的魔法ID
对目标人物使用技能时自身触发 //Q-Function.txt中[@MagTagFuncX] 段,其中X表示要触发的魔法ID
对目标怪物使用技能时自身触发 //Q-Function.txt中[@MagMonFuncX] 段,其中X表示要触发的魔法ID
自身使用任意技能前触发 //.Q-Function.txt中[@BeginMagic]
英雄使用任意技能前触发 //.Q-Function.txt中[@HeroBeginMagic]

例子:使用治愈术时触发脚本

[@MagSelfFunc2]
#ACT
SendMsg 5 自己加血

[@MagTagFunc2]
#ACT
SendMsg 5 给别人加血

[@MagMonFunc2]
#ACT
SendMsg 5 给怪物加血.

;人物使用技能前触发
[@BeginMagic]
#ACT
sendmsg 0 英雄参数1：<$param1>触发的技能ID英雄参数2：<$param2>触发的技能名称

;英雄使用技能前触发
[@HeroBeginMagic]
#ACT
sendmsg 0 英雄参数1：<$param1>触发的技能ID英雄参数2：<$param2>触发的技能名称
推动技能触发
推动技能：野蛮，抗拒火环 气波功 自定义推动技能

推动技能：野蛮，抗拒火环 气波功 自定义推动技能	
自己触发	[@CanPush]
英雄触发	[@HeroCanPush]
宠物触发	[@PetCanPush]
宝宝触发	[@BBCanPush]
英雄宝宝触发	[@HeroBBCanPush]
返回参数技能ID	<$CURRRUSEMAGICID>
返回参数目标名称	<$CURRRTARGETNAME>
是否执行推动命令
格式:return 参数1
参数1:(0=不执行推动, 1=执行推动,2=根据M2上的推动条件判断是否执行)

范例：

[@CanPush]
#IF
#ACT
return 0 
SENDMSG 0 不执行推动

[@CanPush]
#IF
#ACT
return 1 
SENDMSG 0 执行推动

[@CanPush]
#IF
#ACT
return 2 
SENDMSG 0 根据M2上的推动条件判断是否执行
人物获得当前经验触发
人物获得当前经验触发
获取经验常量:<$GetExp>

;//获取经验前触发
[@GetExp]

#if
#act
MOV N$经验计算 <$GetExp>
MUL N$经验计算 2
RETURN <$str(N$经验计算)>
SENDMSG 5 ：人物本次获取经验为:<$str(N$经验计算)>
break
人物升级触发
人物升级触发
QFunction-0.txt

;此脚为功能脚本，用于实现各种与脚本有关的功能

[@PlayLevelUp]
#ACT
MessageBox 升级

杀怪触发和杀人触发
杀怪触发和杀人触发
以下脚本放QFunction-0.txt

杀死怪物或人物，爆物品触发

[@ScatterBagItems]
#IF
CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 你杀死了人物：【<$CURRRTARGETNAME>】，并从人物包裹里爆出物品
#ELSEACT
SENDMSG 6 你杀死了怪物：【<$CURRRTARGETNAME>】，并从怪物包裹里爆出物品
;———————————————————————-

杀死人物时触发

[@KillPlay]
#IF
#ACT
MessageBox 你杀死了人物<$KILLPlayNAME>
任意地图杀死怪物触发
QF触发@KillMon
返回参数1:<$param1>0=宝宝，1=英雄，2=人物，4=全局触发（无归属的）
返回参数2:<$param2>=对象唯一ID
返回参数3:<$param3>=怪物名字
返回参数4:<$param4>=当前地图编号

[@KillMon]
#IF
#ACT
SENDMSG 7 你杀死：<$KILLMONNAME>
SENDMSG 7 杀死怪物的类型是[<$param1>]，凶手唯一ID是<$param2>
break
范例：

[@KillMon]
#IF 
#ACT
SENDMSG 0 杀死怪物的类型是[<$param1>]，凶手唯一ID是<$param2>
指定地图杀死怪物时触发
检测当前死亡怪物名称 CheckKillMonName
说明: 对应地图参数中需要加入ONKILLMON才可生效!

[@OnKillMob]
#IF
CheckKillMonName 双头金刚
#act
SENDMSG 0 你杀死了怪物名称<$KILLMONNAME>
;<$KILLMONNAME> 取怪物名字不带数字
;<$KILLMONNAMEEX> 取怪物名字带数字
死亡之前复活触发
死亡之前复活触发
类似于复活戒指这种复活

[@NextDie]
#if
EQUAL N$刘德华 0
#ACT
MOV N$刘德华 1
ChangeModeEx 23 1 1
SENDMSG 5 你当前已经复活
英雄死亡之前复活触发
例子：

[@HeroNextDie]
#if
EQUAL N$张学友 0
#ACT
MOV N$张学友 1
h.ChangeModeEx 23 1 1
SENDMSG 5 你的英雄当前已经复活
人物死亡时触发
人物死亡时触发
[@PlayDie]
#IF
#ACT
SENDMSG 6 255 249 你被人物【<$CURRRTARGETNAME>】杀死了,掉落了<$STR(S0)>物品
BREAK
多个物品以”,”号分割，如：裁决,木剑,蜡烛。需要输出请使用分割GETVALIDSTRSUPER命令进行处理
物品开启日志以后<$STR(S0)>变量才有效
指定人物触发字段
指定人物触发字段 HCALL 人物名称 触发字段

例：

HCALL 张三 @触发
物品进背包触发
物品进背包触发：
QFunction-0.txt

[@AddBag]
#IF
#ACT
SendMsg 6 当前获得物品名称为:<$NEWBAGITEMNAME>ID为:<$NEWBAGITEM>唯一ID为:<$NEWBAGITEMID>
装备持久消失时触发
装备持久消失时触发
@ItemDamageX 代表 位置(0-55)

[@ItemDamage1]
#IF
#ACT
SendMsg 5 你的武器已经损坏.
组队时触发
功能: 创建小组时触发.
说明: 队员的名字放在队长S0变量中.

[@GroupCreate]
#IF
#ACT
SendMsg 5 <$STR(S0)>加入了组队.
S0.SendMsg 5 你加入了组队.
功能: 在组队前触发

[@StartGroup]
#IF
CheckLevelEx < 25
#ACT
CreateGroupFail
SendMsg 5 25级之后才可以组队.
功能：邀请组队前触发

命令：@InviteGroup，支持STOP

[@InviteGroup]
#IF
CHECKLEVELEX < 50
#act
Stop
sendmsg 6 等级不到50级，禁止邀请别人组队！
功能: 离开队伍时触发.
说明: 被删除的队员名字放在队长的S0变量中.

[@LeaveGroup]
#IF
#ACT
SendMsg 5 你退出了组队.
功能: 删除小组成员时触发.
说明: 被删除的队员名字放在队长的S0变量中.

[@GroupDelMember]
#IF
#ACT
S0.SendMsg 5 你被队长踢出了组队!
功能: 添加小组成员时触发.
说明: 队员名字放在队长的S0变量中.

[@GroupAddMember]
#IF
#ACT
SendMsg 5 <$STR(S0)>加入了队伍.
S0.SendMsg 5 你加入了队伍.
功能: 组队杀死怪物时触发.

[@GroupKillMon]
#IF
#ACT
SendMsg 5 组队杀怪.
功能：获取组队成员数量
格式：GETGROUPCOUNT 变量名

[@GETGROUPCOUNT]
#if
#act
GETGROUPCOUNT P1
#SAY
你当前组队的队友有<$STR(P1)>人
自动退出组队命令(个人通过脚本执行)

#act
exitGroup
SENDMSG 6 你已经主动离开了队伍
删除队友功能: （只有队长才能用此命令,才会生效 ）

#act
DELETEGROUPMENBER 成员名
SENDMSG 6 你被队长踢出了队伍！
走路和跑步触发
走路和跑步触发
QFunction-0

[@Run]
#SAT
你在跑步

[@Walk]
#SAT
你在走路
自定义采集触发
采集功能格式:
采集功能格式:
命令格式:SHOWPROGRESSBARDLG
参数1:时间(秒)
参数2:触发字段
参数3:提示信息
参数4:有动作是否中断(0不中断,1中断,2被动技能不中断)
参数5:中断触发字段
参数6:被攻击(0或空走参数四的配置,1不中断)
被动技能:如魔法盾 治愈术 隐身术，集体隐身术道力盾， 武力盾 神圣战甲术，幽灵盾，无极真气 召唤骷髅，召唤神兽，召唤月灵，召唤圣兽等官方技能

命令格式:SHOWPROGRESSBARDLG

参数		类型
参数一	时间(秒)	num
参数二	触发字段	str
参数三	提示信息	Num
参数四	有动作是否中断
(0不中断,1中断,2被动技能不中断)	Num
参数五	中断触发字段	str
参数六	被攻击
(0或空走参数四的配置,1不中断)	Num
使用示例：

[@Main]
#ACT
SHOWPROGRESSBARDLG 5 @采集完成 正在采集,进度%d%... 1 @采集中断
Break
QF触发

[@采集完成]
#ACT
Give 回城卷 1
SendMsg 5 你采集一个回城卷
Break

[@采集中断]
#ACT
SendMsg 5 采集被中断
Break
采集类怪物
格式：Race=250(怪物不移动,不攻击;人物和宝宝不能攻击此类怪 ) 怪物能否回血 自行配置Monster.xls表RehealthCd字段
说明：玩家点击怪物将会触发QF的[@CollectMonX]其中X代表Monster.xls怪物ID，视野范围ViewRange字段作为可以触发脚本的范围，为0代表不检测，如果超过范围触发QF的[@CollectMonFailX]

点击任意采集怪物触发
范例

[@CollectMonEX]
#act
sendmsg 6 点击的采集怪IDX：<$Param1>
sendmsg 6 点击的采集怪名字：<$Param2>
sendmsg 6 点击采集怪物唯一ID：<$Param3>
例：
;怪物ID为1098时[@CollectMon1098]触发脚本如下:

[@CollectMon1098]
#IF
CheckLevel > 0
#ACT
Give 金条
M.AddhpPer - 100
SendMsg 5 你探索到了一个金条!
;超过范围触发脚本如下:

[@CollectMonFail1098]
#act
sendmsg 9 你离着太远了，靠近一点再采集！
采集怪列表 引擎默认实时刷新
列表状态命令CALLCLIENTCOMPLETE 参数一(1=列表不刷新，2=刷新
充值触发
充值触发
[@ReCharge] ;充值触发

<$STR(N0)> ;当前充值的货币ID

<$STR(M0)> ;当前充值金额

;QFunction-0.txt 放到此文本下

[@ReCharge]
#IF
#ACT
MOV N$元宝比例 100
MOV N$金刚石比例 1
MUL N$得到元宝 <$STR(N$元宝比例)> <$STR(M0)>
MUL N$得到金刚石 <$STR(N$金刚石比例)> <$STR(M0)>
SENDMSG 1 ★[%s]:恭喜玩家<$USERNAME>成功充值<$STR(N$得到元宝)>元宝，如果您也想获得，请赶快充值吧。
SENDMSG 1 ★[%s]:恭喜玩家<$USERNAME>成功充值<$STR(N$得到金刚石)>金刚石，如果您也想获得，请赶快充值吧。
后台扶持账号充值判断参数

[@ReCharge]
#IF
EQUAL <$param4> 1
#ACT
sendmsg 7 真实充值


#IF
EQUAL <$param4> 0
#ACT
sendmsg 7 扶持充值
聊天触发
聊天触发
聊天频道常量:<$Chat>

1; //系统
2; //喊话
3; //私聊
4; //行会
5; //组队
6; //附近
7; //世界
8; //国家
11; //联盟

功能：收到私聊信息触发@PrivateChat

[@PrivateChat]
#act
SENDMSG 9 你有一条私聊信息请查收！ 
QFunction-0.txt

[@Triggerchat]
#IF
EQUAL <$Chat> 1
#act
SENDMSG 6 你当前系统频道聊天内容为:<$ChatMsg>
break

#IF
EQUAL <$Chat> 2
#act
SENDMSG 6 你当前喊话频道聊天内容为:<$ChatMsg>
break
;禁止发言

#IF
EQUAL <$Chat> 3
#act
stop
SENDMSG 6 当前你禁止发言.
;禁止发言结束下面执行代码

#IF
EQUAL <$Chat> 4
#act
stop
break
#IF
#ACT
GAMEGOLD + 100
添加好友前触发
添加加好友前触发
;QFunction-0.txt

例子:

[@AddFriendRequest]
#IF
#ACT
SENDMSG 6 加好友触发
STOP
物品触发脚本功能
双击物品触发脚本功能
使用方法：(不可放快捷栏)
1、物品数据库设置1：STDMODE字段设置为：31
2、物品数据库设置2：AniCount字段设置为：X
3、人物背包使用时QF触发[@StdModeFuncX] X为指字数字触发脚本（1-999）
4、英雄背包使用时QF触发[@HeroStdModeFuncX] X为指字数字触发脚本（1-999）

使用方法：(可以放到快捷栏)
1、物品数据库设置1：STDMODE字段设置为：2
2、物品数据库设置2：Shape字段=1
3、物品数据库设置3：AniCount字段设置为：X
3、QF触发[@StdModeFuncX] X为指字数字触发脚本（1-999）
5、DuraMax=次数 1000=1次 设置0次=不显示次数(想做永久使用物品并且不显示次数在脚本最后加stop 例子如下:)

;永久使用并且不显示次数
[@StdModeFunc100]
#IF
#Act
Movr N$土城传送X 322 340
Movr N$土城传送Y 322 340
MapMove 3 <$STR(N$土城传送X)> <$STR(N$土城传送Y)>
stop
Break
双击使用道具前触发
支持STOP触发返回道具IDX=<$Param1>，唯一ID=<$Param2>，数量=<$Param3>

[@BeforeEatItem]
#if
small u1 10
#act
SENDMSG 0 你刚才双击的道具【改名卡】IDX=<$Param1>，唯一ID=<$Param2>，数量=<$Param3>
#elseact
stop
SENDMSG 0 你不是vip10禁止使用！
点击NPC触发
点击NPC触发
QFunction-0.txt

[@ClickNPC]
#IF
#ACT
SendMsg 6 当前点击的NPCID为[<$param1>]！
装备到期触发
限时装备到期触发
QFunction-0.txt

限时道具配置方式(Equip/Item表根据下方字段进行配置)

Need=101、NeedLevel=时间(分钟)，计算时间方式为: 穿戴身上计算时间 其他都不计算时间
Need=102、NeedLevel=时间(分钟)，计算时间方式为: 穿戴中、穿戴后脱下放入背包和仓库计算时间!(摆摊 拍卖行等不计算时间)
Need=103、NeedLevel=时间(分钟)，计算时间方式为： 获得物品即刻计算时间，离线不计算时间、其他方式都计算
Need=104、NeedLevel=时间(分钟)，计算时间方式为： 获得物品即刻计算时间，包含离线也计算时间

[@ItemExpired]
#Act
Sendmsg 3 你到期的装备为 <$ExpiredItemName>

[@HeroItemExpired]
#Act
Sendmsg 3 你的英雄到期的装备为 <$H.ExpiredItemName>
人物身上装备掉落前触发
人物身上装备掉落前触发
QFunction-0.txt

[@CheckDropUseItems]
#Act
Sendmsg 3 掉落位置：<$param1>，掉落物品ID：<$param2>
;触发返回参数,装备位置:<$Param1>,装备IDX:<$Param2>支持STOP,每掉落一件触发一次
创建行会前触发
创建行会前触发
QFunction-0.txt

;此脚为功能脚本，用于实现各种与脚本有关的功能

[@CheckBuildGuild]
#if
checklevelex > 30
#ACT
sendmsg 7 允许加入行会
#elseact
sendmsg 7 禁止加入行会
跨天登录触发
跨天登录触发
QFunction-0.txt

;此脚为功能脚本，用于实现各种与脚本有关的功能

说明: 个人跨天登录触发（引擎0点自动执行一次）
注：不要用于清理全局变量(全局请用机器人脚本)，该触发每个人都会触发一次，0点未登录的跨天登录也会触发，可用于清理个人变量数据等操作

[@ResetDay]
#if
#ACT
mov U1 0
mov u2 0
MOV T1 1=0,2=0,3=0
背包未开启格子数点击触发
背包未开启格子数点击触发
QFunction-0.txt

;此脚为功能脚本，用于实现各种与脚本有关的功能

[@ClosedBagItemClick]
#if
checkgamegold ? 10
small <$ADVBAGSIZE> 120
#ACT
gamegold - 10
MOV N$背包格子数量 <$ADVBAGSIZE>
INC N$背包格子数量 1
EXTBAGOPENITEMCOUNT <$str(N$背包格子数量)>
sendmsg 7 背包格子数量+1
交易前触发
交易前触发
QFunction-0.txt

;此脚为功能脚本，用于实现各种与脚本有关的功能

[@DealBefore]
#if
#ACT
sendmsg 7 交易的对象的玩家名字为：<$DEALPLAYNNAME>
勾选外显时装生效触发
勾选外显时装生效触发
QFunction-0.txt

;此脚为功能脚本，用于实现各种与脚本有关的功能

勾选外显时装生效触发QF：
人物：@ShowFashion
英雄：@HeroShowFashion

取消外显时装时候触发QF:
人物：@NotShowFashion
英雄：@HeroNotShowFashion

命令开启/关闭时装外显
ShowFashion 参数1=(1：显示； 0：关闭)
H.ShowFashion 参数1=(1：显示； 0：关闭)

检测时装外显是否开启：
人物:CheckShowFashion 英雄:H.CheckShowFashion

#if
CheckShowFashion
#act
ShowFashion0
SENDMSG 6 玩家已经开启外显

#if
H.CheckShowFashion
#act
H.ShowFashion 0
SENDMSG 6 英雄已经开启外显
绑定背包满触发
绑定背包满触发
格式：bindEvent 参数1 参数2 参数3
参数1：绑定类型（1：背包满通知）
参数2：是否开启（0：关闭，1：开启）
参数3：触发QF

;QFunction-0.txt
例子：

[@背包满]
#IF
#act
SENDMSG 6 背包满触发QF
输入框非法字符触发
输入框非法字符触发
引擎内默认屏蔽(@、/、\、<、>)字符
;为避免之前玩家设置二级密码或其他验证时输入过相关字符，请在下方触发将其重新设置

[@TextInputErr]
#IF
#act
sendmsg 7 验证包含非法字符，需要重新设置
货币超出21亿触发
货币超出21亿触发
[@ChangeMoneyOut]
#IF
euqal <$PARAM1> 1
#ACT
SendMsg 9 您的货币ID:<$param1>,已经超出21亿上限,当前货币超出<$PARAM2>
注:货币最大容量21亿.增加货币超出部分将会保存在<$PARAM2>
例:玩家身上有10亿货币,脚本命令MONEY 金币 + 200000000后身上货币为21亿
传送戒指传送前触发
传送戒指传送前触发
功能: 传送戒指传送前触发
命令:@BeginTeleport 中止传送戒指传送命令：StopTeleport或stop
示列：

 [@BeginTeleport]
 #act
 StopTeleport
 sendmsg 6 停止传送戒指传送
 系统NPC商店购买前触发
 系统NPC商店购买前触发[@UserBuyItem]
 说明: QF脚本触发
 
 [@UserBuyItem]
 #if
 #ACT
 sendmsg 7 购买了NPC商店物品
 ;注:系统NPC商店为盟重药店等,非商城与摆摊
 释放技能触发传递参数
 释放技能触发传递参数
 
 ;说明:对目标人物释放技能时对方触发参数传递
 QFunction-0.txt
 ;此脚为功能脚本，用于实现各种与脚本有关的功能
 ;说明:11=技能ID
 
 [@MagTagFuncEx11]
 #act
 SENDMSG 5 玩家<$param2>,释放的技能名字是<$MAGICNAME(<$param1>)>,技能ID是<$param1>
修改分辨率触发
修改分辨率触发
;QFunction-0.txt

[@SETSCREEN]
#IF
#ACT
sendmsg 5 分辨率改变触发宽【<$SCREENWIDTH>】高【<$SCREENHEIGHT>】
套装穿脱套装触发
套装穿脱套装触发
例子：

[@GroupItemOnEX]
#IF
#ACT
SENDMSG 5 当前穿套装触发的套装ID是<$param1>

[@GroupItemOffEX]
#IF
#ACT
SENDMSG 5 当前脱套装触发的套装ID是<$param1>
占领沙巴克触发
占领沙巴克触发

[@GetCastle0]
#IF
#SAY
沙巴克已经被占领
丢弃金币前触发
丢弃金币前触发
范例：

[@DropGoldfront]
#IF
large <$param1> 2000
#ACT
SENDMSG 5 丢弃金币数量是<$param1>
挖肉触发
挖肉触发
;QFunction-0.txt

[@ButchItem]
#IF
EQUAL U1 0
#ACT
sendmsg 7 有挖肉动作时触发支持stop
BREAK
#IF
EQUAL U1 1
#ACT
stop
行会联盟触发
行会联盟触发

[@GuildApplyBefore]
#if
#act
SENDMSG 5 我方跟行会【<$param1>】联盟成功，联盟时长：<$param2>小时，联盟消耗货币ID是【<$param3>】，数量是【<$param4>】
PK值改变触发
PK值改变触发

[@pkpointchanged]
#if
#act
sendmsg 5 PK点变化了，当前为<$PKPOINT>
武器加诅咒前触发
武器加诅咒前触发

[@MakeWeaponUnLuck]
#if
#act
STOP
SENDMSG 5 你武器没有增加诅咒
伤害反弹触发
伤害反弹触发
改变伤害命令:Return 伤害值

[@ReboundHurt]
#act
Return 200
SENDMSG 9 伤害反弹触发了<$Param1>=伤害值,<$Param2>=技能ID，Return改变反弹伤害值
忽视防御触发
忽视防御触发

[@IgnoreDef]
#act
SENDMSG 9 忽视防御触发了
进入连接点前触发
进入连接点前触发
[@beforeroute]
#act
SENDMSG 0 进入连接点触发了-进入的地图是：<$PARAM1>坐标[<$PARAM2>-<$PARAM3>]
属性改变触发
属性改变触发
人物属性改变触发 //[@SendAbility]
英雄属性改变触发 //[@HeroSendAbility]

;人物属性改变触发QF

[@SendAbility]
#act
SENDMSG 0 人物属性已经改变
;英雄属性改变触发QF

[@HeroSendAbility]
#act
SENDMSG 0 英雄属性已经改变
NPC商店功能
NPC商店功能
商店物品价格由cfg_item.xls 和cfg_equip.xls 字段:Price设置

交易类型npc开头那些数字的解释
%100这个百分比是表现了这里的物价,%100是原始物价,%150是1.5倍物价
接着看到+19 +20 +21这些数字,不同的数字组合代表不同的含义,
+19 +20 +21是项链店,所有项链可以在这里维修和交易
+22 +23是戒指店,所有戒指可以在这里维修和交易
+24 +26是手镯店,所有手镯可以在这里维修和交易
+3 +25 +30是杂货店,所有杂货可以在这里维修和交易
+3 +4是书店,所有图书可以在这里维修和交易
+0 +42是药店,所有药剂可以在这里维修和交易
+10 +11是衣服店,所有衣服可以在这里维修和交易
+15是头盔店,所有头盔可以在这里维修和交易
+5 +6 +43是兵器店,所有兵器可以在这里维修和交易
+1 +40是肉店,所有肉可以在这里维修和交易

功能标志说明：
;买物品 @buy
;卖物品 @sell
;炼药 @makedrug
;存仓库 @storage
;取仓库 @getback
;升级武器 @upgradenow
;取回升级武器 @getbackupgnow
;修理 @repair
;特殊修理 @s_repair
;发祝福语 @@sendmsg

[Goods]下面参数解释
物品名称 可以购买数量 卖完后刷新时间

;杂货铺例子如下:
;——————————————-

(@buy @sell @s_repair )
%100
+1
+3
+30
+25
+45
+62
+63
+64
[@main]
#IF
#SAY
欢迎. 我可以为你做什么吗?\ \
<购买/@buy> 物品\
<出售/@sell> 物品\
<离 开/@exit>

[@buy]
你需要哪种物品呢?\ \
<返 回/@Main>

[@sell]
#IF
#SAY
我们出售蜡烛，护身符，卷轴，修理液等.\ \
<返 回/@Main>


[Goods]
回城卷 10 5
回城卷包 10 5
随机传送卷 10 5
随机传送卷包 10 5
地牢逃脱卷 20 5
地牢逃脱卷包 20 5
行会回城卷 20 5
行会回城卷包 20 5
护身符 50 5
超级护身符 50 5
修复油 5 5
灰色药粉(少量) 25 5
黄色药粉(少量) 25 5
灰色药粉(中量) 23 5
黄色药粉(中量) 23 5
灰色药粉(大量) 20 5
黄色药粉(大量) 20 5
挂机系统
挂机配置
挂机状态,不打弓箭手,护卫等一些特定怪物 判定怪物表的字段为Race值为: 55、110、111、112、11

挂机脚本下载

例子:

[@开启挂机]
#IF
#act
StartAutoPlayGame
SENDMSG 5 开始挂机成功

[@停止挂机]
#IF
#act
StopAutoPlayGame
SENDMSG 5 停止挂机成功
;写到QFunction-0.txt

[@StartAutoPlayGame]
#if
#ACT
SENDMSG 7 开始挂机触发

[@StopAutoPlayGame]
#if
#ACT
SENDMSG 7 关闭挂机触发
光速拾取小精灵
光速拾取小精灵

cfg_monster.xls怪物表格式:Race=216

召唤小精灵格式:CREATESPRITE 精灵名称

检测小精灵格式:CHECKSPRITELEVEL 精灵名称 ;不写就是检测全部

回收小精灵格式:RELEASESPRITE

小精灵模式: 1=捡取 2=不捡取

自动拾取模式:PICKUPITEMS 参数1 参数2 参数3

参数1; 0=人物为中心捡取，1=小精灵为中心捡取

参数2; 拾取范围 (32位最大：6格 64位最大：8格)

参数3; 捡取毫秒间隔最小500毫秒

说明:小精灵移动速度,到怪物表里面可以设置

;例子

[@召唤小精灵]
#IF
#ACT
CREATESPRITE 月之精灵


[@检测小精灵]
#IF
CHECKSPRITELEVEL
#ACT
Sendmsg 6 有小精灵
#ELSEACT
Sendmsg 6 没有小精灵


[@回收小精灵]
#IF
#ACT
RELEASESPRITE



[@设置小精灵模式1捡取2不捡]
#IF
#ACT
SETSPRITEMODE 1



[@开启自动拾取模式]
#If
#Act
PICKUPITEMS 1 3 1000
首饰盒设置
首饰盒设置(神佑、生肖)
M2-选项-功能设置-其他设置 把首饰盒功能开启才可以使用

开启首饰盒格式:SetSndaItemBox 1 (0关闭,1开启)
开启首饰盒触发:[@OpenSndaItemBox]

QFunction-0.txt 加入如下脚本

[@OpenSndaItemBox]
#act
;如果那个首饰盒按钮是灰色的，点击那个按钮就会触发这个，然后使用命令SetSndaItemBox开启后，按钮就会变彩色，然后点击按钮就可以打开首饰盒子
SetSndaItemBox 1
SENDMSG 6 人物首饰盒开启成功
关闭人物首饰盒：

[@main]
#act
SetSndaItemBox 0
SENDMSG 6 已关闭

[@HeroOpenSndaItemBox]
#IF
#ACT
H.SetSndaItemBox 1
SENDMSG 6 英雄首饰盒开启成功
关闭英雄首饰盒：

[@main]
#act
H.SetSndaItemBox 0
SENDMSG 6 英雄首饰盒已关闭
首饰盒12个装备,StdMode值 100~111

首饰盒装备的修理，在NPC文件头增加以下代码

(@buy @sell @repair @s_repair)
%100
+100
+101
+102
+103
+104
+105
+106
+107
+108
+109
+110
+111
首饰盒支持CheckItemW TakeW AutoTakeOnItem AutoTakeOffItem这4个脚本命令

[@TakeOnX]
首饰盒穿装备触发 X值=30~41

[@TakeOffX]
首饰盒脱装备触发 X值=30~41

首饰盒装备，人物死亡掉落设置在(M2-选项-参数设置-人物死亡-首饰盒)
首饰盒装备是否掉持久设置(M2-选项-功能设置-其他控制)

;——————————————————首饰盒常量
<$GODBLESSITEM1>—-<$GODBLESSITEM12>
拍卖行系统[!]
拍卖行系统


设置1：道具表Data\cfg_item.xls
字段:StdMode=41 Shape=99 为拍卖行交易货币 最少设置一种货币否则拍卖行打不开
字段:Looks=货币显示的图标
设置2：道具表Data\cfg_item.xls和装备表Data\cfg_equip.xls
显示排序#分类名称
字段:auctionby 拍卖行分类
格式:1#祖玛系列 2#圣战系列
按照职业显示:JOB字段 0=战士 1=法师 2= 道士

拍卖行下架,禁止下架触发 QF触发

[@CanGetBackPaimaiItem]
#IF
#ACT

;ALLOWPAIMAI 1(为禁止，其他或者不填为允许)
ALLOWPAIMAI 1
sendmsg 5 禁止取回拍卖物品<$STR(S0)>
拍卖行禁止上架和上架触发

[@CanPaimaiItem]
#IF
#ACT
;ALLOWPAIMAI 1(为禁止，其他或者不填为允许)
ALLOWPAIMAI 1
sendmsg 5 禁止上架物品<$STR(S0)>
拍卖购买物品触发,竞价触发,获取购买当前物品名称

[@BuyPaimaiItem]
#IF
EQUAL S0 屠龙
#ACT

;ALLOWPAIMAI 1(为禁止，其他或者不填为允许)
ALLOWPAIMAI 1
SENDMSG 6 当前物品<$STR(S0)>禁止购买

[@BiddingPaimaiItem]
#IF
EQUAL S0 屠龙
#ACT

;ALLOWPAIMAI 1(为禁止，其他或者不填为允许)
ALLOWPAIMAI 1
SENDMSG 6 当前物品<$STR(S0)>禁止竞价


[@GetPaimaiItem]
#IF
ISONMAP 0150
#ACT
SENDMSG 6 当前地图禁止使用我的竞拍【领取】功能
宝箱系统
游戏开宝箱功能
功能：双击可以打开宝箱物品

宝箱数据库相关数据:
宝箱数据库设置:StdMode=31 Shape=1-99(Shape不要和其他物品有冲突) Source= 宝箱可摇次数;不写或为空默认摇1次 摇箱子次数存放在N0变量中 Reserved=1
钥匙数据库设置:StdMode=40 Shape=1-99 (Shape不要和其他物品有冲突)

宝箱播放动画:data\cfg_game_data.xls
字段:boxtexiao
格式:宝箱Shape值#宝箱默认特效#宝箱开启动画特效#宝箱转动特效|Shape值#宝箱默认特效#宝箱开启动画特效#宝箱转动特效
例子:15#4530#4511#4512|16#4531#4513#4514|17#4532#4515#4516|18#4533#4517#4518|18#4534#4519#4520|

设置宝箱物品表:data\cfg_box.xls
IDX:从1-99
BOXname:宝箱名称
ITEModds:可得到物品 (物品#数量#几率|物品#数量#几率) 数字越大几率越低
ITEMhit:中间默认一格 (物品#数量#几率|物品#数量#几率) 数字越大几率越低
Nohit:不可以得到的物品 (物品#数量#几率|物品#数量#几率) 数字越大几率越低

宝箱增加获得物品时触发Q-Function中的@GetBoxsItemX脚本段,其中X表示当前宝箱的Shape值,
当前获得的物品名称放在人物的S0变量中,重摇箱子次数在N0中
禁止开启宝箱:NOTALLOWOPENBOX (0或为空,1) 0=默认开启 1=不允许开启
例如我们在物品数据中添加一个叫做经验500000的物品,
打开檀木宝箱获得此物品时自动增加50W经验值,那么编写如下脚本:

开启箱子获得物品触发:

[@GetBoxsItem15]
#IF
EQUAL S0 经验500000
#ACT
Take 经验500000
ChangeExp + 500000
SENDMSG 6 你获得了物品:<$STR(S0)>
Break
摇箱子触发:

[@CanReOpenBox15]
#IF
CHECKITEM 金条 1
#ACT
SendMsg 5 当前宝箱剩余可摇次数为[<$BOXCANREOPENCOUNT>]次
BREAK
#ELSEACT
NOTALLOWOPENBOX 1
SENDMSG 5 你没有金条禁止摇箱子
BREAK
功能: 使用脚本命令开宝箱
格式: OpenDragonBox 编号(1—99) 次数(不读数据表次数,只认这里的次数)

;例子: 脚本开启10次宝箱.

[@开启宝箱]
#IF
CheckGold 10000
#ACT
OpenDragonBox 15 10
Take 金币 10000
#ELSESAY
没钱还想开宝箱
宝宝系统
宝宝相关触发和相关功能
[@SlavePower+行为代码]

QFunction-0.txt触发



设置宝宝攻击伤害，N0变量存储宠物等级
怪物的行为代码，比如114，RETURN伤害值

设置该宝宝行为攻击上限

RETURN 参数1

参数1：伤害值

;与[@SlavePowerXX]配套使用

;示例

[@SlavePower114]
#IF
;检测该宝宝等级为6级时
EQUAL N0 6
#ACT
RETURN 200
人物宝宝叛变触发

QFunction-0.txt触发

[@MobTreachery]
#IF
#ACT
SENDMSG 6 你的宝宝<$MOBTREACHERYNAME>叛变了
英雄宝宝叛变触发
QFunction-0.txt触发

[@HeroMobTreachery]
#IF
#ACT
SENDMSG 6 你的宝宝<H.$MOBTREACHERYNAME>叛变了
宝宝升级触发
QFunction-0.txt触发

[@Slaveupgrade]
#IF
#ACT
SENDMSG 6 你的宝宝<$SLAVEUPGRADENAME>升级了 

获得宝宝触发
QFunction-0.txt触发
```css
[@Slavebb]
#IF
#ACT
SENDMSG 7 你获得宝宝<$SLAVEBBNAME>
宝宝被攻击和攻击别人宝宝触发

QFunction-0.txt触发

[@SlaveDamage]
#IF
#ACT
SENDMSG 7 宝宝被[<$darlingpet>]攻击了

[@HitSlave]
#IF
#ACT
SENDMSG 7 你攻击了[<$darlingpet>]的宝宝
杀死宝宝触发

QFunction-0.txt触发

[@KillSlave]
#IF
EQUAL <$USERNAME> <$KILLSLAVEMASTERNAME>
#ACT
SendMsg 5 你杀死了自己的宝宝.
#elseact
SendMsg 5 你杀死了<$KILLSLAVEMASTERNAME>的宝宝.
;宝宝主人名字常量:<$KILLSLAVEMASTERNAME>

自己宝宝死亡触发

QFunction-0.txt触发

[@SelfKillSlave]
#IF
#ACT
SendMsg 6 <$USERNAME>你的宝宝<$SLAVEBBNAME>死了
英雄获得宝宝触发

QFunction-0.txt触发

[@heroSlavebb]
#IF
#ACT
SENDMSG 6 你的英雄获得了<$SLAVEBBNAME>宝宝
杀死自己指定宝宝

KillCallMob 参数1 参数2 参数3

参数1：名字

参数2：数量

参数3：方式(为空或者0有死亡动画 1直接消失)

;示例一：

[@杀死自己指定宝宝]
#IF
#ACT

;把自己宝宝杀死,有死亡动画
KILLCALLMOB 虎卫 1
SENDMSG 5 你的虎卫宝宝被杀死了.
示例二：

[@杀死自己指定宝宝]
#IF
#ACT

;把自己宝宝杀死,没有死亡动画
KILLCALLMOB 虎卫 1 1
SENDMSG 5 你的虎卫宝宝被杀死了.
杀死自己全部宝宝
KILLSLAVE

;示例:

[@杀死全部宝宝]
#IF
#ACT
KILLSLAVE
SENDMSG 5 你的宝宝全部杀死了
检测自己和宝宝之间的距离
CheckSlaveInRange 参数1 参数2

参数1：名字

参数2：距离
;说明：此命令的主要作用是配合128类型的宝宝使用(可模仿押镖任务).

;示例：

[@宝宝距离]
#IF
CheckSlaveInRange 月灵 5
#SAY
你的月灵在身边
#ELSESAY
你的月灵宝宝跑哪里去了?
直接调整人物宝宝的等级
ChangeSlaveLevel 参数1 参数2 参数3 参数4
参数1：名字
参数2：操作符(+ = -)
参数3：等级(1-7)
参数4：第几只宝宝(为空或为0=全部宝宝，1~99=第几只宝宝)

示例：

[@调整所有宝宝等级]
#IF
#ACT
;把虎卫的等级调整到7级.
ChangeSlaveLevel 虎卫 = 7

[@调整第1个宝宝等级]
#IF
#ACT
ChangeSlaveLevel 虎卫 =  7 1
脚本召唤宝宝
格式：RECALLMOB 参数1 参数2 参数3 参数4 参数5 参数6 参数7

参数1：怪物名称

参数2：宝宝等级(最高为7) —-级别越高伤害越高

参数3：叛变时间(分钟)

参数4：是否自动变色（0或为空不改变颜色) (1=宝宝自动变身上颜色1-7)

参数5：预留(填0)

参数6：预留(填0)

参数7：设置大于0，检测时不计算该宝宝数量(仅M2控制的召唤数量)

;示例：

[@召唤宝宝]
#IF
#ACT
;召唤宝宝30分钟后叛变,七彩变色
RECALLMOB 神兽 7 30 1
SENDMSG 0 好好看着自己的宝宝，不要乱咬人。
检查玩家所带宝宝数量
格式：CHECKSLAVECOUNT 参数1 参数2 参数3

参数1：操作符(> < =)

参数2：数量

参数3：怪物名称(为空检测全部 怪物名称检测指定怪物数量)

;示例一:

[@宝宝数量]
#IF
CHECKSLAVECOUNT < 5
#ACT
SENDMSG 6 你的宝宝总数量为5个。
#ELSEACT
SENDMSG 6 你的宝宝总数量不为5个。
;示例二：

[@宝宝白虎数量]
#IF
CHECKSLAVECOUNT < 5 白虎
#ACT
SENDMSG 6 你的白虎宝宝总数量为5个。
#ELSEACT
SENDMSG 6你的白虎宝宝总数量不为5个。
检查宝宝等级
CHECKSLAVELEVEL 参数1 参数2

参数1：操作符(> < =)

参数2：等级

;示例：

[@检测宝宝等级]
#IF
CHECKSLAVELEVEL = 5
#SAY
宝宝的等级等于5级。
#ELSESAY
宝宝的等级不等于5级。
检测人物宝宝名字
CHECKSLAVENAME 参数1

参数1：宝宝名字

;示例：

[@检测宝宝名字]
#IF
CHECKSLAVENAME 虎卫
#ACT
SENDMSG 5 提示:你的宝宝叫虎卫
#ELSEACT
SENDMSG 5 提示:你的宝宝不叫虎卫
改变宝宝名字颜色

ChangeSlaveNameColor 参数1 参数2 参数3

参数1：宝宝名字宝宝名字

参数2：颜色(0-255)

参数3：时间(-1或空为永久)

;示例：

[@改变宝宝名字颜色]
#IF
CHECKLEVELEX > 0
#ACT
CHANGESLAVENAMECOLOR 虎卫 249
指定宝宝立即叛变的脚本命令
GetCallMob 参数1
参数1：宝宝名称

;示例：

[@叛变]
#if
#ACT
GETCALLMOB 神兽
#say
你的神兽已经叛变
调整宝宝攻击人物的威力倍率

ChangeSlaveAttackHumPowerRate 参数1 参数2

参数1：宝宝名称(带数字和不带数字都可以)

参数2：攻击人物威力倍率(威力倍数为0时不攻击人物, 110=攻击人物倍数1.1倍)

;示例一：

[@神兽不攻击人物]
#if
CHECKSLAVENAME 神兽
#ACT
ChangeSlaveAttackHumPowerRate 神兽 0
sendmsg 6 神兽不攻击人物
#elseact
sendmsg 6 请先把神兽召唤出来
;示例二：

[@神兽攻击人物倍数1点1倍]
#if
CHECKSLAVENAME 神兽
#ACT
ChangeSlaveAttackHumPowerRate 神兽 110
sendmsg 6 神兽攻击人物1.1倍攻击力
#elseact
sendmsg 6 请先把神兽召唤出来
获取当前宝宝名字和宝宝等级
GetSlaveInfo 参数1 参数2 参数3 参数4

参数1：第几只宝宝

参数2：宝宝名字存取变量

参数3：宝宝等级存取变量

参数4：是否带数字保存(0或者空不带 1=带宝宝后面数字)

;示例一：

[@宝宝名字和等级不带数字]
#IF
#ACT
GetSlaveInfo 1 S$宝宝名字1 N$宝宝等级1
GetSlaveInfo 2 S$宝宝名字2 N$宝宝等级2
SENDMSG 6 <$STR(S$宝宝名字1)>---<$STR(N$宝宝等级1)>
SENDMSG 6 <$STR(S$宝宝名字2)>---<$STR(N$宝宝等级2)>
;示例二：

[@宝宝名字和等级带数字]
#IF
#ACT
GetSlaveInfo 1 S$宝宝名字1 N$宝宝等级1 1
GetSlaveInfo 2 S$宝宝名字2 N$宝宝等级2 1
SENDMSG 6 <$STR(S$宝宝名字1)>---<$STR(N$宝宝等级1)>
SENDMSG 6 <$STR(S$宝宝名字2)>---<$STR(N$宝宝等级2)>
修改宝宝属性值

CHANGEMOBABILITY 参数1 参数2 参数3 参数4

参数1：宝宝名称(不需要带数字)

参数2：属性位置

;属性位置:1=防御下限 2=防御上限 3=魔御下限 4=魔御上限 5=攻击下限 6=攻击上限 7=魔法下限 8=魔法上限 9=道术下限 10=道术上限 11=MaxHP 12=MaxMP 13=移动速度(百分比) 14= 攻击速度(百分比)
参数3：操作符(+ - =)

参数4：时间（属性值最大21亿）

;示例：

[@main]
#IF
#ACT
CHANGEMOBABILITY 神兽 11 + 10000 9999
SENDMSG 7 你的神兽增加了HP+10000
恢复宝宝血量

MEBabyHP 参数1 参数2 参数3 参数4

参数1：宝宝名称

参数2：操作符号(+ - =)

参数3：血量值

参数4：是否区分数字(0不区别,1区别)

;示例:

[@修改神兽血量]
#IF
#ACT
MEBabyHP 神兽 = 99999 0
sendmsg 7 您的BB恢复了99999点血

[@修改神兽1血量]
#IF
#ACT
MEBabyHP 神兽1 = 99999 1
sendmsg 7 您的BB恢复了99999点血
宝宝在线改名命令

ChangeBmz 参数1 参数2

参数1：新名字

参数2：原有名字（如果原有名字为空，则把所有宝宝的名字都改成新名字）

;示例:

[@ChangeBmz]
#IF
#ACT
ChangeBmz 超级神兽
SendMsg 5 你所有宝宝名字修改为超级神兽！


[@ChangeBmz1]
#IF
CHECKSLAVENAME 神兽
#ACT
ChangeBmz 超级神兽 神兽
SendMsg 5 你的神兽宝宝名字成功修改为超级神兽！
#ELSEACT
SENDMSG 5 提示:你的宝宝名字不叫神兽
将自己宝宝移动至指定坐标
MOVESLAVE 参数1 参数2 参数3
参数1: 0全部BB 大于0为第几只BB
参数2: 新X坐标
参数3: 新Y坐标

;例子:

#IF
#ACT
MOVESLAVE 0 333 333
sendmsg 7 将BB移动到当前地图的333,333坐标中
增加宝宝嘲讽命令
格式：MOBDOTAUNT 参数1 参数2 参数3
参数1：第几个宝宝（第一个宝宝为0）
参数2：距离人物格子数
参数3：受嘲讽影响的怪物等级上限（不大于指定等级均会被吸引）

;示例：

ACT
MOBDOTAUNT 0 20 1000
sendmsg 9 宝宝嘲讽
召唤宝宝命令
格式：RECALLMOBEX 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8 参数9 参数10 参数11 参数12 参数13
参数1：怪物名称
参数2: 宝宝当前地图出生点X（0默认在人物身边）
参数3: 宝宝当前地图出生点Y（0默认在人物身边）
参数4：宝宝等级(最高为7) ，级别越高伤害越高
参数5：数量
参数6：叛变时间(分钟)
参数7：是否自动变色（0不改变颜色，建议填0，填1-7为宝宝身上颜色值[颜色有1-7种颜色]，填-1为自动变色，宝宝攻击力会随颜色变化，不建议使用)
参数8：设置大于0，检测时不计算该宝宝数量(仅M2控制的召唤数量)
参数9：宝宝不升级（0：宝宝升级，1：宝宝）
参数10：隐藏主人名（0：不隐藏；1：隐藏）
参数11：继承人物伤害百分比 （攻速移动速度等无法继承）
参数12：宝宝血量数值（填的数字是多少宝宝总血量就是多少，填0表示按参数11的，）
参数13: BUFF ID 多个BUFF ID用#号连接
称号系统
称号系统
称号ICON路径：stab\res\private\title_icon

StdMode=70
Name 称号的名称，该名称外观是否显示，由Reserved字段控制
Shape 称号编号，触发用的
Color 颜色 0~255
Reserved 显示DB中的名字（0默认显示名字+图标 1不显示数据库的称号名字 2不显示数据库的称号名字和头顶图标 )
Anicount 大于0时，无需设置为当前称号，属性就可以叠加到人物。等于0时，需要设置为当前称号，该称号的属性才会叠加到人物
Looks 称号图片的开始位置
DuraMax 可使用时间，单位小时
其他就等同于装备属性

玩家改变使用称号或刚上线有使用到称号，触发：QFunction的
人物：[@TitleChanged_X]
英雄：[@HeroTitleChanged_X]
X代表物品cfg_equip.xls中的Shape字段

玩家取消使用称号时，触发：QFunction的
人物：[@Untitled_X]
英雄：[@HeroUntitled_X]
X代表物品cfg_equip.xls中的Shape字段

比如

[@TitleChanged_1]
#IF
#ACT
伟大的【沙巴克城主】上线了
第三步：使用脚本命令增加人物称号

称号对应NPC命令:

检测人物是否有某个称号
CHECKTITLE 称号名称(也就是在物品数据库增加的那个称号物品名称)

增加人物称号
CONFERTITLE 称号名称(也就是在物品数据库增加的那个称号物品名称) 是否设置为当前称号(1=设置为当前称号)

删除人物称号
DEPRIVETITLE 称号名称(也就是在物品数据库增加的那个称号物品名称,多个称号请用,逗号隔开批量删除)

[@增加称号]
#IF
CHECKFENGHAOCOUNT > 29
#ACT
SENDMSG 6 已经有了所有称号
BREAK

#IF
NOT CHECKTITLE 巅峰战神 //检测没有有这个称号
#ACT
CONFERTITLE 巅峰战神 //授予称号
#ELSEACT
SENDMSG 6 已经有了该称号

[@删除称号]
#IF
CHECKTITLE 巅峰战神
#ACT
DEPRIVETITLE 巅峰战神,巅峰法神,巅峰道神 //批量删除称号
;DEPRIVETITLE ALL //删除所有称号
功能：检查玩家所有称号的数量
格式：CHECKFENGHAOCOUNT 操作符(<,>,=) 数量(0-30)

称号改变属性及时刷新
称号物品DuraMax=0时，称号可以无限时间使用
赋予新称号，将标注为未使用状态，激活称号后才开始计时
邮件系统[!]
邮件系统(最多未读100封邮件,超过自动删除第1封)
;绑定物品规则

邮件给物品格式:MailGIVE 物品名称 数量 绑定类型#绑定类型#绑定类型#绑定类型

发送邮件格式:SendMail 自定义邮件ID 邮件标题 邮件内容

获取自定义邮件ID:<$LASTMAILOPTYPEID>

绑定类型: 0=禁止扔 1=禁止交易 2=禁止存 3=禁止修 4=禁止出售 5=禁止爆出 6=丢弃消失 7=死亡必爆(死亡爆出来后，该属性就会删除，在捡起来戴上，就没有死亡必爆了) 8=禁止摆摊或上架拍卖行

;给予邮件物品命令,要在发送邮件消息命令前面
[@例子]
#IF
#act
MailGIVE 木剑 1 0#1#2#3#4#5#6#7#8
SendMail 1 系统奖励 你好<$USERNAME>奖励你木剑1把,请点提取!
;给予邮件物品命令,要在发送邮件消息命令前面
[@给予带规则物品]
#IF
#ACT
MailGIVE 木剑 1 0#1#2#3#4#5#6#7#8
SendMail 1 系统奖励 你好<$USERNAME>奖励你木剑1把带绑定规则,请提取
触发QFunction-0.txt
;阅读触发

[@ReadMail] 
#IF
EQUAL <$LASTMAILOPTYPEID> 1
#ACT
SENDMSG 0 你阅读了ID:<$LASTMAILOPTYPEID>的邮件
;提取触发

[@GetMailItem] 
#IF
EQUAL <$LASTMAILOPTYPEID> 1
#ACT
SENDMSG 0 你提取了ID:<$LASTMAILOPTYPEID>的邮件
新任务系统
新任务系统
任务表:cfg_newtask.xls

接取任务格式:NEWPICKTASK 任务ID

刷新进行中任务状态格式:NEWCHANGETASK 任务ID 任务状态标识1~9 (可以做进度任务) 如:当前杀怪 2/10 配合任务表%s

完成任务格式:NEWCOMPLETETASK 任务ID

删除任务格式:NEWDELETETASK 任务ID

任务指定打怪格式:KILLMOBAPPOINT 地图 坐标X 坐标Y 范围 怪物名称|怪物名称

任务停止打怪格式:STOPAUTOATTACK

寻路打开NPC面板格式:OPENNPCSHOWEX NPC的ID 范围(如果不在同屏，或者超过这个范围自动传送到NPC附近) 传送NPC附近几格范围

增加NPC头顶特效格式:SETNPCEFFECT NPC的ID 特效ID X坐标 Y坐标 特效ID:(问号5056 感叹号5055) 注:只能增加一个NPC

删除NPC头顶特效格式:DELNPCEFFECT NPC的ID

任务栏置顶:TASKTOPSHOW 任务ID

任务打开面板：OPENHYPERLINK 面板ID 状态(1= 任务专用打开面板)

@PickTask 接取任务触发

@ClickNewTask 点击任务触发

@ChangeTask 刷新任务触发

@CompleteTask 完成任务触发

@DeleteTask 删除任务触发

当前点击任务常量:<$CURRTASKID>

[@接取任务]
#IF
#ACT
NEWPICKTASK 1

[@刷新当前任务状态]
#IF
#ACT
;这里的状态标识支持0~9 配合任务表里面的%s去刷新状态 
;第一个%s对应第一个状态标识 第二个%s代表第二个状态标识 以此类推
NEWCHANGETASK 1 <$STR(U0)> <$STR(U1)> <$STR(U2)> <$STR(U3)>


[@完成任务]
#IF
#ACT
NEWCOMPLETETASK 1

[@删除任务]
#IF
#ACT
NEWDELETETASK 1
;QFunction-0.txt触发

[@PickTask]
#if
#ACT
SENDMSG 6 你接取了任务！！！！！
BREAK

[@ChangeTask]
#if
#ACT
SENDMSG 6 你改变了任务！！！！！
BREAK

[@CompleteTask]
#if
#ACT
SENDMSG 6 你完成了任务！！！！！
BREAK

[@DeleteTask]
#if
#ACT
SENDMSG 6 你删除了任务！！！！！
BREAK

[@ClickNewTask]
#if
#ACT
SENDMSG 6 你点击了任务为ID:<$CURRTASKID>！！！！！
BREAK
押镖系统
押镖系统

怪物数据库cfg_monster.xls配置
RACE=128 RaceImg=19
Appr=290普通镖车
Appr=291高级镖车
Appr=293超级镖车

功能:镖车自动寻路到指定坐标
格式:Dartmap 333 333 0 X坐标 坐标Y 人物离镖车几格内镖车自动寻路 为空或0 不检测镖车和人物范围自动到设置坐标 范围:1~12格

功能:镖车人物下线和设置镖车存活时间
格式:镖车存活时间 DartTime 60 1 镖车存活多少秒 下线是否消失 为空或0消失，1为下线不消失到时间消失

杀死镖车触发
范例：

[@CarDie]   杀死镖车触发
#IF
#act
SENDMSG 7 你杀死了<$KILLSLAVEMASTERNAME>的镖车<$KILLMONNAME>
QFunction-0.txt 触发

//;镖车到达指定寻路触发(只支持镖车自动寻路到坐标点触发)

[@CarPathEnd]
#IF
#ACT
SENDMSG 7 你的镖车达到了指定位置
//;镖车切换当前地图触发(只支持坐标点切换地图,不支持传送切换地图)

[@LeaveDart]
#IF
#ACT
SENDMSG 7 你的镖车切换了地图
//;人物离开又进入镖车范围触发(只支持镖车跟着人物走的模式触发)

[@CarFindMaster]
#IF
#ACT
SENDMSG 7 你的进入了镖车自动寻路范围

[@SlaveDamage]
#IF
CHECKSLAVENAME 普通镖车
#ACT
SENDMSG 7 你的普通镖车被攻击了

[@HitSlave]
#IF
CHECKSLAVENAME 普通镖车
#act
SENDMSG 7 攻击了别人的普通镖车
//;龙门镖局案例

[@MAIN]
<Img|height=222|img=public/bg_npc_01.png|move=0|bg=1|reset=1|show=0>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Text|x=25|y=20|color=255|size=12|text=押镖规则：>
<Text|x=25|y=40|color=255|size=12|text=1、接受镖车后请在5分钟内将镖车安全护送到 土城“镖务总管（351:286）处>
<Text|x=25|y=60|color=255|size=12|text=2、经验介绍：普通镖车1000W经验 高级镖车2000W经验 超级镖车3000W经验>
<Text|x=25|y=80|color=255|size=12|text=3、系统会随机分配镖车的等级，镖车等级越高经验越高，劫镖可获使对方无法押镖！>
<Text|x=25|y=100|color=255|size=12|text=4、押人物死亡、小退、护送超时、镖车被毁等一律将视为押镖失败>
<Text|x=25|y=120|color=255|size=12|text=5、每个玩家均可<免费押镖[5]次当前押镖次数：<$HUMAN(押镖次数)>次>
<Text|x=25|y=140|size=12|color=255|text=┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄>
<Text|x=39.0|y=160.0|color=251|size=16|text=护送镖车|link=@护送镖车>
<Text|x=364.0|y=160.0|color=251|size=16|text=关闭窗口|link=@exit>
<Text|x=23.0|y=183.0|color=255|size=12|text=┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄>
//;镖车自动寻路到坐标点

//;龙门镖局-3.txt

[@护送镖车]
#IF
CHECKVAR HUMAN 押镖次数 < 5
#ELSEACT
MESSAGEBOX 你的押镖次数已经大于5次了
BREAK

#OR
CHECKSLAVENAME 普通镖车
CHECKSLAVENAME 高级镖车
CHECKSLAVENAME 超级镖车
#ACT
MESSAGEBOX 你当前已经有镖车了
BREAK

#IF
RANDOM 5
#ACT
MOV S$镖车名称 超级镖车
RECALLMOB <$STR(S$镖车名称)> 0 200 0
DartTime 300 1
Dartmap 349 325 0
CALCVAR HUMAN 押镖次数 + 1
SAVEVAR HUMAN 押镖次数
SendCenterMsg 251 249 [<$USERNAME>]成功接到了一个【<$STR(S$镖车名称)>】的任务，劫镖可使对方无法押镖！ 1 30
GOTO @MAIN
BREAK

#IF
RANDOM 2
#ACT
MOV S$镖车名称 高级镖车
RECALLMOB <$STR(S$镖车名称)> 0 200 0
DartTime 300 1
Dartmap 349 325 0
CALCVAR HUMAN 押镖次数 + 1
SAVEVAR HUMAN 押镖次数
SendCenterMsg 251 249 [<$USERNAME>]成功接到了一个【<$STR(S$镖车名称)>】的任务，劫镖可使对方无法押镖！ 1 30
GOTO @MAIN
BREAK
#ELSEACT
MOV S$镖车名称 普通镖车
RECALLMOB <$STR(S$镖车名称)> 0 200 0
DartTime 300 1
Dartmap 349 325 0
CALCVAR HUMAN 押镖次数 + 1
SAVEVAR HUMAN 押镖次数
SendCenterMsg 251 249 [<$USERNAME>]成功接到了一个【<$STR(S$镖车名称)>】的任务，劫镖可使对方无法押镖！ 1 30
GOTO @MAIN
BREAK
//;镖车跟着人物走

[@护送镖车]
#IF
CHECKVAR HUMAN 押镖次数 < 5
#ELSEACT
MESSAGEBOX 你的押镖次数已经大于5次了
BREAK

#OR
CHECKSLAVENAME 普通镖车
CHECKSLAVENAME 高级镖车
CHECKSLAVENAME 超级镖车
#ACT
MESSAGEBOX 你当前已经有镖车了
BREAK

#IF
RANDOM 5
#ACT
MOV S$镖车名称 超级镖车
RECALLMOB <$STR(S$镖车名称)> 0 200 0
DartTime 300 1
CALCVAR HUMAN 押镖次数 + 1
SAVEVAR HUMAN 押镖次数
SendCenterMsg 251 249 [<$USERNAME>]成功接到了一个【<$STR(S$镖车名称)>】的任务，劫镖可使对方无法押镖！ 1 30
GOTO @MAIN
BREAK

#IF
RANDOM 2
#ACT
MOV S$镖车名称 高级镖车
RECALLMOB <$STR(S$镖车名称)> 0 200 0
DartTime 300 1
CALCVAR HUMAN 押镖次数 + 1
SAVEVAR HUMAN 押镖次数
SendCenterMsg 251 249 [<$USERNAME>]成功接到了一个【<$STR(S$镖车名称)>】的任务，劫镖可使对方无法押镖！ 1 30
GOTO @MAIN
BREAK
#ELSEACT
MOV S$镖车名称 普通镖车
RECALLMOB <$STR(S$镖车名称)> 0 200 0
DartTime 300 1
CALCVAR HUMAN 押镖次数 + 1
SAVEVAR HUMAN 押镖次数
SendCenterMsg 251 249 [<$USERNAME>]成功接到了一个【<$STR(S$镖车名称)>】的任务，劫镖可使对方无法押镖！ 1 30
GOTO @MAIN
BREAK
//;镖务总管-3

[@MAIN]
<Img|move=0|img=public/bg_npc_01.png|bg=1|reset=1|show=0>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<Text|x=25|y=20|color=255|size=12|text=恩，是从镇远镖头送过来的吧？>
<Text|x=25.0|y=40.0|color=255|size=12|text=一路辛苦啦，我来点点看东西少了没！>
<Text|x=25.0|y=60.0|color=255|size=12|text=稍等给你丰厚的报酬哦！嘿嘿>
<Text|x=25.0|y=84.0|color=251|size=18|text=完成任务|link=@endtask>

[@endtask]
#OR
CheckSlaveInRange 超级镖车 5
CheckSlaveInRange 高级镖车 5
CheckSlaveInRange 普通镖车 5
#ACT
goto @2222
#ELSESAY
\ \ \
镖车距离我太远了，叫我如何核查货物呢？\
<关闭/@exit>

[@2222]
#IF
CheckSlaveInRange 超级镖车 5
#ACT
sendmsg 6 恭喜您，镖车任务成功完成！
CHANGEEXP + 30000000 1
KILLCALLMOB 超级镖车 1 1
GuildNoticeMsg 255 252 恭喜玩家%s成功将【超级镖车】押到.完成任务获得【３０００万经验】奖励！
close
BREAK

#IF
CheckSlaveInRange 高级镖车 5
#ACT
sendmsg 6 恭喜您，镖车任务成功完成！
CHANGEEXP + 20000000 1
KILLCALLMOB 高级镖车 1 1
GuildNoticeMsg 255 252 恭喜玩家%s成功将【高级镖车】押到.完成任务获得【２０００万经验】奖励！
close
BREAK

#IF
CheckSlaveInRange 普通镖车 5
#ACT
sendmsg 6 恭喜您，镖车任务成功完成！
CHANGEEXP + 10000000 1
KILLCALLMOB 普通镖车 1 1
GuildNoticeMsg 255 252 恭喜玩家%s成功将【普通镖车】押到.完成任务获得【１０００万经验】奖励！
close
BREAK
师徒脚本
师徒脚本
名字显示修改Mir200\Strings.ini
MasterName=[%s的师父]
NoMasterName=[%s的徒弟]

[@main]
<我想拜师/@master>\
<我想出师/@unmaster>\ \
<离开/@exit>

[@master]
想拜师呀，你要拜的师父来了没有？\
与你师父面对面站好，开始拜师。\ \
<准备好了/@agree>\
<我知道了/@exit>\ \ 
<返回/@main>

[@agree]
;检查是不是已经是别人的师父
#if
   checkismaster
#act
   break
#say
没事别来这玩！！！\ \
<返回/@main>

;检查是不是已经拜师了
#if
   checkmaster
#act 
   break
#say
你都都已经拜了别人为师，怎么还拜师！！！ \ \
<返回/@main>

;检查对面的人物是不是别人的徒弟

#if
  checkposemaster
#say
你找了个什么人做师父，怎么现在还是别人的徒弟？\ \
<返回/@main>
#act
  break

;检查二个有没站好位置

#if
   checkposedir
#elsesay
你们二个面对面站好呀，不要乱动。\ \
<返回/@main>
#elseact
  break

#if
  checklevel 40
#say
你都40多级了还要找师父？\ \
<返回/@main>
#act
  break

;检查对方等级

#if
  checkposelevel > 50
#elsesay
你找个什么师父呀，等级这么低？\ \
<返回/@main>
#elseact
  break
#act
   master

[@StartGetMaster]
拜师仪式正式开始。\ \
你是否确认拜师？\ \
<确认/@RequestMaster>

[@StartMaster]
拜师仪式正式开始。\ \
对方已经向你提出拜师请求。\ \


[@RequestMaster]

;检查所需物品
#if 
   checkitemw 力量戒指 1
#elsesay
你都没信物，怎么拜呀！！！\ \
<返回/@main>
#elseact
   break

#if
#act
   takew 力量戒指 1
   master requestmaster

[@WateMaster]
你已向对方请求拜师，请耐心等待对方的答复。

[@RevMaster]
对方想拜你为师，你是否想收此人为徒？ \ \
<同意/@ResposeMaster> \
<不同意/@ResposeMasterFail>

[@ResposeMaster]
#if
#act
  master responsemaster ok

[@ResposeMasterFail]
#if
#act
  master responsemaster fail
[@EndMaster]
你们二个已经是师徒关系了。\ \
<关闭/@exit>
[@EndMasterFail]
拜师失败！\ \
<关闭/@exit>
[@MasterDirErr]
对方没站好位置

[@MasterCheckDir]
请站好位置\\

[@HumanTypeErr]
此人不可以做你的师父。

;----------------------------------------------------出师

[@unmaster]
#if
   havemaster
#act
   unmaster
#elsesay
你都没师父，跑来做什么？？\ \
<返回/@main>

[@UnMasterCheckDir]
按正常出师步骤，必须二个人对面对站好位置，\
如果人来不了你只能选择强行出师了。\ \
<我要强行出师/@fUnMaster>\
<返回/@main>
;=======================================================
;对面位置不是人物时显示的信息
[@UnMasterTypeErr]
你对面站了个什么东西，怎么不太象人来的。\ \
<返回/@main>
[@UnIsMaster]
必须由徒弟发出请求！！！\ \
<返回/@main>
[@UnMasterError]
不要来捣乱！！！\ \
<返回/@main>

;=======================================================
;开始程序后，双方显示的信息
[@StartUnMaster]
出师仪式现在开始！！！\ \
是否确定真的要脱离师徒关系？\ \
<确定/@RequestUnMaster>
[@WateUnMaster]
出师仪式现在开始！！！\ \

;=======================================================
;发出请求
[@RequestUnMaster]
#if
  havemaster
#act
  unmaster requestunmaster
;=======================================================
;回应请求
[@ResposeUnMaster]
#if
  havemaster
#act
  unmaster responseunmaster

;===============================================
;请求后显示的信息
[@WateUnMaster]
你已向对方发出请求，请耐心等待对方的答复。

;===============================================
;请求后对方显示的信息
[@RevUnMaster]
对方向你请求，你是否答应？ \ \
<我愿意/@RequestUnMaster>
<返回/@main>

;===============================================

[@ExeMasterFail]
你都没师父，跑来做什么？ \ \
[返回/@main]
;==============================================
;强行

[@fUnMaster]
#if
  checkitem 金条 1
  havemaster
#act
  take 金条 1
  unmaster requestunmaster force
#elsesay
要收一根金条的手续费，你没有金条，\
<确定/@exit>
;==============================================
;完成后的提示信息

[@UnMasterEnd]
呵呵，你已经脱离苦海
结婚系统
结婚系统
[@main]
#IF
Equal <$CLIENTFLAG> 1
#ACT
Break
#SAY
欢迎你来婚姻圣殿，你来这里一定有你想做的\
我能帮你些什么呢？\
在结婚的时后,系统会自动为你们点然光环和火把\ \
┏━━━━━┳━━━━━┳━━━━━┓\
┃<我想要结婚/@marry>┃<我想要离婚/@unmarry>┃<要离开这里/@shazi>┃\
┗━━━━━┻━━━━━┻━━━━━┛\

#IF
Equal <$CLIENTFLAG> 2
#ACT
Break
#SAY
<Img|x=0.0|y=0.0|height=222|bg=1|move=0|img=public/bg_npc_01.png|reset=1|show=0>
<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Layout|x=545|y=0|width=80|height=80|link=@exit>
<RText|x=39.0|y=16.0|color=255|size=18|text=欢迎你来婚姻圣殿，你来这里一定有你想做的\>
<Text|x=26.0|y=50.0|color=255|size=18|text=我能帮你些什么呢？\>
<Text|x=26.0|y=83.0|color=255|size=18|text=在结婚的时后,系统会自动为你们点然光环和火把\ >
<Text|x=27.0|y=126.0|color=255|size=18|text=┏━━━━━━━━━━┳━━━━━━━━━━┳━━━━━━━━━━┓>
<Text|x=47.0|y=154.0|color=251|size=18|text=我想要结婚|link=@marry>
<Text|x=170.0|y=154.0|color=251|size=18|text=我想要离婚|link=@unmarry>
<Text|x=287.0|y=154.0|color=251|size=18|text=要离开这里|link=@shazi>
<Text|x=27.0|y=180.0|color=255|size=18|text=┗━━━━━━━━━━┻━━━━━━━━━━┻━━━━━━━━━━┛>
<Text|x=27.0|y=153.0|color=255|size=18|text=┃>
<Text|x=390.0|y=153.0|color=255|size=18|text=┃>
<Text|x=148.0|y=153.0|color=255|size=18|text=┃>
<Text|x=269.0|y=153.0|color=255|size=18|text=┃>





[@shazi]
#ACT
mapmove 3 335 338

[@Marry]
<$USERNAME>,你和你的心上人一起来了吗.?\
结婚可是双方自愿的,如果你们准备好了.\
请面对面站好.!再向对方<求婚/@Agree>..!\
不管你的求婚有没有成功.都需要给我一个求婚戒指..!\ \
<还没准备好/@Exit>

[@Agree]
#If
CheckMarry
#Act
Messagebox 你都结过婚了.还来注册结婚.想犯重婚罪呀.!
Goto @Main
Break
#If
CheckPoseMarry
#Act
Messagebox 对方已经结过婚了.是不是想犯重婚罪呀.!
Goto @Main
Break

#If
Gender Man
#ElseAct
Messagebox 只有男的向女的求婚.还没见过大姑娘向小伙子求婚的.!
Goto @Main
Break
#If
CheckPoseGender Man
#Act
Messagebox 你变态呀.想搞同性恋.!
Goto @Main
Break

#If
CheckPoseDir 2
#ElseAct
Messagebox 你们二个面对面站好呀.不要乱动.!
Goto @Main
Break

#If
CheckLevel 30
#ElseAct
Messagebox 结婚要求你的等级必须30级或以上.小伙子努力练好级再来找我.!
Goto @Main
Break

#If
CheckPoseLevel > 19
#ElseAct
Messagebox 你的对象还没成年.等她长大点再来吧.小伙子不要心急嘛.!
Goto @Main
Break

#If
CheckItemw 求婚戒指 1
#ElseAct
Messagebox 你没求婚戒指.弄到求婚戒指再来找我吧.!
Goto @Main
Break

#If
#Act
Takew 求婚戒指 1
Marry


[@StartMarry]
#If
CheckMarry
#Act
Messagebox 你都结过婚了.还来注册结婚.想犯重婚罪呀.!
Goto @Main
Break

#If
Gender Man
#Act
Break
#Say
婚礼现在正式开始.\ \
你愿意娶对方为妻.并照顾她一生一世吗.?\ \
<我愿意/@RequestMarry>

#If
Gender WoMan
#Act
Break
#Say
婚礼现在正式开始.\ \
请耐心等待你心爱的人向你求婚\ \

[@RequestMarry]
#If
CheckMarry
#Act
Messagebox 你都结过婚了.还来注册结婚，想犯重婚罪呀.!
Goto @Main
Break

#If
small M3 60
#Act
Marry RequestMarry
Gmexecute showeffect 79

Gmexecute showeffect 79

Gmexecute showeffect 78
SENDMSG 0 『<$USERNAME>』正在:%m%x:%y求婚.并放出一心一意的烟花表示诚心、『<$USERNAME>』的朋友快跟他一起放一心一意支持他~~。

[@WateMarry]
你已向对方求婚.请耐心等待对方的答复.!

[@RevMarry]
#If
CheckMarry
#Act
Messagebox 你都结过婚了.还来注册结婚.想犯重婚罪呀.!
Goto @Main
Break

#If
#Say
对方向你求婚.你是否答应嫁给他.?\ \
<我愿意/@ResposeMarry> \
<我不愿意/@ResposeMarryFail>

[@ResposeMarry]
#If
CheckMarry
#Act
Messagebox 你都结过婚了.还来注册结婚.想犯重婚罪呀.!
Goto @Main
Break

#If
small M3 60
#Act
Marry ResponseMarry ok
Gmexecute showeffect 79
Gmexecute showeffect 79
Gmexecute showeffect 80
SENDMSG 0 『<$USERNAME>』接受求婚,并在:%m%x:%y处开心的放出6种烟花、大家恭喜二位新人百年好合~白头偕老。
DelayCall 2000 @庆典蛋糕1
#ELSEAct
MOV M3 0
ClearDelayGoto

[@庆典蛋糕1]
#IF
small M3 60
#Act
INC M3 2
Gmexecute showeffect 79
Gmexecute showeffect 80
Gmexecute showeffect 81
DelayCall 2000 @庆典蛋糕2
#ELSEAct
MOV M3 0
ClearDelayGoto

[@庆典蛋糕2]
#IF
small M3 60
#Act
INC M3 2
Gmexecute showeffect 80
Gmexecute showeffect 81
Gmexecute showeffect 82
DelayCall 2000 @庆典蛋糕3
#ELSEAct
MOV M3 0
ClearDelayGoto

[@庆典蛋糕3]
#IF
small M3 60
#Act
INC M3 2
Gmexecute showeffect 81
Gmexecute showeffect 82
Gmexecute showeffect 83
DelayCall 2000 @庆典蛋糕4
#ELSEAct
MOV M3 0
ClearDelayGoto

[@庆典蛋糕4]
#IF
small M3 60
#Act
INC M3 2
Gmexecute showeffect 82
Gmexecute showeffect 83
Gmexecute showeffect 84
DelayCall 2000 @庆典蛋糕5
#ELSEAct
MOV M3 0
ClearDelayGoto

[@庆典蛋糕5]
#IF
small M3 60
#Act
INC M3 2
Gmexecute showeffect 79
Gmexecute showeffect 83
Gmexecute showeffect 84
DelayCall 2000 @庆典蛋糕6
#ELSEAct
MOV M3 0
ClearDelayGoto

[@庆典蛋糕6]
#IF
small M3 60
#Act
INC M3 2
Gmexecute showeffect 79
Gmexecute showeffect 79
Gmexecute showeffect 84
DelayCall 2000 @庆典蛋糕
#ELSEAct
MOV M3 0
ClearDelayGoto

[@ResposeMarryFail]
#If
CheckMarry
#Act
Messagebox 你都结过婚了.还来注册结婚.想犯重婚罪呀.!
Goto @Main
Break


#If
#Act
Marry Responsemarry Fail

[@EndMarry]
#Act
Messagebox 你们二个已经成为了一对全法夫妻了.
Close

[@EndMarryFail]
#Act
Messagebox 结婚失败.
Close

[@MarryDirErr]
#Act
Messagebox 对方没站好位置.
Close

[@MarryCheckDir]
#Act
Messagebox 请站好位置.
Close

[@HumanTypeErr]
#Act
Messagebox 你变态呀.既然选择一个非人类作为结婚对象.
Close

[@MarrySexErr]
#Act
Messagebox 你变态呀.既然同性恋.
Close

;===================================离婚开始
[@unmarry]
#If
Checkmarry
#Act
Unmarry
#ElseAct
Messagebox 你都没结婚离什么婚.?
Close


;===========双方离婚时没面对面站好显示的信息
[@UnMarryCheckDir]
要离婚是吧.?离婚是二个人的事.必须二个人对面对站好位置.\
如果人来不了你只能选择强行离婚姻了.!\ \
<我要强行离婚/@FUnMarry>\
<返回/@main>


;===========================对面位置不是人物时显示的信息
[@UnMarryTypeErr]
你对面站了个什么东西.怎么不太象人来的.!\ \
<返回/@main>


;=========================开始离婚程序后，双方显示的信息
[@StartUnMarry]
#If
Gender Man
#Act
Break
#Say
是否确定真的要与你共事多年的妻子离婚吗.?\ \
<确定/@RequestUnMarry>

#If
Gender WoMan
#say
你的老公现在向我请求离婚.是不是愿意协议离婚.? \ \
<确定/@RequestUnMarry>
#Act
Break

;===========================================发出离婚请求
[@RequestUnMarry]
#If
CheckMarry
#Act
UnMarry RequestUnmarry
;===========================================回应离婚请求
[@ResposeUnMarry]
#If
Checkmarry
#Act
Unmarry Responseunmarry

;===============================================
;请求离婚后显示的信息
[@WateUnMarry]
你已向对方发出离婚请求.请耐心等待对方的答复.!

;===============================================
;请求离婚后对方显示的信息
[@RevUnMarry]
对方向你离婚请求,你是否答应离婚.? \ \
<我愿意/@RequestUnMarry>
<返回/@main>

;===============================================
;没结过婚的人点离婚后出的提示信息
[@ExeMarryFail]
你都没结过婚.跑来做什么.? \ \
[返回/@main]

;==============================================
;强行离婚
[@fUnMarry]
#If
Checkmarry
#Act
Unmarry Requestunmarry Force
#ElseAct
Messagebox 我不能让你离婚.!
Close
;==============================================
;离婚完成后的提示信息
[@UnMarryEnd]
#If
#Act
Messagebox 呵呵.你已经脱离苦海了..
[@Asktime]
你调查结婚时间的请求已发出.请稍后\
<确定/@Exit>
刀魂系统
自定义装备进度条 类似刀魂功能
功能说明：可以给装备自定义进度条，最高支持3个进度条。显示在装备名称的下面一行

移动端默认补丁路径：mod_fgcq\stab\res\private\item_tips\sword_soul

PC端默认补丁路径：mod_fgcq\stab\res\private\item_tips_win32\sword_soul

检测进度条是否开启：
CHECKCUSTOMITEMPROGRESSBAR 装备位置(-1时是OK框中的装备, 0-18时是穿在身上的装备) 进度条序号(0=表示第一个进度条,1表示第二个进度条)

检测进度条值：
CHECKCUSTOMITEMPROGRESSBARVALUE 装备位置(-1时是OK框中的装备, 0-18时是穿在身上的装备) 进度条序号(0=表示第一个进度条,1表示第二个进度条，2表示第三个进度条) 检测类型(0当前进度值,1进度条最大值,2进度条等级(0~65535)) 检测符(<,>,= ) 检测值

检测进度条百分比：
CHECKCUSTOMITEMPROGRESSBARPERCENT 装备位置(-1时是OK框中的装备, 0-18时是穿在身上的装备) 进度条序号(0=表示第一个进度条,1表示第二个进度条) 检测符(<,>,= ) 检测值(0~100)

修改自定义装备进度条属性：
CHANGECUSTOMITEMPROGRESSBAR 参数1 参数2 参数3 参数4

参数1:装备位置(-1时是OK框中的装备, 0-18时是穿在身上的装备)

参数2:进度条序号。参数范围(0,1)0= 表示第一个进度条 1表示第二个进度条

参数3:修改类型，参数范围(0~1) 0显示或关闭进度条 1进度条名称(会显示在进度条左边)

参数4:
参数3=0时，范围(0关闭进度条,1显示进度条)
参数3=1时，进度条名称(15个字符)支持显示进度值、百分比、进度条等级 %p表示当前进度值 %m表进度条最大值 %l表示进度条等级 %r表示进度条百分比
参数3=2时，进度条名称颜色(0~255)
参数3=3时，则参数4默认为1，代表进度条图片循环绘制（例如：CHANGECUSTOMITEMPROGRESSBAR 0 0 3 1）
参数3=4时，显示进度的数值(0不显示,1百分比显示方式 2数值显示方式)

修改自定义装备进度条属性值：
CHANGECUSTOMITEMPROGRESSBARVALUE 装备位置(-1时是OK框中的装备, 0-18时是穿在身上的装备) 进度条序号(0=表示第一个进度条 1表示第二个进度条 2表示第三个进度条) 类型(0表示当前进度 1表示进度条最大值,2表示进度条等级(0~65535)) 操作符(+,-,= )值

获取自定义装备进度条属性值：

GetCustomItemProgressbarValue 参数1 参数2 参数3 参数4

参数1：装备位置
参数2：进度条序号(0,1)
参数3：获取值类型(0,1,2,3,4) 0=进度当前值 1=进度条最大值 2=进度条等级 3=进度条当前百分比 4=获取进度条名字
参数4：保存到变量

;例子

[@检测衣服的第一个进度条是否开启]
#IF
CHECKCUSTOMITEMPROGRESSBAR 0 0
#ACT
SENDMSG 6 衣服的第一个进度条已经开启
#ELSEACT
SENDMSG 6 衣服的第一个进度条没有开启

[@检测衣服的第一个进度条是否开启]
#IF
CHECKCUSTOMITEMPROGRESSBAR 0 0
#ACT
SENDMSG 6 衣服的第一个进度条已经开启
#ELSEACT
SENDMSG 6 衣服的第一个进度条没有开启

[@检测衣服的第一个进度条最大值]
#IF
CHECKCUSTOMITEMPROGRESSBARVALUE 0 0 1 > 99
#ACT
SENDMSG 6 衣服的第一个进度条最大值大于99
#ELSEACT
SENDMSG 6 衣服的第一个进度条最大值不大于99

[@检测衣服的第一个进度条当前值]
#IF
CHECKCUSTOMITEMPROGRESSBARVALUE 0 0 0 > 99
#ACT
SENDMSG 6 衣服的第一个进度条当前值大于99
#ELSEACT
SENDMSG 6 衣服的第一个进度条当前值不大于99

[@检测衣服的第一个进度条等级]
#IF
CHECKCUSTOMITEMPROGRESSBARVALUE 0 0 2 > 99
#ACT
SENDMSG 6 衣服的第一个进度条等级大于99
#ELSEACT
SENDMSG 6 衣服的第一个进度条等级不大于99

[@检测衣服的第一个进度条百分比]
#IF
CHECKCUSTOMITEMPROGRESSBARPERCENT 0 0 > 99
#ACT
SENDMSG 6 衣服的第一个进度条百分比为100%

[@显示衣服的第一个进度条]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 0 0 1

[@显示衣服的第二个进度条]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 1 0 1

[@显示衣服的第三个进度条]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 2 0 1

[@关闭衣服的第一个进度条]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 0 0 0

[@关闭衣服的第二个进度条]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 1 0 0

[@关闭衣服的第三个进度条]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 2 0 0


[@修改衣服的第一个进度条的名称]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 0 1 刀魂
;支持显示进度值、百分比、进度条等级 %p表示当前进度值 %m表进度条最大值 %l表示进度条等级 %r表示进度条百分比
;例如:
;CHANGECUSTOMITEMPROGRESSBAR 0 0 1 刀魂:%l
;CHANGECUSTOMITEMPROGRESSBAR 0 0 1 刀魂:%r
;CHANGECUSTOMITEMPROGRESSBAR 0 0 1 刀魂:%p-%m

[@修改衣服的第一个进度条的名称颜色]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 0 2 254

[@修改衣服的第一个进度条图片素材]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 0 3 1
SENDMSG 6 衣服的第一个进度条动态图片素材,使用默认路径的图片素材循环播放

[@修改衣服的第一个进度条百分比显示]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 0 4 1

[@修改衣服的第一个进度条数值显示]
#ACT
CHANGECUSTOMITEMPROGRESSBAR 0 0 4 2

[@修改衣服的第一个进度条的最大值]
#ACT
CHANGECUSTOMITEMPROGRESSBARVALUE 0 0 1 = 100
;当前进度值不能超过进度条最大值，一般先要修改进度条最大值，然后在修改当前进度值。这里最大值设置为100




[@修改衣服的第一个进度条的当前进度值]
#ACT
CHANGECUSTOMITEMPROGRESSBARVALUE 0 0 0 + 10
;当前进度值不能超过进度条最大值，一般先要修改进度条最大值，然后在修改当前进度值。


[@修改衣服的第一个进度条的等级]
#ACT
CHANGECUSTOMITEMPROGRESSBARVALUE 0 0 2 + 10
;当前进度值不能超过进度条最大值，一般先要修改进度条最大值，然后在修改当前进度值



[@获取武器进度条属性值]
#IF
#ACT
GetCustomItemProgressbarValue 1 0 2 N3
SENDMSG 6 当前武器的进度条等级为：<$STR(N3)>

[@获取进度条名字]
#act
GETCUSTOMITEMPROGRESSBARVALUE 1 1 4 s23
endmsg 7 获取的进度条名字是---<$STR(S23)>
装备投保系统
装备投保(保价)系统
在人物死亡掉装备的时候，如果该装备做过投保，就不会掉落该装备，而是扣除投保时的次数

需要在物品装备表cfg_equip.xls 33列新增字段Insurance,参数 :货币ID#投保金额 如2#500,每投保一次扣500元宝

字段Insurance 设置了才会显示该装备是否已经投保

开启方式：M2-参数设置-人物死亡-装备保价

QF脚本触发，人物死亡掉装备触发 [@DropUseItemsX] X表示装备位置

字段Insurance 设置了人物死亡掉装备才会触发。投保次数，每次人物死亡掉装备自动减1

相关常量：
OK框的常量
保金类型:<$BOXITEM[X].INSURANCECURRENCY>
投保次数：<$BOXITEM[X].INSURANCECOUNT>
投保金额：<$BOXITEM[X].INSURANCEGOLD>

以下常量必须在 [@DropUseItemsX]触发里才会有效
当前掉落前装备的 剩余投保次数：<$INSURANCECOUNT>
当前掉落前装备的 保金类型：<$INSURANCECURRENCY>
当前掉落前装备的 投保金额：<$INSURANCEGOLD>
当前掉落前装备的 名称： <$INSURANCEITEMNAME>

相关脚本命令：
检测装备投保次数
CHECKINSURANCECOUNT 位置(-1表示OK框) 检测符(>,<,=) 次数(0-65536)

调整装备投保次数
CHANGEINSURANCECOUNT 位置(-1表示OK框) 调整符(+,-,=) 次数(0-65536)

装备表33列装备投保字段Insurance支持根据投保次数配置投保金额（货币#投保金额）
如果填1#1#1 表示只显示投保次数，tips不显示金额
如果填2#500|2#400|2#300|2#200|2#100 表示只显示投保次数 显示金额，投保一次价格是500元宝，两次是400元宝

[@main]
#if
CHECKGAMEGOLD > 99
#act
CHANGEINSURANCECOUNT 0 + 1
GAMEGOLD - 100
sendmsg 6 你的衣服投保增加一次，扣除100元宝！
#elseact
sendmsg 6 你的元宝不足100，投保失败！
break
QF脚本触发：

[@DropUseItems0]
#IF
#ACT
SENDMSG 6 你的衣服【<$INSURANCEITEMNAME>】有保险，没有掉。剩余投保次数(<$INSURANCECOUNT>)保金类型(<$INSURANCECURRENCY>)投保金额(<$INSURANCEGOLD>)

[@DropUseItems1]
#IF
#ACT
SENDMSG 6 你的武器【<$INSURANCEITEMNAME>】有保险，没有掉，剩余投保次数(<$INSURANCECOUNT>)保金类型(<$INSURANCECURRENCY>)投保金额(<$INSURANCEGOLD>)
微信公众号
微信公众号

获取KEY格式：BindWeChat参数 (1= 绑定 2= 解绑 3= 验证)
微信公众号脚本下载:http://video-help.hgtny.cn:9999/shipin/wxingzh.zip

[@获取绑定KEY]
#IF
#ACT
BindWeChat 1
SENDMSG 6 获取的KEY为:<$REWECHATTYPE>


[@获取解绑KEY]
#IF
#ACT
BindWeChat 2
SENDMSG 6 获取的KEY为:<$REWECHATTYPE>


[@获取验证KEY]
#IF
#ACT
BindWeChat 3
SENDMSG 6 获取的KEY为:<$REWECHATTYPE>


[@清除公众号所有常量]
#IF
#ACT 
ClearWeChat




[@获取客户端机器码]
#IF
#ACT 
SENDMSG 7 当前机器码为：<$DEVICECODE>
;虚拟机器码,清理缓存以后,客户端机器码就会改变
;QFunction-0.txt

;获取KEY成功触发

[@BindWeChat]
#IF
#ACT
SENDMSG 6 你获取的微信KEY：<$WECHATKEY>


;验证成功触发
[@BindReWeChat]
#IF
#ACT
SENDMSG 6 你输入的微信KEY：<$REWECHATKEY>
SENDMSG 6 微信名称：<$REWECHATNAME>
SENDMSG 6 微信ID：<$REWECHATID>
宝石系统
打孔镶嵌宝石

数据库宝石配置:类型StdMod=42
宝石的Shape值(0~4)显示出5个不同颜色的镶嵌宝石。宝石路径:res\private\item_tips
宝石的Shape值如果设置为255，镶嵌后会显示宝石DB的Looks的。也就是DnItems里面的素材

给装备开孔
DRILLHOLE 装备位置(0~55时身上装备,-1时为OK框里的物品) 开孔位置(0-9) 开孔状态(0关闭 1=开启)

检测装备是否已经打孔
CHECKDRILLHOLE 装备位置(0~55时身上装备,-1时为OK框里的物品) 开孔位置(0-9)

检测玩家身上指定装备已经打孔的数量
CHECKDRILLHOLECOUNT 装备位置(0~55时身上装备,-1时为OK框里的物品) 检测符(<,>,=) 数量

镶嵌宝石
SOCKETABLEITEM 装备位置(0~55时身上装备,-1时为OK框里的物品) 宝石位置(0-9) 镶嵌宝石(装备表cfg_equip.xls里面的宝石IDX)

检测玩家身上指定装备是否已经镶嵌宝石
CHECKSOCKETABLEITEM 装备位置(0~55时身上装备,-1时为OK框里的物品) 宝石位置(0~9) 变量1(宝石IDX值) 变量2(宝石名称)

检测玩家身上指定装备已经镶嵌宝石的数量
CHECKSOCKETABLEITEMCOUNT 装备位置(0~55时身上装备,-1时为OK框里的物品) 检测符(<,>,=) 数量

镶嵌宝石脚本命令,先要打孔后才能镶嵌成功
SOCKETABLEITEM (装备位置(0~55时身上装备,-1时为OK框里的物品) 开孔位置(宝石位置(0~9) 宝石IDX(装备道具表IDX值 0或空为删除宝石)

镶嵌宝石触发：@BagUseStoneItemOK

卸下宝石触发：@RemoveStoneItem

[@打孔装备]
#IF
#ACT
DRILLHOLE 1 0 1
DRILLHOLE 1 1 1
DRILLHOLE 1 2 1
DRILLHOLE 1 3 1
DRILLHOLE 1 4 1
DRILLHOLE 1 5 1
DRILLHOLE 1 6 1
DRILLHOLE 1 7 1
DRILLHOLE 1 8 1
DRILLHOLE 1 9 1
SENDMSG 6 你的武器第十个位置打孔全部成功





[@检测开孔数量]
#IF
CHECKDRILLHOLECOUNT 1 > 1
#act
SENDMSG 6 你的武器开孔数量大于1
#ELSEACT
SENDMSG 6 你的武器开孔数量小于1





[@镶嵌宝石]
#IF
CHECKDRILLHOLE 1 0
#ACT
SOCKETABLEITEM 1 0 30332
SENDMSG 6 你的武器镶嵌了IDX:30332的宝石
#ELSEACT
SENDMSG 6 你的武器没有开孔  





[@镶嵌宝石数量]
#IF
CHECKSOCKETABLEITEMCOUNT 1 > 2
#ACT
SENDMSG 6 你的武器镶嵌了2颗宝石以上
#ELSEACT
SENDMSG 6 你的武器镶嵌宝石小于3个





[@例子]
#IF
CHECKSOCKETABLEITEM 1 0 N1 S1
#act
SENDMSG 6 衣服第一个位置镶嵌了宝石。宝石名称：<$STR(S1)>,宝石IDX字段：<$STR(N1)>
#elseact
SENDMSG 6 衣服第一个位置没有镶嵌宝石
拉起微信和QQ等功能
拉起微信和QQ等功能

格式：SENDFORQQWX 参数
参数1=拉起QQ
参数2=QQ好友
参数3=QQ群 QQ群key
参数4=微信

[@拉QQ]
#IF
#ACT
SENDFORQQWX 1

[@QQ好友]
#IF
#ACT
SENDFORQQWX 2 QQ好友的QQ号

[@QQ群]
#IF
#ACT
SENDFORQQWX 3 QQ群号 QQ群key

[@微信]
#IF
#ACT
SENDFORQQWX 4
QQ群号和 KEY获取地址： https://qun.qq.com/join.html
镜像副本
动态创建一个镜像地图
创建格式：AddMirrorMap 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8
说明：创建成功后，人物D99变量返回1，否则返回0
参数1:原地图编号，在地图配置文件中存在的地图！
参数2:新地图编号，临时使用的地图编号，就和镜像地图功能一样！
参数3:新地图名，这里指客户端显示的名字
参数4:该地图存在的有效时长(秒)，时间到后，此地图将自动回收，并且将地图上的人传送至E参数设置的地图
参数5:人物退出时返回的地图编号
参数6:小地图编号
参数7:返回地图的X坐标
参数8:返回地图的Y坐标

功能：删除动态创建的镜像地图
删除格式：DelMirrorMap 地图名

功能：设置/获取镜像地图的时间
获取格式：MirrorMapTime 参数1 参数2
参数1:地图名
参数2:时间（单位：秒）
说明：如果时间不写，则表示获取当前地图的剩余时间，时间返回在D99变量
如果获取地图失败或不是镜像地图，则D99返回-1

检测格式：CheckMirrorMap 地图名
功能：检测镜像地图是否已经创建

———————————————-下面是使用例子————————————————-

;使用人物名称做为副本地图的名称创建副本

[@main]
#if
#act
MirrorMapTime <$USERNAME>
#SAY
剩余时间：<$STR(D99)>秒\ \
<创建副本/@创建副本>\
<进入副本/@进入副本>\
<删除副本/@删除副本>\

[@删除副本]
#ACT
DELMIRRORMAP <$USERNAME>
goto @main


[@进入副本]
#IF
LARGE D99 0
#ACT
give 回城卷 1
map <$USERNAME>
#ELSEACT
goto @main
SENDMSG 6 副本地图还没有创建

[@创建副本]
#if
CheckMirrorMap <$USERNAME>
#ACT
goto @main
SENDMSG 6 该副本地图已经创建
BREAK

#IF
#ACT
AddMirrorMap 0 <$USERNAME> 比奇副本 60 0159 101 325 336
;创建一个连接，地图3 坐标 X:333 Y:333 连接到新创建的副本地图坐标 X:333 Y:333
AddMapGate 连接 3 333 333 1 <$USERNAME> 333 333 60


#if
Equal D99 1
#ACT
goto @main
SENDMSG 6 创建成功
#ELSEACT
goto @main
SENDMSG 6 创建失败
准星功能
准星功能
数据库物品设置:
StdMode=47 新增扩展物品 可叠加
Shape=50， 物品使用一次后消失 , 准星对准物品点击了，即消失
Shape=51， 物品可以一直使用，直到手动删除
Anicount， 触发QF中的 [@StdmodeShowX] X=数字

脚本开启准星:
格式:Collimator 触发ID

PC端右键使用后 鼠标增加准星模式
移动端使用后，准星物品上会有准星图标，可以拖动到需要准星的物品上

增加常量：
当前使用物品名：<$UseItemName>
当前使用物品唯一ID：<$UseItemMakeIndex>
当前使用物品IDX：<$UseItemMakeidx>

准星选择的物品名称：<$BagItemName>
准星选择的物品唯一ID：<$BagItemMakeIndex>
准星选择的物品IDX：<$BagItemstidx>


[@StdModeShow1]
#if
#act
SendMsg 6 人物当前使用的物品名:<$UseItemName>，唯一ID:<$UseItemMakeIndex>，当前使用物品IDX：<$UseItemMakeidx>
SendMsg 6 使用物品目标名字:<$BagItemName>，唯一ID:<$BagItemMakeIndex>，准星选择的物品IDX：<$BagItemstidx>
;关联准星物品
LINKITEMBYMAKEINDEX <$BagItemMakeIndex>
ChangeItemNameColor -1 253
UpDateBoxItem -1
SENDMSG 0 你的物品颜色变成了253
合成系统(脚本)
合成系统配置及脚本写作方法示例
前端面板由引擎提供，通过脚本读表形式实现各种合成方法

实现方式：

我们采用读表方式二(CSV表格读取)来做示例

QFunction-0.txt固定触发字段

@G_CompoundItem10000 点击合成按钮触发

关联参数<$param1>
参数返回表格的对应IDX(配置该IDX时不要重复cfg_makeitems.csv的IDX)

返回前端面板消息
SendActionOfJson 10000 {"action":"event","data":{"recog":参数1,"param1":参数2}}
参数1：[0=成功、-1=失败(货币不足)、-2=失败(道具不足)]
参数2：返回成功的cfg_makeitems.csv的IDX字段(即前端发送的<$param1>)

@G_CompoundItem10001 点击页面按钮触发

关联参数<$param1>
参数返回表格的对应IDX(配置该IDX时不要重复cfg_makeitems.csv的IDX)

自定义按钮主窗口ID：42(参照说明书自定义按钮功能详解)

通过面板传过来的ID我们可以在对应面板上添加一些其他的合成条件或文字说明及其他！

[@G_CompoundItem10001]
#if
#act
MOV S$图标 <Button|a=0|x=180.0|y=2.0|tips={点击查看【金钻服务】/FCOLOR=250}|tipsx=10|tipsy=110|nimg=custom/zdy/tubiao/jzhuiyuan1.png|color=255|size=18|pimg=custom/zdy/tubiao/jzhuiyuan1.png|link=@会员服务>
INC S$图标 <Button|a=0|x=260.0|y=2.0|tips=点击查看【在线奖励】|tipsx=10|tipsy=110|nimg=custom/zdy/tubiao/zxjiangli1.png|color=255|size=18|pimg=custom/zdy/tubiao/zxjiangli1.png|link=@在线奖励>
ADDBUTTON 42 1 <$STR(S$图标)>

打开面板

[@main]
#if
#ACT
;面板ID对应cfg_menulayer.xls表ID
OPENWINDOWS 2201
合成示例一：(简单扣除给予脚本示例)

[@G_CompoundItem10000]
#if
#act
;读表配置到内存常量中，如果不会经常临时更改建议放置QM.启动触发中执行
NEWREADCSV ..\Data\cfg_makeitems.csv


#if
NOT EQUAL <$param1>
#act
;将前端的<$param1>参数赋个自定义变量，因<$param1>经常用于服务端数据传递常用参数，所以为保证参数不会发生改变而赋到个人变量中
MOV S$系统合成_IDx判断 <$param1>
;我们将点击合成按钮触发的参数ID到表中找到它的初始行在第几行中并赋到自定义变量中
;赋到自定义变量中详解：因服务端在表中寻找中实际也是在遍历，所以为了引擎不必要的耗时，我们只采取让引擎只遍历一次
MOV S$系统合成_初始行判断 <$GetTypeBRow(cfg_makeitems,0,<$str(S$系统合成_IDx判断)>)>


#if
;批量检测，在日常我们配表时，实际上是可以将所需要的道具及货币配置在一起的，因让策划更好分辨所以分开
checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> 0 1
checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_9)> 0 1
#act
;批量扣除，在日常我们配表时，实际上是可以将所需要的道具及货币配置在一起的，因让策划更好分辨所以分开
takes <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> N$合成_道具绑定状态 1
takes <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_9)> N$合成_货币绑定状态 1
;给予时我们配置物品IDX或物品名字都可以执行
gives <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_7)>
SendActionOfJson 10000 {"action":"event","data":{"recog":0,"param1":<$str(S$系统合成_IDx判断)>}}
合成示例二：(完整扣除给予脚本示例)

[@G_CompoundItem10000]
#if
#act
;读表配置到内存常量中，如果不会经常临时更改建议放置QM.启动触发中执行
NEWREADCSV ..\Data\cfg_makeitems.csv

#if
NOT EQUAL <$param1>
#act
;将前端的<$param1>参数赋个自定义变量，因<$param1>经常用于服务端数据传递常用参数，所以为保证参数不会发生改变而赋到个人变量中
MOV S$系统合成_IDx判断 <$param1>
;我们将点击合成按钮触发的参数ID到表中找到它的初始行在第几行中并赋到自定义变量中
;赋到自定义变量中详解：因服务端在表中寻找中实际也是在遍历，所以为了引擎不必要的耗时，我们只采取让引擎只遍历一次
MOV S$系统合成_初始行判断 <$GetTypeBRow(cfg_makeitems,0,<$str(S$系统合成_IDx判断)>)>


#if
NOT checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> 0 1
#ACT
SendActionOfJson 10000 {"action":"event","data":{"recog":-2,"param1":<$str(S$系统合成_IDx判断)>}}
BREAK


#if
NOT checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> 0 1
#ACT
SendActionOfJson 10000 {"action":"event","data":{"recog":-1,"param1":<$str(S$系统合成_IDx判断)>}}
BREAK



#if
;批量检测，在日常我们配表时，实际上是可以将所需要的道具及货币配置在一起的，因让策划更好分辨所以分开
checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> 0 1
checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_9)> 0 1
#act
;批量扣除，在日常我们配表时，实际上是可以将所需要的道具及货币配置在一起的，因让策划更好分辨所以分开
takes <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> N$合成_道具绑定状态 1
takes <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_9)> N$合成_货币绑定状态 1
;给予时我们配置物品IDX或物品名字都可以执行
gives <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_7)>
SendActionOfJson 10000 {"action":"event","data":{"recog":0,"param1":<$str(S$系统合成_IDx判断)>}}
合成示例三：(特殊需求示例：检测背包有绑定到具时合成给予绑定物品)

[@G_CompoundItem10000]
#if
#act
;读表配置到内存常量中，如果不会经常临时更改建议放置QM.启动触发中执行
NEWREADCSV ..\Data\cfg_makeitems.csv

#if
NOT EQUAL <$param1>
#act
;将前端的<$param1>参数赋个自定义变量，因<$param1>经常用于服务端数据传递常用参数，所以为保证参数不会发生改变而赋到个人变量中
MOV S$系统合成_IDx判断 <$param1>
;我们将点击合成按钮触发的参数ID到表中找到它的初始行在第几行中并赋到自定义变量中
;赋到自定义变量中详解：因服务端在表中寻找中实际也是在遍历，所以为了引擎不必要的耗时，我们只采取让引擎只遍历一次
MOV S$系统合成_初始行判断 <$GetTypeBRow(cfg_makeitems,0,<$str(S$系统合成_IDx判断)>)>


#if
NOT checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> 0 1
#ACT
SendActionOfJson 10000 {"action":"event","data":{"recog":-2,"param1":<$str(S$系统合成_IDx判断)>}}
BREAK


#if
NOT checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> 0 1
#ACT
SendActionOfJson 10000 {"action":"event","data":{"recog":-1,"param1":<$str(S$系统合成_IDx判断)>}}
BREAK



#if
;批量检测，在日常我们配表时，实际上是可以将所需要的道具及货币配置在一起的，因让策划更好分辨所以分开
checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> 0 1
checkitems <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_9)> 0 1
#act
;批量扣除，在日常我们配表时，实际上是可以将所需要的道具及货币配置在一起的，因让策划更好分辨所以分开
takes <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_8)> N$合成_道具绑定状态 1
takes <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_9)> N$合成_货币绑定状态 1
MOV S$系统合成_跳转检测 已开启
goto @系统合成_检测绑定
MOV S$系统合成_跳转检测


[@系统合成_检测绑定]
#if
EQUAL S$系统合成_跳转检测
#act
break

#or
EQUAL N$合成_道具绑定状态 1
EQUAL N$合成_货币绑定状态 1
#act
MOV S$合成绑定规则 354
gives <$cfg_makeitems(<$str(S$系统合成_初始行判断)>_7)>#<$str(S$合成绑定规则)>
SendActionOfJson 10000 {"action":"event","data":{"recog":0,"param1":<$str(S$系统合成_IDx判断)>}}
盾牌外观
盾牌外观显示
cfg_equip.xls装备表StdMode字段48类shape字段控制盾牌外观—-Anicount字段控制盾牌外观特效
cfg_model_info.xls模型表参数使用衣服模板—type类型字段修改为7
盾牌外观资源客户端存放位置: dev\anim\shield
cfg_game_data.xls表Integratedfashion字段 斗笠#发型#盾牌显示开关 0=显示 1=不显示

注:盾牌不区分男女, 默认男女都调用600张
系统任务计时
系统任务计时
按需使用，可代替部分定时器功能，效率要比定时器高很多！

1.增加倒计时
格式：DSFUNCALL 参数1 参数2 参数3 参数4
参数1：标识, DINGSHICF_自定义 (标识必须以 “DINGSHICF” 开头)
参数2：倒计时时间单位毫秒, 倒计时结束后会自动触发QFunction-0 `@DINGSHICF自定义`字段下脚本
参数3： (参数=1, 上线直接执行 参数=0或为空, 上线需重新开启否则消失)
参数4： (参数=1,上线刷新当前时间，参数=0或为空, 开启新的)

2.删除倒计时
DELDSFUNCALL 标识

3.改变倒计时状态
格式：CNGDSFUNCALLSTATE 参数1 参数2
参数1：标识
参数2：参数=1时开启，参数=2时停止)

4.常量
<$GETDS(DINGSHICF_自定义)> 剩余时间,默认值为0
<$GETDSSTATE(DINGSHICF_自定义)> 状态：0不存在，1运行中，2停止

例子：

[@增加倒计时]
#IF
#ACT
DSFUNCALL DINGSHICF_测试 5000 1 1
SENDMSG 6   倒计时时间：<$GETDS(DINGSHICF_测试)>秒
;;增加5秒倒计时,5秒后触发QF的@DINGSHICF_测试
;QFunction-0.txt触发标签

[@DINGSHICF_测试]
#IF
#ACT
DELDSFUNCALL DINGSHICF_测试
SENDMSG 6   倒计时状态：<$GETDSSTATE(DINGSHICF_测试)>
假人系统
假人系统
登录格式:DummyloGon 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8 参数9
参数1:登录地图
参数2:X坐标
参数3:Y坐标
参数4:范围
参数5:职业(0=战士 1=法师 2=道士 3=随机)
参数6:数量
参数7:间隔
参数8:登录模式(0=顺序 1=倒顺 2=随机)
参数9:性别(0=男 1=女)

DUMMYSTART // 假人开始行动
DUMMYSTOP // 假人停止行动
DUMMYSAY //开启假人说话
KICKDUMMY //踢出所有假人
DUMMYLOCKTARGET //锁定当前目标 1= 锁定 0 = 随机搜索
DUMMYGOTO X Y //假人自动寻路到当前地图坐标

检测命令：
ISDUMMY //检测是否是假人
CHECKDUMMYPLAYCOUNT //当前服务器假人数量 <>=
CHECKMAPDUMMYPLAYCOUNT //当前地图假人数量 <>=

假人名字列表 Mir200\Envir\DummyNameList.txt

LOADDUMMYCONFIG 路径 //读取假人配置 道士下载示例

假人脚本案例下载:http://video-help.hgtny.cn:9999/shipin/jiarxt.rar

自定义位置装备
自定义位置装备

自定义装备穿戴位置开启：M2-参数设置-穿戴配置 ,支持穿戴位置71-100

自定义装备常量: 唯一ID<$USEITEM[XX]>;IDX<$USEITEMID[XX]>;名字<$USEITEMNAME[XX]> XX表示M2设置的自定义装备位置 比如 71 72

参考案例：

QManage.txt

[@Login]
#IF
#ACT
MOV S$自定义按钮显示 <Button|a=4|percentx=50|percenty=5|nimg=private\main\Target\1900012061.png|link=@自定义装备按钮>
ADDBUTTON 3001 2 <$STR(S$自定义按钮显示)>
QFunction-0.txt

[@自定义装备按钮]
#IF
#ACT
#say
<Img|x=9.0|y=16.0|width=350|height=400|rotate=0|scale9t=10|move=1|img=public/1900000675.jpg|reset=1|show=0|scale9b=10|loadDelay=1|bg=1|scale9l=10|scale9r=10|esc=1|layerid=1000>
<Layout|x=343.0|y=7.0|width=80|height=80|link=@exit>
<Button|x=349.0|y=16.0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Img|x=49.0|y=46.0|img=public/word_sxbt_05.png|esc=0>
<Text|x=160.0|y=32.0|color=1059|size=18|text=珍宝匣>
<Img|x=28.0|y=74.0|img=public/1900000651.png|esc=0>
<Img|x=108.0|y=74.0|img=public/1900000651.png|esc=0>
<Img|x=188.0|y=74.0|img=public/1900000651.png|esc=0>
<Img|x=268.0|y=74.0|img=public/1900000651.png|esc=0>
<Img|x=28.0|y=154.0|img=public/1900000651.png|esc=0>
<Img|x=108.0|y=154.0|img=public/1900000651.png|esc=0>
<Img|x=188.0|y=154.0|img=public/1900000651.png|esc=0>
<Img|x=268.0|y=154.0|img=public/1900000651.png|esc=0>
<Img|x=28.0|y=234.0|img=public/1900000651.png|esc=0>
<Img|x=108.0|y=234.0|img=public/1900000651.png|esc=0>
<Img|x=188.0|y=234.0|img=public/1900000651.png|esc=0>
<Img|x=268.0|y=234.0|img=public/1900000651.png|esc=0>
<EquipShow|x=26.0|y=71.0|width=70|height=70|index=71|showtips=1|reload=1|dblink=@脱下_71>
<EquipShow|x=106.0|y=71.0|width=70|height=70|index=72|showtips=1|reload=1|dblink=@脱下_72>
<EquipShow|x=186.0|y=71.0|width=70|height=70|index=73|showtips=1|reload=1|dblink=@脱下_73>
<EquipShow|x=266.0|y=71.0|width=70|height=70|index=74|showtips=1|reload=1|dblink=@脱下_74>
<EquipShow|x=25.0|y=151.0|width=70|height=70|index=75|showtips=1|reload=1|dblink=@脱下_75>
<EquipShow|x=105.0|y=151.0|width=70|height=70|index=76|showtips=1|reload=1|dblink=@脱下_76>
<EquipShow|x=186.0|y=151.0|width=70|height=70|index=77|showtips=1|reload=1|dblink=@脱下_77>
<EquipShow|x=265.0|y=151.0|width=70|height=70|index=78|showtips=1|reload=1|dblink=@脱下_78>
<EquipShow|x=25.0|y=231.0|width=70|height=70|index=79|showtips=1|reload=1|dblink=@脱下_79>
<EquipShow|x=105.0|y=231.0|width=70|height=70|index=80|showtips=1|reload=1|dblink=@脱下_80>
<EquipShow|x=185.0|y=231.0|width=70|height=70|index=81|showtips=1|reload=1|dblink=@脱下_81>
<EquipShow|x=265.0|y=231.0|width=70|height=70|index=82|showtips=1|reload=1|dblink=@脱下_82>
<Text|x=25.0|y=305.0|color=255|size=16|text=自定义装备的唯一ID-< $USEITEM[XX]>\装备的IDX-< $USEITEMID[XX]>,\装备的名字-< $USEITEMNAME[XX]>\说明:XX表示M2设置的自定义装备位置  比如 71 72>

[@脱下_71]
#IF
#ACT
TakeOffItem 71
goto @自定义装备按钮

[@脱下_72]
#IF
#ACT
TakeOffItem 72
goto @自定义装备按钮

[@脱下_73]
#IF
#ACT
TakeOffItem 73
goto @自定义装备按钮

[@脱下_74]
#IF
#ACT
TakeOffItem 74
goto @自定义装备按钮

[@脱下_75]
#IF
#ACT
TakeOffItem 75
goto @自定义装备按钮

[@脱下_76]
#IF
#ACT
TakeOffItem 76
goto @自定义装备按钮

[@脱下_77]
#IF
#ACT
TakeOffItem 77
goto @自定义装备按钮

[@脱下_78]
#IF
#ACT
TakeOffItem 78
goto @自定义装备按钮

[@脱下_79]
#IF
#ACT
TakeOffItem 79
goto @自定义装备按钮

[@脱下_80]
#IF
#ACT
TakeOffItem 80
goto @自定义装备按钮

[@脱下_81]
#IF
#ACT
TakeOffItem 81
goto @自定义装备按钮

[@脱下_82]
#IF
#ACT
TakeOffItem 82
goto @自定义装备按钮

[@TakeOn71]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn72]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn73]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn74]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn75]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn76]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn77]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn78]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn79]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn80]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn81]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@TakeOn82]
#IF
EQUAL N$自定义装备位面板 1
#ACT
goto @自定义装备按钮

[@OpenLayer1000]
#IF
#ACT
MOV N$自定义装备位面板 1

[@CloseLayer1000]
#IF
#ACT
MOV N$自定义装备位面板 0
查看他人装备位置显示
打开对方面板时穿戴对方装备唯一ID方式进行显示


[@LookHumInfo]
#if
#act
GetHumVar <$LOOKHUMNAME> S$对方装备位置71 <$USEITEM[71]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置72 <$USEITEM[72]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置73 <$USEITEM[73]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置74 <$USEITEM[74]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置75 <$USEITEM[75]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置76 <$USEITEM[76]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置77 <$USEITEM[77]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置78 <$USEITEM[78]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置79 <$USEITEM[79]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置80 <$USEITEM[80]>
GetHumVar <$LOOKHUMNAME> S$对方装备位置81 <$USEITEM[81]>


goto @查看他人面板



[@查看他人面板]
<Img|x=9.0|y=16.0|width=350|height=400|rotate=0|scale9t=10|move=1|img=public/1900000675.jpg|reset=1|show=0|scale9b=10|loadDelay=1|bg=1|scale9l=10|scale9r=10|esc=1|layerid=1000>
<Layout|x=343.0|y=7.0|width=80|height=80|link=@exit>
<Button|x=349.0|y=16.0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>
<Img|x=49.0|y=46.0|img=public/word_sxbt_05.png|esc=0>
<Text|x=160.0|y=32.0|color=1059|size=18|text=珍宝匣>
<Img|x=28.0|y=74.0|img=public/1900000651.png|esc=0>
<Img|x=108.0|y=74.0|img=public/1900000651.png|esc=0>
<Img|x=188.0|y=74.0|img=public/1900000651.png|esc=0>
<Img|x=268.0|y=74.0|img=public/1900000651.png|esc=0>
<Img|x=28.0|y=154.0|img=public/1900000651.png|esc=0>
<Img|x=108.0|y=154.0|img=public/1900000651.png|esc=0>
<Img|x=188.0|y=154.0|img=public/1900000651.png|esc=0>
<Img|x=268.0|y=154.0|img=public/1900000651.png|esc=0>
<Img|x=28.0|y=234.0|img=public/1900000651.png|esc=0>
<Img|x=108.0|y=234.0|img=public/1900000651.png|esc=0>
<Img|x=188.0|y=234.0|img=public/1900000651.png|esc=0>
<Img|x=268.0|y=234.0|img=public/1900000651.png|esc=0>
<DBItemShow|x=26.0|y=71.0|width=70|height=70|makeindex=<$str(S$对方装备位置71)>>
<DBItemShow|x=106.0|y=71.0|width=70|height=70|makeindex=<$str(S$对方装备位置72)>>
<DBItemShow|x=186.0|y=71.0|width=70|height=70|makeindex=<$str(S$对方装备位置73)>>
<DBItemShow|x=266.0|y=71.0|width=70|height=70|makeindex=<$str(S$对方装备位置74)>>
<DBItemShow|x=25.0|y=151.0|width=70|height=70|makeindex=<$str(S$对方装备位置75)>>
<DBItemShow|x=105.0|y=151.0|width=70|height=70|makeindex=<$str(S$对方装备位置76)>>
<DBItemShow|x=186.0|y=151.0|width=70|height=70|makeindex=<$str(S$对方装备位置77)>>
<DBItemShow|x=265.0|y=151.0|width=70|height=70|makeindex=<$str(S$对方装备位置78)>>
<DBItemShow|x=25.0|y=231.0|width=70|height=70|makeindex=<$str(S$对方装备位置79)>>
<DBItemShow|x=105.0|y=231.0|width=70|height=70|makeindex=<$str(S$对方装备位置80)>>
<DBItemShow|x=185.0|y=231.0|width=70|height=70|makeindex=<$str(S$对方装备位置81)>>
<DBItemShow|x=265.0|y=231.0|width=70|height=70|makeindex=<$str(S$对方装备位置82)>>
配合放入对方面板自定义按钮
脚本调用自制Lua面板交互
脚本调用自制LUA面板交互
LUA向脚本服务端发送请求或数据

QFunction-0.txt

[@Message_X] X=与前端自定义的消息号

参数说明：

参数1：<$CUSTMSGPARAM>=前端传过来的自定义的消息头

参数2：<$Param1>=前端传过来的自定义的整数

参数3：<$Param2>=前端传过来的自定义的整数

参数4：<$Param3>=前端传过来的自定义的整数

Lua前端发送数据

ssr.NetworkUtil:SendLuaMsg( 102, 1, 2, 3, “测试” )

接收前端102消息例子：

[@Message_102]

#IF

#ACT

SENDMSG 0 接收到的消息为：<$CUSTMSGPARAM>-<$Param1>-<$Param2>-<$Param3>

sendmsg 7 得到结果为：测试-1-2-3



#IF

EQUAL <$CUSTMSGPARAM> ActivityOpen_shoubao.giveAward

#ACT

MOV N$领奖按钮 <$Param1>

GIVE 屠龙 1
增加从服务端推送消息到前端功能

推送消息到前端格式：SENDCUSTMSG 参数1 参数2

参数1：与前端自定义的消息号

参数2：json对象，必须符合Json格式

Json格式例子：{"panel":"ActivityVip","action":"update","data":{"vipLv":<当前vip等级>,"award":[{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0}]}}

[@推送102消息到前端的例子]

#IF

#ACT

SENDCUSTMSG 102  {"panel":"ActivityVip","action":"update","data":{"vipLv":<当前vip等级>,"award":[{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0}]}}
LUA前端接受数据

  local function netCB(msgID, n1, n2, n3, recvStr)
    ssr.print(msgID)
    ssr.print(n1, n2, n3, recvStr)
  end
  ssr.NetworkUtil:RegisterLuaNetworkHandler( 100, netCB )
  商城系统[!]
  商城触发
  
  商城具体配置,请查看表data\cfg_store.xls
  
  商铺去掉原价功能
  (商铺表格第4列填0或空，则不显示原价)
  
  多货币设置
  字段：costtype
  格式：货币ID#货币ID#货币ID （商城显示货币数量，取最后一个货币ID）
  说明：扣除顺序从前往后扣，第一个货币满足扣第一个，不满足则 第一个货币+第二个货币+第三个货币
  比如：4#2，先扣货币ID4的在扣货币ID2的 如果货币ID4不足会自动从货币ID补
  
  商铺物品是否满足指定条件显示功能
  ;购买前触发@CanBuyShopItem
  ;写到QFunction-0.txt
  [@CanBuyShopItemXX] XX=商城填写的编号
  NotAllowBuy 1 不允许购买 (0;或者不写=允许购买)
  
  ;商铺显示触发 CanShowShopItem
  ;写到QFunction-0.txt
  [@CanShowShopItemXX] XX=商城填写的编号
  NOTALLOWSHOW (1=不显示) (0，或者不写=显示)
  
  ;例子
  
  [@CanBuyShopItem100]
  #IF
  CHECKLEVELEX = 50
  #ACT
  NotAllowBuy 1
  MESSAGEBOX 不允许购买此物品[<$STR(S0)>]
  ;例子:
  
  [@CanShowShopItem100]
  #IF
  CHECKLEVELEX = 35
  #ACT
  NOTALLOWSHOW 1
  ;不显示此物品
  购买前触发[@CanBuyShopItemX]
  说明: QF脚本触发X代表物品IDX
  
  [@CanBuyShopItem200]
  #if
  #ACT
  sendmsg 7 购买了回城卷物品
  购买后触发
  ;购买成功触发 @BuyShopItem
  ;写到QFunction-0.txt
  
  ;例子:
  
  [@BuyShopItem]
  #IF
  #ACT
  sendmsg 7 购买道具名称:<$STR(S0)>,购买物品数量:<$STR(N0)>,购买物品价格:<$STR(M0)>,购买使用的货币ID:<$STR(M1)>
  商城常量：
  <$STR(S0)> 购买物品名字
  <$STR(N0)> 购买物品数量
  <$STR(M0)> 购买物品金钱
  <$STR(M1)> 购买消耗的货币ID(0为关联货币不做显示)
  
  新增商城表cfg_store.xls 字段:OnceCount
  每次最少买多少个#每次最多买多少个
  如:1#1 每次最多买1个
  如:10#20 每次最少买10个 最多20个
国家系统
国家系统
国家常量：
国家名称：<$NATIONNAME>
国家人数：<$NATIONPEOPLE>
国家ID常量：<$NATIONID>
国家职位名称常量：<$nationjob1> - <$nationjob10>
玩家职位ID常量：<$NATIONJOBID>

脚本命令：(Nidx为国家ID)
创建国家格式：CREATENATION nIdx 国家名称 限制人数
删除国家格式：DELNATION nIdx
检查国家是否创建：CHECKATION nIdx
设置当前人物在国家的职位格式：SETNATIONKING 职位编号
修改国家职位名称：SETNATIONRANK 国家编号 职位编号 职位名称(需小退才更新)
加入国家 格式: JoinNational 参数1：国家编号 (1~100) 参数2：职位编号（1-10 不填 默认为10）
退出国家 格式: JoinNational 0
检测加入国家 格式: CheckNational (国家编号 0~100 0代表没有加入国家)
检查国家人物总数. 格式: CheckNationHumCount 操作符(< = >) 人数

国家自定义变量： (申明放置QM中)
自定义变量：<$NATION(国家变量)>

申明 VAR String NATION 字符国家变量
申明 VAR Integer NATION 数字国家变量

修改 CALCVAR NATION 数字国家变量 = 888
保存 SAVEVAR NATION 数字国家变量

[@LoadNatIon]
#ACT
;操作支持加减乘除等于(+ - * / =)
CALCVAR NATION 数字国家变量 = 888
SAVEVAR NATION 数字国家变量
清理自定义国家变量格式:ClearNATIONCustVar 参数1 参数2
排序格式:SortHumVar 参数1 参数2 参数3 参数4 参数5 参数6
参数4： 3=国家变量

相关命令脚本：

发送自定义颜色的文字信息. 格式: GuildNoticeMsg 255 233 发送自定义颜色的文字信息. NATIONAL
参数4:’National’时发送给自己国家的人(使用于国战)
发送屏幕中间大字体信息 格式: SendCenterMsg 前景色 背景色 消息文字 模式 显示时间 倒计时标签
参数4：3=发送国家

改变人物攻击模式：ChangeAttatckMode (0~7) 和强制攻击 国家=7

//国家合区说明：

合区后只保留主服的国家人员和ID其他国家不会合并在一起
可通过脚本命令自行全部删除

刷怪命令扩展
MonGenEx 地图文件名称 X Y 怪物名称 范围 数量 0 名称颜色(0~255) 怪物自定义名称 是否过滤数字（0不过滤，1过滤) 国家名称(属于哪个国家的怪物) 是否可攻击同国家的玩家(0,1) 不同国家怪物是否可PK(0,1) 怪物是否禁止被同国家的人攻击(0,1)
是否可攻击同国家的玩家(0,1) 0=怪物不会攻击同国家的人 1=非国家模式下会攻击同国家的人
不同国家怪物是否可PK(0,1) 0=不能PK 1=不同国家的怪物可以互相PK
怪物是否禁止被同国家的人攻击(0,1) 0=不禁止，人物可攻击同国家怪物。1=禁止，人物不能攻击同国家怪物
cfg_mongen.xls 扩展字段 同 MonGenEx命令

国家脚本刷怪设定
此命令支持怪物巡逻坐标攻击，设置多个指定坐标后，怪物会沿途巡逻(按照设定坐标行走到最后一个坐标停止)
格式:
MISSION 地图 x1;x2;x3…xn y1;y2;y3…yn (x和y的数量要一致）
PARAM1 刷新怪物座标X
PARAM2 刷新怪物座标Y
PARAM3 数量
PARAM4 范围
PARAM5 国家名称
PARAM6 是否攻击本国玩家(0,1)
PARAM7 不同国家怪物是否PK(0,1)
PARAM8 怪物名字颜色
PARAM9 是否禁止本国玩家攻击(0,1)
MOBPLACE 怪物名称 目标名称
;;;;;;;;参数二 目标名称—这个参数，为空表示可攻击所有可攻击的对象，指定名字表示只攻击指定名称的可攻击对象

示范：

[@国家刷怪]
#act
MISSION 3 319;319 320;340
PARAM1 333
PARAM2 333
PARAM3 10
PARAM4 0
PARAM5 神都帝国
PARAM6 0
PARAM7 1
PARAM8 242
PARAM9 0
MOBPLACE 国家士兵
国家战争功能
国家宣战脚本命令： NationsWar 国家名称 时间(0=立即关闭) X小时 测试版本单位分钟
监测国家战争状态：ISNATIONSWAR
国家战争地图参数：FIGHT6默认不掉落 （FIGHT6(0)，不掉落，FIGHT6(1) 掉落）国家战争地图 进入该地图人物颜色会变色 杀人不加PK值
修改地图参数FIGHT6脚本命令 ：SetMapMode 地图号 模式（FIGHT6(0) 0,表示不掉落，1，表示掉落）

国家战争剩余时间常量(分钟)：<$NATIONSWARTIME>

[@国家宣战]
#act
NationsWar 傲来国 1
sendmsg 9 本国与傲来国开启了战争，持续时间为1小时。

[修改战争地图掉落]
#act
SETMPAMODE g008 FIGHT6(1)
sendmsg 6 国战地图已修改为掉落装备状态！！！


[@战争状态]
#IF
ISNATIONSWAR
#SAY
国家正在战争
#ELSESAY
国家没有战争
BUFF系统
BUFF系统
BUFFID必须配置10000以上

()重读BUFF（线上版本：只允许新增重读，不要删除或修改对应参数后重读，如有修改或删除BUFF请务必做好检测删除再重新给予）
()buff系统需要把表头内的所有字段复制到自身的版本中，否则会引擎报错导致无法启动引擎
该功能请各位注意查看所有对应的后续扩展的配置字段
可有效减少一些属性计算和常规的定时器触发。

1.不支持减属性，属性造成负数时会造成数据溢出，不推荐使用！(后续引擎int64扩展属性后支持)

2.英雄BUFF不支持永久挂接，需要召唤时重新给予！

3.10000ID之前的系统类BUFF说明：

1).BUFF图标显示：删除对应BUFFID图标字段配置编号即可

2).第8列原有系统功能(如：麻痹、锁定、冰冻等)按需配置二进制行为
例：锁定需要(1.禁止走，2.禁止跑，4.禁止攻击，8. 禁止施法，16.禁止使用物品 64.禁止飞)
设置为1+2+4+8+16表格内填写31即可，原有-1配置需要重新配置，不可填写为-1

4.目前BUFF不支持配置负属性，加属性也不可以超过42Y限制（正负值溢出会出问题）

10000以内系统默认BUFF,部分不显示图标与倒计时的，代表不支持,暂没有支持计划

BUFF常量

BUFF叠加数量常量:<$BUFFOL(BUFFID)>例子:<$BUFFOL(10000)>

BUFF剩余时间常量:<$BUFFTR(BUFFID)>例子:<$BUFFTR(10000)>

增加BUFFID
addbuff 参数1 参数2 参数3
参数1：buffid
参数2：buff时间(不填默认对应buff表里维护的单位)
参数3：叠加层数(不可超过表配置最大限制)

删除BUFID
DELbuff 参数1
参数1：BUFFid

检测BUFFID
hasbuff 参数1
参数1：buffID

;//示例

#IF
hasbuff 10000
#act
sendmsg 7 当前拥有10000BUFFID
#elseact
sendmsg 7 没有10000BUFFID
前端BUFF图标显示gamedata配置：

说明书-服务端文本结构-Envir-data-其他表配置详细说明-gamedata（ShowBuffList字段）

ShowBuffList参考字段:
101位置参考设置101#125#-120#450#60#5#2#2#10#10#-2#0#253#254#0
108位置参考设置108#-156#157#450#60#5#2#2#-156#157#-2#0#253#254#0

QF触发字段：需配置BUFF表第20列(不配置则不会触发)根据对应需求填写所需的触发

(*)需要做触发的BUFF字段填写，不需要的则为空，避免造成引擎的消耗，可能会导致卡顿

[@BuffChange]
#ACT
sendmsg 7 BUFFid为：<$param1>，BUFF组为：<$param2>，BUFF触发类型为：<$param3>
//<$param3>触发类型：(类型为二进制)
1.创建触发
2.更新触发
4.删除触发

前端BUFF图标读取路径：

../res/buff_icon

31列新增bufftitle字段，可自定义配置触发BUFFID提示内容

获取身上所有BUFFID
格式:GETALLBUFFID 参数1 参数2
参数1:BUFFID变量(分隔符#)
参数2:BUFF数量变量

[@测试]
#if
#act
GETALLBUFFID S1 S2
SendMsg 0 你身上的BUFFID字符=<$STR(S1)>BUFF数量=<$STR(S2)>
回收系统
回收系统
服务端配置表：cfg_recycling.xls（参照表内规则进行配置）

ADDRECYCLINGTYPE //增加回收组别,对应表中group字段(支持多类别配置用“;”分割) ADDRECYCLINGTYPE group;group;group
DELRECYCLINGTYPE //删除回收类别 DELRECYCLINGTYPE IDX (-1 =清空)
RECYCLING //执行一次回收 RECYCLING
AUTORECYCLING //执行自动回收(2个参数) AUTORECYCLING 20(间隔20秒检测一次) 10(背包格子 <= 10) 全无参数关闭自动回收
<$RECYITEMS> //回收输出常量
;//增加回收类别

#IF
#ACT
;添加类别支持单个或多个
ADDRECYCLINGTYPE 1;2;3;4;5;6;7;8;9;10
;//自动回收开启执行一次即可

#if
#ACT
AUTORECYCLING 2 10
;//QF触发字段：@RECYCLING

[@RECYCLING]
#IF
#ACT
MOV S$回收数据 <$RECYITEMS>
sendmsg 7 背包小于等于10个背包格子时2秒自动执行一次回收：<$RECYITEMS>
;参照说明书键值对功能（通过变量名称获取其中里面的主键对应的值常量）
sendmsg 7 配合键值对字符串常量获取：<$GETSTRVALUE(S$回收数据,1)>，<$GETSTRVALUE(S$回收数据,2)>，<$GETSTRVALUE(S$回收数据,3)>，<$GETSTRVALUE(S$回收数据,4)>
回收表说明：cfg_recycling.xls

recycleID字段 每行填写一个(无需考虑性能问题)

award/Adv award字段 配置为自定义变量时引擎按照小于等于条件进行逐一遍历检测

例：
表配置为：var#回收数据#1#1#100;var#回收数据#5#1#200;var#回收数据#9#1#300

当“回收数据”变量=0时
则会执行第一条，逻辑：小于等于第一条则执行第一条

当“回收数据”变量=2时”
则会执行第二条，逻辑：大于第一条且小于等于第二条则执行第二条

()配置变量时一定要申明，否则会直接扣除道具不会给予任何东西
()回收表配置完成无效问题（回收表另存为97-2003xls）格式尝试
怪物大血条
怪物大血条
头像显示设置：
cfg_monster.xls表27列nBigTips字段 大于0开启大血条 空或0，不开启
nBigTips字段:填写1~5 读取00001.png~00005.png官方提供5个怪物头像
nBigTips字段:大于5自定义头像资源格式00006.png以此类推·····
怪物头像资源路径:res\private\main_monster_ui\monster

血条设置:
血条UI设置:ctrl+F10—怪物大血条
设置多血条显示—cfg_game_data.xls表 字段monster_hp_count 参数
怪物多少血量为一条大血条 为空时，所有怪物大血条都为一条血 如：设置1000 怪物10000血量时 大血条显示X10
血条特效 ： 特效ID7301绑定血条01.png~特效ID7310绑定血条10.png
怪物大血条路径:res\private\main_monster_ui\hp

怪物大血条头像点击QF触发
;需要放QFunction脚本中

[@BigTipClick]
#act
sendmsg 6 怪物IDX：<$Param1>
sendmsg 6 怪物名字：<$Param2>
sendmsg 6 怪物唯一ID：<$Param3>
坐骑系统
坐骑系统
上马命令:
RIDEHORSE 参数1 参数2 参数3 参数4
参数1=坐骑外观 填写0或cfg_model_info.xls表编号(0=不显示)
参数2=坐骑特效外观 填写0或cfg_model_info.xls表编号(0=不显示)
参数3=人物骑马外观 填写0或cfg_model_info.xls表编号(0=不显示)
参数4=坐骑类型 0=单人 1=双人 2=连体
1.参数4=0时为单人坐骑320张图片不区分男女(显示人物坐骑外观与发型)
2.参数4=1时为连体坐骑640张图片区分男女(不显示人物坐骑外观与发型)
3.参数4=2时为双人坐骑640张图片区分男女(不显示人物坐骑外观与发型)
双人坐骑规则:编号100=男女—编号101=男男与男女—编号102=女男与女女
双人坐骑增加:必须与官方规则一样,注:3个连续型编号为一组双人坐骑

坐骑按钮脚本下载:http://video-help.hgtny.cn:9999/shipin/zqann.zip

坐骑声音文件下载:http://video-help.hgtny.cn:9999/shipin/qmsy.zip

坐骑资源调用:
cfg_magicinfo.xls表类型字段4=坐骑外观 , 坐骑特效外观 字段1=人物骑马外观
坐骑外观(资源路径anim\monster) cfg_model_info.xls表编号:1000-1074
坐骑外观特效(资源路径anim\monster) cfg_model_info.xls表编号:1000-1074
人物骑马动作(资源路径anim\player) cfg_model_info.xls表编号:200-210

坐骑,需要专门的骑马素材,与现有的武器怪物资源不同不能共用
图片编号	坐骑动作名	人物骑马动作名
0—63	待机	骑马等待
64—127	行走	骑马走
128—191	跑步	骑马跑
192—256	被攻击	骑马受击
256—319	死亡	骑马死亡
坐骑命令:
下马命令:
RIDEHORSE 0

功能: 检测是否骑马状态
格式:
CheckOnHorse

#IF
CheckOnHorse 
#SAY
你正在骑马中....
QF段触发：

@UPHORSE：上马触发

[@UPHORSE]
#if
#act
Sendmsg 7 您的坐骑成功被召唤！
break

@DOWNHORSE：下马触发
[@DOWNHORSE]
#if
#act
Sendmsg 7 您的坐骑成功被收回！
break

@HorseRun：骑马跑步触发
[@HorseRun]
#if
#act
Sendmsg 7 您骑马跑步触发！
break

功能: 邀请前邀请人触发QF
[@HOERUPHORSE]
#if
#ACT
stop
SENDMSG 7 你打断了玩家上马....
单人与连体骑马介绍：
上马方法：
RIDEHORSE 参数1 参数2 参数3 参数4
(1） PC端使用按钮和快捷键ctrl+g上马
(2） 手机端使用按钮上马

下马方法：
主动下马：
(1） RIDEHORSE 0
(2） 大退下马
(3） 小退下马
(4） 使用快捷键下马
被动下马：
(1） 死亡下马

坐骑状态下，可进行的动作：
(1） 走：每步1格。鼠标左键进行操作；
(2） 跑：每步3格。鼠标右键进行操作；
(3） 可进行吃药；
(4）可进行自动开盾；(没有抬手动作自动开盾)
(5） 可交易、丢弃物品；
(6） 可点击NPC。
(7）可以释放烟花。

坐骑状态下，不可进行的动作：
(1） 无法攻击其他目标；
(2） 不可拾取

(3） 不可挖宝；
(4） 不可挑战；
(5） 骑乘状态下，不可进行有起手动作的动作。。

双人骑马介绍：
邀请方式：
鼠标移至身边3格内的不在坐骑状态下的玩家，点击以下快捷键，即可进行邀请。
邀请命令：手机端查看玩家—邀请玩家 PC端CTRL+L（cfg_KeyFunc.xls快捷键设置）
下马命令：手机端使用按钮—PC端CTRL+G（邀请人和被邀请人共用）

双人坐骑状态：

基础设定：
走路（鼠标左键）：1格；
跑步（鼠标右键）：3格。
双人坐骑状态下无法攻击、不可接水、不可拾取、不可挖宝，不可进行有起手动作的动作。如：不可逗宠物，不可释放除烟花、璀璨烟花、传情烟花和周年庆礼炮之外的其它烟花等。（包含邀请人和被邀请人）
邀请人坐骑状态：邀请人坐骑状态遵循单人坐骑状态所有条件（除不可组队）。
被邀请人坐骑状态：
(1） 被邀请人可进行状态：吃药、小退、大退、下马、聊天五种操作；
(2） 其他操作由邀请人进行决定。
伤害计算：双人坐骑为1格，双人共用格子。被攻击的伤害全部施放在邀请人身上，被邀请人为保护状态。
状态展示：所有双人坐骑状态，遵循邀请人坐骑状态。如，中毒判断邀请人是否中毒等。
被邀请人界面：在双人坐骑状态下，被邀请人界面出现下马按钮，为一个马按钮状，点击可直接下马，同时有悬浮提示：点击按钮可直接下马。
双人骑外显：双人坐骑时，邀请人显示坐骑后方，被邀请人显示坐骑前方。
8.角色名显示：
在双人坐骑状态下，不显示其他称号，只显示名字。邀请人名字显示在后部，被邀请人名字显示在前部。
血条显示：
在双人坐骑状态下，只显示邀请人血条和内功条，被邀请人血条不显示。
10.禁止相关：
双人坐骑状态下，点击传送相关按钮和使用传送石进行传送，将无反应。双人骑状态，邀请人和被邀请人无法进行组队。

下马设置：

被邀请人单独下马：
被邀请人快捷键下马：CTRL+G，或点击操作界面下马按钮。
小退单独下马
大退单独下马
被邀请人死亡下马
共同下马：
邀请人快捷键下马：CTRL+G
邀请人小退
邀请人大退
邀请人死亡
自定义排行榜
自定义排行榜
(*)排行榜配置可根据自定义变量进行排序(有排行榜的版本必须配置)
示例下载: http://video-help.hgtny.cn:9999/shipin/paihangban.zip

关联—M2—功能设置—其他设置

获取排行榜数值<$SORTRANK(面板ID,名次)> ，ID和名次都支持变量

cfg_game_data.xls配置字段：SortConfig 参数1#参数2#参数3|参数1#参数2#参数3|参数1#参数2#参数3

参数1：面板ID—-自定义ID，用于打开对应面板 （OPENHYPERLINK 32 0 1）参数三就是面板ID
参数2：职业———0战士，1法师，2道士，3全部主号 10英雄战士，11英雄法师，12英雄道士, 13英雄全部
参数3：类型———1转生，2等级，3变量#自定义变量名

//示例：
按等级排序显示：1#0#2|2#1#2|3#2#2
按转生等级排序显示：4#0#1|5#1#1|6#2#1
按变量排序排序显示：7#0#3#富豪榜|8#1#3#富豪榜|9#2#3#富豪榜

gamedata配置SortConfig 1#0#2|2#1#2|3#2#2|4#0#1|5#1#1|6#2#1|7#0#3#富豪榜|8#1#3#富豪榜|9#2#3#富豪榜

//说明：
1.排行榜自定义按钮挂接点面板ID:45
2.切换按钮时 需要先关闭面板再打开

#act
`OPENHYPERLINK` 32 2  //关闭排行榜
`OPENHYPERLINK` 32 1 8  //打开排行榜 面板ID=8 的界面
3.英雄合击：英雄按钮点击会在主号按钮中的面板ID上加5，

[@main]
#IF
#act
;打开1号面板ID排行榜
OPENHYPERLINK 32 1 1
;配置说明：可根据所需的排行内容进行配置相应ID关联的需求进行排序，比如我想排序面板ID为1的战士人物等级（1#0#2）配置所有职业等级排行（2#3#2）配置所有英雄职业等级排行（2#13#2）

排行榜刷新与点击排名触发
*排行榜刷新时间间隔在M2-功能设置-其它设置-排行榜上设置
;排行榜刷新QF全局触发
;刷新触发

[@IniSort]
#if
#ACT
SENDMSG 0 排行榜已经刷新
SENDMSG 0 当前第一名是<$SORTRANK(1,0)>
SENDMSG 0 当前第二名是<$SORTRANK(1,1)>
SENDMSG 0 当前第三名是<$SORTRANK(1,2)>
;排行榜点击排行名单QF触发，<$param1>返回的是实际名次（从1开始），只支持前10名
行榜前十名玩家常量：<$SORTRANK(面板ID,名次)>，这里的名次是从0开始的
;点击排名触发

[@ClickSortNo]
#if
samll <$param1> 11
#ACT
MOV N$名次 <$param1>
FORMULATION <$STR(N$名次)>-1 N$名次
SENDMSG 9 你点击了第<$param1>名==名字是【<$SORTRANK(1,<$STR(N$名次)>)>】
4	4
4	4|||	4
系统答题功能
系统答题功能
开启方法:M2-参数设置-开启答题系统
对应的按钮面板ID 44(移动图形答题面板) 46(题库答题面板)

注:系统答题功能需要线上才能使用,工具服无效

方式一 移动图形答题
SENDVERIFY 参数1 参数2
参数一:答题时间,超过触发超时
参数二:累计回答错误次数踢下线
*累计回答错误引擎自动踢下线不用做触发
范例:

[@移动图形答题]
#If
#Act
SENDVERIFY 10 3
SENDMSG 5 每次有10秒时间移动图形回答问题,3次回答错误将会被踢下线
;移动图形答题对应QF触发

[@VERIFYON]
#IF
#ACT
SendMsg 5 验证成功

[@VERIFYERROR]
#IF
#ACT
SendMsg 9 验证错误

[@VERIFYNOT]
#IF
#ACT
OPENHYPERLINK 34
SendMsg 5 验证码超时 ,返回登陆角色界面
方式二 题库答题

SENDQUESTION 参数1
参数一: 答题超时时间
范例:

[@题库答题]
#If
#Act
SENDQUESTION 20
SENDMSG 5 你将有20秒时间回答问题
;题库答题对应的QF触发

[@QUESTNOT]
#IF
#act
OPENHYPERLINK 34
sendmsg 6  回答超时,返回登陆界面

[@QUESTOK]
#IF
#act
sendmsg 6  回答正确

[@QUESTERROR]
#IF
#act
OPENHYPERLINK 34
sendmsg 9  回答错误,返回登陆界面
红点系统
红点系统
实现方式：通过服务端下发变量，客户端通过对应配置进行检测显示

客户端配置表：cfg_redpoint.xls(参照表内规则进行配置)需要构建客户端.lua表放置客户端game_data目录中

变量推送M2配置：M2-选项-功能设置-其他设置-红点变量

redpoint.xls表介绍

字段id： //不可重复
字段group：//组别分组，同一个组里，只会点亮一行，levelCondition字段来控制
字段level：//系统等级数字越小，越优先；当levelCondition字段不满足时，才会往下排序读取。
字段ids： //主界面ID#按钮ID#面板ID(layerid)#按钮ID#按钮ID按钮ID（用#无限添加按钮ID） ID可以用变量如<$STR(S8)>
字段levelCondition：//等级变量条件一个组里面只能用一个变量/常量，并且必须是等于
字段VarCondition：//变量条件格式”S10=贵族一级&N10>=10” 混合使用 “|”和”&”混合使用时需要加[]括号，如[N1>1&N2>2]|[N3>3&N4>4]
字段currencyCondition：//道具货币条件拥有的道具数量或者货币数量
字段offset：//红点支持图片和特效，自定义图片直接写路径，0为默认红点，大于0为特效ID
字段BindCurrency：//需要关联的货币，直接填写货币条件字段的货币ID，多个用#分割，需item表Reserved关联可用
（货币条件字段填：1>1000&2>1000 关联的字段填写方式为：只关联金币填”1”，只关联元宝填”2”，关联金币和元宝填：”1#2”）

字段例子：
ids：104#30#100#1001#1002#1003 // 104=主界面 30=按钮ID 100=按钮中的面板layerid 1001=放在面板中的按钮ID 1002和1003都是面板中的按钮

levelCondition：<$HUMAN(会员等级)>=1 // 自定义变量HUMAN(会员等级) 等于 1

VarCondition：
T11=996M2|T12=引擎|T13=红点 // 变量T11等于’996M2’ 或者 变量T12等于’引擎’ 或者 变量T13等于’红点’ 其中一个满足即可
T11=996M2&T12=引擎&T13=红点 // 变量T11等于’996M2’ 和 变量T12等于’引擎’ 和 变量T13等于’红点’ 三个变量都要满足
[T11=996M2|T12=引擎]&[T13=红点|T14=系统] // 变量T11等于’996M2’ 或者 变量T12等于’引擎’则满足第一段； 变量T13等于’红点’ 或者 变量T14等于’系统’则满足第二段 这2段都要满足
<$Level>>=200&<$USEITEMNAME[1]>=屠龙 // 等级大于等于200级 和 穿戴的武器是屠龙

currencyCondition：
10166>=1000|2>=1000 // 道具ID10166的物品大于等于1000个 或者 元宝大于等于1000

offset：
0#15#15|0#20#20 //移动端:红点偏移位置X15,Y15；PC端:红点偏移位置 X20,Y20
10086#15#15|0#20#20 //移动端:红点使用特效ID10086 偏移位置X15,Y15；PC端:红点偏移位置 X20,Y20
res/public/n_npcfh_05.png#15#15|0#20#20 //移动端:红点使用自定义路径图片 偏移位置X15,Y15；PC端:红点偏移位置 X20,Y20

BindCurrency：
1 //货币金币关联绑定
2 //货币元宝关联绑定
1#2 //货币金币和元宝都关联绑定
item表Reserved关联可用，直接填写的货币ID，需要和currencyCondition字段的货币ID一致

影响红点的变量 都要填入M2配置-功能设置-其他设置-红点配置 常量不需要填入

支持的常量
等级<$LEVEL> 职业<$JOB> 转生<$RELEVEL> 生命值<$HP> HP上限<$MAXHP> 魔力值<$MP> MP上限<$MAXMP> 防御力<$AC> 最高防御力<$MAXAC>
魔御力<$MAC> 最高魔御力<$MAXAC> 攻击力<$DC> 最高攻击力<$MAXDC> 魔法力<$MC> 最高魔法力<$MAXMC> 道术<$SC> 最高道术<$MAXSC>
装备位置常量名字：<$USEITEMNAME[XX]> 装备位置常量IDX：<$USEITEMID[XX]> XX表示装备位置0-100
货币常量<$MONEY(XXXX)> XXXX货币名称
默认页面
宠物系统
宠物说明：
1.支持宠物蛋生成宠物， 宠物蛋类别是StdMode=201，Anicount字段填对应怪物表里宠物的IDX
2.cfg_petlevel.xls为宠物等级表，配置宠物经验和不同等级宠物属性
2.支持宠物变成道具宠物蛋
3.宠物穿戴装备只支持装备表里的装备，自定义属性 套装等装备不支持，宠物没有装备格子，可以用命令可以获取宠物身上装备清单，显示到面板
4.宠物序号重0开始，删除一个序号的宠物，后面的序号自动补齐上一个序号。比如0-4，共5个宠物，删除3号宠物，4号宠物序号就变成3了
5.召唤宠物方式1：1双击宠物蛋获得宠物功能，然后执行RECALLPET命令召唤出来宠物，宠物死亡后需要用复活命令复活，复活后再用RECALLPET命令召唤
召唤宠物方式2：无需宠物蛋CREATEPET命令直接得宠物功能，然后执行RECALLPET命令召唤出来宠物，宠物死亡后需要用复活命令复活，复活后再用RECALLPET命令召唤
6.宠物目前不支持跨服

【宠物相关M2设置】：
M2-宠物设置-开启宠物系统

【宠物相关表格设置】：
【cfg_monster.xls怪物表】 （宠物race类型必须是156 19，怪物表Custommonster字段必现填至少一种攻击形式）
表格范例：
1459 小狐狸 156 19 320 80 1 100 3000 3#1#1000|3#3#500|3#4#500 60 45 700 1 0 800 7 11

【cfg_petlevel.xls宠物等级表】
表格范例：
1 1459 小狐狸 1 100 1#100|3#10 21 90 500 500

【cfg_monattack.xls自定义怪物表】
表格范例： 11 20011 30#100#100 0 1 0 0 1 0 100#500 0 1#100#5#100|2#100#1#300

【宠物提示信息设置】
MirServer\Mir200\String.ini文件里配置
NoPet=你在位置[%pos]没有携带宠物！
NewPet=你有了新的宠物%pet[%pos]！目前你有%count个宠物
LostPet=你失去了宠物%pet[%pos]！目前你有%count个宠物
PetIsCall=你的宠物%pet[%pos]不需要重复召唤！
PetIsAlive=你的宠物%pet[%pos]还活着！
PetIsDead=你的宠物%pet[%pos]已经死亡！
PetIsUnCall=你的宠物%pet[%pos]不需要重复收回！
PetReAlive=你的宠物%pet[%pos]复活成功！
PetIsSleep=你的宠物%pet[%pos]还在沉睡中，请%second秒后召唤！
PetItemDesc=%lvl级%pet，转生%relvl级
RecallPetsLaterMsg=你的宠物还比较虚弱，请在%d秒后再次召唤。

【宠物常量】：
格式：<$Pet序号.人物常量>（序号从0开始）
范例：
宠物名字<$Pet0.USERNAME> ， 血量<$Pet1.HP>/<$Pet1.MAXHP> ， DC <$Pet0.DC>/<$Pet0.MAXDC> ， 经验:<$Pet4.EXP>/<$Pet4.MAXEXP>

注意：SetCurPet 命令设定当前宠物后，所有宠物接口中的宠物序号可使用 X 表示当前宠物序号；<$Pet0.Level>等常量中的的0，使用X代替，<$PetX.Level> 表示当前宠物等级。
当前宠物att表30号属性值<$PetX. Attr[30]> ，当前宠物坐标<$PetX. X>、<$PetX. Y>

检测命令：========================================
CHECKPETEXIST 参数1
检测X号宠物是否存在 参数1：宠物序号

CHECKPETRECALL 参数1
检测X号宠物是否在召唤出状态 参数1：宠物序号
替代<$PET0.PetState>常量代替 0-收回状态，1-召唤出状态，2-死亡状态

CHECKPETATTACTEFF 参数1 参数2
检测当前攻击模式
参数1：宠物序号
参数2：0-正常，1-暴击，2-格挡

执行命令：==========================================

SetCurPet 参数1
设定为当前宠物
设定为当前宠物后，所有宠物接口中的宠物序号可使用 X 表示当前宠物序号；如 <$Pet0.Level>等常量中的的0，使用X代替，<$PetX.Level> 表示当前宠物等级。
参数1：宠物序号，设定当前脚本指定的宠物序号，供脚本和常量使用；

RECALLPET 参数1
召唤XX号宠物，如宠物不存在或已经召唤出，系统会自动提示 参数1：宠物序号

UNRECALLPET 参数1
收回XX号宠物，如宠物不存在或已经收回，系统会自动提示 参数1：宠物序号

REALIVEPET 参数1 参数2 参数3
复活指定宠物
参数1：宠物序号
参数2：复活后的HP量
参数3：0-绝对值，1-百分比

CREATEPET 参数1 参数2
根据指定怪物（名称=参数1，类型=156）生成宠物
参数1：自定义怪物名称
参数2：怪物等级

DELPET 参数1
删除XX号宠物 参数1：宠物序号

RETRACTPETTOITEM 参数1
收回XX号宠物为物品，存入背包，如背包满则删除宠物 参数1：宠物序号

PETTAKEON 参数1 参数2
宠物穿装备
参数1：宠物序号
参数2：装备名称，多个装备用#分隔
此接口不会增加物品，仅将物品的属性添加到宠物身上，并保存到数据库。

PETTAKEOFF 参数1 参数2
宠物脱装备
参数1： 宠物序号
参数2： 装备名称，多个装备用#分隔，-1表示脱下全部装备
此接口不扣减物品，仅扣减宠物身上对应装备属性。

GETPETBODYITEM 参数1 参数2
获取宠物身上装备列表
参数1：宠物序号
参数2：装备名称，多个装备用#号分隔

PETLEVEL 参数1 参数2 参数3 参数4
设置宠物等级
参数1：宠物序号
参数2：+、-、=
参数3：等级点数
参数4：0-等级，1-转生等级

PETEXP 参数1 参数2 参数3
设置宠物经验
参数1：宠物序号
参数2：+、-、=
参数3：经验点数

PETMON 参数1 参数2
将指定序号宠物基础属性置换成其它宠物（宠物换形象属性全部继承保留）
说明：只置换基础属性:形象、怪物表配置，原宠物其它属性全部保留，包括序号，
比如0序号宠物置换5号，只将0号宠 怪物表里的属性置换成新宠物形象的怪物IDX
参数1：宠物序号
参数2：怪物IDX

PETSTATE 参数1 参数2
参数1：宠物序号
参数2：状态保存到指定的人物变量，0-收回状态，1-召唤出状态，2-死亡状态

PetEggLevel 参数1 参数2 参数3 参数4
获得宠物蛋的等级以及转生等级存入变量
参数1：宠物蛋物品的MakeIndex
参数2：将等级信息存入的变量
参数3：将转生等级存入的变量
参数4：将宠物经验值存入的变量

ADDPETATTLIST 参数1 参数2 参数3 参数4 参数5
增加宠物对应属性值
参数1：宠物序号
参数2：自定义属性组名称
参数3：操作符（+、-、=)
参数4：属性字符串(3#1#100|3#2#100|3#3#10|3#4#10)
参数5：0或为空=计算套装属性增加 1=增加固定值;不计算套装属性(属性加成类无效)

DELPETATTLIST 参数1 参数2
清除宠物属性
参数1：宠物序号
参数2：空=清除所有自定义属性组，否则输入对应的自定义属性组名称

SETPETMODE 参数1
设置宠物状态
参数1： 宠物状态 1-跟随，2-攻击，3-被动（只有被攻击时才设定目标） 4-休息
注：设置宠物是针对所有宠物同时生效，如果主人有宝宝，则宝宝同步生效（宝宝也支持此命令）

setPetEggLevel 参数1 参数2 参数3 参数4
设置宠物蛋等级
参数1：宠物蛋物品的MakeIndex
参数2：宠物蛋等级，-1表示不修改值
参数3：宠物蛋转生等级，-1表示不修改值
参数4：宠物蛋经验值，-1表示不修改值

SETPETATKEFFTYPE 参数1 参数2
设置宠物飘字特效
参数1：宠物序号
参数2：飘字特效ID

触发：======================================

@PETLEVELUP
宠物升级触发
param1：宠物序号，param2：宠物升级后的等级， param3：宠物升级后的转生等级

@GetNewPet
获得宠物触发，人物上线首次加载宠物时也会触发
Param1： 宠物序号，从0开始

@UsePetItem
使用宠物蛋触发
Param1： 物品MakeIndex
Param2： 物品Idx

@PetDie 宠物死亡触发
param1：宠物序号

@AttackByPet 宠物攻击触发
param1: 宠物序号
其他可用常量可以参考 人物宝宝攻击触发

@PetToItem 宠物变蛋触发
param1: 宠物蛋MakeIndex

@AttackDamagePet
宠物攻击伤害前触发
触发中当前宠物为触发的宠物，支持修改伤害值以及设置宠物当前攻击飘血样式
宠物系统
宠物系统
宠物说明：
1.支持宠物蛋生成宠物， 宠物蛋类别是StdMode=201，Anicount字段填对应怪物表里宠物的IDX
2.cfg_petlevel.xls为宠物等级表，配置宠物经验和不同等级宠物属性
2.支持宠物变成道具宠物蛋
3.宠物穿戴装备只支持装备表里的装备，自定义属性 套装等装备不支持，宠物没有装备格子，可以用命令可以获取宠物身上装备清单，显示到面板
4.宠物序号重0开始，删除一个序号的宠物，后面的序号自动补齐上一个序号。比如0-4，共5个宠物，删除3号宠物，4号宠物序号就变成3了
5.召唤宠物方式1：1双击宠物蛋获得宠物功能，然后执行RECALLPET命令召唤出来宠物，宠物死亡后需要用复活命令复活，复活后再用RECALLPET命令召唤
召唤宠物方式2：无需宠物蛋CREATEPET命令直接得宠物功能，然后执行RECALLPET命令召唤出来宠物，宠物死亡后需要用复活命令复活，复活后再用RECALLPET命令召唤
6.宠物目前不支持跨服

【宠物相关M2设置】：
M2-宠物设置-开启宠物系统

【宠物相关表格设置】：
【cfg_monster.xls怪物表】 （宠物race类型必须是156 19，怪物表Custommonster字段必现填至少一种攻击形式）
表格范例：
1459 小狐狸 156 19 320 80 1 100 3000 3#1#1000|3#3#500|3#4#500 60 45 700 1 0 800 7 11

【cfg_petlevel.xls宠物等级表】
表格范例：
1 1459 小狐狸 1 100 1#100|3#10 21 90 500 500

【cfg_monattack.xls自定义怪物表】
表格范例： 11 20011 30#100#100 0 1 0 0 1 0 100#500 0 1#100#5#100|2#100#1#300

【宠物提示信息设置】
MirServer\Mir200\String.ini文件里配置
NoPet=你在位置[%pos]没有携带宠物！
NewPet=你有了新的宠物%pet[%pos]！目前你有%count个宠物
LostPet=你失去了宠物%pet[%pos]！目前你有%count个宠物
PetIsCall=你的宠物%pet[%pos]不需要重复召唤！
PetIsAlive=你的宠物%pet[%pos]还活着！
PetIsDead=你的宠物%pet[%pos]已经死亡！
PetIsUnCall=你的宠物%pet[%pos]不需要重复收回！
PetReAlive=你的宠物%pet[%pos]复活成功！
PetIsSleep=你的宠物%pet[%pos]还在沉睡中，请%second秒后召唤！
PetItemDesc=%lvl级%pet，转生%relvl级
RecallPetsLaterMsg=你的宠物还比较虚弱，请在%d秒后再次召唤。

【宠物常量】：
格式：<$Pet序号.人物常量>（序号从0开始）
范例：
宠物名字<$Pet0.USERNAME> ， 血量<$Pet1.HP>/<$Pet1.MAXHP> ， DC <$Pet0.DC>/<$Pet0.MAXDC> ， 经验:<$Pet4.EXP>/<$Pet4.MAXEXP>

注意：SetCurPet 命令设定当前宠物后，所有宠物接口中的宠物序号可使用 X 表示当前宠物序号；<$Pet0.Level>等常量中的的0，使用X代替，<$PetX.Level> 表示当前宠物等级。
当前宠物att表30号属性值<$PetX. Attr[30]> ，当前宠物坐标<$PetX. X>、<$PetX. Y>

宠物状态常量:<$PETX.PetState>

宠物血量百分比常量： <$PetX.HPRATE>

注:X 表示当前宠物序号

[@宠物状态]
#if
EQUAL <$PET0.PetState> 0
#act
SENDMSG 9 宠物0在回收状态
#if
EQUAL <$PET0.PetState> 1
#act
SENDMSG 9 宠物0召唤出状态状态 

#if
EQUAL <$PET0.PetState> 2
#act
SENDMSG 9 宠物0在死亡状态 
检测命令：========================================

检测X号宠物是否存在
CHECKPETEXIST

参数		类型
参数一	宠物序号	number
检测当前攻击模式
CHECKPETATTACTEFF

参数		类型
参数一	宠物序号	number
参数二	0-正常，1-暴击，2-格挡	number
执行命令：==========================================

设定为当前宠物
设定为当前宠物后，所有宠物接口中的宠物序号可使用 X 表示当前宠物序号；
如 <$Pet0.Level>等常量中的的0，使用X代替，<$PetX.Level> 表示当前宠物等级。
SetCurPet

参数		类型
参数一	宠物序号	number
召唤XX号宠物，如宠物不存在或已经召唤出，系统会自动提示
RECALLPET

参数		类型
参数一	宠物序号	number
收回XX号宠物,如宠物不存在或已经收回，系统会自动提示
UNRECALLPET

参数		类型
参数一	宠物序号	number
复活指定宠物
REALIVEPET

参数		类型
参数一	宠物序号	number
参数二	复活后的HP量	number
参数三	0-绝对值，1-百分比	number
根据指定怪物（名称=参数1，类型=156）生成宠物
CREATEPET

参数		类型
参数一	自定义怪物名称	str
参数二	怪物等级	number
删除XX号宠物
DELPET

参数		类型
参数一	宠物序号	number
收回XX号宠物为物品，存入背包，如背包满则删除宠物
RETRACTPETTOITEM

参数		类型
参数一	宠物序号	number
宠物穿装备
此接口不会增加物品，仅将物品的属性添加到宠物身上，并保存到数据库。
PETTAKEON

参数		类型
参数一	宠物序号	number
参数二	装备名称，多个装备用#分隔	str
宠物脱装备
此接口不扣减物品，仅扣减宠物身上对应装备属性。
PETTAKEOFF

参数		类型
参数一	宠物序号	number
参数二	装备名称，多个装备用#分隔，-1表示脱下全部装备	str
获取宠物身上装备列表
GETPETBODYITEM

参数		类型
参数一	宠物序号	number
参数二	装备名称，多个装备用#号分隔	str
设置宠物等级
PETLEVEL

参数		类型
参数一	宠物序号	number
参数二	操作符（+、-、=)	str
参数三	等级点数	number
参数四	0-等级，1-转生等级	number
设置宠物经验
PETEXP

参数		类型
参数一	宠物序号	number
参数二	操作符（+、-、=)	str
参数三	经验点数	number
将指定序号宠物基础属性置换成其它宠物（宠物换形象属性全部继承保留）
说明：只置换基础属性:形象、怪物表配置，原宠物其它属性全部保留，包括序号，比如0序号宠物置换5号，只将0号宠 怪物表里的属性置换成新宠物形象的怪物IDX
PETMON

参数		类型
参数一	宠物序号	number
参数二	怪物IDX	number
获得宠物状态
PETSTATE

参数		类型
参数一	宠物序号	number
参数二	状态保存到指定的人物变量，0-收回状态，1-召唤出状态，2-死亡状态	number
获得宠物蛋的等级以及转生等级存入变量
PetEggLevel

参数		类型
参数一	宠物蛋物品的MakeIndex	number
参数二	将等级信息存入的变量	str
参数三	将转生等级存入的变量	str
参数四	将宠物经验值存入的变量	str
增加宠物对应属性值
ADDPETATTLIST

参数		类型
参数一	宠物序号	number
参数二	自定义属性组名称	number
参数三	操作符（+、-、=)	str
参数四	属性字符串(3#1#1003)	str
参数五	0或为空=计算套装属性增加 1=增加固定值;不计算套装属性(属性加成类无效)	number
清除宠物属性
DELPETATTLIST

参数		类型
参数一	宠物序号	number
参数二	空=清除所有自定义属性组，否则输入对应的自定义属性组名称	number
设置宠物状态
注：设置宠物是针对所有宠物同时生效，如果主人有宝宝，则宝宝同步生效（宝宝也支持此命令）

SETPETMODE

参数		类型
参数一	宠物状态
1-跟随
2-攻击
3-被动（只有被攻击时才设定目标)
4-休息	number
设置宠物蛋等级
setPetEggLevel

参数		类型
参数一	宠物蛋物品的MakeIndex,-1表示不修改值	number
参数二	宠物蛋等级,-1表示不修改值	number
参数三	宠物蛋转生等级,-1表示不修改值	number
参数四	宠物蛋经验值,-1表示不修改值	number
设置宠物飘字特效
SETPETATKEFFTYPE

参数		类型
参数一	宠物序号	number
参数二	飘字特效ID	number
宠物加血命令
PETHP

参数		类型
参数一	宠物序号	number
参数二	+，-，=	str
参数三	值	number
参数四	飘血特效ID	str
范例：

[@加血]
#if
#act
PETHP x + 9 120
SENDMSG 9 宠物加血
改变宠物外观命令
PETHP

SETPETAPPR		类型
参数一	宠物序号，X表示当前宠物	Num
参数二	怪物外观ID( 怪物Appr）,0=还原	num
[@外观]
#act
SETPETAPPR X 112
SENDMSG 5 你的宠物外观变成白野猪啦。
[@外观还原]
#act
SETPETAPPR X 0
SENDMSG 5 你的宠物外观还原了
触发：======================================

@PETLEVELUP
宠物升级触发
param1：宠物序号，param2：宠物升级后的等级， param3：宠物升级后的转生等级

@GetNewPet
获得宠物触发，人物上线首次加载宠物时也会触发
Param1： 宠物序号，从0开始

@UsePetItem
使用宠物蛋触发
Param1： 物品MakeIndex
Param2： 物品Idx

@PetDie 宠物死亡触发
param1：宠物序号

@AttackByPet 宠物攻击触发
param1: 宠物序号
其他可用常量可以参考 人物宝宝攻击触发

@PetToItem 宠物变蛋触发
param1: 宠物蛋MakeIndex

@AttackDamagePet
宠物攻击伤害前触发
触发中当前宠物为触发的宠物，支持修改伤害值以及设置宠物当前攻击飘血样式

@StruckOfPet 宠物被魔法攻击
@MagicStruckOfPet 宠物物理攻击触发

根据指定物品唯一ID生成宠物命令
说明:1物品必须是StdMode=201的物品才能创建宠物
说明:2因为是异步的，无法紧跟召唤和获取序号（创建后不能马上加召唤命令）
格式：NEWPETFROMITEM 参数1
参数1：宠物道具唯一ID

例子：

[@生成宠物]
#IF
#ACT
NEWPETFROMITEM <$STR(N1)>
SENDMSG 9 宠物道具唯一ID<$STR(N1)>
增加宠物攻击表现删除宠物攻击表现命令
addpetskill

参数		类型
参数一	宠物序号	number
参数二	删除的攻击表现ID，为cfg_monattack表中的ID	number
删除宠物攻击表现
delpetskill

参数		类型
参数一	宠物序号	number
参数二	删除的攻击表现ID，为cfg_monattack表中的ID	number
清除宠物所有技能
ClearPetSkil

参数		类型
参数一	宠物序号，或X表示当前宠物	number
[@宠物加技能]
#if
#act
addpetskill X 19
SENDMSG 9 当前宠物增加了19的攻击表现

[@宠物删技能]
#if
#act
delpetskill X 19
SENDMSG 9 当前宠物删除了19的攻击表现
魔王岭
魔王岭 塔防
怪物数据库race字段设置，然后使用召唤宝宝命令布置弓箭手位置
108魔王岭怪，109魔王岭弓箭手。

怪物Race108：不攻击人物，也不会被攻击伤害，配合MOBPLACE刷怪命令使用
MOBPLACE命令的集中坐标，为108类型怪物自动消失的坐标(范围1格) ！

怪物Race109：不攻击人物，不移动，专杀108类型怪物远程攻击，不受地图参数MISSION限制
当做宝宝，可帮人物杀死108类怪物

—————————魔王岭常用到的脚本命令—————————
检测弓箭手数量情况：如CheckRangeMonCountEx k004 魔王岭弓箭手 51 43 0 > 0 1
布置指定坐标弓箭手：如RECALLMOBEX 魔王岭弓箭手 51 43 0 1 65535 0 1 1 1
移动弓箭手位置命令：如MoveMonToPos 魔王弓箭手 k004 51 43 48 47
清除地图所有的怪物：如CLEARMAPMON k004
清除地图所有的宝宝：如KILLMAPALLSLAVE k004 魔王弓箭手
清除地图地面的物品：如CLEARITEMMAP k004 40 40 50
命令的参数详情，请说明书搜此命令查询

魔王岭脚本参考: 点击下载
求购行
求购行
关联M2—功能设置—个人商店—求购设置(默认货币格式:货币ID#货币ID)
调用面板ID:OPENHYPERLINK 601
物品表36列设置货币最小限制:货币ID1#货币数值|货币ID2#货币数值

相关触发
[@BeforeAddQiugou] //求购上架前触发
[@BeforeSellQiugou] //出售前触发
[@AddQiugou] //求购上架成功触发
[@SellQiugou] //卖出成功触发

[@BeforeAddQiugou]
#ACT
;支持stop打断
Sendmsg 0 求购上架前触发

[@BeforeSellQiugou]
#ACT
;支持stop打断
Sendmsg 0 出售前触发

[@AddQiugou]
#ACT
Sendmsg 0 求购上架成功触发

[@SellQiugou]
#ACT
Sendmsg 0 卖出成功触发
自定义技能地图格子配置
自定义技能地图格子配置
关联M2—工具—自定义技能攻击范围配置
方向设置8个方向都要配置，没配置的方向则没伤害
将配置中的编号填入自定义技能表cfg_magiccustom28列即可（一个技能只能填一个）

配置保存在MagAttRange.txt文本中,配置完成实后生效无需加载

示例下载:http://video-help.hgtny.cn:9999/shipin/MagAttRange.zip
掉落提示配置
掉落提示配置
注:必须开启才能显示掉落提示

掉落频道功能：玩家可以根据GM设置的掉落组别进行屏蔽对应的掉落物品，达到玩家可以更直观的看到需要掉落的物品也可以优化服务器发送客户端频率避免实际因掉落物品而导致的卡顿问题

第一步：Item.xls/Equip.xls表 35设置相应分组1-10(17列需要开启物品规则13掉落提示，可自定义配置掉落的装备分类，最多10组）
例如： 该列填1就表示分组1，填2就表示改分组是2.

第二部：客户端CTRL+F6，cfg_game_data配置掉落分类配置,配置好分组名称和是否开启此分组,在游戏中掉落频道即可看见掉落信息

*掉落信息过多会造成游戏卡顿，建议不要所有装备道具都加上掉落提示!!!
*掉落信息过多会造成游戏卡顿，建议不要所有装备道具都加上掉落提示!!!
*掉落信息过多会造成游戏卡顿，建议不要所有装备道具都加上掉落提示!

假掉落消息配置
1.说明:在f6 cfg_game_data配置-假掉落提示-开，开启后在客户端掉落频道会显示默认分类0，分类0文字也在此修改
2.说明:新增cfg_chat_drop.xls表里配置掉落信息然后转LUA

命令关闭假掉落消息
格式:CLOSEVIRTUALLYDROPMSG 参数1=0为关闭假掉落,1为开启假掉落

[@假掉落消息]
#IF
equal s$假消息状态
#ACT
mov s$假消息状态 开启
CLOSEVIRTUALLYDROPMSG 1
SENDMSG 9 假消息状态关开启---1
#elseact
mov s$假消息状态
CLOSEVIRTUALLYDROPMSG 0
SENDMSG 9 假消息状态关闭---0   
命令设置假掉落消息提示频率
格式:SETITEMDROPMSGSPEED 参数1 参数2
参数1:弹消息间隔区间1
参数2:弹消息间隔区间2

[@假消息]
#If
small <$KFDAY> 3
#Act
SETITEMDROPMSGSPEED 10  10   
sendmsg 0 消息掉落提示速度调快
#If
large <$KFDAY> 2
#Act
SETITEMDROPMSGSPEED 9000  9000
sendmsg 0 消息掉落提示速度调慢

#If
large <$KFDAY> 30
#Act
SETITEMDROPMSGSPEED 200  2000
sendmsg 0 消息掉落提示间隔是200-2000的内的一个随机数
属性隐射
属性映射
关联M2-工具-属性映射-是否显示自定义属性名称设置
关联M2—工具—自定义属性映射,配置200-249号属性附加官方属性
说明:属性映射是把cfg_att_score表官方属性,映射到自己添加的自定义属性
例:ID1生命值属性只支持数值,映射以后支持百分比

设置方法：
一. ctrl+F6—cfg_att_score设置里增加自定义属性编号200
二 .M2—工具—自定义属性映射增加自定义属性ID200—隐射属性ID1—选择百分比
三.装备表属性字段填写3#200#110或直接使用脚本命令
阵营系统
阵营系统
A玩家设置阵营ID与B玩家设置阵营ID相同代表相同阵营
mapinfo地图参数CAMP表示为阵营地图，杀人不加PK值

设置阵营:setcamp 参数1:阵营ID
获取阵营:getcamp 参数1:变量

;设置阵营

[@main]
#IF
#Act
setcamp 3
SENDMSG 6 你加入了阵营3

;获取阵营ID
[@main]
#IF
#Act
getcamp S0
SENDMSG 6 你加入了阵营<$STR(S0)>
货币使用说明
为方便记忆，直接Mir200\Envir\Data ,cfg_item.xls(道具表) 绑定金币

Looks=货币显示的图标

货币1-99中文名使用方法：

绑定金币

CHECKMONEY 绑定金币 > < = ? 2000 大于 小于 等于 大于等于
MONEY 绑定金币 = 2000
MONEY 绑定金币 + 2000
MONEY 绑定金币 - 2000

#IF
#ACT
MONEY 绑定金币 = 2000
SENDMSG 6 当前：<$MONEY(绑定金币)>
GOTO @MAIN
金币操作

检测：CHECKGOLD 2000
回收：TAKE 金币 2000
给予：GIVE 金币 2000

#IF
#ACT
TAKE 金币 10000
SENDMSG 6 当前：<$GOLDCOUNT>
GOTO @MAIN
元宝操作

CHECKGAMEGOLD > < = ? 2000 大于 小于 等于 大于等于
GAMEGOLD - 2000
GAMEGOLD + 2000

#IF
#ACT
GAMEGOLD + 10000
SENDMSG 6 当前：<$GAMEGOLD>
GOTO @MAIN
灵符操作
CHECKGAMEGIRD > < = ? 2000 大于 小于 等于 大于等于
GAMEGIRD - 2000
GAMEGIRD + 2000

#IF
#ACT
GAMEGIRD + 10000
SENDMSG 6 当前：<$GAMEGIRD>
GOTO @MAIN
金刚石

CHECKGAMEDIAMOND > < = ? 2000 大于 小于 等于 大于等于
GAMEDIAMOND - 2000
GAMEDIAMOND + 2000

#IF
#ACT
GAMEDIAMOND + 10000
SENDMSG 6 当前：<$GAMEDIAMOND>
GOTO @MAIN
游戏点

CHECKGAMEPOINT > < = ? 2000 大于 小于 等于 大于等于
GAMEPOINT - 2000
GAMEPOINT + 2000

#IF
#ACT
GAMEPOINT + 10000
SENDMSG 6 当前：<$GAMEPOINT>
GOTO @MAIN
荣誉点
CHECKGAMEGLORY > < = ? 2000 大于 小于 等于 大于等于
GAMEGLORY - 2000
GAMEGLORY + 2000

#IF
#ACT
GAMEGLORY + 10000
SENDMSG 6 当前：<$GAMEGLORY>
GOTO @MAIN
声望点
CHECKCREDITPOINT > < = ? 2000 大于 小于 等于 大于等于
CREDITPOINT - 2000
CREDITPOINT + 2000

#IF
#ACT
CREDITPOINT + 10000
SENDMSG 6 当前：<$CREDITPOINT>
GOTO @MAIN
调整货币数量
调整货币数量
MONEY 货币名称(1-99) 操作符(+/-/=) 数量(20亿)

;==========================================
;设置货币数量

[@MONEY0]
#IF
#ACT
MONEY 金币 = 2000
#SAY
你的金币已经为2000了。
;增加货币数量

[@MONEY1]
#IF
#ACT
MONEY 金币 + 1
#SAY
你的金币增加了1个。
;减少货币数量

[@MONEY2]
#IF
#ACT
MONEY 金币 - 1
#SAY
你的金币减少了1个。
;变量使用

<$MONEY(金币)>
检查货币数量
检查货币数量
CHECKMONEY 货币名称(0-99) 操作符(>/=/<) 数量(20亿)

;检查货币是否等于指定点数

[@CHECKMONEY]
#IF
CHECKMONEY 金币 = 2000
#SAY
您的金币等于2000。
#ELSESAY
您的金币不等于2000。
;检查货币是否大于指定点数

[@CHECKMONEY1]
#IF
CHECKMONEY 金币 > 1999
#SAY
您的金币大于2000。
#ELSESAY
您的金币不大于2000。
;检查货币是否小于指定点数

[@CHECKMONEY2]
#IF
CHECKMONEY 金币 < 2000
#SAY
您的金币小于2000。
#ELSESAY
您的金币不小于2000。
创建英雄新
创建英雄新
//;格式：CREATEMYHERO 名字(特殊符号只支持英文括号) 职业(0=战士 1=法师 2=道士) 性别(0=男 1=女)

//;例子

[@main]

<Img|move=0|img=public/bg_npc_01.png|loadDelay=1|bg=1|reset=1|show=0>

<Layout|x=545|y=0|width=80|height=80|link=@exit>

<Button|x=546|y=0|nimg=public/1900000510.png|pimg=public/1900000511.png|link=@exit>

<Text|x=25|y=20|rotate=0|size=18|color=251|text=创建男战士英雄|link=@创建男战士英雄>

<Text|x=25.0|y=60.0|color=251|size=18|text=<删除英雄/@DelMyHero>



[@创建男战士英雄]
#IF
NOT CheckHaveHero
#ACT
MOV S$英雄名字 <$USERNAME>(英雄)
ISHAVENAME <$STR(S$英雄名字)>
#ELSESAY
您已经有英雄了。\ \
<关闭/@exit>


//;返回消息
[@CreateingHero]
系统正在接受申请，请稍候……\ \
<关闭/@exit>

[@HaveHero]
您已经有英雄了。\ \
<关闭/@exit>

[@SetHeroName]
请先给您的英雄取名字。\ \
<关闭/@exit>

[@DelMyHero]
#ACT
DELETEHERO

[@NotHaveHero]
你没有英雄。\ \
<关闭/@exit>

[@LogOutHeroFirst]
请将英雄设置下线！\ \
<关闭/@exit>

[@DeleteHeroOK]
删除英雄成功。\ \
<关闭/@exit>
;注意：QFunction 添加如下设置

[@CheckUserNameOk]
#IF

#ACT

CreateMyHero <$STR(S$英雄名字)> 0 0



[@CheckUserNameNO]
英雄名字已经存在\
<关闭/@EXIT>

[@HERONAMEFILTER]
英雄名字中包含禁用字符\
<关闭/@EXIT>



[@CREATEHEROOK]
#IF
#ACT

GIVE 火龙之心 1

SENDMSG 0 恭喜:玩家「<$USERNAME>」成功带领英雄。

#SAY

创建英雄成功\
<关闭/@EXIT>



[@HERONAMEEXISTS]
英雄名字已经存在\
<关闭/@EXIT>



[@HEROOVERCHRCOUNT]
你的帐号角色过多\
<关闭/@EXIT>



[@CREATEHEROFAIL]
创建英雄失败\
<关闭/@EXIT>



[@CREATEHEROFAILEX]
创建英雄失败，请稍候重试\
<关闭/@EXIT>
创建英雄
创建英雄脚本：
(@@BuHero)
[@main]
创建英雄：<英雄取名/@@buHero>\ \
删除英雄：<删除英雄/@DelMyHero>\ \
<退出/@exit>

[@@buHero]
#ACT
DELAYCALL 10 ~$CREATEHERO

[~$CREATEHERO]
//CREATEHERO 职业 性别
请创建英雄：\ \
<男战士/@CREATEHERO_WARR_MAN> <女战士/@CREATEHERO_WARR_WOM>\
<男法师/@CREATEHERO_WIZA_MAN> <女法师/@CREATEHERO_WIZA_WOM>\
<男道士/@CREATEHERO_TAOS_MAN> <女道士/@CREATEHERO_TAOS_WOM>\ \
<关闭/@exit>
[@CREATEHERO_WARR_MAN]
#ACT
CREATEHERO 0 0
[@CREATEHERO_WARR_WOM]
#ACT
CREATEHERO 0 1
[@CREATEHERO_WIZA_MAN]
#ACT
CREATEHERO 1 0
[@CREATEHERO_WIZA_WOM]
#ACT
CREATEHERO 1 1
[@CREATEHERO_TAOS_MAN]
#ACT
CREATEHERO 2 0
[@CREATEHERO_TAOS_WOM]
#ACT
CREATEHERO 2 1

//;返回消息
[@CreateingHero]
系统正在接受申请，请稍候……\ \
<关闭/@exit>

[@HaveHero]
您已经有英雄了。\ \
<关闭/@exit>

[@SetHeroName]
请先给您的英雄取名字。\ \
<关闭/@exit>

[@DelMyHero]
#ACT
DELETEHERO

[@NotHaveHero]
你没有英雄。\ \
<关闭/@exit>

[@LogOutHeroFirst]
请将英雄设置下线！\ \
<关闭/@exit>

[@DeleteHeroOK]
删除英雄成功。\ \
<关闭/@exit>
;注意：QFunction 添加如下设置

[@HERONAMEFILTER]

英雄名字中包含禁用字符\
<关闭/@EXIT>

[@CREATEHEROOK]
#IF
#ACT
GIVE 火龙之心 1
SENDMSG 0 恭喜:玩家「<$USERNAME>」成功带领英雄。
#SAY
创建英雄成功\
<关闭/@EXIT>

[@HERONAMEEXISTS]
英雄名字已经存在\
<关闭/@EXIT>

[@HEROOVERCHRCOUNT]
你的帐号角色过多\

<关闭/@EXIT>

[@CREATEHEROFAIL]

创建英雄失败\
<关闭/@EXIT>

[@CREATEHEROFAILEX]

创建英雄失败，请稍候重试\
<关闭/@EXIT>
英雄攻击前掉血触发
英雄攻击前掉血触发
//;英雄攻击前触发

[@HeroAttackDamage]
#IF
H.CHECKCURRTARGETRACE = 0
#act
H.ChangeDamageValue 0 = 10
SENDMSG 6 【<$USERNAME>】你的英雄攻击了人物【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>--掉血值：<$H.DAMAGEVALUE>
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#act
H.ChangeDamageValue 0 = 10
SENDMSG 6 【<$USERNAME>】你的英雄攻击了怪物【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>--掉血值：<$H.DAMAGEVALUE>


#IF
H.CHECKCURRTARGETRACE = 2
#act
H.ChangeDamageValue 0 = 10
SENDMSG 6 【<$USERNAME>】你的英雄攻击了英雄【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>--掉血值：<$H.DAMAGEVALUE>
//;英雄被攻击前触发

[@HeroStruckDamage]
#IF
H.CHECKCURRTARGETRACE = 0
#act
H.ChangeDamageValue 0 = 10
SENDMSG 6 【<$USERNAME>】你的英雄被人物【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>--掉血值：<$H.DAMAGEVALUE>


#IF
H.CHECKCURRTARGETRACE = 1
#act
H.ChangeDamageValue 0 = 10
SENDMSG 6 【<$USERNAME>】你的英雄被怪物【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>--掉血值：<$H.DAMAGEVALUE>

#IF
H.CHECKCURRTARGETRACE = 2
#act
H.ChangeDamageValue 0 = 10
SENDMSG 6 【<$USERNAME>】你的英雄被英雄【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>--掉血值：<$H.DAMAGEVALUE>
英雄宝宝攻击触发
英雄宝宝攻击触发
//;英雄宝宝物理攻击

[@HeroattackPet]
#IF
H.CHECKCURRTARGETRACE = 0
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝物理攻击了人物:<$H.CURRRTARGETNAME>
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝物理攻击了怪物:<$H.CURRRTARGETNAME>
BREAK

#IF
H.CHECKCURRTARGETRACE = 2
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝物理攻击了英雄:<$H.CURRRTARGETNAME>
BREAK


//;英雄宝宝魔法攻击
[@HeroMagicAttackPet]
#IF
H.CHECKCURRTARGETRACE = 0
#act
SENDMSG 0 【<$USERNAME>】你的英雄宝宝魔法攻击了人物:<$H.CURRRTARGETNAME>
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#act
SENDMSG 0 【<$USERNAME>】你的英雄宝宝魔法攻击了怪物:<$H.CURRRTARGETNAME>
BREAK

#IF
H.CHECKCURRTARGETRACE = 2
#act
SENDMSG 0 【<$USERNAME>】你的英雄宝宝魔法攻击了英雄:<$H.CURRRTARGETNAME>
BREAK
//;英雄宝宝被物理攻击

[@HeroStruckPet]
#IF
H.CHECKCURRTARGETRACE = 0
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝被人物[<$H.CURRRTARGETNAME>]物理攻击了
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝被怪物[<$H.CURRRTARGETNAME>]物理攻击了
BREAK


#IF
H.CHECKCURRTARGETRACE = 2
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝被英雄[<$H.CURRRTARGETNAME>]物理攻击了
BREAK
//;英雄宝宝被魔法攻击触发

[@HeroMagicStruckPet]
#IF
H.CHECKCURRTARGETRACE = 0
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝被人物[<$H.CURRRTARGETNAME>]魔法攻击了
BREAK

#IF
H.CHECKCURRTARGETRACE = 0
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝被怪物[<$H.CURRRTARGETNAME>]魔法攻击了
BREAK


#IF
H.CHECKCURRTARGETRACE = 2
#act
SENDMSG 6 【<$USERNAME>】你的英雄宝宝被英雄[<$H.CURRRTARGETNAME>]魔法攻击了
BREAK
英雄宝宝攻击前触发
英雄宝宝攻击前触发
//;英雄宝宝攻击前触发

[@HeroAttackDamageBB]
#IF
H.CHECKCURRTARGETRACE = 0
#ACT
H.ChangeDamageValue 0 = 5000
SENDMSG 6 【<$USERNAME>】你的宝宝攻击了人物【<$H.CURRRTARGETNAME>】。掉血值：<$H.DAMAGEVALUE>
BREAK


#IF
H.CHECKCURRTARGETRACE = 1
#ACT
H.ChangeDamageValue 0 = 1000
SENDMSG 6 【<$USERNAME>】你的宝宝攻击了怪物【<$H.CURRRTARGETNAME>】。掉血值：<$H.DAMAGEVALUE>
BREAK

#IF
H.CHECKCURRTARGETRACE = 2
#ACT
H.ChangeDamageValue 0 = 1000
SENDMSG 6 【<$USERNAME>】你的宝宝攻击了英雄【<$H.CURRRTARGETNAME>】。掉血值：<$H.DAMAGEVALUE>
;//英雄宝宝被攻击前触发

[@HeroStruckDamageBB]
#IF
H.CHECKCURRTARGETRACE = 0
#ACT
H.ChangeDamageValue 0 = 200
SENDMSG 6 【<$USERNAME>】你的宝宝被人物【<$H.CURRRTARGETNAME>】攻击了。掉血值：<$H.DAMAGEVALUE>
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#ACT
H.ChangeDamageValue 0 = 200
SENDMSG 6 【<$USERNAME>】你的宝宝被怪物【<$H.CURRRTARGETNAME>】攻击了。掉血值：<$H.DAMAGEVALUE>

#IF
H.CHECKCURRTARGETRACE = 2
#ACT
H.ChangeDamageValue 0 = 200
SENDMSG 6 【<$USERNAME>】你的宝宝被英雄【<$H.CURRRTARGETNAME>】攻击了。掉血值：<$H.DAMAGEVALUE>
自动召唤英雄
自动召唤英雄
[@召唤英雄]
#IF
#ACT
RecallHero
SENDMSG 6 召唤成功
BREAK

[@收回英雄]
#IF
#ACT
RecallHero 1
SENDMSG 6 收回成功
BREAK
英雄死亡触发
英雄死亡触发
功能：
新增英雄死亡后，触发脚本功能脚本的[@HeroDie]

//;例子

[@HeroDie]
#IF
#ACT
SENDMSG 5 你的英雄挂了。
英雄升级触发
英雄升级触发
[@HeroLevelUp]
#IF
H.CHECKLEVELEX = 35
#ACT
SENDMSG 5 你的英雄等级等于35级
召唤英雄触发
英雄相关触发
QFunction-0.txt

[@HeroLogin]
#IF
#ACT
SENDMSG 0 你的英雄召唤成功
检查人物是否有英雄
检查人物是否有英雄
[@是否有英雄]
#IF
CheckHaveHero
#SAY
你已经有英雄了.
#ELSESAY
你还没有英雄.
检测英雄是否在线
检测英雄是否在线
[@main]
#IF
CHECKHEROONLINE
#ACT
SENDMSG 6 你的英雄在线
英雄技能相关设置
英雄相关设置
合击技能表参考下载

技能表：cfg_magic.xls

字段Descr：(0或空=人物学习 1=英雄学习)

字段Effect：(60~65)为合击技能 破魂斩=60 劈星斩=61 雷霆一击=62 噬魂沼泽=63 末日审判=64 火龙气焰= 65

物品表：cfg_item.xls

StdMode：4=技能书

Shape：3=战士英雄学习 4=法师英雄学习 5=道士英雄学习 6=英雄合击技能书

Anicount：(60~65)为合击技能 破魂斩=60 劈星斩=61 雷霆一击=62 噬魂沼泽=63 末日审判=64 火龙气焰= 65
合击客户端设置
合击客户端设置
客户端设置：

快捷切换英雄模式设置表：cfg_game_data.xls 字段：Heroqiehuan 格式：1#2#3#4 说明：1=战斗 2=跟随 3=休息 4=守护(最低配置三个状态,玩家双击可以切换状态)

选择英雄客户端：data_config\gameopt_996.txt 英雄客户端：”syshero”:”1”

选择单界面和双界面：data_config\gameopt_996.txt 单界面：”playerInfoMode”:”1” 双界面= 0
改变英雄模式
检测和改变英雄模式
检测英雄模式：CheckHeroSta 模式 0= 攻击 1=跟随 2= 休息
改变英雄模式：SetHeroSta 模式 0=攻击 1=跟随 2= 休息
英雄传送到主体身边： HeroFollow

例子;

[@检测英雄模式]
#IF
CheckHeroSta 0
#ACT
SENDMSG 5 你的英雄正在攻击。

#IF
CheckHeroSta 1
#ACT
SENDMSG 5 你的英雄正在跟随。

#IF
CheckHeroSta 2
#ACT
SENDMSG 5 你的英雄正在休息。



[@改变英雄模式]
#IF
#ACT
SetHeroSta 0
SENDMSG 5 你的英雄模式改变为攻击。

#IF
#ACT
SetHeroSta 1
SENDMSG 5 你的英雄模式改变为跟随。

#IF
#ACT
SetHeroSta 2
SENDMSG 5 你的英雄模式改变为休息。
英雄忠诚度功能
英雄忠诚度功能
//;检测忠诚度：CHECKHEROLUCK 检测符(> < =) 值
//;调整忠诚度：SETHEROLUCK 操作符 (+ - =) 值
//;忠诚度改变触发：[@HeroLuck]

//;例子
//;QFunction-0.txt

[@HeroLuck]
#IF
CHECKHEROLUCK > 100
#ACT
SENDMSG 6 你的英雄忠诚度大于1%
BREAK


[@改变英雄忠诚度]
#IF
#ACT
SETHEROLUCK = 1000
SENDMSG 6 你的英雄忠诚度改变成100%
英雄穿戴/脱下任意装备触发
英雄穿戴装备/脱下时触发
人物穿戴装备触发[@HeroTakeOnX] 人物脱下装备触发[@HeroTakeOffX]

功能: 人物带上物品时触发 X=装备位置

[@HeroTakeOn0]
#IF
CHECKLEVELEX > 0
#SAY
穿上衣服真漂亮！!


[@HeroTakeOff0]
#IF
CHECKLEVELEX > 0
#SAY
不穿衣服小心感冒!
英雄穿戴/脱下任意装备触发

;触发顺序为先触发脱,后触发穿

[@HeroTakeOnEx]
#ACT
SENDMSG 6 人物穿装备，位置：<$CURRTAKETEMPOS>，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>

[@HeroTakeOffEx]
#ACT
SENDMSG 0 人物脱装备，位置：<$CURRTAKETEMPOS>，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>
英雄穿戴/脱下前触发

[@HeroTakeOnBeforeX] [@HeroTakeOffBeforeX]

说明：X代表装备位置

[@HeroTakeOnBefore0]
#ACT
SENDMSG 6 当前即将穿上的是衣服，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>

[@HeroTakeOffBefore0]
#ACT
SENDMSG 6 当前即将脱下来的是衣服，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>
英雄穿戴/脱下任意装备前触发

[@HeroTakeOnBeforeEX] [@HeroTakeOffBeforeEX]

[@HeroTakeOnBeforeEX]
#IF
EQUAL <$CURRTAKETEMPOS> 0
#ACT
SENDMSG 6 当前即将穿上的是衣服，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>



[@HeroTakeOffBeforeEX]
#IF
EQUAL <$CURRTAKETEMPOS> 0
#ACT
SENDMSG 6 当前即将脱下来的是衣服，物品名称：<$CURRTEMNAME>，唯一ID：<$CURRTEMMAKEINDEX>
英雄在线改名
[@Main]
<查询名称是否可以使用/@@InputString1(请输入新的名称：)>\
<我要改名/@@InputString2(请输入新的名称：)>\

[@InputString1]
#IF
Equal S1
#ACT
SENDMSG 6 请输入一个正确的名称
Break

#OR
CheckStringlength S1 > 20
CheckStringlength S1 < 4
#ACT
SENDMSG 6 输入名称长度不正确
Break

#IF
#ACT
QUERYHERONAMEEXIST S1

[@InputString2]
#IF
Equal S2
#ACT
SENDMSG 6 请输入一个正确的名称
Break

#OR
CheckStringlength S2 > 20
CheckStringlength S2 < 4
#ACT
SENDMSG 6 输入名称长度不正确
Break

#IF
#ACT
CHANGEHERONAME <$str(S2)>



QFunction-0.txt脚本相关触发



[@QueryingHeroName]
正在查询请稍后。。。\ \
<关闭/@exit>\

[@QueryHeroNameOK]
查询成功，该名称可以使用\ \
<关闭/@exit>\

[@ChangeingHeroName]
正在修改请稍后。。。\ \
<关闭/@exit>\

[@ChangeHeroNameOK]
#ACT
#SAY
你的名字修改成功，旧名称：<$H.USERNAME> 新名称：<$H.USERNEWNAME>！\ \
<关闭/@exit>\

[@HeroNameLengthFail]
名字长度不允许超过30个字符！\ \
<关闭/@exit>\

[@HeroNameFilter]
该名字存在非法字符！\ \
<关闭/@exit>\

[@HeroNameExists]
该名字已经被其他玩家占用，请选择其他名字\ \
<关闭/@exit>\

[@ChangeHeroNameFail]
改名失败！\ \
<关闭/@exit>\
获取指定玩家名称英雄职业
获取指定玩家名称英雄职业
格式：GetPlayHeroJob 玩家名称 存入变量

//;例子

[@获取指定玩家英雄职业]
#IF
#ACT
GetPlayHeroJob 张三 N1
SENDMSG 6 张三的英雄职业为:<$STR(N1)>
获取指定英雄的主人名字
获取指定英雄的主人名字
//;格式：GetHeroMasterName 英雄名称 存入变量

//;例子

[@获取英雄主人名称]
#IF
#ACT

GetHeroMasterName 李四 S1

SendMsg 6 英雄李四的主人名称为:<$STR(S1)>
英雄攻击触发
英雄攻击触发
QFunction-0.txt
;所有触发只有攻击到怪物才会触发，有些魔法不会触发，如魔法盾

//;======================物理攻击触发==========================

[@HeroAttack]
#IF
H.CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 255 249【<$USERNAME>】你的英雄攻击了人物【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 255 249【<$USERNAME>】你的英雄攻击了怪物【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK

#IF
H.CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 255 249【<$USERNAME>】你的英雄攻击了英雄【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK
//;======================魔法攻击触发==========================

[@HeroMagicAttack]
#IF
H.CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 255 249【<$USERNAME>】你的英雄攻击了人物【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 255 249【<$USERNAME>】你的英雄攻击了怪物【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK

#IF
H.CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 255 249【<$USERNAME>】你的英雄攻击了英雄【<$H.CURRRTARGETNAME>】。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK
//;======================被物理攻击触发==========================

[@HeroStruck]
#IF
H.CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 255 253【<$USERNAME>】你的英雄被人物【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 255 253【<$USERNAME>】你的英雄被怪物【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK

#IF
H.CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 255 253【<$USERNAME>】你的英雄被英雄【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK
//;======================被魔法攻击触发==========================

[@HeroMagicStruck]
#IF
H.CHECKCURRTARGETRACE = 0
#ACT
SENDMSG 6 255 253【<$USERNAME>】你的英雄被人物【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK

#IF
H.CHECKCURRTARGETRACE = 1
#ACT
SENDMSG 6 255 253【<$USERNAME>】你的英雄被怪物【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK

#IF
H.CHECKCURRTARGETRACE = 2
#ACT
SENDMSG 6 255 253【<$USERNAME>】你的英雄被英雄【<$H.CURRRTARGETNAME>】攻击了。使用魔法ID=<$H.CURRRUSEMAGICID>
BREAK
;======================下面变量获取怪物完整名字==========================

增加变量以显示完整名（不去数字）：<$H.CURRRTARGETFULLNAME>

上面演示脚本中变量不获取怪物名字后面的数字：<$H.CURRRTARGETNAME>

提供2种变量大家自己按需使用！
物品进入英雄背包触发
物品进入英雄背包触发
[@AddHeroBag]
#IF
#ACT
SENDMSG 5 物品进入英雄背包！
跨服设置
本地测试跨服设置步骤
最多支持5个服务器一起跨服

Mir200-KF只用来方便本地测试的，上传到后台还是只传MIR200里面的内容，所以不要搞混肴了

做功能的时候还是先要在Mir200里面做，做好本地需要测试就复制一份Mir200-KF用来做测试(需要手动开启)

如果你没有修改Mir200-KF!Setup.txt [Share]项EnvirDir值设置路径=本服的，那么就跨服和本服可以在一个目录里面写脚本测试

设置老控制器跨服步骤：

第一步：例如本地版本目录为：D:\Mirserver 复制一份Mir200命名Mir200-KF

第二步：使用记事本打开Mir200-KF目录内Setup.json文件

第三步：修改Mir200-KF\Setup.json文件参数Server项KuafuServer值设置=1

第四步：修改Mir200-KF\Setup.json文件参数Iocp-Service项 IOCPPort=8080(开放的端口都可以，不要和Mir200的里面的冲突) IOCPIpaddr=127.0.0.1(和Mir200里面一样即可)

第五步：修改Mir200-KF!Setup.txt [Share]项 下面的路径为：D:\Mirserver\Mir200-KF\ (如果不修改，会读取到本服脚本内容了)

第六步：Mir200!Setup.txt [Kuafu]项 OpenKuafu=1 或者用启动器勾选开启跨服就不需要手动修改这里了

第七步：根据版本需要，自行设置 跨服变量、跨服怪物、跨服地图、跨服NPC

第八步：打开Mir200-KF文件m2server.exe程序(跨服需要打开2个M2程序)

注:跨服需要清空MapQuest.txt文件,不然M2会卡在加载任务地图

设置新控制器跨服步骤：

第一步：例如本地版本目录为：D:\Mirserver 复制一份Mir200命名Mir200-KF

第二步：修改Mir200-KF!Setup.txt [Share]项 下面的路径为：D:\Mirserver\Mir200-KF\ (如果不修改，会读取到本服脚本内容了)

第三步：打开引擎控制器—配置向导—勾选开启跨服—点击保存

第四步：打开Mir200-KF文件m2server.exe程序(跨服需要打开2个M2程序)

注:跨服需要清空MapQuest.txt文件,不然M2会卡在加载任务地图

————————————————————————————————————————-跨服需要的文件
cfg_kuafuval.xls（私人变量同步文件,U变量全部支持 标识全部支持 自定义HUMAN类型变量 字符串(String) 整型(Integer) 各50个）
注:T变量与全局变量不支持同步,需要使用变量传递功能传递,字符串变量(String)只支持100个字符
MonGen.txt （跨服刷怪根据地图参数带：Kuafu参数的自动会刷到跨服服务器，本服就不会刷新了）

Mapinfo.txt （跨服地图根据地图参数带：Kuafu参数跨服服务器自动加载

cfg_npclist.xls 需要在该表中第17列配置显示（跨服NPC根据地图参数带：Kuafu跨服服务器自动加载）
跨服重要说明：
特别注意:跨服地图里面的NPC执行是脚本是返回到本服的，所以如果想在跨服执行NPC功能，
建议做到跨服QFunction-0.txt [@KFLOGIN]跨服成功触发里面 比如拾取小精灵 个人定时器等等
跨服NPC里的变量常量为本服的, 跨服QF,QM里的变量常量为跨服的(部分功能跨服QF不支持)
1：退出跨服服务器，读取的是本服 Mir200\Market_Def\QFunction-0.txt [@KUAFUEND] 跨服结束触发
2：进入跨服服务器，读取的是跨服 Mir200-KF\Market_Def\QFunction-0.txt [@KFLOGIN] 跨服成功触发
3：进入跨服服务器, 读取的是跨服 Mir200-KF\Envir\cfg_mongen.xls
4：进入跨服服务器，读取的是本地 Mir200\MapInfo.txt 地图参数：Kuafu
5：进入跨服服务器，使用跨服定时器（搜索说明书定时器有详细说明）
6：进入跨服服务器，使用机器人脚本（搜索说明书机器人有详细说明）
7：进入跨服服务器，部分GM命令不支持
8：加载跨服脚本，必须同步到本服后再加载，重读跨服NPC脚本或主服NPC脚本 都使用主服引擎重读
9：跨服服务器，不支持 1：人物背包掉落物品
10：跨服服务器，支持 1：捡取物品到背包 2：掉落身上装备
11：跨服服务器，不保存 自定义全局变量
12：跨服服务器, 跨服QF不支持修改物品与人物属性
13: 跨服服务器, T变量不支持同步,需要使用变量传递功能传递,字符串变量(String)只支持100个字符
14: 跨服服务器, 不支持国家系统
15: 跨服服务器, 不支持对称号进行操作(跨服QF里保存在数据库的数据都不能修改)
16: 跨服服务器, 不支持地图操作检测(本服进入跨服后地图变量将固定为进入的地图, 返回本服才会刷新)
17: 跨服服务器, 不支持拍卖行, 交易, 邮件, 交易行
跨服相关接口
跨服相关接口：
CHECKKUAFU //检测当前人物是否在跨服的地图

CHECKKUAFUSERVER //检测当前服务器是否为跨服服务器

CHECKKUAFUCONNECT //检查跨服连接是否正常连接

KUAFUUSERGOHOME //所有跨服玩家回本服 根据执行区服自行处理

跨服相关常量：

//跨服服务器组分区名称常量(只能在正式服显示)
<$KUAFUSERVERNAME1>
<$KUAFUSERVERNAME2>
<$KUAFUSERVERNAME3>
<$KUAFUSERVERNAME4>
<$KUAFUSERVERNAME5>

//跨服服务器组分区ID常量(只能在正式服显示)
<$KUAFUSERVERID1>
<$KUAFUSERVERID2>
<$KUAFUSERVERID3>
<$KUAFUSERVERID4>
<$KUAFUSERVERID5>

跨服重要说明：
特别注意:跨服地图里面的NPC执行是脚本是返回到本服的，所以如果想在跨服执行NPC功能，
建议做到跨服QFunction-0.txt [@KFLOGIN]跨服成功触发里面 比如拾取小精灵 个人定时器等等
跨服NPC里的变量常量为本服的, 跨服QF,QM里的变量常量为跨服的(部分功能跨服QF不支持)

1：退出跨服服务器，读取的是本服 Mir200\Market_Def\QFunction-0.txt [@KUAFUEND]跨服结束触发
2：进入跨服服务器，读取的是跨服 Mir200-KF\Market_Def\QFunction-0.txt [@KFLOGIN] 跨服成功触发
3：进入跨服服务器, 读取的是跨服 Mir200-KF\Envir\cfg_mongen.xls
4：进入跨服服务器，读取的是本地 Mir200\MapInfo.txt 地图参数：Kuafu
5：进入跨服服务器，使用跨服定时器（搜索说明书定时器有详细说明）
6：进入跨服服务器，使用机器人脚本（搜索说明书机器人有详细说明）
7：进入跨服服务器，部分GM命令不支持
8：加载跨服脚本，必须同步到本服后再加载，重读跨服NPC脚本或主服NPC脚本 都使用主服引擎重读
9：跨服服务器，不支持 1：人物背包掉落物品
10：跨服服务器，支持 1：捡取物品到背包 2：掉落身上装备
11：跨服服务器，不保存 自定义全局变量
12：跨服服务器, 跨服QF不支持修改物品与人物属性
13: 跨服服务器, T变量不支持同步,需要使用变量传递功能传递,字符串变量(String)只支持100个字符
14: 跨服服务器, 不支持国家系统
15: 跨服服务器, 不支持对称号进行操作(跨服QF里保存在数据库的数据都不能修改)
16: 跨服服务器, 不支持地图操作检测(本服进入跨服后地图变量将固定为进入的地图, 返回本服才会刷新)
17: 跨服服务器, 不支持拍卖行, 交易, 邮件, 交易行
跨服变量传递
跨服变量传递
格式:Synzvar 参数1 参数2 参数3 参数4
参数1:变量类型 1=全局G变量 2=全局A变量 3=全局自定义变量 4=行会变量(行会名称/行会变量)
参数2:跨服全局变量
参数3:存入本服全局变量
参数4:触发QF回调ID ID随意

同步成功触发本服QFunction-0.txt [@KFSYNVARX] X=回调ID
设置跨服G15=996
注:(别用NPC去执行跨服的G15=996.因为NPC都是在本服的，执行了也是本服)

[@KFLOGIN]
#IF
#ACT
MOV G15 996
SENDMSG 6 当前跨服G15变量为:<$STR(G15)>

;然后在本服NPC同步跨服G15变量到G16上例子
[@只能本服NPC执行]
#IF
#ACT
Synzvar 1 G15 G16 999
SENDMSG 6 同步全局变量成功
;同步成功触发本服QFunction-0.txt

[@KFSYNVAR999]
#IF
#ACT
SENDMSG 0 同步跨服G15到本服G16变量为:<$STR(G16)>
;如果同步跨服行会变量到本服,只能同步到本服的全局变量上

[@同步行会变量到本服A10]
#IF

#ACT
Synzvar 4 天下会/变量 A10 888
SENDMSG 6 同步行会变量成功
;同步成功触发本服QFunction-0.txt

[@KFSYNVAR888]
#IF
#ACT
SENDMSG 0 同步跨服:天下会的变量到本服A10上:<$STR(A10)>
跨服与本服之间数据传递
跨服与本服之间数据传递
本服通知触发跨服QF
BFBACKCALL 参数1 参数2 参数3 参数4
参数1：IDX(QF触发标签编号)
参数2：UID(某玩家UID，0 = 全部触发)
参数3：传递的字符串1(字符串)
参数4：传递的字符串2(字符串)

;//QFunction-0.txt触发

[@BFSYSCALLX]
#IF
#ACT
;传递的字符串1：<$ PARAM1>，传递的字符串2：<$PARAM2>
SendMsg 0 <$PARAM1>-----------<$PARAM2>
;//本服至跨服传递示例：

[@支持NPC、QF、QM触发]
#ACT
BFBACKCALL 33 0 测试字符串1 测试字符串2
;跨服读取QFunction-0.txt触发@BFSYSCALL

[@BFSYSCALL33]
#IF
CHECKKUAFU
#ACT
SendMsg 0 <$PARAM1>=测试字符串1----------- <$PARAM2>=测试字符串2
跨服通知触发本服QF
KFBACKCALL 参数1 参数2 参数3 参数4
参数1：IDX(QF触发标签编号)
参数2：UID(某玩家UID，0 = 全部触发)
参数3：传递的字符串1(字符串)
参数4：传递的字符串2(字符串)

;//QFunction-0.txt触发

[@KFSYSCALLX]
#IF
#ACT
;传递的字符串1：<$ PARAM1>，传递的字符串2：<$PARAM2>
SendMsg 0 <$PARAM1>-----------<$PARAM2>
;//跨服至本服传递示例：

[@只能跨服QF/Qm触发]
#ACT
KFBACKCALL 22 0 测试字符串1 测试字符串2
;本服读取QFunction-0.txt触发@KFSYSCALL

[@KFSYSCALL22]
#IF
NOT CHECKKUAFU
#ACT
SendMsg 0 <$PARAM1>=测试字符串1----------- <$PARAM2>=测试字符串2
跨服添加删除物品
跨服添加删除物品
[@跨服删除物品]
#IF
#Act
takeW 圣战戒指 1
take 圣战手镯 1

[@跨服给物品]
#IF
#Act
GiveStateItem 圣战手镯 1 1 0 0 0 0 0 0 1
give 圣战戒指
GiveOnItem  屠龙
跨服沙巴克配置
跨服沙巴克
跨服沙城需要在mir200-kf另外增加一套沙巴克地图+配置文件+M2城堡参数

跨服沙巴克示例下载:http://video-help.hgtny.cn:9999/shipin/kuafusbk.zip

内功系统
内功系统
人物学习内功：READSKILLNG
检查人物是否学过内功：CHECKREADSKILLNG
检查人物内功等级：CHECKNGLEVEL 控制符(=,+,-) 等级数
调整人物内功等级：CHANGENGLEVEL 控制符(=,+,-) 等级数
调整内功等级经验：CHANGENGEXP 控制符(=,+,-) 经验值

英雄格式：
英雄学习内功：H.READSKILLNG
检查英雄内功：H.CHECKREADSKILLNG
检查英雄内功等级：H.CHECKNGLEVEL 控制符(=,+,-) 等级数
调整英雄内功等级：H.CHANGENGLEVEL 控制符(=,+,-) 等级数
调整英雄内功经验：H.CHANGENGEXP 控制符(=,+,-) 经验值

说明：
判断玩家是学过内功,学过则进入@ReadNGFail,英雄则进入@ReadNGHeroFail
学习成功进入@ReadNGOK,英雄则进入@ReadNGHEROOK

内功客户端开启方式：game_data表OpenNGUI开启 或者 ctrl+F6面板中开启
PC端 释放连击快捷键 Ctrl+D

内功(NPC,经络,连击)全套脚本参考:点击下载

以下为酒神弟子完整脚本:

[@Main]
我是玛法酒神的嫡传大弟子,也是这家酒馆的老板.\
这次回来正式受了师父的托付,将玛法的古老武学内功,在玛法大陆\
传播开来.当你学习内功并通过修炼,使内功等级逐渐升高后,你的\
战斗力会获得极大的提升.怎么样?有没有兴趣来学习内功?\
<我要学习内功/@学习内功> <兑换玛法珍酿>\
<内功是什么?/@内功说明> <兑换精元丹>\

[@学习内功]
哦?有心思学习这心法了?\
算你有眼光,学习了内功,实力大增,到时候莫说,\
击败肆虐玛法的邪恶生物,就是翻越过雪山,\
找到回家之路也不是不可能.\
那你是想自己学习还是你的英雄学习呢?\
请注意,只有你自己学会内功后,我才会教你的英雄内功.\
<我自己学习/@自己学习> <让我的英雄学吧/@英雄学习>\
<不,我是想将玛法内功心法还给你>\
<返回/@EXit>


[@自己学习]
#if
CHECKREADSKILLNG
#ACT
MESSAGEBOX 你还想再学习?
#ELSEACT
goto @自己学习1

[@自己学习1]
#IF
;检查所需物品
checkitem 玛法内功心法 1
#ACT
take 玛法内功心法 1
READSKILLNG
#ELSEACT
MESSAGEBOX 没有玛法内功心法,你还想学习?

[@英雄学习]
#if
H.CHECKREADSKILLNG
#ACT
MESSAGEBOX 英雄还想再学习?
#ELSEACT
goto @英雄学习1

[@英雄学习1]
#IF
;检查所需物品
checkitem 玛法内功心法 1
#ACT
take 玛法内功心法 1
H.READSKILLNG
#ELSEACT
MESSAGEBOX 没有玛法内功心法,你还想学习?

[@ReadNGOK]
你学会内功!

[@ReadNGHeroOK]
你的英雄学会内功!

[@ReadNGFail]
你的已经学会内功了呀!

[@ReadNGHeroFail]
你尚未招出你的英雄,或者你的英雄已经学会内功了呀!


[@内功说明]
三龙卫的神威早已铭记在了每个玛法人的心头,他们当年所使用的\
绚丽招式多已经流传于当今的玛法大陆,在不久前几种三龙卫的几乎\
失传的绝技也从藏经阁出世,再度扬威江湖.不过人们所不知道的是\
昔年三龙卫之所以能够扬威玛法,不仅仅靠他们精妙的招式,更是\
因为他们雄厚的内功.随着三龙卫的失踪,这些内功的秘密,也随之\
失传.但只有一种人,他们中间还依旧流传着三龙卫内功的秘密,\
他们,便是三龙卫的后裔!\\

<莫非你就是三龙卫的后裔?/@三龙卫的后裔>

[@三龙卫的后裔]
不,不,我当然不是那些英雄的后裔,我的师父才是!我师父的名号\
相信你一定听过,他就是玛法大陆上酒的传播者,三十年前的第一\
勇士玛法酒神.当年师父正是凭借着他内外双修的高深功力,\
在玛法大陆上横行无阻.这些年来,师父他一直在遵循着他的祖先\
三龙卫的遗志,试图翻越雪山,寻找回家的路.然而,自然之力并非\
人力可敌,师父花了三十年,也不过探索了大雪山一隅,\
为此,他决定从他这代开始,打破三龙卫家族的族规.\ \

<三龙卫的禁密武学从此可以外传了?/@禁密武学外传>

[@禁密武学外传]
不错,师父他相信人定胜天,只要敢于打破常规,必可以找出一条\
回家的道路.因此,师父派我,他的嫡传大弟子,来到盟重酒馆\
这个人来人往的地方,寻找有缘人,将内功的奥妙传播开来.\
一个人找不到回家的路,但相信一万人百万人,一定可以在绵延的\
雪山中,寻找到一条路,通向我们玛法文化的根源!\ \

<我相信我们会找到回家的路的> <返回>
内功怪物
内功怪物
cfg_monster.xls第29列字段：是否内功怪(0或空=普通怪,1=内功怪)
cfg_mongen.xls第15列字段：是否内功怪(0或空=普通怪,1=内功怪)
cfg_monster.xls和cfg_mongen.xls 配置其中一处都判定为内功怪，根据需求自行配置！
cfg_monster.xls字段Exp为经验值，普通怪=等级经验；内功怪=内功经验。
内功经络系统
内功经络系统

开启经络页签格式
SETPULSESTATE

参数		类型
参数一	经络（0=冲脉，1=阴跷，2=阴维，3=任脉3，4=奇经）	num
参数二	关闭/开启（0=关闭，1=开启）	num
开启经络穴位格式
OPENPULSE

参数		类型
参数一	经络（0=冲脉，1=阴跷，2=阴维，3=任脉3，4=奇经）	num
参数二	穴位（1~5，经络的五个穴位）	num
修改经络的修炼等级格式
CHANGEPULSELEVEL

参数		类型
参数一	经络（0=冲脉，1=阴跷，2=阴维，3=任脉3，4=奇经）	num
参数二	控制符（=,+,-）	``
参数三	等级（0-5）	num
英雄格式：
英雄开启经络页签：H.SETPULSESTATE 经络 开关
英雄开启经络穴位：H.OPENPULSE 经络 穴位
英雄修炼经络等级：H.CHANGEPULSELEVEL 经络 +-= 等级

穴位点击触发QF脚本@PulseX-X 英雄触发@HeroPulseX-X //第一个X为经络(0-4),第二个X为穴位(1-5)
修炼经络触发QF脚本@PulseLvUpX 英雄触发@HeroPulseLvUpX //X为经络(0-4)
经络穴位Tips内容cfg_PulsDesc.xls配置经络修炼的等级最高为五重

内功(NPC,经络,连击)全套脚本参考：点击下载
内功技能/连击技能
内功技能/连击技能
cfg_magic.xls(技能配置)
36列Descr字段：技能类型 (0或空=人物技能, 1=英雄技能 2=人物怒之内功技能 3=英雄怒之内功技能 4=人物静之内功技能 5=英雄静之内功技能 6=人物连击技能 7=英雄连击技能)
39列MpNp字段：消耗类型(0或空=消耗MP, 1=消耗内力值) //技能消耗的MP或内力值公式 第4列/4*(技能等级+1)+第7列
37列formula字段：技能为内功技能时,生效的威力值（怒之增加威力值,静之抵御的威力值） //支持数值，四则运算，内套变量
38列ActionId字段：技能释放调用的攻击/施法动作(0或空=默认动作,1=倚天辟地,2=追心刺,3=三绝杀,4=断岳斩,5=横扫千军,6=凤舞祭,7=惊雷爆,8=冰天雪地,9=双龙破,10=虎啸决,11=八卦掌,12=三焰咒,13=万剑归宗)
cfg_item.xls(技能书配置)
2列Stdmode字段：4=技能书
3列Shape字段：0=战士学习,1=法师学习,2=道士学习,3=战士英雄学习,4=法师英雄学习,5=道士英雄学习,6=英雄合击技能书 99=通用
6列Source字段：技能类型 (0=普通技能, 1=怒之技能 2=静之技能 3=连击技能)

[@学习内功和连击技能]
#act
addskillex 怒之烈火剑法 3
addskillex 三绝杀 3
sendmsg 6 您学习了怒之烈火和连击三绝杀技能！

[@英雄学习内功和连击技能]
#act
h.addskillex 英雄怒之烈火剑法 3
h.addskillex 英雄三绝杀 3
sendmsg 6 英雄学习了怒之烈火和连击三绝杀技能！
1.内功技能 技能ID:和基础技能一致
cfg_magic.xls

技能ID	技能名称(第2列)	职业(第10列)	技能类型(第36列)
2=人物怒之技能
4=人物静之技能	技能自定义计算公式(第37列)
怒之增加伤害，静之减少伤害	技能动作(第38列)	消耗类型(第39列)
0=消耗MP值
1=消耗内力值	释放忽略BUFF限制(第40列)
MagID	MagName	Job	Descr	formula	ActionId	MpNp	nIgornAct
1	怒之火球术	1	2	(<$MC>+<RAN><$MAXMC>)/10(<SkillLV>+5)/5		1	
1	静之火球术	1	4	(<$MC>+<RAN><$MAXMC>)/10(<SkillLV>+5)/5		1	
7	怒之攻杀剑法	0	2	(<$DC>+<RAN><$MAXDC>)/10(<SkillLV>+5)/5		1	
7	静之攻杀剑法	0	4	(<$DC>+<RAN><$MAXDC>)/10(<SkillLV>+5)/5		1	
13	怒之灵魂火符	2	2	(<$SC>+<RAN><$MAXSC>)/10(<SkillLV>+5)/5		1	
13	静之灵魂火符	2	4	(<$SC>+<RAN><$MAXSC>)/10(<SkillLV>+5)/5		1	
···	···	···	···	···		···	
2.连击技能 技能ID:100~111
cfg_magic.xls
连击第四个格子：UNLOCKLJMAGIC 参数1(0=关闭第四个格子,1=开启第四个格子)
设置连击技能：SETLJMAGIC 参数1(格子序号1-4) 参数2(技能ID)
英雄开启第四个格子：H.UNLOCKLJMAGIC 参数1
英雄设置连击技能：H.SETLJMAGIC 参数1 参数2

技能ID	技能名称(第2列)	职业(第10列)	技能类型(第36列)
2=人物怒之技能
4=人物静之技能	技能自定义计算公式(第37列)
怒之增加伤害，静之减少伤害	技能动作(第38列)	消耗类型(第39列)
0=消耗MP值
1=消耗内力值	释放忽略BUFF限制(第40列)
MagID	MagName	Job	Descr	formula	ActionId	MpNp	nIgornAct
100	追心刺	0	6		2	1	
101	三绝杀	0	6		3	1	
102	断岳斩	0	6		4	1	
103	横扫千军	0	6		5	1	
104	凤舞祭	1	6		6	1	
105	惊雷爆	1	6		7	1	
106	冰天雪地	1	6		8	1	
107	双龙破	1	6		9	1	
108	虎啸诀	2	6		10	1	
109	八卦掌	2	6		11	1	
110	三焰咒	2	6		12	1	
111	万剑归宗	2	6		13	1	
3.斗转星移 技能ID:118
formula字段则计算斗转星移值的上限值 //如设置 <SkillLV>*30+100 则表示斗转星移的初始值为100，每升一级增加30点上限值
cfg_magic.xls

技能ID	技能名称(第2列)	职业(第10列)	技能类型(第36列)
2=人物怒之技能
4=人物静之技能	技能自定义计算公式(第37列)
怒之增加伤害，静之减少伤害	技能动作(第38列)	消耗类型(第39列)
0=消耗MP值
1=消耗内力值	释放忽略BUFF限制(第40列)
MagID	MagName	Job	Descr	formula	ActionId	MpNp	nIgornAct
118	斗转星移	99	0	<SkillLV>*30+100			
4.其他技能
cfg_magic.xls

//;技能ID 技能名称(第2列) 职业(第10列) 技能类型(第36列)
技能自定义计算公式(第37列) 技能动作(第38列)
技能调用的动作编号 消耗类型(第39列)
0=消耗MP值
1=消耗内力值 释放忽略BUFF限制(第40列)
1 麻痹
2 冰冻
（位运算，多个相加即可）

技能ID	技能名称(第2列)	职业(第10列)	技能类型(第36列)
2=人物怒之技能
4=人物静之技能	技能自定义计算公式(第37列)
怒之增加伤害，静之减少伤害	技能动作(第38列)	消耗类型(第39列)
0=消耗MP值
1=消耗内力值	释放忽略BUFF限制(第40列)
MagID	MagName	Job	Descr	formula	ActionId	MpNp	nIgornAct
72	乾坤大挪移	99	0				
77	唯我独尊	99	0			1	1
79	神龙附体	99	0			1	
114	倚天辟地	99	0		1		
115	血魄一击(战)	0	0			1	
116	血魄一击(法)	1	0			1	
117	血魄一击(道)	2	0			1	
连击动作说明
连击动作说明
cfgmagic.xls第38列ActionId字段：技能释放调用的攻击/施法动作(0或空=默认动作,1=倚天辟地,2=追心刺,3=三绝杀,4=断岳斩,5=横扫千军,6=凤舞祭,7=惊雷爆,8=冰天雪地,9=双龙破,10=虎啸决,11=八卦掌,12=三焰咒,13=万剑归宗)
新动作帧间隔速度
动作名(追心刺/三绝杀/断岳斩/横扫千军) 读取 cfgmodel_info.xls攻击帧间隔(默认0.085)
动作名(倚天辟地/凤舞祭·····万剑归宗等) 读取 cfgmodel_info.xls施法帧间隔(默认0.1)

技能调用的新动作类型(衣服、武器 、斗笠 、盾牌、衣服翅膀特效、武器外观特效、斗笠外观特效、盾牌外观特效)
动作缺少资源时，客户端则读取对应类型的ID编号 9999
官方衣服编号9999=裸模
官方武器编号9999=空图
翅膀盾牌斗笠9999=空图

自定义素材打包新动作 图片数量要和官方数量保持一致
工具打包示例：

开始图片	图片数量	跳过空图	动作名	动作朝向
80	8	2	追心刺	8
160	15	5	三绝杀	8
320	6	4	断岳斩	8
400	13	7	倚天辟地	8
560	10	0	横扫千军	8
640	6	4	凤舞祭	8
800	8	2	冰天雪地	8
1040	13	7	双龙破	8
1200	6	4	虎啸诀	8
1360	9	1	惊雷爆	8
1440	12	8	八卦掌	8
1600	12	8	三焰咒	8
1760	14	6	万剑归宗	8
默认页面
调整人物的当前内力值
ADDINTERNALFORCE

参数		类型
参数一	控制符(+,-=)	``
参数二	值	num
参数三	计算方式(0=点数,1=万分比)	num
例子：

[@main]
#act
ADDINTERNALFORCE + 100 0
sendmsg 6 人物当前内力值恢复100点
脚本调用自制LUA面板交互
脚本调用自制LUA面板交互
LUA向脚本服务端发送请求或数据

QFunction-0.txt

[@Message_X] X=与前端自定义的消息号

参数		类型
参数一	<$CUSTMSGPARAM>前端传过来的自定义的消息头	str
参数二	<$Param1>前端传过来的自定义的整数	num
参数三	<$Param2>前端传过来的自定义的整数	num
参数四	<$Param3>前端传过来的自定义的整数	num
前端lua发text任意消息触发
[@MessageEX] (用法跟[@Message_X]一样)

参数		类型
参数一	<$CUSTMSGPARAM>前端传过来的自定义的消息头	str
参数二	<$Param1>前端传过来的消息ID	num
参数三	<$Param2>前端传过来的自定义的整数	num
参数四	<$Param3>前端传过来的自定义的整数	num
参数五	<$Param4>前端传过来的自定义的整数	num
Lua前端发送数据

ssr.NetworkUtil:SendMsg( 102, 1, 2, 3, “测试” )

接收前端102消息例子：

[@Message_102]
#IF
#ACT
SENDMSG 0 接收到的消息为：<$CUSTMSGPARAM>-<$Param1>-<$Param2>-<$Param3>
sendmsg 7 得到结果为：测试-1-2-3
#IF
EQUAL <$CUSTMSGPARAM> ActivityOpen_shoubao.giveAward
#ACT
MOV N$领奖按钮 <$Param1>
GIVE 屠龙 1
增加从服务端推送消息到前端功能

推送消息到前端格式：SENDCUSTMSG 参数1 参数2

参数		类型
参数一	与前端自定义的消息号	num
参数二	json对象，必须符合Json格式	str
Json格式例子：{“panel”:”ActivityVip”,”action”:”update”,”data”:{“vipLv”:<当前vip等级>,”award”:[{“isGive”:0},{“isGive”:0},{“isGive”:0},{“isGive”:0},{“isGive”:0},{“isGive”:0}]}}

[@推送102消息到前端的例子]
#IF
#ACT
SENDCUSTMSG 102  {"panel":"ActivityVip","action":"update","data":{"vipLv":<当前vip等级>,"award":[{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0},{"isGive":0}]}}
LUA前端接受数据

 local function netCB(msgID, n1, n2, n3, recvStr)
    ssr.print(msgID)
    ssr.print(n1, n2, n3, recvStr)
 end
 ssr.NetworkUtil:RegisterNetworkHandler( 100, netCB )
 调整内功经验倍数
 调整内功经验倍数
 功能：设置杀怪内功经验倍数
 格式：KILLPULSEEXPRATE 倍率 有效时间
 倍率 为杀怪内功经验倍数，倍数除以100为真正的倍率(200 为 2 倍经验，150 为1.5倍)
 例子：
 
 [@KILLPULSEEXPRATE]
 #IF
 #ACT
 KILLPULSEEXPRATE 1000 600
 SENDMSG 6 您当前杀怪内功经验倍数为10倍，有效时间600秒。
 功能：设置地图的杀怪内功经验倍数
 格式：PLUSEMAPKILLMONEXPRATE 地图文件名称(*号表示所有地图) 倍率
 倍率 为杀怪内功经验倍数，倍数除以100为真正的倍率(200 为 2 倍经验，150 为1.5倍,0表示关闭地图的杀怪内功经验倍数)
 例子：
 
 [@PLUSEMAPKILLMONEXPRATE]
 #IF
 #ACT
 PLUSEMAPKILLMONEXPRATE 0 1000
 #SAY
 您在比奇的杀怪内功经验倍数为 10倍
 功能：设置地图杀怪内功经验倍数
 地图参数说明：PULSEEXPRA
 进入本地图后杀怪内功经验倍数 格式：PULSEEXPRATE(100) 说明：100代表经验倍数，除以100后为实际倍数
 默认页面
 多职业客户端
 多职业客户端配置和开启：CTRL+F6中cfg_gamedata.lua参数配置-客户端配置-多职业客户端
 开关：每个自定义职业都是单独开关！！
 职业名称：配置新职业的名称，如’战士’
 字母标识：显示血条上职业简称字母，如 战士的’Z’
 创建模型特效ID：角色界面显示的职业模型特效，如 战士的特效id’4121’
 创建石化特效ID：角色界面石化的职业模型特效，如 战士的特效id’4122’
 玩家裸模外观ID：人物裸模下的外观模型，不配置读取默认9999，如 战法道的衣服id’9999’
 男女裸模内观图片：装备栏的职业裸模内观，res\private\player_model目录下图片名称
 
 多职业创建角色：
 自定义职业开启后，创角按钮自动显示！
 创角图标的路径和偏移 可通过CTRL+F9编辑( F9面板-[角色登录longin_role]-[角色创建登录login_role_create] )
 
 多职业的核心属性：CTRL+F6中cfg_att_score.lua属性配置
 自定义职业5：核心属性ID108-109 上限109中属性名称为显示名称
 自定义职业6：核心属性ID110-111 上限111中属性名称为显示名称
 自定义职业7：核心属性ID112-113 上限113中属性名称为显示名称
 自定义职业8：核心属性ID114-115 上限115中属性名称为显示名称
 自定义职业9：核心属性ID116-117 上限117中属性名称为显示名称
 自定义职业10：核心属性ID118-119 上限119中属性名称为显示名称
 自定义职业11：核心属性ID120-121 上限121中属性名称为显示名称
 自定义职业12：核心属性ID122-123 上限123中属性名称为显示名称
 自定义职业13：核心属性ID124-125 上限125中属性名称为显示名称
 自定义职业14：核心属性ID126-127 上限127中属性名称为显示名称
 自定义职业15：核心属性ID128-129 上限129中属性名称为显示名称
 显示Tips：0=不显示，1=固定显示，2=有属性显示，3=根据职业显示(多职业属性108-129有效)
 
 多职业的等级属性：cfg_level.xls
 exp 字段：角色经验，所有职业通用
 attribute 字段：角色属性，职业(0战,1法,2道,5-15自定义职业,3=所有职业)
 weight 字段：背包负重，战士#法师#道士#预留#自定义职业5#职业6#……#职业15
 wearWeight字段：穿戴负重，战士#法师#道士#预留#自定义职业5#职业6#……#职业15
 handWeight字段：腕力负重，战士#法师#道士#预留#自定义职业5#职业6#……#职业15
 
 多职业自定义技能：M2-工具-自定义技能配置
 基本配置(cfg_magic.xls)
 [职业]：选择职业
 [技能动作]：可查看技能新动作说明
 自定义配置(cfg_magiccustom.xls)
 [威力计算]：选择职业
 [技能攻击属性]：选择物理/魔法攻击
 技能攻击属性 物理攻击可理解为技能输出的伤害,物理防御可抵御；魔法攻击可理解为技能输出的伤害,魔法防御可抵御。 其他配置和常规自定义技能配置相同。
 
 多职业配置技能书：cfg_item.xls表shape字段扩展
 技能书stdmode=4
 shape职业要求：0=战士，1=法师，2=道士，英雄战士，4=英雄法师，5=英雄道士，6=英雄合击技能，99=通用技能
 职业扩展：9=自定义职业5，10=职业6 ……19=职业15
 
 武器特殊显示：cfg_equip.xls配置,武器stdmode=6,69时有效
 Shape=右武器模型ID
 Anicount=右武器外显特效ID
 effectParam=左武器ID#左武器特效ID
 注意：左右不能颠倒，不会影响显示，但会影响显示层级！ 用途：刺客武器,一把武器显示左右手2个武器模型和弓箭手武器在左手上显示！
 
 多职业配置装备穿戴：cfg_equip.xls表Need字段扩展
 Need字段:扩展110~133
 具体查询’ 物品所需条件设置’
 
 多职业发型配置
 发型外观ID：0~255 内观：res\private\player_model\路径图片 内观偏移：data_config\hair_offest.txt
 内观图片编号计算公式：
 男性内观编号=10000+外观id(4~255)10+1
 女性内观编号=10000+外观id(4~255)10+2
 内观编号为8位数字,不足位数用0补满
 例如：发型外观ID为100时，10000+100*10+1=11001
 则 男性内观编号=00011001.png，女性内观编号=00011002.png
 
 官方发型资源
 id0-3 战法道发型
 id10-68 斗笠已占用
 id80-81 弓箭手发型
 id90-92 刺客发型
 自定义发型ID 建议从100起始————— 其他提示：斗笠和发型是同类型资源共用id编号 自定义斗笠id，建议从10000起始
 
 检测职业和转职命令扩展
 检测命令：CHECKJOB 参数一(0战,1法,2道,5-15自定义职业)
 转职命令：CHANGEJOB 参数一(0战,1法,2道,5-15自定义职业)
 *参数一战法道可使用0或Warrior,1或Wizard,2或Taoist，自定义职业使用5~15
 
 [@检测职业]
 #if
 CHECKJOB 5
 #say
 你是自定义职业5
 
 [@转职]
 #act
 CHANGEJOB 5
 sendmsg 6 你的职业变成自定义职业5
 常量扩展
 <$JOB> 职业常量 (0战,1法,2道,5-15自定义职业)职业常量
 <$CUSTJOBABIL[XXX]> 属性常量 XXX表示ATT表属性id
 
 其他说明
 多职业不支持英雄版本 表格job字段非特殊情况 可按照 (0战,1法,2道,5-15自定义职业)-通用
 *表格属性字段格式如 3#3#50|3#4#100等 可按照 (0战,1法,2道,5-15自定义职业，3=所有职业)-通用
 
 归来客户端
 归来客户端功能：传奇归来中的技能动作(刺客动作，弓箭手动作，武僧动作)，开启后，CTRL+F4可查看新动作，技能调用动作生效！
 开启方式：CTRL+F6中gamedata参数配置-客户端配置-归来客户端
 
 技能配置释放的动作类型 查看技能新动作说明
 
 官方集成的传奇归来外显资源：
 弓箭手：衣服ID(500-520)，武器ID(500-520)，武器ID(10101-10102特效使用)，发型ID(80-83)
 武 僧：衣服ID(600-616)，武器ID(600-617)，武器ID(10103-10104特效使用)，翅膀ID(90-94)
 刺 客：衣服ID(700-721)，右武器ID(700-723)，左武器ID(800-823)，武器ID(10104-10108特效使用)， 翅膀ID(100-103)，发型ID(90-92)
 首饰等物品： \res\item\item_0\ 7000编号后，新加首饰
 传奇归来职业模型打包工具 下载链接
技能新动作说明
技能新动作说明
cfg_magic.xls表 ActionId字列填写对应编号，可调用以下动作(衣服，武器，盾牌，发型，翅膀，发型)
使用新动作时，如有自定义外显模型资源需要自行打包此类动作的资源素材，无动作资源默认类型ID9999的播放,则衣服9999是裸模，武器发型翅膀盾牌id9999是空图！

技能动作编号对照表

ActionId编号	动作名称	动作的图片张数	对应速度	备注
1	动作：倚天辟地	13张	魔法速度	//以下所有动作，使用自定义素材，图片张数和速度要对应！
2	动作：追心刺	8张	攻击速度	
3	动作：三绝杀	15张	攻击速度	
4	动作：断岳斩	6张	攻击速度	
5	动作：横扫千军	10张	攻击速度	
6	动作：凤舞祭	6张	魔法速度	
7	动作：惊雷爆	9张	魔法速度	
8	动作：冰天雪地	8张	魔法速度	
9	动作：双龙破	13张	魔法速度	
10	动作：虎啸诀	6张	魔法速度	
11	动作：八卦掌	12张	魔法速度	
12	动作：三焰咒	12张	魔法速度	
13	动作：万剑归宗	14张	魔法速度	
14	-			
15	-			
16	-			
17	动作：刺客潜行(开启生效)	6张	走路速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端或刺客客户端
18	动作：刺客重击(开启生效)	8张	攻击速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端或刺客客户端
19	-			
20	动作：霜月(开启生效)	10张	攻击速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端或刺客客户端
21	动作：刺客动作1(开启生效)	6张	攻击速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端或刺客客户端
22	动作：旋风腿(开启生效)	8张	攻击速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端或刺客客户端
23	动作：箭雨1(开启生效)	6张	魔法速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端
24	动作：箭雨2(开启生效)	8张	魔法速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端
25	动作：推山掌(开启生效)	6张	攻击速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端
26	动作：降龙伏虎(开启生效)	8张	攻击速度	CTRL+F6开启gamedata参数配置-客户端配置-归来客户端
GMexecute详解
GMEXECUTE详解
使用此脚本命令实现GM命令的功能
;使用方法如下:

普通玩家实现GM隐身效果

#IF

#ACT

GMEXECUTE ObServer
其中ObServer为COMMAND.INI中设定的GM隐身的命令,后面可加参数self指对自己,如果COMMAND.INI中

ObServer=隐身

那么上面的脚本命令应该如下实现: GMEXECUTE 隐身

可实现功能举例:

1.脚本复位属性点.command.ini 中 RestBonuPoint=复位属性点

#IF

#ACT

GMEXECUTE 复位属性点 self

#SAY

你的属性点数已经复位,请重新加点.
2.脚本控制行会争霸赛.command.ini 中 StartContest=开始争霸,EndContest=结束争霸,SetMapMode=设置地图

[@main]

#IF

#SAY

<开始争霸/@start> <结束争霸/@end>

[@start]

#ACT

GMEXECUTE 开始争霸

GMEXECUTE 设置地图 G001 Fight3 1

;在G001地图举行,需要设置该地图模式为Fight3

#SAY

行会争霸已经开启.

[@end]

#ACT

GMEXECUTE 结束争霸

GMEXECUTE 设置地图 G001 Fight3 0

;在G001地图举行,需要设置该地图模式为Fight3

#SAY

行会争霸已经结束.
3.实现包括玩家命令在内的各种命令.大家自己开发.AllowMsg=拒绝私聊

#IF

#ACT

GMEXECUTE 拒绝私聊

#SAY

你已经拒绝任何人私聊.

通过以上组合可以做出很多有意思的脚本来
设置显示名称
设置显示名称格式
配置文件：String.ini

　

相关配置

CastleGuildName=%guildname[%castlename(%rankname)]
NoCastleGuildName=%guildname(%rankname)
WarrReNewName=%chrname*<圣>
WizardReNewName=%chrname\<神>
TaosReNewName=%chrname\<尊>*
ManDearName=%s的丈夫
WoManDearName=%s的妻子
MasterName=%s的师父
NoMasterName=%s的徒弟
HumanShowName=%chrname\%guildname\%dearname\%mastername
CastleGuildName 沙城成员显示行会格式
NoCastleGuildName 普通已加入行会人员显示行会格式
%guildname 行会名称
%castlename 城堡名称
%rankname 职位名称

WarrReNewName 武士转生后名称显示
WizardReNewName 法师转生后名称显示
TaosReNewName 道士转生后名称显示

%chrname 角色名称

ManDearName 结婚后男的显示名称
WoManDearName 结婚后女的显示名称

MasterName 师父显示名称
NoMasterName 徒弟显示名称

HumanShowName 显示完整名称格式

游戏中显示出来的名称是根据以上格式组合出来的，大家可以根据自己的要求，自行调行组合及格式。

kfday常量特殊设置
开服天数设置说明：
<$KFDAY> 默认服务端计算为开服时间24小时为1天。

可通过game_data.xls设置参数进行修改位每日0点计算

字段：NewKfDay

配置：常量开服天数<$KFDAY> 0=按运行24小时为一天 1=开服时间自然日天计算
打开实名认证窗口和检测是否实名
实名认证
//;例子

[@MAIN]

#IF

CHECKBINDHUM
#ACT
SENDMSG 6 你已经实名了
[@MAIN]
#IF

#ACT

OPENBINDHUM
SENDMSG 6 你打开了实名窗口
禁止登录列表
禁止登录列表
此列表主要用于封闭一些在游戏中捣乱的角色，禁止这些角色进入游戏，封闭有登录IP、登录帐号、角色名称三种方法，临时、永久封闭二种模式。GM管理员根据实际情况灵活应用。

临时模式，主要用于临时封闭，在服务器端重启后就不起作用了。
永久模式，主要用于永久封闭，这些记录会保存在服务器端里，服务器端重启后会重新读取这些记录。

禁止登录IP：
将指定登录IP加入禁止列表后，所有以此IP登录的角色进入游戏时会出现红字提示，并踢除下线，已经在线的角色不受影响，但下线再上就被禁止了。
命令格式：
加入列表：@DenyIPLogon IP地址 是否永久禁止(0、1)
删除列表：@DelDenyIPLogon IP地址
显示列表：@ShowDenyIPLogon

0代表临时禁止，1代表永久禁止，此命令必须有GM权限；

禁止登录帐号：
将指定登录帐号加入禁止列表后，用此帐号登录的角色进入游戏时会出现红字提示，并踢除下线，已经在线的角色不受影响，但下线再上就被禁止了。
命令格式：
加入列表：@DelDenyAccountLogon 登录帐号 是否永久禁止(0、1)
删除列表：@DelDenyAccountLogon 登录帐号
显示列表：@ShowDenyAccountLogon

0代表临时禁止，1代表永久禁止，此命令必须有GM权限；

以上功能已经禁止
禁止登录角色：
将指定角色名称加入禁止列表后，登录此角色进入游戏时会出现红字提示，并踢除下线，已经在线的角色不受影响，但下线再上就被禁止了。
命令格式：
加入列表：@DenyCharNameLogon 角色名称 是否永久禁止(0、1)
删除列表：@DelDenyCharNameLogon 角色名称
显示列表：@ShowDenyCharNameLogon

0代表临时禁止，1代表永久禁止，此命令必须有GM权限；
数据消息上报
数据消息上报（用来做数据分析的）

格式:HTTPPSOT 参数1 参数2 参数3 参数4 参数5

参数1：Url网页地址
参数2：发送格式 0
参数3：Param1
参数4：Param2
参数5：Param3
参数6：Param4

[@TXT]
#IF
#ACT

;文本格式
HTTPPOST http://www.xxxx.com 0 <$LEVEL>|<$GAMEID>|<$USERID>|<$USERACCOUNT>|<$USERNAME> <$HP>|<$DC>|<$HFTIME>

[@JSON]
#IF
#ACT

;jSon格式
HTTPPOST http://www.xxxx.com 0 {"#account_id": "<$USERID> ", "#type": "track" ,"#ip": "<$IPADDR> " }
需要搭建HTTP服务器，接收post提交过来的参数，请让专业的技术搭建
隐藏主页面聊天框
隐藏聊天窗口UI配置及QF触发
展开聊天框时触发，需搭配主界面按钮执行
开启方式：(CTRL+F10呼出UI编辑-属性栏-Button_chat_hide字段勾选可见性)
配置方式：(说明书-服务端文本结构-Envir-其他表配置详细说明-cfg_game_data)

QF触发字段：


[@OpenBottomUI]
#ACT
sendmsg 7 展开时触发！

[@CloseBottomUI]
#act
sendmsg 7 收起时触发！
多线程负载
多线程负载功能使用说明
注意事项：使用多线程切记不要操作全局变量的多次循环触发，比如while循环多次G变量或执行多次goto等！
适用场景:

服务器配置3000元以上的(在低配服务器上开启，会适得其反)
同地图负载过大，需要分流的，比如沙巴克、皇宫、活动地图，不影响其他地图玩家
人数超过500，明显存在压力的
对于目前承载有需求的，比如变态服
对于3000服务器，建议10条以内，一万服务器可以开启30+，注意：多线程不是越多越好,线程之间存在资源竞争，尽量线程复用
开启方式:
路径:Mir200\Envir\MapInfo.txt地图配置
例如1：[3 盟重省]改成[3 盟重省 5]那么盟重省地图会在5号线程里面运行，
不配置的地图默认都在0号线程里运行。同时也可以把多个地图指定在一个线程里运行
例如2：[0 比奇 5]这样 [比奇] 和 [盟重] 都在一个线程里运行。

注意事项:

线程数一定要控制在合理范围，避免资源浪费，从而导致效率下降
尽量线程复用，比如活动地图，时间不会集中在一起，可以把这几个地图，指定到一个线程。
避免线程之间的文件读写 文本操作类，比如玩家分布在不同的线程里，
但是去同时读写一个文件，这会导致严重的性能下降，可以指定不同的文件名去读写，比如用UserId做文件名。
线程之间，变量尽量使用系统定义的：U,T,P,M..变量去操作，自定义变量存在切换时间，很少用到跨线程读写变量的，可以忽略。
版本的一些配置，尽量在引擎启动@Startup 的时候加载，不要反复加载，
例拾取配置，不要捡东西的时候，反复加载，这些都是多余的操作，造成CPU资源的浪费。
系统提供的定时器，都在0号线程运行，如果有用定时器刷怪，建议改掉，换成(SetEnvirOnTimer)，在对应的场景里，去做刷怪操作。
地图切换触发时要注意，比如调用MapMove,Map 时，不会立刻取到要切换的地图名，建议放在对应的地图触发里执行 @EnterMap
自定义日志
自定义日志
说明: 配置自定义日志对应后台查看

自定义日志
logact

参数		类型
参数一	日志ID(大于等于10000以上)	num
参数二	日志内容(支持变量、常量等)	str
参数三	参数三(可空)	Num
参数四	参数四(可空)	Num
参数五	参数五(可空)	Num
//例子：

[@日志测试]
#if
checkgamegold ? 10
#ACT
gamegold - 100
give 屠龙 1
logact 10000 玩家：<$username>通过日志测试扣除100元宝获得屠龙*1
后台上传表格格式
游戏特殊规则
游戏特殊规则
声音如何配置
cfg_sound表配置id和文件，游戏内使用id
技能音效 施法音效=10000+技能表现id10 飞行音效=10000+技能表现id10+1 命中音效=10000+技能表现id10+2
攻击音效 武器id=(6、20)音效id=50 武器id=(1)音效id=51 武器id=(2、13、9、5、14、22)音效id=52 武器id=(4、17、10、15、16、23)音效id=53 武器id=(3、7、11)音效id=54 武器id=(24)音效id=55 武器id=(8、12、18、21)音效id=56 其他情况音效id=57
人物死亡 男144 女145
人物受伤 男138 女139
怪物攻击 200+外观id10+2
怪物死亡 只在外观id=80时才会生效 200+外观id10+6
怪物走路 随机生效，1/8概率生效 200+外观id10+1
怪物出生 200+外观id*10

内挂 捡取如何配置
1、cfg_pick_set控制组，cfg_equip和cfg_item有个pickset字段，控制该装备/道具是否显示在内挂，格式为组id#自动捡取#掉落显示，如果不配置默自动捡取和掉落显示

如何控制内挂
配置表名 cfg_setup
order控制排序
default 默认值
default1 默认值2
default2 默认值3
platform 显示平台，如果不想显示配-1

如何配置自己的技能表现
技能表现通过配置表cfg_skill_present表控制
表现分为施法 飞行 命中。施法表现:战士的刺杀刀光、法师的火球术起手，飞行:法师的火球飞行、道士的火符飞行，命中:飞行到目标点后播放爆炸特效

如何控制游戏技能速度
游戏速度分为动作速度和技能CD
动作速度在引擎上设置，默认攻击510 施法600
技能通用cd在cfg_gamedata中配置attackglobalCD(攻击CD，默认900)和magicglobalCD(魔法CD，默认1000)，如果有单独配置某个技能CD的需求，在cfg_magic表配置skillCD字段

如何控制游戏走路/跑步速度
引擎上设置，走默认510 跑默认600
PC端宋体文字设置
PC端宋体文字设置
PC端使用宋体字game_data关联配置（目前场景字体不支持宋体，下个客户端版本更新包含NPC、怪物、玩家名称/血量等）
PC端TIPS属性字体大小问题，需要修改cfg_colour_style-win32.xls，可把大小全部设置为12并转前端LUA表
cfg_game_data.xls表字段Texture2DAntialiasEnabled PC端抗锯齿模式（0为不开启，1为开启，默认为0）推荐设置为：1
cfg_game_data.xls表字段sceneFontSize_pc 场景字体大小(字体大小)推荐设置为：12
cfg_game_data.xls表字段pc_tips_attr_alignment 属性名称跟数值的间距推荐设置为：60
cfg_game_data.xls表字段setTipsFontSizeVspace 配置TIPS的名称、备注的字体大小和上下行间隔（移动端字体大小#间隔|PC端字体大小#间隔）推荐设置为：16#1|12#4

1.聊天框掉落使用宋体字道具等一些文字不描边配置(掉落颜色可在Mir200/string.ini文件中配置)
白色聊天框背景配置示例：DropItemHint={[%Name]|134}在地图{%Map|167}中掉落{[%Item]|245}，{坐标(%X,%Y)|241}

2.客户端更换包体优化PC地图问题更新鼠标指针
鼠标指针图片路径：res\public\CustomCursor1.png CustomCursor2.png CustomCursor3.png （1正常 2怪物 3 npc）自行手动添加
游戏语音系统
语音系统
需要开启语音系统找商务对接
合区自定义变量运算
合区自定义变量运算
合区变量运算,仅支持自定义全局变量`

合区类型: 0-保留主服， 1-保留副服，2-取大，3-取小，4-相加，5-相连，6-清零，7-键值对（拼接）

QM部分
[@Startup]
#act
VAR Integer GLOBAL 保留主服数字 0
VAR String GLOBAL 保留主服字符 0

VAR Integer GLOBAL 保留副服数字 1
VAR String GLOBAL 保留副服字符 1

VAR Integer GLOBAL 取大数字 2

VAR Integer GLOBAL 取小数字 3

VAR Integer GLOBAL 相加数字 4

VAR String GLOBAL 相连字符 5

VAR Integer GLOBAL 清零数字 6

VAR String GLOBAL 键值对 7
大数值说明
大数值说明
注:最高支持19位数,不能超过
B变量数字型个人变量.可保存.最大值无限制,适用大数值操作.100个(B0 - B99)（存放在SQL角色数据库）
现有变量不支持大数值，B变量才支持大数值
等级 和 货币不支持大数值
永久属性USEBONUSPOINT、 GIVE带属性装备命令不支持
SETMAGICSKILLEFFT SETITEMEFFECT命令参数编号只支持65535内
自定义行为上报
自定义行为上报(在SDK后台查看实际作用)
SENDDIYMSG

参数		类型
参数一	str	json
后台部分


例子:当前需求内容是上报创建行会

;游戏中代码上报行创建行会

    [@事件创建行会]
    #act
    SENDDIYMSG {"event_name":"guild_create","map":{"servid":"<$SERVERIDX>","server_name":"<$SERVERNAME>","role_id":"<$USERID>","role_name":"<$USERNAME>","role_level":"<$LEVEL>","job_id":"<$JOB>","job_name":"1","guild_id":"2","guild_name":"行会名称"}}
    SENDMSG 6 上报事件创建行会
上面的代码可能看起来不清晰,把内容格式化后查看

以下是格式化后的上报内容
{
    "event_name": "guild_create",
    "map": {
        "servid": "<$SERVERIDX>",
        "server_name": "<$SERVERNAME>",
        "role_id": "<$USERID>",
        "role_name": "<$USERNAME>",
        "role_level": "<$LEVEL>",
        "job_id": "<$JOB>",
        "job_name": "1",
        "guild_id": "2",
        "guild_name": "行会名称"
    }
}
需要注意下,这里的格式xxxx为代理填写,其他两个"event_name"和"map"是固定的,上报什么内容有GM自由控制,但格式必须正确

{
    "event_name": "xxxx",
    "map": {
        "xxxx"
    }
}
H5资源转换和开通H5相关说明
H5资源转换和开通H5相关说明 （如果版本没有补丁资源可以跳过转换H5步骤。）
如果想要开通H5,需要一个996引擎的三端版本(非必要)
data目录 步骤3的存放路径
资源路径 http://localhost/
本地端口 启动器或者(步骤5)
本地IP 启动器或者(步骤5)
gameid 步骤2获得
appid 步骤2获得
使用H5web工具登录器本地服务器(无须选区直接登录即可)
启动服务端时勾选上启动H5
下载简易IIS服务器.exe并且与步骤3的data放在一起,并且运行简易IIS服务器.exe
使用H5resTool.exe工具打包生成data资源文件,并且存储到本地(时间较长,耐心等待)
联系商务开通H5-->登录器下载处拿到appid(分包ID)和gameid(游戏ID)后面用到
后台-->游戏配置-->更新配置-->H5游戏管理-->打开H5游戏开关
步骤6.
步骤5.
步骤4.
步骤3.
步骤2.
步骤1.
开通H5
使用到的工具介绍：
1：H5ResTool.exe为H5工具，为了方便快速使用工具，你可以根据我们的下一步引导来操作！
2：996M2资源集成工具.exe（主要用来压缩资源）
3：IIS简易 IIS:http://video-help.hgtny.cn:9999/shipin/iis.zip

注意：加密的资源转换前需要先替换成原未加密资源
资源加密也可以到文件夹内 右键-查看-中等图标 这种图标代表就是加密了
工具步骤引导介绍：
;—————————————————————————————————————————————————————————

第一步引导：选择本地客户端自定义资源dev目录路径


;—————————————————————————————————————————————————————————

第二步引导：开始导出dev目录下的资源到data目录（如果你的资源补丁很大，处理会慢一些，需要耐心等待）
这一步为图集拆分，资源补丁大的情况下，会慢一些，拆分的图集存放目录为：软件根目录\Out\Res
图集拆分解释：扫描整个资源目录，将.plist对应的.png资源切分成H5需要的散图，然后在转成.json格式的图集




;—————————————————————————————————————————————————————————
第三步引导：导出版本内Mir200\Envir\Data目录的表格为H5需要的.json格式 存放路径：data\config\cfg\


;—————————————————————————————————————————————————————————
第四步引导：分析dev目录：dev\scene\objects、smtiles、tiles\3个文件夹下面的 .plist 和 .png
生成H5需要的散图资源并存到data\objects、smtiles、tiles 3个文件夹下面
所以data目录下面没有这2个文件夹，只保留objects文件夹内容



;—————————————————————————————————————————————————————————
第五步引导：分析DEV目录：dev\scene\map\下面的 .map地图文件
并且生成H5需要的地图资源保存到data目录下
生成的资源为：map文件夹[地图大土块.png] mapbin文件夹[遮罩文件.bin] matrix[路障文件.js]





这一步为把拆分的图集资源转换成H5需要的 .json *.png图集
转换图集：资源补丁越大，处理时间越久，中途不可以关闭CMD窗口！处理完，会有提示。
如有图片未转换出来，那么可能图片被加密了，工具操作日志会有提示！
请使用未加密的原有资源补丁单独在处理一次然后放到对应的data目录下面

;—————————————————————————————————————————————————————————
第六步引导：获取官方默认ui资源与补丁下的ui资源合并 [dev\data_config] [dev\mp3] [dev\res] [dev\scene\uiminimap]



;—————————————————————————————————————————————————————————
第七步引导：清理data目录下临时资源文件


第八步引导：更新资源清单，分析data目录下的所有资源文件，并写入到资源清单文件：ResList.json
每次更新资源，添加或者删除，都必须更新资源清单
并且将资源清单文件：ResList.json 和相关资源文件上传到FTP中


全部完成后：需要使用资源压缩工具进行压缩，可以多开一起压缩速度会快一些，压缩过的资源会变小，加载速度会更快!
H5端GUI使用说明
H5端GUI使用说明
GUI为H5版本的界面编辑器，支持所有UI界面控件的布局调整,类似与工具服中的Ctrl+F10 自定义UI

1：如何访问本地H5游戏
链接：https://engine-doc.996m2.com/web/#/page/edit/34/3005

2：如何打开GUI编辑器
打开H5游戏访问地址，按Ctrl+F10


3：在GUI界面按F9打开基础设置
注意：修改项目设置后界面会自动刷新，确保之前修改的场景已经保存过


游戏模式解释：你的H5游戏被用户访问的时候支持那个访问模式！

横屏：
用户访问H5游戏的时候，只能横着玩
竖屏：
用户访问H5游戏的时候，只能竖着玩
电脑端：
用户访问H5游戏的时候，没有摇杆，只能鼠标点，或者手指点击走动并且只能是横屏
自动：
用户访问H5游戏的时候，会根据你的设备自动识别是用摇杆，还是鼠标并且只能是横屏
选择完下载设置：GameConfig.json 保存到目录：data\config\

4：GUI功能使用说明
微调：上下左右键可以对选中目标进行微调

鼠标滚轮：控制当前界面的显示大小

双击鼠标左键：取消当前选中

点击鼠标左键：可以选中场景中任意可操作节点（鼠标拖动当前目标在属性面板中有注意事项）

按住鼠标右键：拖动的是场景对应所在的显示层（白色半透明的背景是当前所在的相对位置）

Ctrl+鼠标左键支持多选

————————————————————————————————————————————————————





创建出来的实例同样会刷新节点树，（名称分别为newImg,newText,所有属性也默认是NaN，按下键盘的Delete键可以进行删除操作）,默认位置会在左上角
H5常量说明
H5常量说明
<$OPENCHARGE> 是否开启充值， 用于方便过审ios微信小游戏

<$CLIENTFLAGH5> 是否H5进入 大于0代表进入 对应的终端环境

1=横版
2=PC竖版
3=PCWEB 横版
4=PCWEB 竖版
5=ios手机网页 横板
6=ios手机网页 竖版
7=安卓手机网页 横板
8=安卓手机网页 竖版
9=微信ios 横板
10=微信ios 竖版
11=微信安卓 横板
12=微信安卓 竖版
传统PC配置说明
传统PC配置说明
http://video-help.hgtny.cn:9999/pc/peizhi.html
传统PC面板命令
传统PC面板命令
http://video-help.hgtny.cn:9999/pc/mianban.html
传统PC特效规则
传统PC特效规则

注:生成登录器时需要使用登录器配置器-登录器配置-集成表格数据

注:需要把JPK资源名字添加到—M2-查看-查看列表信息二—WIL资源

内观地面特效资源规则:
cfg_equip.xls表字段或脚本命令与三端同步不需要改动

纯PC根据cfg_model_info.xls表AE—AK读取资源:
cfg_model_info.xls表第AE列填写JPK资源包名字(注:不要带后缀名)
cfg_model_info.xls表第AF列填写当前特效起始帧
cfg_model_info.xls表第AG列填写当前特效播放张数
cfg_model_info.xls表第AH列填写当前特效播放速度
cfg_model_info.xls表第AI列填写当前特效播放效果(0普通 1特效)
cfg_model_info.xls表第AJ列填写当前特效整体偏移X坐标
cfg_model_info.xls表第AK列填写当前特效整体偏移Y坐标
注:涉及单方向特效资源,处理方式都是这种,包括脚本命令特效

光柱特效资源规则:
cfg_buff.xls表ID字段数值修改为cfg_model_info.xls编号ID字段数值
注:三端根据cfg_buff.xls表ID字段读取资源,纯PC只读cfg_model_info.xls

纯PC根据cfg_model_info.xls表AE—AK读取资源:
cfg_model_info.xls表第AE列填写JPK资源包名字(注:不要带后缀名)
cfg_model_info.xls表第AF列填写当前特效起始帧
cfg_model_info.xls表第AG列填写当前特效播放张数
cfg_model_info.xls表第AH列填写当前特效播放速度
cfg_model_info.xls表第AI列填写当前特效播放效果(0普通 1特效)
cfg_model_info.xls表第AJ列填写当前特效整体偏移X坐标
cfg_model_info.xls表第AK列填写当前特效整体偏移Y坐标
注:光柱需要修改BUFF表ID与cfg_model_info.xls表ID相同才能同步显示
传统PC武器衣服自定义资源规则
传统PC武器衣服自定义资源规则

注:生成登录器时需要使用登录器配置器-登录器配置-集成表格数据
自定义武器资源规则:
cfg_equip.xls表Shape字段与三端同步
cfg_model_info.xls表第AD列填写纯PC外观
cfg_model_info.xls表第AD列填写 1~99 调用Weapon.wzl
cfg_model_info.xls表第AD列填写 100~149 调用Weapon2.wzl
cfg_model_info.xls表第AD列填写 150~199 调用Weapon3.wzl
cfg_model_info.xls表第AD列填写 200~249 调用Weapon4.wzl
cfg_model_info.xls表第AD列填写 250~299 调用Weapon5.wzl
cfg_model_info.xls表第AD列填写 300~349 调用Weapon6.wzl
cfg_model_info.xls表第AD列填写 350~399 调用Weapon7.wzl
cfg_model_info.xls表第AD列填写 400~449 调用Weapon8.wzl
cfg_model_info.xls表第AD列字段1000以上读取Resources\Graphics\Weapon\XXX(注:XXX文件名与AD列字段值一样)
例如:cfg_model_info.xls表第AD列字段=1000,那么读取的素材的文件就是Resources\Graphics\Weapon\1000.JPK

自定义衣服资源规则:
cfg_equip.xls表Shape字段与三端同步
cfg_model_info.xls表第AD列填写纯PC外观
cfg_model_info.xls表第AD列填写 1~99 调用Hum.wzl
cfg_model_info.xls表第AD列填写 100~149 调用Hum2.wzl
cfg_model_info.xls表第AD列填写 150~199 调用Hum3.wzl
cfg_model_info.xls表第AD列填写 200~249 调用Hum4.wzl
cfg_model_info.xls表第AD列填写 250~299 调用Hum5.wzl
cfg_model_info.xls表第AD列填写 300~349 调用Hum6.wzl
cfg_model_info.xls表第AD列填写 350~399 调用Hum7.wzl
cfg_model_info.xls表第AD列填写 400~449 调用Hum8.wzl
cfg_model_info.xls表第AD列字段1000以上读取Resources\Graphics\Human\XXX(注:XXX文件名与AD列字段值一样)
例如:cfg_model_info.xls表第AD列字段=1000,那么读取的素材的文件就是1000.JP
传统PC物品捡取配置
传统PC物品捡取配置
设置方式:M2-查看-查看列表信息二—内挂捡取
传统PC端称号系统
传统PC端称号系统
称号ICON资源控制：m2-选项-传统PC客户端控制-页面显示-称号素材设置
注:需要把JPK资源名字添加到—M2-查看-查看列表信息二—WIL资源

StdMode=70
Name 称号的名称，该名称外观是否显示，由Reserved字段控制
Shape 称号编号，触发用的
Color 颜色 0~255
Reserved 显示DB中的名字（0默认显示名字+图标 1不显示数据库的称号名字 2不显示数据库的称号名字和头顶图标 )
Anicount 大于0时，无需设置为当前称号，属性就可以叠加到人物。等于0时，需要设置为当前称号，该称号的属性才会叠加到人物
Looks 称号图片的开始位置
DuraMax 可使用时间，单位小时
其他与三端相同

例如:Looks 称号图片的开始编号填写100
三端读取ICON路径：stab\res\private\title_icon下100编号图片
传统PC读取称号素材设置的JPK：100编号图片
传统PC斗笠外观设置
传统PC斗笠外观设置

面巾设置：
StdMode = 50

斗笠设置：
StdMode = 16
Shape 10~20 共10种斗笠,值为-1的时候不显示斗笠 外观，直接显示发型
Anicount 0戴上后显示头盔的内观 1戴上后不显示头盔的内观
Source=0时显示神秘人,Source=1时不显示神秘人带斗笠后的”神秘人”效果对管理员无效.设置显示名称 功能设置-其他设置

cfg_equip.xls表Shape字段与三端同步
cfg_model_info.xls表第AD列填写纯PC外观
cfg_model_info.xls表第AD列填写 10~17 调用Hair2.wzl
cfg_model_info.xls表第AD列填写 18~20 调用Hair3.wzl
cfg_model_info.xls表第AD列填写 21~41 调用Hair4.wzl
传统PC自定义按钮
传统PC自定义按钮

功能: 自定义按钮

ADDBUTTON(旧命令)
ADDBUTTONEX(新命令,支持按钮附加特效)
———————————————-自定义按钮—————————————————-

格式：命令 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8 参数9 参数10

命令：ADDBUTTON

例子

#IF
#ACT
ADDBUTTON 3 1 283 284 285 10 200 1 -1 253/自定义按钮1\254/测试增加按钮
参数说明：

参数1为WIL补丁序号，此序号在M2-查看-列表信息二-WIL资源 里面编辑
参数2为按钮点击后的脚本触发序号，触发QF里面的[@ButtonClickX]X即为触发序号(1-100）
参数3为按钮默认图片
参数4为鼠标经过图片
参数5为按钮按下图片
参数6为距离窗口左边的距离(此参数建议用分辨率宽变量计算)
参数7为距离窗口顶边的距离(此参数建议用分辨率高变量计算)
参数8为按钮是否可以移动0=不能移动1=可以移动
参数9为按钮上面显示的文字标题,-1时为空标题(用于不显示标题)
参数10为鼠标移动到按钮显示的悬浮框备注信息 “\”表示换行 “/”颜色分割符 自定义颜色功能需要2015-01-08之后的程序才支持

ADDBUTTONEX 参数1 参数2 参数3 参数4 参数5 参数6 参数7 参数8 参数9

参数1包含四个参数，每个参数用“|”隔开。触发序号(1-100)|X坐标|Y坐标|是否可以移动(0=不能移动1=可以移动)
参数2为按钮WIL补丁序号，此序号在M2-查看-列表信息二-WIL资源 里面编辑
参数3按钮图片，包含三个参数，每个参数用“|”隔开。按钮默认图片序号|鼠标经过图片序号|按钮按下图片序号
参数4为按钮特效WIL补丁序号，此序号在M2-查看-列表信息二-WIL资源 里面编辑
参数5按钮默认特效，如果没有可以使用“”，包含六个参数，每个参数用“|”隔开。特效开始图片序号|播放张数|播放速度(毫秒)|绘制模式(0特效绘制,1普通绘制)|微调X|微调Y
参数6按钮鼠标经过特效，如果没有可以使用“”，包含六个参数，每个参数用“|”隔开。特效开始图片序号|播放张数|播放速度(毫秒)|绘制模式(0,1)|微调X|微调Y
参数7按钮按下特效，如果没有可以使用“*”，包含六个参数，每个参数用“|”隔开。特效开始图片序号|播放张数|播放速度(毫秒)|绘制模式(0,1)|微调X|微调Y
参数8包含两个参数，每个参数用“|”隔开。按钮上面显示的文字标题,-1时为空标题|鼠标移动到按钮显示的悬浮框备注信息 “\”表示换行 “/”颜色分割符
参数9创建在哪个界面上 0屏幕上 1装备对话框上 2装备 3时装 4状态 5属性 6称号 7技能 8出战 9包裹 10聊天框左侧界面 11聊天框右侧界面 12商铺界面 13查看对方装备对话框上 14查看对方装备 15查看对方时装 16查看对称号

例子

#IF
#ACT
ADDBUTTONEX 1|10|200|1 5 275|-1|276 9 840|10|200|0|0|40 850|10|200|0|0|40 860|10|200|0|0|40 -1|253/自定义按钮1\254/测试增加按钮
删除按钮：

按钮序号只能为1-100，因为最多就添加100个自定义按钮

格式：命令 参数1 参数2

命令：DELBUTTON

例子

#IF
#ACT
DELBUTTON 1
说明：参数1为按钮序号(1-100) 参数2(0或空的时删除自己的，1时删除全服用户的)

版本防止被刷方法：

刷封包工具Wpe
原理：通过玩家对功能执行时获取二进制对应的执行功能，再用获取的执行功能函数进行截获然后通过截获的功能指令进行无限调用！Ps：[@函数]
解决方案：在执行时前加好判断条件！

玩家在操作物品或点击NPC执行触发的条件下，一定要做好符合逻辑性的判断条件！
执行调用：【@link、goto、#call、messagebox执行等@字段】时在对应的调用函数的接口上一定要做好指纹判断！
31类双击：必须要判断使用的道具名称

用Lua做面板时虽然客户端可以进行一些常规的检测判断，但服务端也必须要同时做判断，因客户端是可修改的就像微信可以改变任意余额一样，所以在客户端满足的情况下服务端也要同时判断

输入框中请必须判断是否包含“<,>,/,\,@”符号，如有请禁止

作为判断的变量及临时计算或赋值时尽量使用（S$、N$）类型的自定义变量

被刷常见功能：

1.任务点击事件（当前点击任务常量:<$CURRTASKID>）
  该常量为客户端发送的ID，通过封包可以进行修改，一定要做好对应ID的服务端变量判断，否则有被刷风险

2..link执行标签（link=@回调标签#变量名1=变量值#变量名2=变量值）
  该回调的标签为客户端发送的，可以通过封包修改，请不要用于消耗类判断或直接执行，否则有被刷风险
常见被刷的几种方式：

错误示例：
[@main]
#IF
checkmoney 元宝 > 1000
#ACT
money 元宝 - 1000
goto @给予屠龙


[@给予屠龙]
#IF
checklevelex ? 40
#ACT
give 屠龙
#elseact
messagebox 条件不满足无法给予！

正确示例：
[@main]
#IF
checkmoney 元宝 > 1000
#ACT
MOV S$调用指纹判断 已开启
goto @给予屠龙


[@给予屠龙]
#IF
NOT EQUAL S$调用指纹判断 已开启
#ACT
messagebox 非法封包！
BREAK


#IF
checklevelex ? 40
#ACT
money 元宝 - 1000
give 屠龙
MOV S$调用指纹判断
#elseact
MOV S$调用指纹判断
messagebox 条件不满足无法给予！



错误示例：
[@StdModeFunc150]
#if
checkitem 1000元宝
#ACT
messagebox 是否确定要领取？ @确定 @取消

[@确定]
#IF
#ACT
GAMEGOLD + 1000

[@取消]
#if
#ACT
GIVE 1000元宝

正确示例：

[@StdModeFunc150]
#if
checkitem 1000元宝
#ACT
MOV S$双击150判断 已开启
messagebox 是否确定要领取？ @确定 @取消

[@确定]
#IF
EQUAL S$双击150判断 已开启
#ACT
MOV S$双击150判断
GAMEGOLD + 1000

[@取消]
#if
EQUAL S$双击150判断 已开启
#ACT
MOV S$双击150判断
GIVE 1000元宝











