## 重置你宁愿 B 组的跳过投票状态
scoreboard players set total.skip.b.active board 0
scoreboard players set total.skip.b.support board 0
scoreboard players set total.skip.b.total board 0
scoreboard players set total.skip.b.oppose board 0
tag @a[tag=total.sel.b] remove total.skip.support
tag @a[tag=total.sel.b] remove total.skip.panel
data remove storage minecraft:temp total_skip.b.initiator
