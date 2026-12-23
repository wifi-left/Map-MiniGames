# 全自动枪械误走 consume_item：还原抵消消耗后走手动扣弹
execute in overworld run item replace entity @s weapon.mainhand from block 0 -64 0 container.0
function gun:fire/auto_once
return 1
