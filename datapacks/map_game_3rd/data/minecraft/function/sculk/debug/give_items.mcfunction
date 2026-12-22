##
## 幽匿潜行：调试给予全部补给道具
## 用法：/execute as <玩家> run function sculk/debug/give_items
##
give @s minecraft:snowball 4
give @s minecraft:ice_ball 4
give @s minecraft:paper[item_model="minecraft:fire_charge",item_name="§6火焰弹",lore=["§7右键投掷：仅击退与制造声源"],custom_data={sculk_fire_charge:1b},consumable={consume_seconds:0.1,animation:"spear",has_consume_particles:false,sound:"item.firecharge.use"},use_cooldown={seconds:1,cooldown_group:"sculk:fire_charge"}] 1
give @s minecraft:wind_charge 1
give @s minecraft:iron_sword[item_name="§c反击铁剑",lore=["§7可用于反击僵尸与监守者"],unbreakable={},enchantments={sharpness:2},custom_data={sculk_weapon:1b}] 1
tellraw @s ["§a[幽匿潜行调试] 已给予雪球×4、冰球×4、火焰弹×1、风弹×1、反击铁剑×1。"]
