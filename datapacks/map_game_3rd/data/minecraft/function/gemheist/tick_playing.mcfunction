## 清理本 tick 临时标签（仅 4 个 play 队伍）
tag @a[team=gemheist.red] remove gemheist.clicker
tag @a[team=gemheist.blue] remove gemheist.clicker
tag @a[team=gemheist.yellow] remove gemheist.clicker
tag @a[team=gemheist.green] remove gemheist.clicker
tag @a[team=gemheist.red] remove gemheist.pick.ok
tag @a[team=gemheist.blue] remove gemheist.pick.ok
tag @a[team=gemheist.yellow] remove gemheist.pick.ok
tag @a[team=gemheist.green] remove gemheist.pick.ok
tag @a[team=gemheist.red] remove gemheist.steal.ok
tag @a[team=gemheist.blue] remove gemheist.steal.ok
tag @a[team=gemheist.yellow] remove gemheist.steal.ok
tag @a[team=gemheist.green] remove gemheist.steal.ok

## 交互点击（中央宝石 / 敌方仓库槽位 / 地面宝石）
execute as @e[type=interaction,tag=gemheist.gem.center] at @s run function minecraft:gemheist/interact/center_click
execute as @e[type=interaction,tag=gemheist.vault] at @s run function minecraft:gemheist/interact/vault_click
execute as @e[type=interaction,tag=gemheist.gem.ground] at @s run function minecraft:gemheist/interact/ground_click

## 地面宝石年龄与 10 秒超时
execute as @e[type=interaction,tag=gemheist.gem.ground] run scoreboard players add @s board 1
execute as @e[type=interaction,tag=gemheist.gem.ground,scores={board=200..}] at @s run function minecraft:gemheist/gem/ground_timeout

## 赃物追踪：持有者离场/掉线后自动回收至原主队槽位
function minecraft:gemheist/gem/track_tick

## 偷取读条与玩家计时/重生
execute as @a[team=gemheist.red,tag=gemheist.channel,gamemode=adventure] at @s run function minecraft:gemheist/steal/channel_tick
execute as @a[team=gemheist.blue,tag=gemheist.channel,gamemode=adventure] at @s run function minecraft:gemheist/steal/channel_tick
execute as @a[team=gemheist.yellow,tag=gemheist.channel,gamemode=adventure] at @s run function minecraft:gemheist/steal/channel_tick
execute as @a[team=gemheist.green,tag=gemheist.channel,gamemode=adventure] at @s run function minecraft:gemheist/steal/channel_tick
function minecraft:gemheist/combat/timers

## 近战命中处理
function minecraft:gemheist/combat/melee_tick

## 进入自家 3×3 仓库区自动交付
execute as @a[tag=gemheist.carry,team=gemheist.red,gamemode=adventure] at @s if entity @s[x=672,y=-56,z=-292,dx=3,dy=4,dz=3] run function minecraft:gemheist/vault/deliver_red
execute as @a[tag=gemheist.carry,team=gemheist.blue,gamemode=adventure] at @s if entity @s[x=627,y=-56,z=-337,dx=3,dy=4,dz=3] run function minecraft:gemheist/vault/deliver_blue
execute as @a[tag=gemheist.carry,team=gemheist.yellow,gamemode=adventure] at @s if entity @s[x=717,y=-56,z=-337,dx=3,dy=4,dz=3] run function minecraft:gemheist/vault/deliver_yellow
execute as @a[tag=gemheist.carry,team=gemheist.green,gamemode=adventure] at @s if entity @s[x=672,y=-56,z=-382,dx=3,dy=4,dz=3] run function minecraft:gemheist/vault/deliver_green

## 武器 / 副手宝石 / 缓慢 / 清理掉落宝石
function minecraft:gemheist/items/ensure_tick

## 更新计数并检查 9 颗立即获胜
function minecraft:gemheist/rules/check_tick
