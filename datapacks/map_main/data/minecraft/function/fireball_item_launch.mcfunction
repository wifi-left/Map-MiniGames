# 全局火球道具：consumable 食用完成后由进度 minecraft:fireball_item_use 触发（执行者 = 玩家）
advancement revoke @s only minecraft:fireball_item_use

# 用世界原点的 marker 记录玩家视线方向向量（沿用旧 snowtofire 的 marker 向量技巧）
execute as @s at @s in overworld positioned 0.0 0.0 0.0 run summon marker ^ ^ ^0.25 {Tags:["fireball.item.vec"]}
# 在玩家眼睛位置沿视线方向生成火球，保留旧全局火球参数
execute as @s at @s anchored eyes run summon fireball ^ ^ ^1 {Tags:["fireball.item.new"],ExplosionPower:1,acceleration_power:0.4d}
# Owner 设为玩家 UUID
data modify entity @e[tag=fireball.item.new,limit=1] Owner set from entity @s UUID
# 初始 Motion 取原点 marker 的 Pos（即视线方向 * 0.25）；跨维度时借用绑定实体读取主世界 marker
execute as @e[tag=fireball.item.new,limit=1] in overworld run data modify entity @s Motion set from entity @e[tag=fireball.item.vec,limit=1] Pos
# 清理临时标记
tag @e[tag=fireball.item.new] remove fireball.item.new
execute in overworld run kill @e[tag=fireball.item.vec]
