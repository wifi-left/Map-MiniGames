advancement revoke @s from blaze/root
execute unless entity @s[team=blaze.team.a] unless entity @s[team=blaze.team.b] run return run tellraw @s ["\u00a7c你不应该能得到这个物品。"]
# 消耗 1 个后补充 1 个，保留剩余 1 个占位
give @s firework_star[item_name={text:"扩散环",color:"aqua"},lore=[{text:"长按右键释放：以自身为中心发射 24 发环形慢速弹（冷却 10 秒）",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"bow",consume_seconds:0.5,has_consume_particles:false,sound:"block.amethyst_cluster.place"},use_cooldown={seconds:10,cooldown_group:"blaze.dm.ring"},max_stack_size=2,custom_data={blaze:"job",blaze_dm_skill:"ring"}] 1
execute unless score @s blaze.dm.job matches 1.. run return 0
execute unless score blaze.state state matches 2..10 run return run tellraw @s ["\u00a7c当前阶段无法使用扩散环。"]
execute unless entity @s[gamemode=adventure] run return 0
scoreboard players set @s blaze.dm.cd.ring 10
function minecraft:blaze/dm/fire/ring_skill
execute at @s run playsound block.amethyst_cluster.place player @a[distance=..10] ~ ~ ~ 1 1.2 1
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 0.3 0.3 0.02 16 normal
tellraw @s ["\u00a7a扩散环已释放。"]
