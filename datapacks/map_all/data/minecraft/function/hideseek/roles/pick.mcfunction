##
## 躲猫猫：逐个随机挑猎人（直到 hide.needhun 归零）
##
execute if score hide.needhun board matches 1.. run team join hide.play.hun @a[team=hide.wait,gamemode=adventure,limit=1,sort=random]
execute if score hide.needhun board matches 1.. run scoreboard players remove hide.needhun board 1
execute if score hide.needhun board matches 1.. run function hideseek/roles/pick
