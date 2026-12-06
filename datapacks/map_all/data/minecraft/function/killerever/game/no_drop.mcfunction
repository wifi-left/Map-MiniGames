##
## 密室杀手：禁止主动丢弃道具（物品实体以 @s 执行）
## 普通游戏物品把 Owner 设为丢弃者，只有本人能拾取；锁定掉落（tag=killer.locked）不经过这里
##
data modify entity @s Owner set from entity @s Thrower
data merge entity @s {PickupDelay:0}
