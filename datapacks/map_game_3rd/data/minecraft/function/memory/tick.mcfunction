##
## 记忆配对：每 tick 逻辑（由 map_main/main 在 memory.state 1.. 时调用）
##
execute unless score memory.state state matches 1..100 run return 0

# 准备/过渡/亮牌/对局阶段无人参与：提前结算
execute if score memory.state state matches 2..5 unless entity @a[team=memory] run return run function minecraft:memory/over/over

# 过渡/亮牌/对局阶段当前玩家不在线/离场：跳过他（回合进行中则提前结束其回合）
execute if score memory.state state matches 3 unless entity @a[team=memory,tag=memory.current] run return run function minecraft:memory/turn/next_turn
execute if score memory.state state matches 4..5 unless entity @a[team=memory,tag=memory.current] run return run function minecraft:memory/round/finish

# 非配对进行中（状态 5）消费卡牌 interaction 右键 NBT，避免残留点击在进入配对阶段时补触发
execute in minecraft:overworld unless score memory.state state matches 5 as @e[type=interaction,tag=memory.card] at @s if data entity @s interaction.player run data remove entity @s interaction

# 仅对局进行中（状态 5）执行玩法逻辑
execute unless score memory.state state matches 5 run return 0

# 选牌冷却逐 tick 递减（40 刻 = 2 秒）
scoreboard players remove @a[team=memory,scores={memory.cd=1..}] memory.cd 1

