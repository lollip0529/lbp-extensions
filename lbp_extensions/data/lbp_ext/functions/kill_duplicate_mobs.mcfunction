tag @e[type=!player,type=!area_effect_cloud,type=!armor_stand,type=!item] add dup_check
execute as @e[tag=dup_check] at @s run function lbp_ext:process_dup_mob
kill @e[tag=is_duplicate]
