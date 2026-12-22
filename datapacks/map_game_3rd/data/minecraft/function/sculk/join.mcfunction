##
## 幽匿潜行：加入等候大厅
## 入口：/function sculk/join（或快捷方式「休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"sculk",join:"function sculk/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score sculk.state state matches 1..99 if entity @s[tag=sculk.play] run return run tellraw @s ["§c幽匿潜行对局正在进行中，你已在本场对局中。"]

team join sculk @s
team modify sculk friendlyFire false
team modify sculk collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{bold:true,color:"aqua",text:" 幽匿潜行"}]
title @s title [{bold:true,color:"aqua",text:"幽匿潜行"}]
title @s subtitle ["潜行 · 拾宝 · 逃离监守者"]
tellraw @s ["\n ",{bold:true,color:"aqua",text:"幽匿潜行"},"§6：在深暗之域中收集 §b3 颗宝石§6，回到起点逃离区域自动逃离！触碰宝石自动拾取，死亡会掉落全部携带宝石并在起点复活；物资箱提供雪球、冰球、火焰弹、风弹与反击铁剑，小心尖啸体累计 3 次后召唤的监守者！\n"]
execute in minecraft:overworld run tp @s -357 -13 258 0 0
execute in minecraft:overworld run spawnpoint @s -357 -13 258 0 0

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签、计分项与进度
tag @s remove sculk.play
tag @s remove sculk.escaped
tag @s remove sculk.dead
tag @s remove sculk.gem.owner
tag @s remove sculk.rank.cur
tag @s remove sculk.disp.done
tag @s remove sculk.disp.pick
scoreboard players reset @s sculk.gems
scoreboard players reset @s sculk.order
scoreboard players reset @s sculk.rank
scoreboard players reset @s sculk.respawn
scoreboard players reset @s sculk.respawn_sec
advancement revoke @s only sculk/warden_melee
advancement revoke @s only sculk/warden_sonic
advancement revoke @s only sculk/mob_hit_heavy
advancement revoke @s only sculk/mob_hit_light
advancement revoke @s only sculk/use_fire_charge
clear @s *[custom_data~{sculk_fire_charge:1b}]
clear @s *[custom_data~{sculk_weapon:1b}]

# 游戏进行中加入：自动旁观
execute if score sculk.state state matches 1..100 run function minecraft:sculk/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
