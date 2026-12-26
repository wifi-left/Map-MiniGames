## 阳光守卫战调试：强制整场结算（立即进入 over/over，后续 5 秒回大厅）
execute unless score sunward.state state matches 100 run function minecraft:sunward/over/over
tellraw @s ["§a[调试] 已触发整场结算。"]
