advancement revoke @s from blaze/root
execute unless entity @s[team=blaze.team.a] unless entity @s[team=blaze.team.b] run return run tellraw @s ["\u00a7c你不应该能得到这个物品。"]
# 消耗 1 个后补充 1 个，保留剩余 1 个占位
give @s spectral_arrow[item_name={text:"贯穿矛",color:"aqua"},lore=[{text:"长按右键释放：沿视线发射高速贯穿弹（冷却 12 秒，可穿透敌人但会被方块阻挡）",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"bow",consume_seconds:0.4,has_consume_particles:false,sound:"block.anvil.land"},use_cooldown={seconds:12,cooldown_group:"blaze.dm.spear"},max_stack_size=2,custom_data={blaze:"job",blaze_dm_skill:"spear"}] 1
execute unless score @s blaze.dm.job matches 1.. run return 0
execute unless score blaze.state state matches 2..10 run return run tellraw @s ["\u00a7c当前阶段无法使用贯穿矛。"]
execute unless entity @s[gamemode=adventure] run return 0
scoreboard players set @s blaze.dm.cd.spear 12
function minecraft:blaze/dm/fire/spear_skill
execute at @s run playsound block.anvil.land player @a[distance=..10] ~ ~ ~ 1 1.5 1
execute at @s run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.03 12 normal
tellraw @s ["\u00a7a贯穿矛已释放。"]
