##
## 蓝图筑造：共享配置数据（由 map_main/setup 每次 reload 调用）
## 初始值集中在此维护；只补默认值，避免 /reload 覆盖进行中的对局或手动配置。
##
scoreboard players add blueprint.state state 0

# 每波时长（秒，默认 120；告示牌循环 30/60/90/120/180/240/300/360/420，管理员也可用 blueprint/set_time 直接设置正整数）
execute unless score blueprint.limit board matches 1.. run scoreboard players set blueprint.limit board 120

# 阶段时长（tick）：开局准备 5 秒、波次间过渡 5 秒、结算展示 5 秒
execute unless score blueprint.cfg.prep_ticks board matches 1.. run scoreboard players set blueprint.cfg.prep_ticks board 100
execute unless score blueprint.cfg.transition_ticks board matches 1.. run scoreboard players set blueprint.cfg.transition_ticks board 100
execute unless score blueprint.cfg.over_ticks board matches 1.. run scoreboard players set blueprint.cfg.over_ticks board 100
execute unless score blueprint.cfg.max_players board matches 1.. run scoreboard players set blueprint.cfg.max_players board 16

# 样板库清单（数据驱动）：结构模板位于 minecraft:blueprint/<id>，统一 7×7×7
# 扩充样板：把结构文件放入 data/minecraft/structure/blueprint/<id>.nbt，并在下面清单追加 {id:"<id>",name:"显示名"} 即可，无需修改游戏逻辑
data modify storage blueprint:data samples set value [{id:"cookie",name:"曲奇"},{id:"small_sandbox",name:"小沙盒"},{id:"smile",name:"笑脸"},{id:"watermelon",name:"西瓜"},{id:"anchor",name:"锚点"},{id:"character_a",name:"字母A"},{id:"character_e",name:"字母E"},{id:"character_g",name:"字母G"},{id:"character_i",name:"字母I"},{id:"character_m",name:"字母M"},{id:"character_m_yellow",name:"黄色M"},{id:"character_n",name:"字母N"},{id:"grass_block_flat",name:"草方块"},{id:"idk_what_1",name:"未知1"},{id:"melon",name:"甜瓜"},{id:"plugins",name:"插件"},{id:"purple_flower",name:"紫花"},{id:"red_flower",name:"红花"},{id:"traffic_light",name:"红绿灯"}]
execute store result score blueprint.sample.count board run data get storage blueprint:data samples

# 运行时共享板值：只确保存在，不覆盖进行中的状态
execute unless score blueprint.alloc board matches 1.. run scoreboard players set blueprint.alloc board 1
execute unless score blueprint.qhead board matches 1.. run scoreboard players set blueprint.qhead board 1
execute unless score blueprint.qtail board matches 0.. run scoreboard players set blueprint.qtail board 0
execute unless score blueprint.assign.slot board matches 0.. run scoreboard players set blueprint.assign.slot board 0
execute unless score blueprint.phase board matches 0.. run scoreboard players set blueprint.phase board 0
execute unless score blueprint.time board matches 0.. run scoreboard players set blueprint.time board 0
execute unless score blueprint.elapsed board matches 0.. run scoreboard players set blueprint.elapsed board 0
execute unless score blueprint.wave board matches 0.. run scoreboard players set blueprint.wave board 0
execute unless score blueprint.hud.sec board matches 0.. run scoreboard players set blueprint.hud.sec board 0
execute unless score blueprint.hud.raw board matches 0.. run scoreboard players set blueprint.hud.raw board 0
execute unless score blueprint.setting.valid board matches 0.. run scoreboard players set blueprint.setting.valid board 0
