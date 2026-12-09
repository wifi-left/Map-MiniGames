##
## 躲猫猫：领取补给（以玩家为 @s 执行）
## 一次性道具统一用 paper + consumable，由进度 hideseek:supply/* 检测使用
##
scoreboard players operation @s hide.sup = hide.supstage board
execute store result score hide.roll board run random value 1..100
execute if score hide.roll board matches 1..28 run give @s paper[max_stack_size=1,consumable={consume_seconds:0.0f,animation:"none",sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:0b,on_consume_effects:[]},custom_data={hide_use:"speed"},custom_name="\u00a7b疾行雪花\u00a77 - 右键使用",item_model="minecraft:snowball",lore=[{text:"一次性道具",color:"dark_gray",italic:false}]]
execute if score hide.roll board matches 29..48 run give @s paper[max_stack_size=1,consumable={consume_seconds:0.0f,animation:"none",sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:0b,on_consume_effects:[]},custom_data={hide_use:"smoke"},custom_name="\u00a77烟雾\u00a77 - 右键使用",item_model="minecraft:gunpowder",lore=[{text:"一次性道具",color:"dark_gray",italic:false}]]
execute if score hide.roll board matches 49..53 run give @s splash_potion[potion_contents={custom_effects:[{id:"minecraft:slowness",duration:100,amplifier:1},{id:"minecraft:blindness",duration:100,amplifier:0}]},custom_name="\u00a7e眩晕药水"]
execute if score hide.roll board matches 54..55 run give @s paper[max_stack_size=1,consumable={consume_seconds:0.0f,animation:"none",sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:0b,on_consume_effects:[]},custom_data={hide_use:"track"},custom_name="\u00a7d追踪盘\u00a77 - 右键使用",item_model="minecraft:compass",lore=[{text:"一次性道具",color:"dark_gray",italic:false}]]
execute if score hide.roll board matches 56..68 run give @s paper[max_stack_size=1,consumable={consume_seconds:0.0f,animation:"none",sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:0b,on_consume_effects:[]},custom_data={hide_use:"repair"},custom_name="\u00a7a修补器\u00a77 - 右键使用",item_model="minecraft:amethyst_shard",lore=[{text:"一次性道具",color:"dark_gray",italic:false}]]
execute if score hide.roll board matches 69..78 run give @s paper[max_stack_size=1,consumable={consume_seconds:0.0f,animation:"none",sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:0b,on_consume_effects:[]},custom_data={hide_use:"radar"},custom_name="\u00a7c雷达\u00a77 - 右键使用",item_model="minecraft:spyglass",lore=[{text:"一次性道具",color:"dark_gray",italic:false}]]
execute if score hide.roll board matches 79..86 run give @s paper[max_stack_size=1,consumable={consume_seconds:0.0f,animation:"none",sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:0b,on_consume_effects:[]},custom_data={hide_use:"decoy"},custom_name="\u00a77诱饵\u00a77 - 右键使用",item_model="minecraft:oak_planks",lore=[{text:"一次性道具",color:"dark_gray",italic:false}]]
execute if score hide.roll board matches 87..98 run give @s stick[max_stack_size=1,enchantments={"minecraft:knockback":2},custom_data={hide_use:"knockback"},custom_name="\u00a7e击退棒",lore=[{text:"左键：击退目标（不造成倒地）",color:"gray",italic:false}]]
execute if score hide.roll board matches 99..100 run give @s paper[max_stack_size=1,consumable={consume_seconds:0.0f,animation:"none",sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:0b,on_consume_effects:[]},custom_data={hide_use:"reveal"},custom_name="\u00a7d全图高亮\u00a77 - 右键使用",item_model="minecraft:ender_eye",lore=[{text:"高亮敌方全队 2 秒",color:"gray",italic:false}]]
playsound minecraft:block.chest.open player @s ~ ~ ~ 1 1 1
tellraw @s [{"text":"[躲猫猫] 本阶段补给已领取（贡献 +1）",color:"gray"}]
function hideseek/cp/add {n:1}
