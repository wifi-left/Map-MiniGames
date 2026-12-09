##
## 躲猫猫：修补器（consumable 已消耗 1 个）——立即回复一次飞行冷却
## 做法：清掉旧飞行道具并重新发一个全新的
##
advancement revoke @s only hideseek/supply/repair
clear @s carrot_on_a_stick[custom_data~{fly_arrow:1}]
scoreboard players set @s hide.cd.fly 0
execute if entity @s[team=hide.play.ani] run item replace entity @s hotbar.8 with carrot_on_a_stick[unbreakable={},custom_data={fly_arrow:1},custom_name="\u00a7b冲刺飞行\u00a77 - 右键点击",use_cooldown={seconds:30,cooldown_group:"hide:fly.ani"},item_model="snowball"]
execute if entity @s[team=hide.play.hun] run item replace entity @s hotbar.8 with carrot_on_a_stick[unbreakable={},custom_data={fly_arrow:1},custom_name="\u00a7b冲刺飞行\u00a77 - 右键点击",use_cooldown={seconds:18,cooldown_group:"hide:fly.hun"},item_model="snowball"]
title @s actionbar [{"text":"修补器：飞行冷却已重置","color":"green"}]
playsound minecraft:block.anvil.use player @s ~ ~ ~ 1 1.4 1
