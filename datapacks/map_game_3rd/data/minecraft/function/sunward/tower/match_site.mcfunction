##
## 阳光守卫战：匹配塔位编号（执行者 = 装置 marker @s；#sunward.click.idx temp 为目标编号）
##
execute store result score #sunward.d.site temp run data get entity @s data.sunward.site
execute if score #sunward.d.site temp = #sunward.click.idx temp run tag @s add sunward.dev.sel
