scoreboard players set #need_gloot practice 0
execute if score rerun_terrain settings matches 0 if score #save_step practice matches -1..6 run function lbp_ext:fast/save/flush
function lbp_ext:fast/cancel_pending

execute if score #ever_shuffled lbp_info matches 1 run function lbp_ext:info/restore

schedule clear practice:_start/run_tick
schedule clear practice:_start/wait_for_movement/_standard/wait
schedule clear practice:_start/clear_forceload

# Clean up all item entities from the failed run before loading the terrain structure (except saved items)
kill @e[type=item, tag=!saved_item]

function practice:_start/wait_for_movement/_warp/stop_warping
schedule clear practice:_start/wait_for_movement/_warp/reset_check

difficulty easy

function practice:_start/silent_gamemode/adventure

team join no_collison @a
team join no_collison @e[type=!player,type=!area_effect_cloud,type=!armor_stand,type=!item]

effect give @a fire_resistance 1000000 0 true
effect give @a jump_boost 1 255 true

execute as @a run attribute @s generic.knockback_resistance base set 1

execute unless score #has_state_inventory practice matches 1 as @a run function loadout:apply
execute if score #has_state_inventory practice matches 1 as @a run function lbp_ext:apply_state_inventory

scoreboard players reset @a damage_taken

function timer:stop
function timer:reset
function timer:display/hide

scoreboard objectives setdisplay sidebar

scoreboard players set total_barters practice.barters 0
scoreboard players set barter_count current_barter 0

tag @e[type=!#practice:clear_exception_filter] add removal_filter
execute as @e[tag=removal_filter] at @s run tp @s ~ -100 ~
execute as @e[tag=removal_filter] run data merge entity @s {Health:0.0f, DeathLootTable:"minecraft:empty", Silent:1}
kill @e[tag=removal_filter]

scoreboard players set #inpl practice 0
execute if score terrain settings matches 1 if score rerun_terrain settings matches 1 if score cur_bastion_no_t practice = bastion_type bastion.temp if score cur_rotation_no_t practice = bastion_rotation bastion.temp if score cur_floor_no_t practice = practice_floor settings run scoreboard players set #inpl practice 1
execute if score terrain settings matches 1 if score rerun_terrain settings matches 1 if score #inpl practice matches 0 positioned 0 128 0 run function practice:_start/terrain/clear_bastion
execute if score terrain settings matches 1 if score rerun_terrain settings matches 1 if score #inpl practice matches 1 positioned 0 128 0 run function lbp_ext:fast/inpl/clean

execute if score terrain settings matches 1 if score rerun_terrain settings matches 1 if score #inpl practice matches 0 positioned 0 127 0 run function practice:_start/terrain/place_floor

execute if score rerun_terrain settings matches 0 run gamerule doMobLoot false
execute if score rerun_terrain settings matches 0 run gamerule doTileDrops false
execute if score rerun_terrain settings matches 0 run kill @e[type=area_effect_cloud, tag=bastion_chest]
execute if score rerun_terrain settings matches 0 run kill @e[type=area_effect_cloud, tag=lava_fix_bridge]
execute if score rerun_terrain settings matches 0 at @e[type=area_effect_cloud, tag=chunk_aligned, limit=1] run function practice:_start/terrain/load
execute if score rerun_terrain settings matches 0 if score #saved_boxes lbp_info matches 1 run scoreboard players set #boxed lbp_info 1
execute if score rerun_terrain settings matches 0 if score #saved_boxes lbp_info matches 0 run scoreboard players set #boxed lbp_info 0
execute if score rerun_terrain settings matches 0 run function bastionbuilder:internal/post_place

execute if score stables_guarantee_good_gap bastion.settings matches 0 if score rerun_terrain settings matches 1 run function practice:_start/stables_gap_override
execute if score stables_guarantee_triple bastion.settings matches 1 if score rerun_terrain settings matches 1 run function practice:_start/stables_rampart_override
execute if score bridge_guarantee_triple bastion.settings matches 1 if score rerun_terrain settings matches 1 run function practice:_start/bridge_override

execute if score rerun_terrain settings matches 1 at @e[type=area_effect_cloud, tag=chunk_aligned, limit=1] run function bastionbuilder:regenerate
scoreboard players set #inpl practice 0

execute if score stables_guarantee_good_gap bastion.settings matches 0 if score rerun_terrain settings matches 1 run function practice:_start/stables_gap_restore
execute if score stables_guarantee_triple bastion.settings matches 1 if score rerun_terrain settings matches 1 run function practice:_start/stables_rampart_restore
execute if score bridge_guarantee_triple bastion.settings matches 1 if score rerun_terrain settings matches 1 run function practice:_start/bridge_restore

execute if score rerun_terrain settings matches 0 run function lbp_ext:kill_duplicate_mobs




# Reroll chests for ranked loot if the option is enabled
execute if score guarantee_loot bastion.settings matches 1 run function lbp_ext:guarantee_loot/run

# Teleport the player to the selected spawnpoint
tp @s @e[type=area_effect_cloud, tag=selected_spawnpoint, limit=1]
execute at @e[type=area_effect_cloud, tag=selected_spawnpoint, limit=1] run fill ~ ~ ~ ~ ~1 ~ air

# Reset movement detection
execute as @a run function practice:_start/movement_detection/set_home
scoreboard players reset @a jumps

# Clean up any items that spilled onto the ground during the terrain/structure block replacement (except saved items)
kill @e[type=item, tag=!saved_item]

execute if score has_carpet practice matches 0 run function practice:_start/wait_for_movement/standard
execute if score has_carpet practice matches 1 run function practice:_start/wait_for_movement/warp

function practice:soft_reset
scoreboard players set #reset_from_chat practice 0