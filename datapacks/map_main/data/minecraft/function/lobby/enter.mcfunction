##
## 新加入游戏（含断线重连与大厅进图，以玩家为执行体调用）
## 调用点：map_main 的 lobby/lobby_enter（leave≥1 与 survival+主世界玩家统一打 NEWENTER 标记后调用）
## 正常结束保留 NEWENTER 标记，由调用方完成全局操作后统一移除；提前 return 时自行移除标记
##

# ==================== 断线重连（仅 leave≥1） ====================
# 先记录本次调用是否来自断线重连（lobby/rejoin 内部会重置 leave）
execute in overworld run tp @s 188 124 32 0 0
gamemode adventure @s

execute if score @s leave matches 1.. run scoreboard players set #lobby.enter.leave temp 1
execute unless score @s leave matches 1.. run scoreboard players set #lobby.enter.leave temp 0
# 重连成功：移除标记并结束，不再执行大厅进图步骤
execute if score #lobby.enter.leave temp matches 1 if function minecraft:lobby/rejoin run return run tag @s remove NEWENTER
execute if score #lobby.enter.leave temp matches 1 run gamemode survival @s
execute if score #lobby.enter.leave temp matches 1 run function minecraft:team/api/clear_invites_self
execute if score #lobby.enter.leave temp matches 1 run scoreboard players reset @s leave

# ==================== 大厅进图 ====================
team join lobby @s
function minecraft:team/api/on_lobby_enter
clear @s
tag @s add map.old
function lobby/cleartags
title @s title [{nbt:"entry_msg.title",storage:"statics:settings",interpret:true,color:gold}]
title @s subtitle [{nbt:"entry_msg.subtitle",storage:"statics:settings",interpret:true,color:white}]
title @s actionbar [{nbt:"entry_msg.actionbar",storage:"statics:settings",interpret:true,color:white}]
tellraw @s ["\n§b  下载资源包：",{"text":"§d§n[Gitea](推荐)","underlined":true,"click_event":{"action":"open_url","url":"https://gitea.com/wifi-left/Map-MiniGames/raw/branch/master/resourcepack/MiniGameRes.zip"}}," ",{"underlined":true,"text":"§e§n[GitHub](备用)","click_event":{"action":"open_url","url":"https://github.com/wifi-left/Map-MiniGames/raw/master/resourcepack/MiniGameRes.zip"}},"\n\n§a  您可以随时使用 §6/trigger hub §a返回大厅。\n  §a全局音乐可以通过§6游戏设置 - ",{translate:"options.sounds",color:gold,fallback:"声音设置"}," - ",{translate:"soundCategory.voice",color:gold,fallback:"玩家语音"},"§a调节声音大小\n  §e部分游戏支持使用 §6/trigger rejoin§e 重新加入退出的游戏！\n",{nbt:"entry_msg.tellraw",storage:"statics:settings",color:aqua,interpret:true}]
execute unless score @s park.uuid matches 0.. run function minecraft:actions/getuuid

effect clear @s
stopsound @s record
stopsound @s voice

# 派对模式自动加入：移除标记并结束（跳过后续清理与提示）
execute if score game.partymode board matches 1 run tag @s remove NEWENTER
execute if score game.partymode board matches 1 run function small_games/total/join_from_lobby
execute if score game.partymode board matches 1 run return 0