execute as @a unless score @s old matches 1.. run function minecraft:check_rename

# 登录进图 / 退出游戏重连 / 退出游戏回大厅：合并一次性标记后逐个进入大厅（玩家为执行体）
tag @a[scores={leave=1..}] add NEWENTER
execute as @a[gamemode=survival] at @s if dimension overworld run tag @s add NEWENTER
execute as @a[tag=NEWENTER] in overworld run function minecraft:lobby/enter

# 全局副作用（留在调用方，保证每条只执行一次；早期 return 的玩家已自行移除标记）
execute if entity @a[tag=NEWENTER] run function lobby/bossbar_refresh
execute if entity @a[tag=NEWENTER] run scoreboard players set all_people temp 0
execute if entity @a[tag=NEWENTER] as @a run scoreboard players add all_people temp 1
execute as @a[tag=NEWENTER] if score all_people temp matches 16..31 run tellraw @s ["\n\u00a76\u00a7l温馨提示：\n\u00a7e本地图\u00a76\u00a7l不建议\u00a7e人多时同时游玩多个游戏。\n\u00a7e受限于\u00a7c原版命令性能\u00a7e，作者建议腐竹在人多时\u00a7c禁用普通玩家可以开游戏\u00a7e的选项，或是\u00a7b号召玩家游玩同一个小游戏\u00a7e，避免造成服务器卡顿。\n"]
execute as @a[tag=NEWENTER] if score all_people temp matches 33.. run tellraw @s ["\n\u00a76\u00a7l温馨提示：\n\u00a7e本地图虽然支持\u00a76\u00a7l32+\u00a7e人同时游玩，\n\u00a7e但人多时淘汰后\u00a76\u00a7l需要等待的时间较长\u00a7e，且受限于\u00a7c原版命令性能\u00a7e，作者建议腐竹在超过32人时考虑\u00a76\u00a7l开启分服\u00a7e进行分流游玩！\n"]
tellraw @a[tag=NEWENTER,tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
tag @a[tag=NEWENTER] remove NEWENTER
# game.partymode board