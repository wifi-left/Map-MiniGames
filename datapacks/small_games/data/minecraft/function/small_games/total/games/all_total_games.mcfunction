# hideseek 1
# Snow TNTRUN 2
# Snow Pick 3
# Repeling 4
# Color 5
# Block Believer 6
# Hide tool 7
# Duel 8
# Hot Potato 9
# GOLF 10
# TNTwars 11

data remove storage minecraft:temp random_games_all

data modify storage minecraft:temp random_games_all.games append value {id:1,name:"\u00a7d方块躲猫猫",prefix:"[策略游戏]",desc:"伪装为方块进行躲猫猫！",state_var:"hide.state state",start_func:["execute as @a[team=play.total] run function hideseek/join","function hideseek/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:23,name:"\u00a7a贪吃蛇",prefix:"[策略游戏]",desc:"长长尾巴，小心！",state_var:"sneak.state state",start_func:["execute as @a[team=play.total] run function sneak/join","function sneak/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:31,name:"\u00a7e吃豆人",prefix:"[街机游戏]",desc:"吃豆！好吃！",state_var:"pacman.state state",start_func:["execute as @a[team=play.total] run function pacman/join","function pacman/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:32,name:"\u00a7d一掘到底",prefix:"[街机游戏]",desc:"挖到底！挖穿这个世界！",state_var:"miner.state state",start_func:["execute as @a[team=play.total] run function miner/join","execute in airworld run function miner/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:33,name:"\u00a74挖矿达人",prefix:"[街机游戏]",desc:"要致富，先挖矿！获得更多的金币！",state_var:"mining.state state",start_func:["execute as @a[team=play.total] run function mining/join","execute in airworld run function mining/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:37,name:"\u00a7b钓鱼达人",prefix:"[街机游戏]",desc:"钓鱼！获得更多的金币！",state_var:"fishing.state state",start_func:["execute as @a[team=play.total] run function fishing/join","function fishing/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:2,name:"\u00a7bTNTRUN",prefix:"[策略游戏]",desc:"快跑！你脚下的方块会自己掉落。",state_var:"snow.state state",start_func:["execute as @a[team=play.total] run function snow/join","scoreboard players set snow.tntrun board 1","function snow/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:3,name:"\u00a76掘一死战",prefix:"[策略游戏]",desc:"挖掉你对手脚下的方块！",state_var:"snow.state state",start_func:["scoreboard players set snow.tntrun board 0","execute as @a[team=play.total] run function snow/join","function snow/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:30,name:"\u00a7c掘一死战(爆炸弓版)",prefix:"[策略游戏]",desc:"用弓射出箭把对手的脚下方块破坏！",state_var:"snow.state state",start_func:["scoreboard players set snow.tntrun board 3","execute as @a[team=play.total] run function snow/join","function snow/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:29,name:"\u00a7a雪崩大战(混合模式)",prefix:"[策略游戏]",desc:"掘一死战与 TNTRUN 的混合模式。\n掘一死战：挖掉你对手脚下的方块！\nTNTRUN：快跑！你脚下的方块会自己掉落。",state_var:"snow.state state",start_func:["scoreboard players set snow.tntrun board 2","execute as @a[team=play.total] run function snow/join","function snow/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:51,name:"\u00a7b踩踩冰大作战",prefix:"[策略游戏]",desc:"在冰上跳跃破坏冰块，直到活到最后！",state_var:"jumpice.state state",start_func:["execute as @a[team=play.total] run function jumpice/join","execute in airworld run function jumpice/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:52,name:"\u00a7b色彩风暴",prefix:"[休闲游戏]",desc:"用雪球把地板染成你的颜色！5 分钟后染色面积最大的队伍获胜！",state_var:"colorstorm.state state",start_func:["execute as @a[team=play.total] run function colorstorm/join","function colorstorm/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:53,name:"\u00a7b宝石大劫案",prefix:"[PVP游戏]",desc:"抢夺中央宝石送回基地仓库，先交满 9 颗或 5 分钟内最多者获胜！还能潜入敌方仓库偷宝石！",state_var:"gemheist.state state",start_func:["execute as @a[team=play.total] run function gemheist/join","function gemheist/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:54,name:"\u00a7e盲盒拍卖会",prefix:"[休闲游戏]",desc:"举牌竞拍神秘盲盒！按线索与稀有度出价，成交后揭晓真实物品与分值，小心错误包装！",state_var:"auction.state state",start_func:["execute as @a[team=play.total] run function auction/join","function auction/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:55,name:"\u00a7e节奏回响",prefix:"[休闲游戏]",desc:"记住 8 个音符方块奏出的回响序列，再用音符物品按顺序复现！每轮加长 1 音直到 10 音，答错或超时淘汰，成功复现 10 音者按用时排名！",state_var:"rhythm.state state",start_func:["execute as @a[team=play.total] run function rhythm/join","function rhythm/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:56,name:"\u00a7b方块扫雷",prefix:"[休闲游戏]",desc:"在限时内揭开所有安全格！数字提示周围 8 格雷数，0 格自动扩散；用标记工具插旗排除雷区，踩雷或超时回合结束，多人轮流上场按累计分排名！",state_var:"sweeper.state state",start_func:["execute as @a[team=play.total] run function sweeper/join","function sweeper/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:57,name:"\u00a7b方块问答王",prefix:"[休闲游戏]",desc:"同场同时抢答 Minecraft 原版知识、本地图知识、人工智能导论知识！每题 15 秒，右键快捷栏 1/3/5/7 格的彩色回答物品提交 A/B/C/D；答对按剩余时间得 1~5 分，全部答完后按总分排名！",state_var:"quizzer.state state",start_func:["execute as @a[team=play.total] run function quizzer/join","function quizzer/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:58,name:"\u00a7b蓝图筑造",prefix:"[休闲游戏]",desc:"照着参考区的 7×7×7 样板，在自己的建造区逐格复刻！每完成一张立刻自动换下一张，限时内比完成数；混凝土自动补满，冒险模式 + 急迫 IV，超过 16 人分波次轮流上场！",state_var:"blueprint.state state",start_func:["execute as @a[team=play.total] run function blueprint/join","function blueprint/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:59,name:"\u00a7b工坊大师",prefix:"[休闲游戏]",desc:"按共享订单序列加工并交付目标物品！资源节点与补给箱自动补满，默认 120 秒按完成数排名，超过 16 人分波次轮流上场！",state_var:"workshop.state state",start_func:["execute as @a[team=play.total] run function workshop/join","function workshop/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:60,name:"\u00a7b兽圈争霸",prefix:"[休闲游戏]",desc:"2 队对抗两阶段！阶段一拿击退武器把怪物打进自家兽圈捕获（蓝=绿宝石块、红=金块）；阶段二释放捕获怪在竞技场原版互殴，最后存活的一方获胜！",state_var:"ranch.state state",start_func:["execute as @a[team=play.total] run function ranch/join","function ranch/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:49,name:"\u00a7d方块竞速",prefix:"[策略游戏]",desc:"挖掘，合成，找到一条最高效的路径抵达终点！",state_var:"blockrace.state state",start_func:["execute as @a[team=play.total] run function blockrace/join","execute in airworld run function blockrace/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:50,name:"\u00a7e谢幕者胜",prefix:"[策略游戏]",desc:"第一个谢幕（在游戏中死亡）的获胜！",state_var:"firstoutwins.state state",start_func:["execute as @a[team=play.total] run function firstoutwins/join","execute in airworld run function firstoutwins/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:34,name:"\u00a7b抢椅子",prefix:"[快速反应事件游戏]",desc:"抢走板凳，默不作声",state_var:"chair.state state",start_func:["execute as @a[team=play.total] run function chair/join","function chair/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:4,name:"\u00a7d击退大赛",prefix:"[策略游戏]",desc:"轻轻敲击沉睡的心灵~",state_var:"repel state",start_func:["execute as @a[team=play.total] run function repel/join","function repel/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:5,name:"\u00a7e色盲派对",prefix:"[快速反应事件游戏]",desc:"擦亮你的眼睛！找和手上相同的方块！",state_var:"color.state state",start_func:["execute as @a[team=play.total] run function color/join","function color/teststart"]}
data modify storage minecraft:temp random_games_all.games append value {id:6,name:"\u00a7f信仰方块",prefix:"[策略游戏]",desc:"小心！方块会随机自行消失。",state_var:"beli.state state",start_func:["execute as @a[team=play.total] run function believer/join","function believer/teststart"]}
data modify storage minecraft:temp random_games_all.games append value {id:9,name:"\u00a76烫手的山芋",prefix:"[策略游戏]",desc:"不要持有土豆！",state_var:"hotpot.state state",start_func:["execute as @a[team=play.total] run function hotpotever/join","function hotpotever/teststart"]}
data modify storage minecraft:temp random_games_all.games append value {id:45,name:"\u00a7d不要相信T氏的话",prefix:"[策略游戏]",desc:"遵守规则，不要相信T氏的话",state_var:"t_says.state state",start_func:["execute as @a[team=play.total] run function t_says/join","function t_says/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:11,name:"\u00a73TNTWARS",prefix:"[策略游戏]",desc:"使用TNT相关道具，把对手炸下虚空！",state_var:"tnt.state state",start_func:["execute as @a[team=play.total] run function tntwars/join","function tntwars/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:21,name:"\u00a7c密室杀手",prefix:"[策略游戏]",desc:"全新版！找到杀手，活下去！",state_var:"killer.state state",start_func:["execute as @a[team=play.total] run function killerever/join","function killerever/teststart"]}
data modify storage minecraft:temp random_games_all.games append value {id:41,name:"\u00a7d一箭毙命",prefix:"[策略游戏]",desc:"活下去！小心老六！",state_var:"one_arrow.state state",start_func:["execute as @a[team=play.total] run function one_arrow/join","function one_arrow/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:44,name:"\u00a7b追杀游戏",prefix:"[策略游戏]",desc:"逃跑！躲避追杀者！",state_var:"live.state state",start_func:["execute as @a[team=play.total] run function live/join","function live/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:48,name:"\u00a7f灾难 · 雪灾",prefix:"[策略游戏]",desc:"在大灾难中活到最后！",state_var:"disaster.snow.state state",start_func:["execute as @a[team=play.total] run function minecraft:disaster/snow/join","execute in airworld run function minecraft:disaster/snow/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:14,name:"\u00a72吸血鬼之夜",prefix:"[策略游戏]",desc:"存活下去，就是胜利。",state_var:"endwolf.state state",start_func:["execute as @a[team=play.total] run function endless_wolf/join","function endless_wolf/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:40,name:"\u00a7b彩蛋猎人",prefix:"[休闲游戏]",desc:"寻找地图中发光的彩蛋！获得更多的彩蛋的人将会获胜！",state_var:"finder.state state",start_func:["execute as @a[team=play.total] run function finder/join","function finder/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:42,name:"\u00a7d飞行大赛",prefix:"[休闲游戏]",desc:"更快飞到终点！~",state_var:"elytra.state state",start_func:["execute as @a[team=play.total] run function elytra/join","execute in parkourworld run function elytra/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:39,name:"\u00a7a建筑猜猜乐",prefix:"[建筑游戏]",desc:"通过建筑，让别人知道你的词汇是什么。",state_var:"build_guess.state state",start_func:["execute as @a[team=play.total] run function build_guess/join","execute in minecraft:parkourworld run function build_guess/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:46,name:"\u00a7d1、2、3，木头人",prefix:"[跑酷游戏]",desc:"跑到终点。但在鬼说“不许动”的时候停下。",state_var:"mutouren.state state",start_func:["execute as @a[team=play.total] run function mutouren/join","execute in airworld run function mutouren/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:38,name:"\u00a7f你建我跑",prefix:"[跑酷游戏]",desc:"建造一个你能过去但其他人过不去的跑酷！",state_var:"build_parkour.state state",start_func:["execute as @a[team=play.total] run function build_parkour/join","execute in minecraft:parkourworld run function build_parkour/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:35,name:"\u00a7d随机跑酷",prefix:"[跑酷游戏]",desc:"跑到终点，小心火球（？）",state_var:"random_parkour.state state",start_func:["execute as @a[team=play.total] run function random_parkour/join","execute in minecraft:parkourworld run function random_parkour/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:43,name:"\u00a7b躲避球游戏",prefix:"[球类游戏]",desc:"简易版本的躲避球比赛！小心球！",state_var:"ballgame.state state",start_func:["execute as @a[team=play.total] run function ballgame/join","scoreboard players set ballgame.type board 1","function ballgame/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:36,name:"\u00a7e足球游戏",prefix:"[球类游戏]",desc:"简易版本的足球比赛！",state_var:"ballgame.state state",start_func:["execute as @a[team=play.total] run function ballgame/join","scoreboard players set ballgame.type board 0","function ballgame/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:47,name:"\u00a7d绵羊突击队",prefix:"[策略游戏]",desc:"发射各种各样的绵羊进行攻击",state_var:"sheepwars.state state",start_func:["execute as @a[team=play.total] run function sheepwars/join","execute in airworld run function sheepwars/trystart"]}


data modify storage minecraft:temp random_games_all.games append value {id:8,name:"\u00a75战桥",prefix:"[PVP游戏]",desc:"进入对方守护的得分区，夺得胜利！",state_var:"duel.state state",start_func:["execute as @a[team=play.total] run function duel/join","function duel/teststart"]}
data modify storage minecraft:temp random_games_all.games append value {id:8,name:"\u00a7c骑兵大作战",prefix:"[PVP游戏]",desc:"击败你的对手！",state_var:"pigfight.state state",start_func:["execute as @a[team=play.total] run function pigfight/join","function pigfight/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:22,name:"\u00a76幸运之柱",prefix:"[PVP游戏]",desc:"你的运气怎么样呢？",state_var:"pillar.state state",start_func:["execute as @a[team=play.total] run function pillar/join","execute in airworld run function pillar/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:16,name:"\u00a7dBATTLE BOX",prefix:"[PVP游戏]",desc:"选择道具，占领中心羊毛，让其变为你的队伍颜色！\n该游戏需要人数均匀。\n若不均匀多余玩家将旁观。",state_var:"battle.state state",start_func:["execute as @a[team=play.total] run function battle/join","function battle/teststart_total"]}
data modify storage minecraft:temp random_games_all.games append value {id:17,name:"\u00a7e云端争霸",prefix:"[PVP游戏]",desc:"空岛上的对战！淘汰其他对手！\n该游戏最多支持12人游玩。",state_var:"sw.state state",start_func:["execute as @a[team=play.total] run function cloud/join","execute in airworld run function cloud/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:18,name:"\u00a7b饥饿游戏",prefix:"[PVP游戏]",desc:"经典游戏：饥饿游戏\n找宝箱，开启你的胜利之路。\n大型游戏，适合多人",state_var:"hunger.state state",start_func:["execute as @a[team=play.total] run function hunger/join","execute in airworld run function hunger/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:15,name:"\u00a7a起床战争",prefix:"[PVP游戏]",desc:"经典游戏：起床战争\n大型游戏，适合多人",state_var:"bw.state state",start_func:["execute as @a[team=play.total] run function bedwars/message/join","function minecraft:bedwars/before/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:26,name:"\u00a7b烽火燎原丶占点模式",prefix:"[PVP游戏]",desc:"占领点位，夺取胜利。\n大型游戏，适合多人",state_var:"blaze.state state",start_func:["execute as @a[team=play.total] run function blaze/join","scoreboard players set blaze.mode board 1","function blaze/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:27,name:"\u00a7b烽火燎原丶团战模式",prefix:"[PVP游戏]",desc:"淘汰对手队伍！\n大型游戏，适合多人",state_var:"blaze.state state",start_func:["execute as @a[team=play.total] run function blaze/join","scoreboard players set blaze.mode board 2","function blaze/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:28,name:"\u00a7b烽火燎原丶警匪模式",prefix:"[PVP游戏]",desc:"不要让匪占领中心点位！\n大型游戏，适合多人",state_var:"blaze.state state",start_func:["execute as @a[team=play.total] run function blaze/join","scoreboard players set blaze.mode board 3","function blaze/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:19,name:"\u00a79生存游戏",prefix:"[PVP游戏]",desc:"活下去，就是胜利！\n大型游戏，适合多人",state_var:"sur.state state",start_func:["execute as @a[team=play.total] run function surgame:join","execute in airworld run function surgame:trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:12,name:"\u00a7b冬泳怪鸽",prefix:"[人多不推荐]",desc:"咕咕咕咕咕~\n不适合太多人游玩\n建议游玩人数：少于6人",state_var:"pw.state state",start_func:["execute as @a[team=play.total] run function poolwar/join","function poolwar/teststart"]}
data modify storage minecraft:temp random_games_all.games append value {id:10,name:"\u00a7d高尔夫游戏",prefix:"[人多不推荐]",desc:"Ping, Pong!\n不适合多人游玩\n适合1~3人的时候游戏",state_var:"golf.state state",start_func:["execute as @a[team=play.total] run function golf/join","function golf/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:13,name:"\u00a7f拆弹专家",prefix:"[人多不推荐]",desc:"Sisisii~ Boooooom!\n不适合多人游玩\n适合1~3人的时候游戏",state_var:"boom.state state",start_func:["execute as @a[team=play.total] run function bomb/join","function bomb/trystart"]}

data modify storage minecraft:temp random_games_all.games append value {id:25,name:"\u00a7d赛猪",prefix:"[不推荐]",desc:"冲啊！\n体验感有点差，不建议游玩",state_var:"car.state state",start_func:["execute as @a[team=play.total] run function minecraft:car_race/join","function car_race/teststart"]}

data modify storage minecraft:temp random_games_all.games append value {id:7,name:"\u00a7b道具躲猫猫",prefix:"[废案]",desc:"此游戏为废案，游玩体验可能不好，不建议游玩。",state_var:"hide2.state state",start_func:["execute as @a[team=play.total] run function hide2/join","function hide2/trystart"]}
data modify storage minecraft:temp random_games_all.games append value {id:24,name:"\u00a76船战",prefix:"[废案]",desc:"此游戏为废案，游玩体验可能不好，不建议游玩。",state_var:"btw.state state",start_func:["execute as @a[team=play.total] run function minecraft:boatwars/join","function boatwars/trystart"]}
