##
## 返回大厅（以玩家为执行体调用）
## 调用点：map_main 的 lobby/tick（hub=1 玩家打 NEWENTER1 标记后调用）
## 正常结束保留 NEWENTER1 标记，由调用方完成全局操作后统一移除
##

execute unless score @s park.uuid matches 0.. run function minecraft:actions/getuuid
team join lobby @s
function minecraft:team/api/on_lobby_enter
function lobby/cleartags
# 广播“返回了大厅”（每个返回玩家各触发一次，与原 execute as @a[tag=NEWENTER1] 等价）
tellraw @a ["§a§l[MESSAGE] §7",{"selector":"@s","color":"yellow"},"§b 返回了大厅。"]
scoreboard players reset @s hub
scoreboard players reset @s globle.game
effect clear @s
stopsound @s record
stopsound @s voice
tellraw @s ["\n§a  您可以随时使用 §6/trigger hub §a返回大厅。\n  §a全局音乐可以通过§6游戏设置 - ",{translate:"options.sounds",color:gold,fallback:"声音设置"},{text:" - ",color:gold},{translate:"soundCategory.voice",color:gold,fallback:"玩家语音"},"§a调节声音大小\n",{nbt:"hub_msg.tellraw",storage:"statics:settings",interpret:true}]
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
effect clear @s
execute in overworld run tp @s 188 124 32 0 0
effect clear @s
title @s actionbar [{nbt:"hub_msg.actionbar",storage:"statics:settings",interpret:true}]
gamemode adventure @s
clear @s
function lobby/oneword
