# 狙击兵：生命 18 / 护甲 0 / 移速 -5%，自动五连扇形高速弹
scoreboard players set blaze.buy.success board 0
execute at @s run playsound block.note_block.pling player @s ~ ~ ~ 1 2 1
scoreboard players set blaze.need board 50

execute if score @s blaze.coin >= blaze.need board run scoreboard players set blaze.buy.success board 1
execute if score blaze.buy.success board matches 1 run tellraw @s ["\u00a7a切换职业成功。\n\u00a7c金币 -",{score:{name:"blaze.need",objective:board},color:red}]
execute if score blaze.buy.success board matches 1 run scoreboard players operation @s blaze.coin -= blaze.need board
execute if score blaze.buy.success board matches 0 run tellraw @s ["\u00a7c切换职业失败！金币不足！"]
execute if score blaze.buy.success board matches 0 at @s run playsound entity.enderman.teleport player @s ~ ~ ~ 1 0 1
execute if score blaze.buy.success board matches 0 run return 0

clear @s *[custom_data~{blaze:"job"}]
scoreboard players set @s blaze.dm.job 3
scoreboard players set @s blaze.dm.auto 0
scoreboard players set @s blaze.dm.cd.ring 0
scoreboard players set @s blaze.dm.cd.spear 0
attribute @s minecraft:max_health base set 18
attribute @s minecraft:armor base set 0
attribute @s minecraft:movement_speed base set 0.095
effect give @s instant_health 2 25 true
give @s firework_star[item_name={text:"扩散环",color:"aqua"},lore=[{text:"长按右键释放：以自身为中心发射 24 发环形慢速弹（冷却 10 秒）",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"bow",consume_seconds:0.5,has_consume_particles:false,sound:"block.amethyst_cluster.place"},use_cooldown={seconds:10,cooldown_group:"blaze.dm.ring"},max_stack_size=2,custom_data={blaze:"job",blaze_dm_skill:"ring"}] 2
give @s spectral_arrow[item_name={text:"贯穿矛",color:"aqua"},lore=[{text:"长按右键释放：沿视线发射高速贯穿弹（冷却 12 秒，可穿透敌人但会被方块阻挡）",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"bow",consume_seconds:0.4,has_consume_particles:false,sound:"block.anvil.land"},use_cooldown={seconds:12,cooldown_group:"blaze.dm.spear"},max_stack_size=2,custom_data={blaze:"job",blaze_dm_skill:"spear"}] 2
