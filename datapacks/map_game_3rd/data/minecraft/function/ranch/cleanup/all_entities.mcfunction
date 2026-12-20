##
## 兽圈争霸：清理全部游戏怪物（含捕获怪）、怪物队伍归属、掉落物与投射物
##
# 先清理怪物计分板项并移出怪物队伍，再击杀
execute in minecraft:overworld run scoreboard players reset @e[tag=ranch.mob] board
execute in minecraft:overworld run scoreboard players reset @e[tag=ranch.mob] ranch.t
execute in minecraft:overworld as @e[tag=ranch.mob] run team leave @s
execute in minecraft:overworld run kill @e[tag=ranch.mob]

# 兽圈区域掉落物与投射物（边界来自 ranch:config p1_bounds）
execute in minecraft:overworld run function minecraft:ranch/cleanup/kill_field_loose

# 竞技场掉落物与投射物（边界来自 ranch:config p2_bounds）
execute in minecraft:overworld run function minecraft:ranch/cleanup/kill_arena_loose

# 本游戏武器掉落物（任意位置）
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{ranch_weapon:1}}}}]
