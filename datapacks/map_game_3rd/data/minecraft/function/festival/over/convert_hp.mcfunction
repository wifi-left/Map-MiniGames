##
## 节日游戏：元旦·烟花大战 结算用——把原版 Health 读入 number 供排名排序（执行者为存活玩家）
## 每枪固定扣 5 点、无其他扣血来源，Health 恒为整数点（20/15/10/5）
##
execute store result score @s number run data get entity @s Health
