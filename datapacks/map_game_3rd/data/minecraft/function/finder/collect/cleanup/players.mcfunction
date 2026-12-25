##
## 采蜜大作战：清理参与者的本游戏物品、标签、计分与进度
##
clear @a *[custom_data~{finder_tool:1}]
clear @a[tag=finder.play] minecraft:honey_bottle
clear @a[tag=finder.play] minecraft:honeycomb
clear @a[tag=finder.play] minecraft:glass_bottle
clear @a[tag=finder.play] minecraft:shears
clear @a[team=finder] minecraft:honey_bottle
clear @a[team=finder] minecraft:honeycomb
clear @a[team=finder] minecraft:glass_bottle
clear @a[team=finder] minecraft:shears
tag @a remove finder.play
tag @a remove finder.dead
tag @a remove finder.clicker
tag @a remove finder.click.ok
tag @a remove finder.hit.atk
tag @a remove finder.hit.vic
tag @a remove finder.hit.choose
tag @a remove finder.rank.cur
tag @a remove finder.disp.done
tag @a remove finder.disp.pick
scoreboard players reset @a finder.score
scoreboard players reset @a finder.rank
scoreboard players reset @a finder.respawn
advancement revoke @a only finder/collect/harvest_bottle
advancement revoke @a only finder/collect/harvest_shears
advancement revoke @a only finder/collect/bee_sting
advancement revoke @a only finder/collect/pvp_hit
advancement revoke @a only finder/collect/pvp_hurt
