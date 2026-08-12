function ADVR.onLoad()
    pickup.name = "Dense Pinecone"
    pickup.desc = "Recieve an apple or take a full heart of damage"
    pickup.weight = 80
    pickup.maxAmount = 2
    pickup.amountUses = -1
    pickup.price = 5
    pickup.tier = 1
    pickup.spawnsIn = {relicPool.CHEST, relicPool.GOLDEN_CHEST }
    pickup.supportedInMultiplayer = true
    
end

function ADVR.onPickup()
    pickup.RegisterItem()
    if helperMethods.IsValidWithLuck(0, 1, .5) then
        game.SpawnObjectLocal(objects.ITEM_APPLE, game.playerController.rightHand.transform.position)
    else
        player.DoHit(player.networkObject, 2)
    end
end

