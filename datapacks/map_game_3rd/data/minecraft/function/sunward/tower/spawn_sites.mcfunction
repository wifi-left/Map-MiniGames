##
## 阳光守卫战：生成本游戏全部塔位锚点（93 个 deepslate_gold_ore / 3×3 粗金块中心）
## 由 round/begin 每轮重建；点击由 tower/click 处理放置、打开对话与潜行拆除
## 锚点位置 = 金矿方块中心底部 (x+0.5, y, z+0.5)，交互盒覆盖金矿方块
##
execute in minecraft:overworld run kill @e[type=interaction,tag=sunward.site]
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 39.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 1
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 2
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 49.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 3
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 54.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 4
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 59.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 5
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 64.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 6
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 69.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 7
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 74.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 8
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 79.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 9
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 84.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 10
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 89.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 11
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 94.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 12
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 99.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 13
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 104.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 14
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -673.5 -49 109.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 15
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -668.5 -49 34.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 16
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 34.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 17
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 18
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 54.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 19
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 59.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 20
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 64.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 21
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 69.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 22
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 74.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 23
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 79.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 24
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 84.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 25
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 89.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 26
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 94.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 27
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 99.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 28
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 104.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 29
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -663.5 -49 109.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 30
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 54.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 31
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 59.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 32
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 64.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 33
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 69.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 34
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 74.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 35
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 79.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 36
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 84.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 37
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 89.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 38
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 94.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 39
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 99.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 40
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 104.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 41
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -49 109.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 42
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 54.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 43
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 59.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 44
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 64.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 45
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 69.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 46
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 74.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 47
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 79.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 48
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 84.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 49
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 89.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 50
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 94.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 51
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 99.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 52
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 104.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 53
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -49 109.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 54
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 34.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 55
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 56
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 54.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 57
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 59.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 58
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 64.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 59
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 69.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 60
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 74.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 61
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 79.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 62
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 84.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 63
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 89.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 64
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 94.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 65
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 99.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 66
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 104.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 67
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -631.5 -49 109.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 68
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -626.5 -49 34.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 69
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 39.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 70
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 71
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 49.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 72
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 54.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 73
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 59.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 74
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 64.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 75
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 69.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 76
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 74.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 77
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 79.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 78
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 84.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 79
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 89.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 80
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 94.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 81
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 99.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 82
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 104.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 83
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -621.5 -49 109.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 84
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -657.5 -47 34.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 85
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -657.5 -47 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 86
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -47 34.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 87
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -652.5 -47 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 88
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -647.5 -47 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 89
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -47 34.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 90
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -642.5 -47 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 91
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -637.5 -47 34.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 92
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
execute in minecraft:overworld run summon minecraft:interaction -637.5 -47 44.5 {width:1.0f,height:1.4f,response:true,Tags:["sunward.site","sunward.site.new"]}
execute in minecraft:overworld run scoreboard players set @e[tag=sunward.site.new,limit=1] sunward.site 93
execute in minecraft:overworld run tag @e[tag=sunward.site.new] remove sunward.site.new
