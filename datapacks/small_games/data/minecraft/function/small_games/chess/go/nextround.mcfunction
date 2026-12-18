##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
clear @a[team=chestgame]
scoreboard players set chess.countdown board 90
scoreboard players add chess.turn board 1
execute if score chess.turn board matches 3.. run scoreboard players set chess.turn board 1

execute if score chess.turn board matches 1 run function small_games/chess/go/turn/black
execute if score chess.turn board matches 2 run function small_games/chess/go/turn/white
execute if score chess.turn board matches 1 run give @a[tag=chess.white,team=chestgame,gamemode=adventure] minecraft:paper[item_model="minecraft:white_banner",custom_name="\u00a7c认输 \u00a77- 长按使用",max_stack_size=1,consumable={consume_seconds:1,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={chess_go:1}] 1
execute if score chess.turn board matches 2 run give @a[tag=chess.black,team=chestgame,gamemode=adventure] minecraft:paper[item_model="minecraft:white_banner",custom_name="\u00a7c认输 \u00a77- 长按使用",max_stack_size=1,consumable={consume_seconds:1,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={chess_go:1}] 1
