function ADVR.onLoad()
    pickup.name = "Infected heart"
    pickup.desc = "Gain a significant damage boost, but every three rooms take some damage"
    pickup.weight = 90
    pickup.maxAmount = 1
    pickup.tier = 2
    pickup.amountUses = -1
    pickup.price = 15
    pickup.spawnsIn = { relicPool.BOSS, relicPool.SECRET, relicPool.SHOP, relicPool.CHEST, relicPool.GOLDEN_CHEST,
        relicPool.PODEST }
    pickup.supportedInMultiplayer = true
end

function ADVR.onPickup()
    pickup.RegisterItem()

    local multiplier = 2.5
	if game.UsesFlailBombCombo then
		multiplier = 2
	elseif game.UsesTomeWandCombo then
		multiplier = 2.25
	end

	player.PrimaryDamage.RegisterMultiplier(pickup.id, multiplier)
	player.SecondaryDamage.RegisterMultiplier(pickup.id, multiplier)
    CountDown = 3
end

function ADVR.onRoomEntered()
    CountDown = CountDown - 1
    if CountDown == 0 then
        player.DoHit(player.networkObject, 1)
        CountDown = 3
    end
end
