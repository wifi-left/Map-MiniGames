##
## 躲猫猫：躲藏者道具维持（伪装切换 / 诱饵 / 嘲讽 / 冲刺飞行）
##
execute unless entity @s[team=hide.play.ani] run return 0
execute unless items entity @s hotbar.0 carrot_on_a_stick[custom_data~{ani:1}] run item replace entity @s hotbar.0 with carrot_on_a_stick[unbreakable={},custom_data={ani:1},custom_name="\u00a7b伪装切换\u00a77 - 右键",use_cooldown={seconds:12,cooldown_group:"hide:disguise"},custom_model_data={floats:[22]}]
execute unless items entity @s hotbar.1 carrot_on_a_stick[custom_data~{ani:2}] run item replace entity @s hotbar.1 with carrot_on_a_stick[unbreakable={},custom_data={ani:2},custom_name="\u00a7b放置诱饵\u00a77 - 右键",use_cooldown={seconds:20,cooldown_group:"hide:decoy"},custom_model_data={floats:[23]}]
execute unless items entity @s hotbar.2 carrot_on_a_stick[custom_data~{ani:3}] run item replace entity @s hotbar.2 with carrot_on_a_stick[unbreakable={},custom_data={ani:3},custom_name="\u00a7c嘲讽\u00a77 - 右键（活过 3 秒 +3）",use_cooldown={seconds:30,cooldown_group:"hide:taunt"},item_model="bell"]
execute unless items entity @s hotbar.8 carrot_on_a_stick[custom_data~{fly_arrow:1}] run item replace entity @s hotbar.8 with carrot_on_a_stick[unbreakable={},custom_data={fly_arrow:1},custom_name="\u00a7b冲刺飞行\u00a77 - 右键点击",use_cooldown={seconds:30,cooldown_group:"hide:fly.ani"},item_model="snowball"]
