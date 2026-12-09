##
## 躲猫猫：按 hideseek.settings.map（1 庄园 / 2 洞窟 / 3 雪山）载入地图配置到
## storage hideseek:map（节点 / 出生点 / 补给箱 / 猎人点 / 安全点 / 收缩中心）
##
execute if score hideseek.settings.map board matches 1 run function hideseek/config/1
execute if score hideseek.settings.map board matches 2 run function hideseek/config/2
execute if score hideseek.settings.map board matches 3 run function hideseek/config/3
