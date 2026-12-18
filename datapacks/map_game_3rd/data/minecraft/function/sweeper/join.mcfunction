
##
## 方块扫雷：加入等候大厅
##
team join sweeper @s
team modify sweeper friendlyFire false
team modify sweeper collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," \u00a7a加入了",{bold:true,color:"gold",text:"方块扫雷"}]
title @s title [{bold:true,color:"gold",text:"方块扫雷"}]
title @s subtitle ["推理排雷 · 步步为营！"]
tellraw @s ["\n ",{bold:true,color:"gold",text:"方块扫雷"},"\u00a76：在限时内用「揭开工具」右键雷区揭开安全格，数字表示周围 8 格雷数，0 格会自动扩散；用「标记工具」右键切换插旗记录怀疑的雷。踩雷或超时本回合结束，揭开全部安全格按剩余时间奖励加分；多人轮流上场按累计分排名！\n"]
execute in minecraft:overworld run tp @s -452 -45 288 0 0
execute in minecraft:overworld run spawnpoint @s -452 -45 288 0 0

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理可能的残留标签与计分
clear @s *[custom_data~{sweeper_tool:1}]
clear @s *[custom_data~{sweeper_tool:2}]
tag @s remove sweeper.play
tag @s remove sweeper.current
tag @s remove sweeper.self
scoreboard players reset @s sweeper.idx
scoreboard players reset @s sweeper.rank
scoreboard players reset @s sweeper.total
scoreboard players reset @s sweeper.time

# 游戏进行中加入：自动旁观
execute if score sweeper.state state matches 1..99 run function minecraft:sweeper/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n\u00a77  你已开启\u00a7b全局旁观者模式\u00a77。\n  \u00a77由于你进入游戏后会变为旁观模式，请使用 \u00a76/trigger hub\u00a77 返回大厅。\n  ",{"text":"\u00a7a\u00a7l点击此处，或者使用 \u00a76\u00a7l/trigger spec set 3 \u00a7a\u00a7l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"\u00a7c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
