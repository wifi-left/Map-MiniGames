$execute positioned $(x) $(y) $(z) as @a[team=hide.play.hun,gamemode=adventure,distance=..3,sort=nearest,limit=1] run function hideseek/cp/add {n:3}
$execute positioned $(x) $(y) $(z) run tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"一个亮起的节点被猎人拆除！",color:"red"}]
