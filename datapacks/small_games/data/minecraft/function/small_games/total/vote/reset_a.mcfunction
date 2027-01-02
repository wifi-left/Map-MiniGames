## 重置你宁愿 A 组的跳过投票状态
scoreboard players set total.skip.a.active board 0
scoreboard players set total.skip.a.support board 0
scoreboard players set total.skip.a.total board 0
scoreboard players set total.skip.a.oppose board 0
tag @a[tag=total.sel.a] remove total.skip.support
tag @a[tag=total.sel.a] remove total.skip.panel
data remove storage minecraft:temp total_skip.a.initiator
