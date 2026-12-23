##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 5: 渐变 gradient(clone源行) | 原版纯 clone 地图预建渐变源行（每次生成重掷 2..18 行）
# 由 ../tools/color_floor_gen.py 生成，勿手改
# 5 号原版行为：地板来自地图 x36..75 预建渐变源行 clone（y=2..18 共 17 行）
# 不再叠斜切、不参与形状难度阶段；源行编号每次生成重掷，只有颜色每秒重掷
fill -7 17 75 32 17 114 air

# 源行编号由 reroll 每回合掷一次；colorstartran 每次生成也会再重掷一次
execute unless data storage minecraft:temp random_value run execute store result storage minecraft:temp random_value int 1 run random value 2..18
function color/ran_fill/5_place with storage minecraft:temp

# 原版行为：取一次随机色，替换源行里的 diamond_block 占位（随后也用于补洞）
function color/rancolor
execute positioned -52 35 61 run function minecraft:color/ran_fill/3_whichblock
data merge storage minecraft:temp {x1:-7,x2:32,y1:17,y2:17,z1:75,z2:114,replace_block:"diamond_block"}
function color/ran_fill/5_place_block with storage minecraft:temp

# 补洞：源行若缺格会留下 air；用刚才 $(block) 把 36x36 内的 air 补齐
function color/ran_fill/patch_holes with storage minecraft:temp

# 目标色：随机采样一个真实地板格（范围 17 保证落在已铺满区内）
summon marker 13.00 18 95.00 {Tags:["color.tmp"]}
spreadplayers 12.50 94.50 0 17 under 20 false @e[tag=color.tmp]
execute as @e[tag=color.tmp] at @s run clone ~ ~-1 ~ ~ ~-1 ~ -52 35 64 strict
kill @e[tag=color.tmp]
