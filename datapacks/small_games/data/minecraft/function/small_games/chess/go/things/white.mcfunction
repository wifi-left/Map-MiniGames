##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
clear @a[tag=chess.white]
give @a[tag=chess.white,team=chestgame] minecraft:ghast_spawn_egg[entity_data={id:"minecraft:marker",Tags:["chess.put.white"]},can_place_on=[{blocks:['glass']}],custom_data={hideFlags:63,chess_go:1},custom_name="\u00a7a落子（白）",attribute_modifiers=[{id:"reach",amount:20,operation:"add_value",type:"block_interaction_range",display:{type:"override",value:{text:"长臂猿",color:gray}}}]] 1
give @a[tag=chess.white,team=chestgame] minecraft:chicken_spawn_egg[entity_data={id:"minecraft:marker",Tags:["chess.go.pass.white"]},can_place_on=[{blocks:['oak_leaves']}],custom_data={hideFlags:63,chess_go:1},custom_name="\u00a7e停一手",attribute_modifiers=[{id:"reach",amount:20,operation:"add_value",type:"block_interaction_range",display:{type:"override",value:{text:"长臂猿",color:gray}}}]] 1
give @a[tag=chess.white,team=chestgame] minecraft:paper[item_model="minecraft:white_banner",custom_name="\u00a7c认输 \u00a77- 长按使用",max_stack_size=1,consumable={consume_seconds:1,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={chess_go:1}] 1