# 答错展示倒计时（30 刻 = 1.5 秒）：逐 tick 递减，归零后盖回并解除锁定
execute if score memory.card.1.st board matches 2 run scoreboard players remove memory.card.1.rev board 1
execute if score memory.card.2.st board matches 2 run scoreboard players remove memory.card.2.rev board 1
execute if score memory.card.3.st board matches 2 run scoreboard players remove memory.card.3.rev board 1
execute if score memory.card.4.st board matches 2 run scoreboard players remove memory.card.4.rev board 1
execute if score memory.card.5.st board matches 2 run scoreboard players remove memory.card.5.rev board 1
execute if score memory.card.6.st board matches 2 run scoreboard players remove memory.card.6.rev board 1
execute if score memory.card.7.st board matches 2 run scoreboard players remove memory.card.7.rev board 1
execute if score memory.card.8.st board matches 2 run scoreboard players remove memory.card.8.rev board 1
execute if score memory.card.9.st board matches 2 run scoreboard players remove memory.card.9.rev board 1
execute if score memory.card.10.st board matches 2 run scoreboard players remove memory.card.10.rev board 1
execute if score memory.card.11.st board matches 2 run scoreboard players remove memory.card.11.rev board 1
execute if score memory.card.12.st board matches 2 run scoreboard players remove memory.card.12.rev board 1
execute if score memory.card.13.st board matches 2 run scoreboard players remove memory.card.13.rev board 1
execute if score memory.card.14.st board matches 2 run scoreboard players remove memory.card.14.rev board 1
execute if score memory.card.15.st board matches 2 run scoreboard players remove memory.card.15.rev board 1
execute if score memory.card.16.st board matches 2 run scoreboard players remove memory.card.16.rev board 1
execute in minecraft:overworld if score memory.card.1.st board matches 2 if score memory.card.1.rev board matches ..0 run setblock -458 -61 239 minecraft:gray_concrete replace
execute if score memory.card.1.st board matches 2 if score memory.card.1.rev board matches ..0 run scoreboard players set memory.card.1.st board 0
execute in minecraft:overworld if score memory.card.2.st board matches 2 if score memory.card.2.rev board matches ..0 run setblock -454 -61 239 minecraft:gray_concrete replace
execute if score memory.card.2.st board matches 2 if score memory.card.2.rev board matches ..0 run scoreboard players set memory.card.2.st board 0
execute in minecraft:overworld if score memory.card.3.st board matches 2 if score memory.card.3.rev board matches ..0 run setblock -450 -61 239 minecraft:gray_concrete replace
execute if score memory.card.3.st board matches 2 if score memory.card.3.rev board matches ..0 run scoreboard players set memory.card.3.st board 0
execute in minecraft:overworld if score memory.card.4.st board matches 2 if score memory.card.4.rev board matches ..0 run setblock -446 -61 239 minecraft:gray_concrete replace
execute if score memory.card.4.st board matches 2 if score memory.card.4.rev board matches ..0 run scoreboard players set memory.card.4.st board 0
execute in minecraft:overworld if score memory.card.5.st board matches 2 if score memory.card.5.rev board matches ..0 run setblock -458 -61 243 minecraft:gray_concrete replace
execute if score memory.card.5.st board matches 2 if score memory.card.5.rev board matches ..0 run scoreboard players set memory.card.5.st board 0
execute in minecraft:overworld if score memory.card.6.st board matches 2 if score memory.card.6.rev board matches ..0 run setblock -454 -61 243 minecraft:gray_concrete replace
execute if score memory.card.6.st board matches 2 if score memory.card.6.rev board matches ..0 run scoreboard players set memory.card.6.st board 0
execute in minecraft:overworld if score memory.card.7.st board matches 2 if score memory.card.7.rev board matches ..0 run setblock -450 -61 243 minecraft:gray_concrete replace
execute if score memory.card.7.st board matches 2 if score memory.card.7.rev board matches ..0 run scoreboard players set memory.card.7.st board 0
execute in minecraft:overworld if score memory.card.8.st board matches 2 if score memory.card.8.rev board matches ..0 run setblock -446 -61 243 minecraft:gray_concrete replace
execute if score memory.card.8.st board matches 2 if score memory.card.8.rev board matches ..0 run scoreboard players set memory.card.8.st board 0
execute in minecraft:overworld if score memory.card.9.st board matches 2 if score memory.card.9.rev board matches ..0 run setblock -458 -61 247 minecraft:gray_concrete replace
execute if score memory.card.9.st board matches 2 if score memory.card.9.rev board matches ..0 run scoreboard players set memory.card.9.st board 0
execute in minecraft:overworld if score memory.card.10.st board matches 2 if score memory.card.10.rev board matches ..0 run setblock -454 -61 247 minecraft:gray_concrete replace
execute if score memory.card.10.st board matches 2 if score memory.card.10.rev board matches ..0 run scoreboard players set memory.card.10.st board 0
execute in minecraft:overworld if score memory.card.11.st board matches 2 if score memory.card.11.rev board matches ..0 run setblock -450 -61 247 minecraft:gray_concrete replace
execute if score memory.card.11.st board matches 2 if score memory.card.11.rev board matches ..0 run scoreboard players set memory.card.11.st board 0
execute in minecraft:overworld if score memory.card.12.st board matches 2 if score memory.card.12.rev board matches ..0 run setblock -446 -61 247 minecraft:gray_concrete replace
execute if score memory.card.12.st board matches 2 if score memory.card.12.rev board matches ..0 run scoreboard players set memory.card.12.st board 0
execute in minecraft:overworld if score memory.card.13.st board matches 2 if score memory.card.13.rev board matches ..0 run setblock -458 -61 251 minecraft:gray_concrete replace
execute if score memory.card.13.st board matches 2 if score memory.card.13.rev board matches ..0 run scoreboard players set memory.card.13.st board 0
execute in minecraft:overworld if score memory.card.14.st board matches 2 if score memory.card.14.rev board matches ..0 run setblock -454 -61 251 minecraft:gray_concrete replace
execute if score memory.card.14.st board matches 2 if score memory.card.14.rev board matches ..0 run scoreboard players set memory.card.14.st board 0
execute in minecraft:overworld if score memory.card.15.st board matches 2 if score memory.card.15.rev board matches ..0 run setblock -450 -61 251 minecraft:gray_concrete replace
execute if score memory.card.15.st board matches 2 if score memory.card.15.rev board matches ..0 run scoreboard players set memory.card.15.st board 0
execute in minecraft:overworld if score memory.card.16.st board matches 2 if score memory.card.16.rev board matches ..0 run setblock -446 -61 251 minecraft:gray_concrete replace
execute if score memory.card.16.st board matches 2 if score memory.card.16.rev board matches ..0 run scoreboard players set memory.card.16.st board 0

# 处理卡牌 interaction 右键（翻牌选择）
execute in minecraft:overworld as @e[type=interaction,tag=memory.card] at @s if data entity @s interaction.player run function minecraft:memory/click/handle
