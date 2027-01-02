##
## 宝石大劫案：每秒逻辑
##
## 开局由 /function gemheist/trystart 手动触发

## 全程抗性 25（2 秒，每秒刷新），避免被环境/其它伤害杀死
effect give @a[team=gemheist.red] minecraft:resistance 2 125 true
effect give @a[team=gemheist.blue] minecraft:resistance 2 125 true
effect give @a[team=gemheist.yellow] minecraft:resistance 2 125 true
effect give @a[team=gemheist.green] minecraft:resistance 2 125 true
effect give @a[team=gemheist.wait] minecraft:resistance 2 125 true

## 准备倒计时（10 秒）
execute if score gemheist.state state matches 2 run scoreboard players remove gemheist.time board 1
execute if score gemheist.state state matches 2 if score gemheist.time board matches 1.. as @a[team=gemheist.red] run function minecraft:gemheist/second/wait_hud
execute if score gemheist.state state matches 2 if score gemheist.time board matches 1.. as @a[team=gemheist.blue] run function minecraft:gemheist/second/wait_hud
execute if score gemheist.state state matches 2 if score gemheist.time board matches 1.. as @a[team=gemheist.yellow] run function minecraft:gemheist/second/wait_hud
execute if score gemheist.state state matches 2 if score gemheist.time board matches 1.. as @a[team=gemheist.green] run function minecraft:gemheist/second/wait_hud

## 对局中：5 分钟倒计时
execute if score gemheist.state state matches 3..99 run scoreboard players remove gemheist.time board 1
execute if score gemheist.state state matches 3..99 if score gemheist.time board matches ..0 run function minecraft:gemheist/over/over

## 对局中：中央刷新（每 15 秒 1 颗，最多 3 颗）
execute if score gemheist.state state matches 3..99 run scoreboard players remove gemheist.spawn.t board 1
execute if score gemheist.state state matches 3..99 if score gemheist.spawn.t board matches ..0 run function minecraft:gemheist/gem/spawn_center_try
execute if score gemheist.state state matches 3..99 if score gemheist.spawn.t board matches ..0 run scoreboard players set gemheist.spawn.t board 15

## 对局中：全员离场/时间到检查、刷新与 HUD
execute if score gemheist.state state matches 2..99 run function minecraft:gemheist/testfor_over
execute if score gemheist.state state matches 3..99 run function minecraft:gemheist/rules/update_counts
execute if score gemheist.state state matches 3..99 run function minecraft:gemheist/display

## 倒计时到点（放在最后，避免切入 state3 后同一秒立刻再扣计时）
execute if score gemheist.state state matches 2 if score gemheist.time board matches ..0 run function minecraft:gemheist/true_start
