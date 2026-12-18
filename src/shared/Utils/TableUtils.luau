local TableUtils = {}

export type Dictionary<K, V> = { [K]: V }

function TableUtils.IsEmpty<K, V>(self: Dictionary<K, V>): boolean
	return next(self) == nil
end

function TableUtils.Count<K, V>(self: Dictionary<K, V>): number
	local count = 0

	for _ in self do
		count += 1
	end

	return count
end

function TableUtils.Keys<K, V>(self: Dictionary<K, V>): {K}
	local result = {}

	for key in self do
		table.insert(result, key)
	end

	return result
end

function TableUtils.Values<K, V>(self: Dictionary<K, V>): {V}
	local result = {}

	for _, value in self do
		table.insert(result, value)
	end

	return result
end

function TableUtils.Find<K, V>(self: Dictionary<K, V>, predicate: (V, K) -> boolean): (V?, K?)
	for key, value in self do
		if predicate(value, key) then
			return value, key
		end
	end

	return nil, nil
end

function TableUtils.Filter<K, V>(self: Dictionary<K, V>, predicate: (V, K) -> boolean): Dictionary<K, V>
	local result = {}

	for key, value in self do
		if predicate(value, key) then
			result[key] = value
		end
	end

	return result
end

function TableUtils.Map<K, V, R>(self: Dictionary<K, V>, transform: (V, K) -> R): Dictionary<K, R>
	local result = {}

	for key, value in self do
		result[key] = transform(value, key)
	end

	return result
end

function TableUtils.Merge<K, V>(self: Dictionary<K, V>, ...: Dictionary<K, V>): Dictionary<K, V>
	local result = self

	for _, source in {...} do
		for key, value in source do
			result[key] = value
		end
	end

	return result
end

function TableUtils.DeepClone<T>(self: T): T
	local cache = {}

	local function Clone(value: any): any
		if type(value) ~= "table" then
			return value
		end

		if cache[value] then
			return cache[value]
		end

		local result = {}
		cache[value] = result

		for key, child in value do
			result[Clone(key)] = Clone(child)
		end

		return setmetatable(result, getmetatable(value))
	end

	return Clone(self)
end

function TableUtils.DeepEqual(self: any, other: any): boolean
	if rawequal(self, other) then
		return true
	end

	if type(self) ~= "table" or type(other) ~= "table" then
		return false
	end

	for key, value in self do
		if not TableUtils.DeepEqual(value, other[key]) then
			return false
		end
	end

	for key in other do
		if self[key] == nil then
			return false
		end
	end

	return true
end

function TableUtils.Clear<K, V>(self: Dictionary<K, V>)
	table.clear(self)
end

function TableUtils.Copy<K, V>(self: Dictionary<K, V>): Dictionary<K, V>
	return table.clone(self)
end

return TableUtils