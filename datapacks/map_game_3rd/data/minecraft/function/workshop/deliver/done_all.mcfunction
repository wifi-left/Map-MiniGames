##
## 工坊大师：已完成全部订单时对交付台右键的提示（不消耗物品）
##
scoreboard players set @s workshop.cd 5
tellraw @s ["§e你已完成全部订单！请保留完成数，等待本波结束。"]
playsound entity.villager.yes player @s ~ ~ ~ 1 1 1
