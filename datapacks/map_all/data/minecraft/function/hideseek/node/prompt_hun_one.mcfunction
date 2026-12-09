##
## 躲猫猫：猎人节点提示（只有已点亮的节点才显示拆除进度）
##
$execute if score hide.l$(id) board matches 1 positioned $(x) $(y) $(z) as @a[team=hide.play.hun,gamemode=adventure,distance=..2] run function hideseek/node/prompt_hun_msg {id:$(id)}
