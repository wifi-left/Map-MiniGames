# 参数：x / y / z / slot / team / name / color
# 用带 lodestone_tracker 的指南针替换主手/副手那一份，指针会指向目标方块坐标
$item replace entity @s $(slot) with compass[max_stack_size=1,lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;$(x),$(y),$(z)]},tracked:0b},custom_name=[{text:"追踪指南针",color:"aqua",italic:false},{text:" - 追踪",color:"gray",italic:false},{text:"$(name)",color:"$(color)",italic:false},{text:"中",color:"gray",italic:false}],lore=["§7拿在手上时，行动栏显示最近的$(name)玩家的距离、名称与队伍"],custom_data={bw_track:"$(team)",bw_track_item:1b}] 1
