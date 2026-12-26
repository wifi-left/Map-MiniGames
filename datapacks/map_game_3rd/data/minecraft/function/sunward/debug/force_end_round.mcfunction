## 阳光守卫战调试：强制结束当前回合（战斗阶段直接结算本轮；准备阶段置倒计时为 1 秒）
execute if score sunward.state state matches 3 run function minecraft:sunward/round/end
execute if score sunward.state state matches 2 run scoreboard players set sunward.time board 1
tellraw @s ["§a[调试] 已强制结束当前回合。"]
