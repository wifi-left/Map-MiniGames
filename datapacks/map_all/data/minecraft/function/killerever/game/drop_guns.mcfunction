##
## 密室杀手：淘汰前把死者身上的枪全部掉在原地
##
execute store result score killer.tmp.guns temp run clear @s carrot_on_a_stick[custom_data~{killer_item:"gun"}] 0
execute if score killer.tmp.guns temp matches 1.. run function minecraft:killerever/game/drop_one_gun
