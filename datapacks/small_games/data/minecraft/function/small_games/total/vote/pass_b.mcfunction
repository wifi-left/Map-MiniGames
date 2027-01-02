## b：全员支持 → 广播通过并跳过当前游戏
tellraw @a[tag=play.total,tag=total.sel.b,tag=!GLOBAL.SPEC] [{"text":"\n","color":"dark_gray","bold":false},{"text":"全员同意！","color":"green","bold":true},{"text":" 即将跳过当前游戏：","color":"yellow","bold":false},{"text":"B组 · ","color":"blue","bold":false},{"nbt":"total_game_wur.b.name","storage":"minecraft:temp","color":"light_purple","bold":false,"interpret":true},{"text":"\n","color":"dark_gray","bold":false}]
function minecraft:small_games/total/vote/reset_b
function minecraft:small_games/total/vote/skip_b
