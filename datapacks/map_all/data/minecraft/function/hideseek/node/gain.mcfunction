$scoreboard players set hide.p$(id) board 1
$scoreboard players add hide.n$(id) board 1
$execute if score hide.n$(id) board >= hide.need board run function hideseek/node/light {id:$(id),x:$(x),y:$(y),z:$(z)}
