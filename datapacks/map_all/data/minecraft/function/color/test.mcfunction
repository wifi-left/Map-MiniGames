##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 调试入口：指定地板类型，直接生成一次地板（1..18），用于逐个类型验收
# 用法：/function minecraft:color/test {type:18}
# 同一类型内部还有随机变体，多跑几次能看到不同变体；5/18 无形状变体
# 形状阶段调试：先 /scoreboard players set color.round tick 10（换尺寸）或 15（换形状），再调本函数
# 难度权重调试：权重在 summon 里按当前 color.tt tick 抽取，test 直接指定类型、不走权重
$scoreboard players set color.rantype board $(type)
function minecraft:color/ran_fill/reroll
function minecraft:color/colorstartran
