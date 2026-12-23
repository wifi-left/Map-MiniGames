# 在玩家前方生成一个靶子
execute at @s positioned ^ ^ ^4 run summon zombie ~ ~ ~ {Tags:["gun.target_dummy"],NoAI:1b,PersistenceRequired:1b,Silent:1b}
tellraw @s [{text:"已在面前生成枪械靶子。",color:"green"}]
return 1
