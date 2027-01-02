##
## 采蜜大作战：清理本游戏玩家的物品、标签、计分与进度
## 仅清理 team=finder 的玩家，不触碰已被跳到 play.total 队伍的玩家
##
clear @a[team=finder] *[custom_data~{finder_tool:1}]
clear @a[team=finder] minecraft:honey_bottle
clear @a[team=finder] minecraft:honeycomb
clear @a[team=finder] minecraft:glass_bottle
clear @a[team=finder] minecraft:shears
tag @a[team=finder] remove finder.dead
tag @a[team=finder] remove finder.clicker
tag @a[team=finder] remove finder.click.ok
tag @a[team=finder] remove finder.hit.atk
tag @a[team=finder] remove finder.hit.vic
tag @a[team=finder] remove finder.hit.choose
tag @a[team=finder] remove finder.rank.cur
tag @a[team=finder] remove finder.disp.done
tag @a[team=finder] remove finder.disp.pick
scoreboard players reset @a[team=finder] finder.score
scoreboard players reset @a[team=finder] finder.rank
scoreboard players reset @a[team=finder] finder.respawn
advancement revoke @a[team=finder] only finder/collect/harvest_bottle
advancement revoke @a[team=finder] only finder/collect/harvest_shears
advancement revoke @a[team=finder] only finder/collect/bee_sting
advancement revoke @a[team=finder] only finder/collect/pvp_hit
advancement revoke @a[team=finder] only finder/collect/pvp_hurt
