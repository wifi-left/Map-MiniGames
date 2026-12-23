# 命中结算：执行者=受击目标，位置=受击目标位置
# 定位攻击者标签只在本 tick 有效（供伤害归属与命中音效位置使用）
scoreboard players set #gun.hit.shooter temp 0
execute store result score #gun.hit.shooter temp run data get storage gun:hit params.shooter_id
tag @a remove gun.hit.attacker
execute as @a if score @s park.uuid = #gun.hit.shooter temp run tag @s add gun.hit.attacker
# 穿透档记录本弹丸命中，避免多步重复命中（直线/散射/瞬时命中即移除，无需记录）
execute if data storage gun:hit params{profile:"pierce"} if score #gun.id temp matches 1.. run scoreboard players operation @s gun.hitid = #gun.id temp
# 基础伤害（可通过 basic_damage:false 关闭；迁移玩法由命中钩子自行结算原伤害类型与归属）
execute unless data storage gun:hit params{basic_damage:0b} run function gun:hit/damage
# 命中效果档
execute if data storage gun:hit params{hit_effect:"anesthetic"} run function gun:hit/effect_anesthetic
execute if data storage gun:hit params{hit_effect:"mazui"} run function gun:hit/effect_anesthetic
# 通用命中反馈（粒子/音效；迁移玩法可用 feedback:false 关闭后由钩子还原旧反馈）
execute unless data storage gun:hit params{feedback:0b} run function gun:hit/feedback
# 可选命中钩子：未配置或为空时不调用 macro
execute unless data storage gun:hit params{hit_hook:""} run function gun:hit/invoke_hook with storage gun:hit params
tag @a remove gun.hit.attacker
return 1
