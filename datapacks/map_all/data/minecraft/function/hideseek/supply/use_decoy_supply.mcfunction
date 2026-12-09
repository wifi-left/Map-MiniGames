##
## 躲猫猫：补给箱里的诱饵（consumable 已消耗 1 个）
## 一次性道具不再受诱饵冷却限制：先把冷却清零再走正常放置流程。
##
advancement revoke @s only hideseek/supply/decoy
scoreboard players set @s hide.cd.decoy 0
function hideseek/ab/decoy
