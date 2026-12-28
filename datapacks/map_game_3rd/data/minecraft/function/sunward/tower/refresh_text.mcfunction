##
## 阳光守卫战：刷新装置名称/等级/生命的 text_display（执行者 = 装置 marker @s）
##
execute store result storage sunward:tmp text.idx int 1 run data get entity @s data.sunward.site
execute store result storage sunward:tmp text.lv int 1 run data get entity @s data.sunward.lvl
execute store result storage sunward:tmp text.hp int 1 run data get entity @s data.sunward.hp
execute store result storage sunward:tmp text.maxhp int 1 run data get entity @s data.sunward.maxhp
data modify storage sunward:tmp text.color set value "white"
data modify storage sunward:tmp text.name set value "装置"
execute store result score #sunward.d.dtype temp run data get entity @s data.sunward.dtype
execute if score #sunward.d.dtype temp matches 1 run data modify storage sunward:tmp text.name set value "产能装置"
execute if score #sunward.d.dtype temp matches 1 run data modify storage sunward:tmp text.color set value "yellow"
execute if score #sunward.d.dtype temp matches 2 run data modify storage sunward:tmp text.name set value "单体射手"
execute if score #sunward.d.dtype temp matches 2 run data modify storage sunward:tmp text.color set value "red"
execute if score #sunward.d.dtype temp matches 3 run data modify storage sunward:tmp text.name set value "寒冰减速"
execute if score #sunward.d.dtype temp matches 3 run data modify storage sunward:tmp text.color set value "aqua"
execute if score #sunward.d.dtype temp matches 4 run data modify storage sunward:tmp text.name set value "屏障"
execute if score #sunward.d.dtype temp matches 4 run data modify storage sunward:tmp text.color set value "white"
execute if score #sunward.d.dtype temp matches 5 run data modify storage sunward:tmp text.name set value "地雷爆破"
execute if score #sunward.d.dtype temp matches 5 run data modify storage sunward:tmp text.color set value "dark_red"
execute if score #sunward.d.dtype temp matches 6 run data modify storage sunward:tmp text.name set value "修复装置"
execute if score #sunward.d.dtype temp matches 6 run data modify storage sunward:tmp text.color set value "green"
execute if score #sunward.d.dtype temp matches 7 run data modify storage sunward:tmp text.name set value "穿透射手"
execute if score #sunward.d.dtype temp matches 7 run data modify storage sunward:tmp text.color set value "light_purple"
execute if score #sunward.d.dtype temp matches 8 run data modify storage sunward:tmp text.name set value "范围溅射"
execute if score #sunward.d.dtype temp matches 8 run data modify storage sunward:tmp text.color set value "gold"
execute if score #sunward.d.dtype temp matches 9 run data modify storage sunward:tmp text.name set value "破甲塔"
execute if score #sunward.d.dtype temp matches 9 run data modify storage sunward:tmp text.color set value "light_purple"
execute if score #sunward.d.dtype temp matches 10 run data modify storage sunward:tmp text.name set value "眩晕塔"
execute if score #sunward.d.dtype temp matches 10 run data modify storage sunward:tmp text.color set value "yellow"
execute if score #sunward.d.dtype temp matches 11 run data modify storage sunward:tmp text.name set value "毒雾塔"
execute if score #sunward.d.dtype temp matches 11 run data modify storage sunward:tmp text.color set value "green"
execute if score #sunward.d.dtype temp matches 12 run data modify storage sunward:tmp text.name set value "连锁闪电塔"
execute if score #sunward.d.dtype temp matches 12 run data modify storage sunward:tmp text.color set value "aqua"
execute if score #sunward.d.dtype temp matches 13 run data modify storage sunward:tmp text.name set value "霜冻领域塔"
execute if score #sunward.d.dtype temp matches 13 run data modify storage sunward:tmp text.color set value "blue"
execute if score #sunward.d.dtype temp matches 14 run data modify storage sunward:tmp text.name set value "增幅塔"
execute if score #sunward.d.dtype temp matches 14 run data modify storage sunward:tmp text.color set value "gold"
execute if score #sunward.d.dtype temp matches 15 run data modify storage sunward:tmp text.name set value "阳光金库塔"
execute if score #sunward.d.dtype temp matches 15 run data modify storage sunward:tmp text.color set value "gold"
execute if score #sunward.d.dtype temp matches 16 run data modify storage sunward:tmp text.name set value "群体修复塔"
execute if score #sunward.d.dtype temp matches 16 run data modify storage sunward:tmp text.color set value "dark_green"
execute if score #sunward.d.dtype temp matches 17 run data modify storage sunward:tmp text.name set value "泰坦炮塔"
execute if score #sunward.d.dtype temp matches 17 run data modify storage sunward:tmp text.color set value "dark_red"
execute if score #sunward.d.dtype temp matches 18 run data modify storage sunward:tmp text.name set value "天罚塔"
execute if score #sunward.d.dtype temp matches 18 run data modify storage sunward:tmp text.color set value "red"
function minecraft:sunward/macro/dev_text with storage sunward:tmp text
