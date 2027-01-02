## 重置普通/桌游模式的跳过投票状态
scoreboard players set total.skip.active board 0
scoreboard players set total.skip.support board 0
scoreboard players set total.skip.total board 0
scoreboard players set total.skip.oppose board 0
tag @a[tag=!total.sel.a,tag=!total.sel.b] remove total.skip.support
tag @a[tag=!total.sel.a,tag=!total.sel.b] remove total.skip.panel
data remove storage minecraft:temp total_skip.single.initiator
