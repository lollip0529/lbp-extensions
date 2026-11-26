execute store result score items chest_menu run clear @s #practice:chest_menu{menu:1} 0
execute if score items chest_menu matches 1.. run function practice:menu/on_click
