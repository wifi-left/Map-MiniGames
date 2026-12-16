## 计算各队占总格数 2601 的百分比，保留 1 位小数（千分比拆成整数与小数部分）
scoreboard players operation colorstorm.pct10.red board = colorstorm.area.red state
scoreboard players operation colorstorm.pct10.red board *= colorstorm.1000 board
scoreboard players operation colorstorm.pct10.red board /= colorstorm.2601 board
scoreboard players operation colorstorm.pct.red board = colorstorm.pct10.red board
scoreboard players operation colorstorm.pct.red board /= colorstorm.10 board
scoreboard players operation colorstorm.pctf.red board = colorstorm.pct10.red board
scoreboard players operation colorstorm.pctf.red board %= colorstorm.10 board

scoreboard players operation colorstorm.pct10.blue board = colorstorm.area.blue state
scoreboard players operation colorstorm.pct10.blue board *= colorstorm.1000 board
scoreboard players operation colorstorm.pct10.blue board /= colorstorm.2601 board
scoreboard players operation colorstorm.pct.blue board = colorstorm.pct10.blue board
scoreboard players operation colorstorm.pct.blue board /= colorstorm.10 board
scoreboard players operation colorstorm.pctf.blue board = colorstorm.pct10.blue board
scoreboard players operation colorstorm.pctf.blue board %= colorstorm.10 board

scoreboard players operation colorstorm.pct10.yellow board = colorstorm.area.yellow state
scoreboard players operation colorstorm.pct10.yellow board *= colorstorm.1000 board
scoreboard players operation colorstorm.pct10.yellow board /= colorstorm.2601 board
scoreboard players operation colorstorm.pct.yellow board = colorstorm.pct10.yellow board
scoreboard players operation colorstorm.pct.yellow board /= colorstorm.10 board
scoreboard players operation colorstorm.pctf.yellow board = colorstorm.pct10.yellow board
scoreboard players operation colorstorm.pctf.yellow board %= colorstorm.10 board

scoreboard players operation colorstorm.pct10.green board = colorstorm.area.green state
scoreboard players operation colorstorm.pct10.green board *= colorstorm.1000 board
scoreboard players operation colorstorm.pct10.green board /= colorstorm.2601 board
scoreboard players operation colorstorm.pct.green board = colorstorm.pct10.green board
scoreboard players operation colorstorm.pct.green board /= colorstorm.10 board
scoreboard players operation colorstorm.pctf.green board = colorstorm.pct10.green board
scoreboard players operation colorstorm.pctf.green board %= colorstorm.10 board

title @a[team=colorstorm,gamemode=adventure] actionbar [{"text":"剩余 ","color":"gray"},{"score":{"name":"colorstorm.time","objective":"board"},"color":"yellow"},{"text":"s  ","color":"gray"},{"text":"红 ","color":"red"},{"score":{"name":"colorstorm.pct.red","objective":"board"},"color":"red"},{"text":".","color":"red"},{"score":{"name":"colorstorm.pctf.red","objective":"board"},"color":"red"},{"text":"%  ","color":"gray"},{"text":"蓝 ","color":"blue"},{"score":{"name":"colorstorm.pct.blue","objective":"board"},"color":"blue"},{"text":".","color":"blue"},{"score":{"name":"colorstorm.pctf.blue","objective":"board"},"color":"blue"},{"text":"%  ","color":"gray"},{"text":"黄 ","color":"yellow"},{"score":{"name":"colorstorm.pct.yellow","objective":"board"},"color":"yellow"},{"text":".","color":"yellow"},{"score":{"name":"colorstorm.pctf.yellow","objective":"board"},"color":"yellow"},{"text":"%  ","color":"gray"},{"text":"绿 ","color":"green"},{"score":{"name":"colorstorm.pct.green","objective":"board"},"color":"green"},{"text":".","color":"green"},{"score":{"name":"colorstorm.pctf.green","objective":"board"},"color":"green"},{"text":"%","color":"gray"}]
