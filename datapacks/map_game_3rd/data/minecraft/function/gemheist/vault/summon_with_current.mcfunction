$execute positioned $(x) $(y) $(z) run summon minecraft:item_display ~ ~0.5 ~ {Tags:["gemheist.gem","gemheist.vault","gemheist.vault.$(team)","gemheist.slot.$(code)"],item:{id:"minecraft:diamond",count:1},item_display:"fixed",billboard:"vertical",Glowing:1b,brightness:{sky:15,block:15}}
$summon minecraft:interaction $(x) $(y) $(z) {width:1,height:1,Tags:["gemheist.gem","gemheist.vault","gemheist.vault.$(team)","gemheist.slot.$(code)"],response:true}
$scoreboard players set @e[type=interaction,tag=gemheist.slot.$(code),limit=1] gemheist.code $(code)
