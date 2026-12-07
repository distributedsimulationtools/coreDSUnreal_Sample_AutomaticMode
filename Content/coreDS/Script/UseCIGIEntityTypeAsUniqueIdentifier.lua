require("__CIGIEntityType")

function UseCIGIEntityTypeAsUniqueIdentifier(value)
	-- Automatic Mode picks the actor to spawn from ObjectClassSelector, the entity type of the received
	-- entity, and places it at its position: an update without a position (the Entity Control alone, or
	-- another packet of the entity) has nothing to show
	local entityType = __CIGIEntityType(value)
	if entityType == nil or not value:exists('EntityPosition') then
		discardUpdate()
		return
	end

	local newvars = CVariant.new()
	newvars['ObjectClassSelector']:set(entityType)
	addNewVariables(newvars)
end
