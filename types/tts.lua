---@meta
-- Tabletop Simulator Lua API type stubs for LuaLS / sumneko Lua language server
-- Generated from official TTS API documentation.
-- https://api.tabletopsimulator.com/

-- ─────────────────────────────────────────────────────────────────────────────
-- Forward declarations (needed because classes reference each other)
-- ─────────────────────────────────────────────────────────────────────────────

---@class TTSObject
---@class Player
---@class Color
---@class Vector

-- ─────────────────────────────────────────────────────────────────────────────
-- Vector
-- ─────────────────────────────────────────────────────────────────────────────

---Representation of 3D vectors and points.
---@class Vector
---@field x number X component
---@field y number Y component
---@field z number Z component
---@operator add(Vector): Vector
---@operator sub(Vector): Vector
---@operator mul(number): Vector
Vector = {}

---Construct a new Vector from x, y, z components.
---@param x number
---@param y number
---@param z number
---@return Vector
function Vector.new(x, y, z) end

---Returns a vector made from the smallest components of two vectors.
---@param vec1 Vector
---@param vec2 Vector
---@return Vector
function Vector.min(vec1, vec2) end

---Returns a vector made from the largest components of two vectors.
---@param vec1 Vector
---@param vec2 Vector
---@return Vector
function Vector.max(vec1, vec2) end

---Returns a vector pointing from vec1 to vec2.
---@param vec1 Vector
---@param vec2 Vector
---@return Vector
function Vector.between(vec1, vec2) end

---Sets a component to value and returns self.
---@param k string|number  'x'|'y'|'z' or 1|2|3
---@param value number
---@return Vector self
function Vector:setAt(k, value) end

---Sets x, y, z components and returns self.
---@param x number
---@param y number
---@param z number
---@return Vector self
function Vector:set(x, y, z) end

---Returns x, y, z components as three separate values.
---@return number x, number y, number z
function Vector:get() end

---Returns a copy of this vector.
---@return Vector
function Vector:copy() end

---Adds components of otherVec to self (modifies self).
---@param otherVec Vector
---@return Vector self
function Vector:add(otherVec) end

---Subtracts components of otherVec from self (modifies self).
---@param otherVec Vector
---@return Vector self
function Vector:sub(otherVec) end

---Multiplies self-components by corresponding components or a scalar (modifies self).
---@param otherVec Vector|number
---@return Vector self
function Vector:scale(otherVec) end

---Clamps magnitude of self to at most num (modifies self).
---@param num number
---@return Vector self
function Vector:clamp(num) end

---Makes self have magnitude 1 (modifies self).
---@return Vector self
function Vector:normalize() end

---Projects self onto another vector (modifies self).
---@param otherVec Vector
---@return Vector self
function Vector:project(otherVec) end

---Projects self onto a plane defined by a normal vector (modifies self).
---@param otherVec Vector
---@return Vector self
function Vector:projectOnPlane(otherVec) end

---Reflects self over a plane defined by a normal vector (modifies self).
---@param otherVec Vector
---@return Vector self
function Vector:reflect(otherVec) end

---Multiplies self-components by -1 (modifies self).
---@return Vector self
function Vector:inverse() end

---Moves self towards another vector up to a distance limit (modifies self).
---@param otherVec Vector
---@param num number
---@return Vector self
function Vector:moveTowards(otherVec, num) end

---Rotates self towards another vector up to an angle limit (modifies self).
---@param target Vector
---@param maxAngle number
---@return Vector self
function Vector:rotateTowards(target, maxAngle) end

---Same as rotateTowards but only works correctly if target is normalized.
---@param target Vector
---@param maxAngle number
---@return Vector self
function Vector:rotateTowardsUnit(target, maxAngle) end

---Rotates self by angle degrees over the given axis (modifies self).
---@param axis string 'x'|'y'|'z'
---@param angle number
---@return Vector self
function Vector:rotateOver(axis, angle) end

---Returns the dot product of two vectors.
---@param vec2 Vector
---@return number
function Vector:dot(vec2) end

---Returns the length (magnitude) of this vector.
---@return number
function Vector:magnitude() end

---Returns the squared length of this vector.
---@return number
function Vector:sqrMagnitude() end

---Returns the distance between two points.
---@param p2 Vector
---@return number
function Vector:distance(p2) end

---Returns the squared distance between two points.
---@param p2 Vector
---@return number
function Vector:sqrDistance(p2) end

---Returns true if two vectors are approximately equal within optional margin.
---@param vec2 Vector
---@param margin number? optional tolerance
---@return boolean
function Vector:equals(vec2, margin) end

---Returns a string description of the vector with optional prefix.
---@param prefix string?
---@return string
function Vector:string(prefix) end

---Returns the angle between two vectors in degrees [0, 180].
---@param vec2 Vector
---@return number
function Vector:angle(vec2) end

---Returns the cross-product of two vectors.
---@param vec2 Vector
---@return Vector
function Vector:cross(vec2) end

---Linearly interpolates between two points; t in [0, 1].
---@param p2 Vector
---@param t number
---@return Vector
function Vector:lerp(p2, t) end

---Returns a normalized (length 1) version of self (does NOT modify self).
---@return Vector
function Vector:normalized() end

---Returns three orthonormal vectors based on self.
---@param binormalPlanar Vector?
---@return Vector base, Vector normal, Vector binormal
function Vector:orthoNormalize(binormalPlanar) end

---Returns rotation angles over all axes or a specific axis.
---@param axis string? 'x'|'y'|'z'
---@return number
function Vector:heading(axis) end

-- ─────────────────────────────────────────────────────────────────────────────
-- Color
-- ─────────────────────────────────────────────────────────────────────────────

---RGBA color value used for tinting.
---@class Color
---@field r number Red component [0, 1]
---@field g number Green component [0, 1]
---@field b number Blue component [0, 1]
---@field a number? Alpha component [0, 1]. Default: 1
Color = {}

---Construct a Color from r, g, b (and optional a) components.
---@param r number|table
---@param g number?
---@param b number?
---@param a number?
---@return Color
function Color.new(r, g, b, a) end

---Return a Color from a player color string such as 'Red', 'Blue' etc.
---@param colorStr string
---@return Color
function Color.fromString(colorStr) end

---A table of all color strings.
---@type string[]
Color.list = {}

---Add a custom color definition.
---@param name string
---@param yourColor Color
function Color.Add(name, yourColor) end

---Sets a component by key and returns self.
---@param k string|number 'r'|'g'|'b'|'a' or 1|2|3|4
---@param value number
---@return Color self
function Color:setAt(k, value) end

---Sets r, g, b, a and returns self (a is optional).
---@param r number
---@param g number
---@param b number
---@param a number?
---@return Color self
function Color:set(r, g, b, a) end

---Returns r, g, b, a as four separate values.
---@return number r, number g, number b, number a
function Color:get() end

---Returns a copy of this Color.
---@return Color
function Color:copy() end

---Returns a hex string for this color; includeAlpha is optional.
---@param includeAlpha boolean?
---@return string
function Color:toHex(includeAlpha) end

---Returns a color name string if this color matches a named color, nil otherwise.
---@param tolerance number?
---@return string|nil
function Color:toString(tolerance) end

---Returns true if otherCol is the same as this Color within optional tolerance.
---@param otherCol Color
---@param num number?
---@return boolean
function Color:equals(otherCol, num) end

---Returns a color lerped between self and otherCol. t is [0, 1].
---@param otherCol Color
---@param num number
---@return Color
function Color:lerp(otherCol, num) end

---Returns a string description of the color with optional prefix.
---@param prefix string?
---@return string
function Color:dump(prefix) end

-- ─────────────────────────────────────────────────────────────────────────────
-- Behavior classes (used as member variables on TTSObject)
-- ─────────────────────────────────────────────────────────────────────────────

---Behavior present on custom AssetBundle objects.
---@class AssetBundle
AssetBundle = {}

---Returns the index of the currently looping effect (0-based).
---@return number
function AssetBundle:getLoopingEffectIndex() end

---Returns a table of looping effects, each with 'index' and 'name' keys.
---@return {index: number, name: string}[]
function AssetBundle:getLoopingEffects() end

---Returns a table of trigger effects, each with 'index' and 'name' keys.
---@return {index: number, name: string}[]
function AssetBundle:getTriggerEffects() end

---Starts playing a looping effect (0-based index).
---@param index number
function AssetBundle:playLoopingEffect(index) end

---Starts playing a trigger effect (0-based index).
---@param index number
function AssetBundle:playTriggerEffect(index) end

---Behavior present on Custom PDF objects.
---@class Book
---@field page_offset number  Offset applied to displayed page numbers.
Book = {}

---Clears the current highlight on the PDF.
---@return boolean
function Book:clearHighlight() end

---Gets the current page of the PDF.
---@param offsetPageNumbering boolean? defaults to false
---@return number
function Book:getPage(offsetPageNumbering) end

---Draws a highlight rectangle on the PDF. Coordinates: (0,0) = lower-left, (1,1) = upper-right.
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return boolean
function Book:setHighlight(x1, y1, x2, y2) end

---Sets the current page of the PDF.
---@param page number
---@param offsetPageNumbering boolean? defaults to false
---@return boolean
function Book:setPage(page, offsetPageNumbering) end

---Behavior present on Digital Clock objects.
---@class Clock
---@field paused boolean Whether the clock timer is paused.
Clock = {}

---Returns current time in stopwatch or timer mode (clock mode returns 0).
---@return number
function Clock:getValue() end

---Pauses or resumes the Clock in stopwatch or timer mode.
---@return boolean
function Clock:pauseStart() end

---Switches clock to timer mode and sets countdown seconds.
---@param seconds number
---@return boolean
function Clock:setValue(seconds) end

---Switches clock to display the current time. Clears stopwatch/timer.
---@return boolean
function Clock:showCurrentTime() end

---Switches clock to stopwatch mode, resetting time to 0.
---@return boolean
function Clock:startStopwatch() end

---Behavior present on Counter objects.
---@class Counter
Counter = {}

---Resets the Counter to 0.
---@return boolean
function Counter:clear() end

---Reduces the Counter's value by 1.
---@return boolean
function Counter:decrement() end

---Returns the Counter's current value.
---@return number
function Counter:getValue() end

---Increases the Counter's value by 1.
---@return boolean
function Counter:increment() end

---Sets the current value of the Counter.
---@param value number
---@return boolean
function Counter:setValue(value) end

---Behavior present on RPG Kit animated figurine objects.
---@class RPGFigurine
---@field onAttack fun(hitObjects: TTSObject[]) Callback when this figurine attacks.
---@field onHit fun(attacker: TTSObject) Callback when this figurine is hit.
RPGFigurine = {}

---Plays a random attack animation.
---@return boolean
function RPGFigurine:attack() end

---Changes the figurine's current mode.
---@return boolean
function RPGFigurine:changeMode() end

---Plays the death animation or returns to life.
---@return boolean
function RPGFigurine:die() end

---Behavior present on Container objects (Bags, Stacks, Decks).
---@class Container
Container = {}

---Opens the search window for the container for the given player.
---@param player Player
---@param max_cards number?
---@return boolean
function Container:search(player, max_cards) end

---Behavior present on 3D Text objects.
---@class TextTool
TextTool = {}

---Returns the font Color.
---@return Color
function TextTool:getFontColor() end

---Returns the font size.
---@return number
function TextTool:getFontSize() end

---Returns the current text value.
---@return string
function TextTool:getValue() end

---Sets the font Color.
---@param font_color Color
---@return boolean
function TextTool:setFontColor(font_color) end

---Sets the font size.
---@param font_size number
---@return boolean
function TextTool:setFontSize(font_size) end

---Sets the current text.
---@param text string
---@return boolean
function TextTool:setValue(text) end

-- ─────────────────────────────────────────────────────────────────────────────
-- UI class (used as both Global UI and Object UI)
-- ─────────────────────────────────────────────────────────────────────────────

---UI class - available as global `UI` and as `object.UI`.
---@class UIClass
---@field loading boolean Whether all custom UI assets have finished loading (read-only).
local UIClass = {}

---Returns the value of the specified attribute on a UI element.
---@param id string
---@param attribute string
---@return any
function UIClass:getAttribute(id, attribute) end

---Returns a table of all attributes and values on a UI element.
---@param id string
---@return table
function UIClass:getAttributes(id) end

---Returns a table/array of custom UI assets.
---@return table
function UIClass:getCustomAssets() end

---Returns the value between element tags (e.g. `<Text>value</Text>`).
---@param id string
---@return string
function UIClass:getValue(id) end

---Returns the current UI XML as a string.
---@return string
function UIClass:getXml() end

---Returns the current UI as a Lua table.
---@return table
function UIClass:getXmlTable() end

---Hides the given UI element (triggers animations).
---@param id string
---@return boolean
function UIClass:hide(id) end

---Sets the value of a specified attribute on a UI element.
---@param id string
---@param attribute string
---@param value any
---@return boolean
function UIClass:setAttribute(id, attribute, value) end

---Updates multiple attribute values on a UI element.
---@param id string
---@param data table
---@return boolean
function UIClass:setAttributes(id, data) end

---Replaces all classes on a UI element.
---@param id string
---@param names string
---@return boolean
function UIClass:setClass(id, names) end

---Sets/replaces the custom assets for UI.
---@param assets table
---@return boolean
function UIClass:setCustomAssets(assets) end

---Updates the value between element tags.
---@param id string
---@param value string
---@return boolean
function UIClass:setValue(id, value) end

---Sets/replaces the UI XML.
---@param xml string
---@param assets table?
---@return boolean
function UIClass:setXml(xml, assets) end

---Sets/replaces the UI from a table.
---@param data table
---@param assets table?
---@return boolean
function UIClass:setXmlTable(data, assets) end

---Shows the given UI element (triggers animations).
---@param id string
---@return boolean
function UIClass:show(id) end

---Global UI instance.
---@type UIClass
UI = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- TTSObject
-- ─────────────────────────────────────────────────────────────────────────────

---Represents any entity (object) within Tabletop Simulator.
---@class TTSObject
---@field alt_view_angle Vector When non-zero, Alt view uses this Euler angle.
---@field angular_drag number Angular drag (Unity Rigidbody property).
---@field auto_raise boolean If the object should lift above others when held.
---@field bounciness number Bounciness [0-1] (Unity physics material).
---@field drag number Drag (Unity Rigidbody property).
---@field drag_selectable boolean Whether the object can be drag-selected normally.
---@field dynamic_friction number Dynamic friction [0-1] (Unity physics material).
---@field gizmo_selectable boolean Whether the object can be selected with the Gizmo tool.
---@field grid_projection boolean If grid lines can appear on the object.
---@field guid string The 6-character unique object identifier (read-only until spawning=false).
---@field held_by_color string Color of the player holding the object.
---@field held_flip_index number 0-23 value, changes when player flips/alt-rotates.
---@field held_position_offset Vector Position offset from pointer.
---@field held_reduce_force boolean Reduces movement force on collision when held.
---@field held_rotation_offset Vector Rotation offset from pointer.
---@field held_spin_index number 0-23 value, changes when player rotates the object.
---@field hide_when_face_down boolean Hide the object when face-down like a hand zone.
---@field ignore_fog_of_war boolean Not hidden by Fog of War.
---@field interactable boolean Whether players can interact with the object.
---@field is_face_down boolean If the object is roughly face-down (read-only).
---@field loading_custom boolean If custom elements are loading (read-only).
---@field locked boolean If the object is frozen in place.
---@field mass number Mass (Unity Rigidbody property).
---@field max_typed_number number Maximum digits a user can type while hovering.
---@field measure_movement boolean Measure Tool activates when moving this object.
---@field memo string User-data string persisted with the object.
---@field name string Internal resource name (read-only). Use getName() for display name.
---@field pick_up_position Vector Position the object was picked up at (read-only).
---@field pick_up_rotation Vector Rotation the object was picked up at (read-only).
---@field remainder TTSObject|nil The last remaining object when a container is destroyed (read-only).
---@field resting boolean If the object is at rest (Unity Rigidbody property).
---@field script_code string The Lua script on the object.
---@field script_state string The saved state string. See onSave().
---@field spawning boolean If the object has finished spawning (read-only).
---@field static_friction number Static friction [0-1] (Unity physics material).
---@field sticky boolean If objects on top are picked up with this object.
---@field tag string Deprecated. Use type.
---@field tooltip boolean If tooltip shows when hovering.
---@field type string This object's type (read-only).
---@field use_gravity boolean Whether gravity affects this object.
---@field use_grid boolean Whether snapping to grid is enabled.
---@field use_hands boolean Whether this object can be held in a hand zone.
---@field use_rotation_value_flip boolean Switches the flip rotation axis.
---@field use_snap_points boolean Whether snap points are used.
---@field value number A numeric value shown on hover; summed for stacks.
---@field value_flags number Deprecated. Use object tags.
---@field AssetBundle AssetBundle|nil AssetBundle behavior (if applicable).
---@field Book Book|nil Book behavior (if applicable).
---@field Browser Browser|nil Browser behavior (if applicable, Tablet objects).
---@field Clock Clock|nil Clock behavior (if applicable).
---@field Counter Counter|nil Counter behavior (if applicable).
---@field LayoutZone LayoutZone|nil LayoutZone behavior (if applicable).
---@field RPGFigurine RPGFigurine|nil RPGFigurine behavior (if applicable).
---@field TextTool TextTool|nil TextTool behavior (if applicable).
---@field Container Container|nil Container behavior (if applicable).
---@field UI UIClass UI class for this object's custom UI.
TTSObject = {}

-- ── Transform Functions ──────────────────────────────────────────────────────

---Adds force to this object in a directional Vector.
---@param vector Vector Direction and magnitude of force.
---@param force_type number? 1=Force, 2=Acceleration, 3=Impulse (default), 4=VelocityChange
---@return boolean
function TTSObject:addForce(vector, force_type) end

---Adds torque to this object in a rotational Vector.
---@param vector Vector Direction and magnitude of rotational force.
---@param force_type number? 1=Force, 2=Acceleration, 3=Impulse (default), 4=VelocityChange
---@return boolean
function TTSObject:addTorque(vector, force_type) end

---Returns the current angular velocity as a Vector.
---@return Vector
function TTSObject:getAngularVelocity() end

---Returns a table describing the bounding box in global terms.
---@return {center: Vector, size: Vector, offset: Vector}
function TTSObject:getBounds() end

---Returns a table describing the normalized (unrotated) bounding box.
---@return {center: Vector, size: Vector, offset: Vector}
function TTSObject:getBoundsNormalized() end

---Returns the current world position as a Vector.
---@return Vector
function TTSObject:getPosition() end

---Returns the current smooth-move target as a Vector, or nil if not smooth-moving.
---@return Vector|nil
function TTSObject:getPositionSmooth() end

---Returns the current rotation as a Vector.
---@return Vector
function TTSObject:getRotation() end

---Returns the current smooth-rotation target as a Vector, or nil if not smooth-moving.
---@return Vector|nil
function TTSObject:getRotationSmooth() end

---Returns the current scale as a Vector.
---@return Vector
function TTSObject:getScale() end

---Returns the forward direction of this object as a Vector.
---@return Vector
function TTSObject:getTransformForward() end

---Returns the right direction of this object as a Vector.
---@return Vector
function TTSObject:getTransformRight() end

---Returns the up direction of this object as a Vector.
---@return Vector
function TTSObject:getTransformUp() end

---Returns the current velocity as a Vector.
---@return Vector
function TTSObject:getVelocity() end

---Returns a Vector describing the merged renderer bounds, unrotated.
---@return {center: Vector, size: Vector, offset: Vector}
function TTSObject:getVisualBoundsNormalized() end

---Returns true if this object is smooth-moving.
---@return boolean
function TTSObject:isSmoothMoving() end

---Converts a world position Vector to a local position Vector.
---@param vector Vector
---@return Vector
function TTSObject:positionToLocal(vector) end

---Converts a local position Vector to a world position Vector.
---@param vector Vector
---@return Vector
function TTSObject:positionToWorld(vector) end

---Smoothly rotates the object in the direction of the given Vector.
---@param vector Vector
---@return boolean
function TTSObject:rotate(vector) end

---Scales the object by a multiple (Vector or number).
---@param vector Vector|number
---@return boolean
function TTSObject:scale(vector) end

---Sets angular velocity.
---@param vector Vector
---@return boolean
function TTSObject:setAngularVelocity(vector) end

---Instantly moves the object to the given world position.
---@param vector Vector
---@return boolean
function TTSObject:setPosition(vector) end

---Smoothly moves the object to the given world position.
---@param vector Vector
---@param collide boolean?
---@param fast boolean?
---@return boolean
function TTSObject:setPositionSmooth(vector, collide, fast) end

---Instantly rotates the object to the given Euler angles.
---@param vector Vector
---@return boolean
function TTSObject:setRotation(vector) end

---Smoothly rotates the object to the given Euler angles.
---@param vector Vector
---@param collide boolean?
---@param fast boolean?
---@return boolean
function TTSObject:setRotationSmooth(vector, collide, fast) end

---Sets the object's scale.
---@param vector Vector
---@return boolean
function TTSObject:setScale(vector) end

---Sets the current velocity.
---@param vector Vector
---@return boolean
function TTSObject:setVelocity(vector) end

---Smoothly translates (moves) the object by the given Vector offset.
---@param vector Vector
---@return boolean
function TTSObject:translate(vector) end

-- ── Tag Functions ────────────────────────────────────────────────────────────

---Adds the specified tag to the object.
---@param tag string
---@return boolean
function TTSObject:addTag(tag) end

---Returns a table of all tags on this object.
---@return string[]
function TTSObject:getTags() end

---Returns true if the object has any tags.
---@return boolean
function TTSObject:hasAnyTag() end

---Returns true if this object and 'other' share at least one tag.
---@param other TTSObject
---@return boolean
function TTSObject:hasMatchingTag(other) end

---Returns true if the object has the specified tag.
---@param tag string
---@return boolean
function TTSObject:hasTag(tag) end

---Removes the specified tag from the object.
---@param tag string
---@return boolean
function TTSObject:removeTag(tag) end

---Replaces all tags on the object with those in the given table.
---@param tags string[]
---@return boolean
function TTSObject:setTags(tags) end

-- ── Classic UI Functions ─────────────────────────────────────────────────────

---Removes all scripted buttons.
---@return boolean
function TTSObject:clearButtons() end

---Removes all scripted inputs.
---@return boolean
function TTSObject:clearInputs() end

---Creates a scripted button on this object.
---@param parameters table Button parameters (click_function, label, position, rotation, scale, width, height, font_size, color, font_color, hover_color, press_color, tooltip, alignment, offset)
---@return boolean
function TTSObject:createButton(parameters) end

---Creates a scripted input on this object.
---@param parameters table Input parameters (input_function, label, position, rotation, scale, width, height, font_size, color, font_color, tooltip, alignment, value, validation, tab)
---@return boolean
function TTSObject:createInput(parameters) end

---Modifies an existing button.
---@param parameters table Parameters including 'index' of the button.
---@return boolean
function TTSObject:editButton(parameters) end

---Modifies an existing input.
---@param parameters table Parameters including 'index' of the input.
---@return boolean
function TTSObject:editInput(parameters) end

---Returns a table of all buttons on this object.
---@return table[]
function TTSObject:getButtons() end

---Returns a table of all inputs on this object.
---@return table[]
function TTSObject:getInputs() end

---Removes a specific button by index.
---@param index number
---@return boolean
function TTSObject:removeButton(index) end

---Removes a specific input by index.
---@param index number
---@return boolean
function TTSObject:removeInput(index) end

-- ── Get Functions ────────────────────────────────────────────────────────────

---Returns a table of attached (child) objects (same format as getObjects for containers).
---@return table[]
function TTSObject:getAttachments() end

---Returns the color tint of this object.
---@return Color
function TTSObject:getColorTint() end

---Returns the Custom Object information table.
---@return table
function TTSObject:getCustomObject() end

---Returns a data table representation of this object (usable with spawnObjectData).
---@return table
function TTSObject:getData() end

---Returns the object's description.
---@return string
function TTSObject:getDescription() end

---Returns the Fog of War reveal settings.
---@return table
function TTSObject:getFogOfWarReveal() end

---Returns the GM Notes string.
---@return string
function TTSObject:getGMNotes() end

---Returns the object's GUID string.
---@return string
function TTSObject:getGUID() end

---Returns information on any joints attached to this object.
---@return table[]
function TTSObject:getJoints() end

---Returns a JSON string representation of this object.
---@param indented boolean? defaults to true
---@return string
function TTSObject:getJSON(indented) end

---Returns whether the object is locked.
---@return boolean
function TTSObject:getLock() end

---Returns the display name of this object.
---@return string
function TTSObject:getName() end

---Returns data describing objects contained within (zone/bag/deck).
---@return table
function TTSObject:getObjects() end

---Returns the number of objects contained within (-1 if not a container).
---@return number
function TTSObject:getQuantity() end

---Returns the current rotation value (e.g. die face value).
---@return any
function TTSObject:getRotationValue() end

---Returns a table of all rotation values.
---@return table[]
function TTSObject:getRotationValues() end

---Returns a table of player colors currently selecting this object.
---@return string[]
function TTSObject:getSelectingPlayers() end

---Returns the current state ID, or -1 if no other states.
---@return number
function TTSObject:getStateId() end

---Returns a table of information on all states of this object.
---@return table[]
function TTSObject:getStates() end

---Returns the object's value (meaning varies by type).
---@return any
function TTSObject:getValue() end

---Returns a list of zones currently occupied by this object.
---@return TTSObject[]
function TTSObject:getZones() end

---Returns true if the object is (or will be) destroyed.
---@return boolean
function TTSObject:isDestroyed() end

-- ── Set Functions ────────────────────────────────────────────────────────────

---Sets the color tint.
---@param tintColor Color
---@return boolean
function TTSObject:setColorTint(tintColor) end

---Sets the custom object's properties.
---@param parameters table
---@return boolean
function TTSObject:setCustomObject(parameters) end

---Sets the description.
---@param description string
---@return boolean
function TTSObject:setDescription(description) end

---Sets Fog of War reveal settings.
---@param fog_settings table
---@return boolean
function TTSObject:setFogOfWarReveal(fog_settings) end

---Sets GM Notes.
---@param notes string
---@return boolean
function TTSObject:setGMNotes(notes) end

---Sets if the object is locked.
---@param lock boolean
---@return boolean
function TTSObject:setLock(lock) end

---Sets the display name.
---@param name string
---@return boolean
function TTSObject:setName(name) end

---Sets the rotation value (physically rotates the object).
---@param rotation_value any
function TTSObject:setRotationValue(rotation_value) end

---Sets rotation values (for dice etc.).
---@param rotation_values table[]
---@return boolean
function TTSObject:setRotationValues(rotation_values) end

---Sets the state of this object. Returns a reference to the new state object.
---@param state_id number
---@return TTSObject
function TTSObject:setState(state_id) end

---Sets the object's value.
---@param value any
---@return boolean
function TTSObject:setValue(value) end

-- ── Action Functions ─────────────────────────────────────────────────────────

---Destroys the supplied object and makes it a child attachment.
---@param Object TTSObject
---@return boolean
function TTSObject:addAttachment(Object) end

---Adds a context menu item to this object's right-click menu.
---@param label string
---@param callback fun(player_color: string, menu_position: Vector)
---@param keep_open boolean?
---@return boolean
function TTSObject:addContextMenuItem(label, callback, keep_open) end

---Adds this object to a player's selection.
---@param player_color string
---@return boolean
function TTSObject:addToPlayerSelection(player_color) end

---Clears all context menu items added by addContextMenuItem.
---@return boolean
function TTSObject:clearContextMenu() end

---Copy/Pastes this object and returns a reference to the new object.
---@param parameters table? {position, snap_to_grid}
---@return TTSObject
function TTSObject:clone(parameters) end

---Cuts/splits a deck at the given card count.
---@param count number?
---@return TTSObject[]
function TTSObject:cut(count) end

---Deals objects from decks/bags/stacks to a player.
---@param number number
---@param player_color string?
---@param index number?
---@param deal_from_bottom boolean?
---@return boolean
function TTSObject:deal(number, player_color, index, deal_from_bottom) end

---Deals from a deck to a position relative to the hand zone.
---@param offset Vector
---@param flip boolean
---@param player_color string
---@return TTSObject
function TTSObject:dealToColorWithOffset(offset, flip, player_color) end

---Destroys an attachment by index.
---@param index number
---@return boolean
function TTSObject:destroyAttachment(index) end

---Destroys all attachments.
---@return boolean
function TTSObject:destroyAttachments() end

---Destroys this object. Allows self.destruct().
---@return boolean
function TTSObject:destruct() end

---Forces a held object to be dropped.
---@return boolean
function TTSObject:drop() end

---Flips the object over.
---@return boolean
function TTSObject:flip() end

---Removes a highlight from around this object.
---@param color Color?
---@return boolean
function TTSObject:highlightOff(color) end

---Creates a highlight around this object.
---@param color Color
---@param duration number?
---@return boolean
function TTSObject:highlightOn(color, duration) end

---Joints objects together like the Joint tool.
---@param object TTSObject
---@param parameters table
---@return boolean
function TTSObject:jointTo(object, parameters) end

---Moves a card in hand into the player's hand stash.
---@return boolean
function TTSObject:moveToHandStash() end

---Places an object into this container.
---@param put_object TTSObject
---@param index number?
---@return TTSObject
function TTSObject:putObject(put_object, index) end

---Shuffles/randomizes the object's contents or rolls dice.
---@param color string?
---@return boolean
function TTSObject:randomize(color) end

---Registers this object for Global collision events.
---@param stay boolean? Whether to also register collision stay events.
---@return boolean
function TTSObject:registerCollisions(stay) end

---Respawns and returns a reference to the new object.
---@return TTSObject
function TTSObject:reload() end

---Removes a child attachment by index and returns a reference.
---@param index number
---@return TTSObject
function TTSObject:removeAttachment(index) end

---Detaches all children and returns a table of references.
---@return TTSObject[]
function TTSObject:removeAttachments() end

---Removes this object from a player's selection.
---@param player_color string
---@return boolean
function TTSObject:removeFromPlayerSelection(player_color) end

---Resets this object (resets deck, clears bag, etc.).
---@return boolean
function TTSObject:reset() end

---Rolls dice/coins.
---@return boolean
function TTSObject:roll() end

---Shuffles/shakes a deck or bag.
---@return boolean
function TTSObject:shuffle() end

---Randomly selects and changes to a new state.
---@return TTSObject
function TTSObject:shuffleStates() end

---Splits a deck into a number of piles as evenly as possible.
---@param piles number
---@return TTSObject[]
function TTSObject:split(piles) end

---Uses the spread action on a deck.
---@param distance number?
---@return TTSObject[]
function TTSObject:spread(distance) end

---Takes an object out of a container and returns a reference to it.
---@param parameters table {position, rotation, flip, guid, index, top, smooth, callback_function}
---@return TTSObject
function TTSObject:takeObject(parameters) end

---Unregisters this object from Global collision events.
---@return boolean
function TTSObject:unregisterCollisions() end

-- ── Component Functions ──────────────────────────────────────────────────────

---Returns a child GameObject matching the specified name.
---@param name string
---@return table
function TTSObject:getChild(name) end

---Returns the list of children GameObjects.
---@return table[]
function TTSObject:getChildren() end

---Returns a Component matching the specified name.
---@param name string
---@return table
function TTSObject:getComponent(name) end

---Returns a Component from the object or its children matching the specified name.
---@param name string
---@return table
function TTSObject:getComponentInChildren(name) end

---Returns the object's list of Components.
---@param name string?
---@return table[]
function TTSObject:getComponents(name) end

---Returns Components from the object and its children recursively.
---@param name string?
---@return table[]
function TTSObject:getComponentsInChildren(name) end

-- ── Hide Functions ───────────────────────────────────────────────────────────

---Hides this object from specified players (as if in a hand zone).
---@param players string[]
---@return boolean
function TTSObject:setHiddenFrom(players) end

---Hides this object from specified players (as if in a hidden zone).
---@param players string[]
---@return boolean
function TTSObject:setInvisibleTo(players) end

---Advanced version of setHiddenFrom with an ID for later removal.
---@param id string
---@param hidden boolean
---@param players string[]
---@return boolean
function TTSObject:attachHider(id, hidden, players) end

---Advanced version of setInvisibleTo with an ID for later removal.
---@param id string
---@param hidden boolean
---@param players string[]
---@return boolean
function TTSObject:attachInvisibleHider(id, hidden, players) end

-- ── Global Functions (work on Objects and via `Global`) ──────────────────────

---Adds a decal to this object or the game world.
---@param parameters table {name, url, position, rotation, scale}
---@return boolean
function TTSObject:addDecal(parameters) end

---Calls a Lua function on this entity.
---@param func_name string
---@param func_params table?
---@return any
function TTSObject:call(func_name, func_params) end

---Returns information on all decals on this object or the world.
---@return table[]
function TTSObject:getDecals() end

---Gets the Lua script of this entity as a string.
---@return string
function TTSObject:getLuaScript() end

---Returns a table of snap points attached to this object or the world.
---@return table[]
function TTSObject:getSnapPoints() end

---Returns the value of a table variable in another object's script.
---@param table_name string
---@return table
function TTSObject:getTable(table_name) end

---Returns the value of a variable in another entity's script (not tables).
---@param var_name string
---@return any
function TTSObject:getVar(var_name) end

---Returns a table of all vector lines on this entity.
---@return table[]
function TTSObject:getVectorLines() end

---Sets the decals on this object (replaces all existing decals).
---@param parameters table[]
---@return boolean
function TTSObject:setDecals(parameters) end

---Sets a Lua script string on this entity.
---@param script string
---@return boolean
function TTSObject:setLuaScript(script) end

---Replaces the snap points on this object.
---@param snap_points table[]
---@return boolean
function TTSObject:setSnapPoints(snap_points) end

---Creates/updates a table variable in another entity's script.
---@param func_name string
---@param data table
---@return boolean
function TTSObject:setTable(func_name, data) end

---Creates/updates a non-table variable in another entity's script.
---@param func_name string
---@param data any
---@return boolean
function TTSObject:setVar(func_name, data) end

---Spawns Vector Lines from a list of parameters on this entity.
---@param parameters table[]
---@return boolean
function TTSObject:setVectorLines(parameters) end

---Sends the object to a player's hand.
---@param player_color string
---@param index number?
---@return boolean
function TTSObject:sendToHand(player_color, index) end

-- ─────────────────────────────────────────────────────────────────────────────
-- Player instance
-- ─────────────────────────────────────────────────────────────────────────────

---Represents a player seated at the table.
---@class Player
---@field admin boolean If the player is host or promoted (read-only).
---@field blindfolded boolean If the player is blindfolded.
---@field color string The player's color (read-only).
---@field host boolean If the player is the host (read-only).
---@field lift_height number Lift height when holding objects [0-1].
---@field promoted boolean If the player is promoted.
---@field seated boolean If a player is currently seated at this color (read-only).
---@field steam_id string Steam ID (read-only).
---@field steam_name string Steam display name (read-only).
---@field team string Player team: "None"|"Clubs"|"Diamonds"|"Hearts"|"Spades"|"Jokers".

---Attaches the player's camera to an object.
---@param parameters {object: TTSObject, offset: Vector?}
---@return boolean
function Player:attachCameraToObject(parameters) end

---Prints a message on the player's screen and chat.
---@param message string
---@param message_color Color?
---@return boolean
function Player:broadcast(message, message_color) end

---Changes the player to a different color seat.
---@param player_color string
---@return boolean
function Player:changeColor(player_color) end

---Clears the player's current selection.
---@return boolean
function Player:clearSelectedObjects() end

---Makes the player take the Copy action with specified objects.
---@param objects TTSObject[]
---@return boolean
function Player:copy(objects) end

---Draws all cards from the player's hand stash into their hand.
---@return boolean
function Player:drawHandStash() end

---Returns the number of hand zones owned by this player.
---@return number
function Player:getHandCount() end

---Returns a table of objects in the specified hand zone.
---@param hand_index number? defaults to 1
---@return TTSObject[]
function Player:getHandObjects(hand_index) end

---Returns a table of data on the specified hand zone.
---@param hand_index number? defaults to 1
---@return {position: Vector, rotation: Vector, scale: Vector, forward: Vector, right: Vector, up: Vector}
function Player:getHandTransform(hand_index) end

---Returns objects the player is currently holding.
---@return TTSObject[]
function Player:getHoldingObjects() end

---Returns the object the player's pointer is hovering over.
---@return TTSObject|nil
function Player:getHoverObject() end

---Returns the player's pointer world position.
---@return Vector
function Player:getPointerPosition() end

---Returns the player's pointer rotation on the Y axis.
---@return number
function Player:getPointerRotation() end

---Returns objects the player has area-selected.
---@return TTSObject[]
function Player:getSelectedObjects() end

---Kicks the player from the room.
---@return boolean
function Player:kick() end

---Moves the player's camera to look at a specific position (forces 3rd person).
---@param parameters {position: Vector, pitch: number?, yaw: number?, distance: number?}
---@return boolean
function Player:lookAt(parameters) end

---Mutes or unmutes the player's voice chat.
---@return boolean
function Player:mute() end

---Makes the player paste at the specified position.
---@param position Vector
---@return boolean
function Player:paste(position) end

---Emulates the player using the ping tool at the given position.
---@param position Vector
---@return boolean
function Player:pingTable(position) end

---Prints a message into the player's game chat.
---@param message string
---@param message_color Color?
---@return boolean
function Player:print(message, message_color) end

---Promotes or demotes the player.
---@return boolean
function Player:promote() end

---Sets the player's camera mode.
---@param camera_mode string "ThirdPerson"|"FirstPerson"|"TopDown"
---@return boolean
function Player:setCameraMode(camera_mode) end

---Sets the hand stash location within the player's primary hand.
---@param position Vector
---@param rotation number
---@return boolean
function Player:setHandStashLocation(position, rotation) end

---Sets transform elements of a hand zone.
---@param parameters table
---@param hand_index number?
---@return boolean
function Player:setHandTransform(parameters, hand_index) end

---Sets the UI theme for the player.
---@param theme string
---@return boolean
function Player:setUITheme(theme) end

---Shows an info dialog to the player.
---@param info string
---@return boolean
function Player:showInfoDialog(info) end

---Shows a confirmation dialog to the player; callback is called on OK.
---@param info string
---@param callback fun(player_color: string)
---@return boolean
function Player:showConfirmDialog(info, callback) end

---Shows a text input dialog to the player; callback receives the entered text.
---@param description string
---@param default_text string
---@param callback fun(text: string, player_color: string)
---@return boolean
function Player:showInputDialog(description, default_text, callback) end

---Shows a large text input (memo) dialog to the player.
---@param description string
---@param default_text string
---@param callback fun(text: string, player_color: string)
---@return boolean
function Player:showMemoDialog(description, default_text, callback) end

---Shows a dropdown options dialog to the player.
---@param description string
---@param options string[]
---@param default_value number
---@param callback fun(option: string, index: number, player_color: string)
---@return boolean
function Player:showOptionsDialog(description, options, default_value, callback) end

---Shows a color picker dialog to the player.
---@param default_color Color?
---@param callback fun(color: Color, player_color: string)
---@return boolean
function Player:showColorDialog(default_color, callback) end

-- ─────────────────────────────────────────────────────────────────────────────
-- Player Manager (the global `Player` table)
-- ─────────────────────────────────────────────────────────────────────────────

---@class PlayerManager
---@field Action table Table of player action constants for use with onPlayerAction.
local PlayerManager = {}

---Returns a table of every valid seat color string at the current table.
---@return string[]
function PlayerManager.getAvailableColors() end

---Returns a table of every possible seat color string.
---@return string[]
function PlayerManager.getColors() end

---Returns a table of all Player instances.
---@return Player[]
function PlayerManager.getPlayers() end

---Returns a table of all spectator (Grey) Player instances.
---@return Player[]
function PlayerManager.getSpectators() end

---The global Player manager. Also indexed by color: Player["Red"], Player.Blue, etc.
---@type PlayerManager | table<string, Player>
Player = {}

-- ─────────────────────────────────────────────────────────────────────────────
-- Global object representing the game world script scope
-- ─────────────────────────────────────────────────────────────────────────────

---The Global object used in startLuaCoroutine, call, getVar, setVar, etc.
---@type TTSObject
Global = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Base Global Functions
-- ─────────────────────────────────────────────────────────────────────────────

---Adds a menu item to the Global right-click context menu.
---@param label string
---@param toRunFunc fun(player_color: string, menu_position: Vector)
---@param keep_open boolean?
---@param require_table boolean?
---@return boolean
function addContextMenuItem(label, toRunFunc, keep_open, require_table) end

---Clears all Global context menu items added by addContextMenuItem.
---@return boolean
function clearContextMenu() end

---Starts hand select mode for the specified players.
---@param label string
---@param min_selected_count number
---@param max_selected_count number
---@param prompt string?
---@param player_colors string[]?
---@return table
function chooseInHand(label, min_selected_count, max_selected_count, prompt, player_colors) end

---Starts hand select mode with an additional Cancel button.
---@param label string
---@param min_selected_count number
---@param max_selected_count number
---@param prompt string?
---@param player_colors string[]?
---@return table
function chooseInHandOrCancel(label, min_selected_count, max_selected_count, prompt, player_colors) end

---Clears hand select mode for specified players.
---@param player_colors string[]?
---@return table
function clearChooseInHand(player_colors) end

---Gets the label of current hand select mode for the given player.
---@param player_color string
---@return string
function currentChooseInHand(player_color) end

---Copies objects to the clipboard.
---@param object_list TTSObject[]
---@return boolean
function copy(object_list) end

---Destroys the given object.
---@param obj TTSObject
---@return boolean
function destroyObject(obj) end

---Flips the table.
---@return boolean
function flipTable() end

---Deprecated. Use getObjects().
---@deprecated
---@return TTSObject[]
function getAllObjects() end

---Returns an Object by its GUID, or nil if not found.
---@param guid string
---@return TTSObject|nil
function getObjectFromGUID(guid) end

---Returns a table of all Objects in the game.
---@return TTSObject[]
function getObjects() end

---Returns a table of all Objects with the specified tag.
---@param tag string
---@return TTSObject[]
function getObjectsWithTag(tag) end

---Returns a table of all Objects with at least one of the specified tags.
---@param tags string[]
---@return TTSObject[]
function getObjectsWithAnyTags(tags) end

---Returns a table of all Objects with all of the specified tags.
---@param tags string[]
---@return TTSObject[]
function getObjectsWithAllTags(tags) end

---Returns a table of player color strings of seated players.
---@return string[]
function getSeatedPlayers() end

---Groups objects together like the G key. Returns grouped object references.
---@param objects TTSObject[]
---@return TTSObject[]
function group(objects) end

---Pastes objects copied to the clipboard.
---@param parameters {position: Vector?, snap_to_grid: boolean?}
---@return TTSObject[]
function paste(parameters) end

---Enables/disables the "Looking for Group" server browser flag.
---@param lfp boolean
---@return boolean
function setLookingForPlayers(lfp) end

---Spawns an object.
---@param parameters {type: string, position: Vector?, rotation: Vector?, scale: Vector?, sound: boolean?, snap_to_grid: boolean?, callback_function: fun(obj: TTSObject)?}
---@return TTSObject
function spawnObject(parameters) end

---Spawns an object from a data table.
---@param parameters {data: table, position: Vector?, rotation: Vector?, scale: Vector?, callback_function: fun(obj: TTSObject)?}
---@return TTSObject
function spawnObjectData(parameters) end

---Spawns an object from a JSON string.
---@param parameters {json: string, position: Vector?, rotation: Vector?, scale: Vector?, callback_function: fun(obj: TTSObject)?}
---@return TTSObject
function spawnObjectJSON(parameters) end

---Starts a Lua coroutine. The coroutine function must return 1 when complete.
---@param function_owner TTSObject
---@param function_name string
---@return boolean
function startLuaCoroutine(function_owner, function_name) end

---Converts a Player Color string into a Color table for tinting.
---@param player_color string
---@return Color
function stringColorToRGB(player_color) end

-- ── Rewind State Functions ───────────────────────────────────────────────────

---Stores a rewind state.
---@param and_then fun()? Function to call after the rewind is stored.
---@param block_further_stores boolean? Block further rewind stores.
---@return boolean
function storeRewindState(and_then, block_further_stores) end

---Clears the block on storing rewind states set by storeRewindState.
---@return boolean
function allowRewindStore() end

-- ── Hotkey Functions ─────────────────────────────────────────────────────────

---Adds a bindable hotkey to the game.
---@param label string
---@param toRunFunc fun(player_color: string, hovering_object: TTSObject|nil, pointerPosition: Vector, isKeyDown: boolean)
---@param trigger_on_key_up boolean?
---@return boolean
function addHotkey(label, toRunFunc, trigger_on_key_up) end

---Clears all hotkeys added by addHotkey.
---@return boolean
function clearHotkeys() end

---Shows the hotkey configuration window (Options -> Game Keys).
---@return boolean
function showHotkeyConfig() end

-- ── Message Functions ────────────────────────────────────────────────────────

---Prints an on-screen message and chat message to all players.
---@param message string
---@param message_tint Color?
---@return boolean
function broadcastToAll(message, message_tint) end

---Prints an on-screen message and chat message to a specific player.
---@param message string
---@param player_color string
---@param message_tint Color?
---@return boolean
function broadcastToColor(message, player_color, message_tint) end

---Logs a value to the host's system console.
---@param value any
---@param label string?
---@param tags string?
---@return boolean
function log(value, label, tags) end

---Returns a formatted log string similar to log().
---@param value any
---@param label string?
---@param tags string?
---@param concise boolean?
---@param displayTag boolean?
---@return string
function logString(value, label, tags, concise, displayTag) end

---Sets style options for a log tag type.
---@param tag string
---@param tint Color
---@param prefix string
---@param postfix string
---@return boolean
function logStyle(tag, tint, prefix, postfix) end

---Prints a message in chat visible only to the host (for debugging).
---@param message string
function print(message) end

---Prints a message in the chat of all players.
---@param message string
---@param message_tint Color?
---@return boolean
function printToAll(message, message_tint) end

---Prints a message to a specific player's chat.
---@param message string
---@param player_color string
---@param message_tint Color?
---@return boolean
function printToColor(message, player_color, message_tint) end

---Sends a table to the external script editor.
---@param data table
---@return boolean
function sendExternalMessage(data) end

-- ─────────────────────────────────────────────────────────────────────────────
-- JSON
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for encoding/decoding JSON.
---@class JSONClass
local JSONClass = {}

---Decodes a JSON string. Returns a number, string, or table.
---@param json_string string
---@return any
function JSONClass.decode(json_string) end

---Encodes data (number, string, or table) into a JSON string.
---@param data any
---@return string
function JSONClass.encode(data) end

---Encodes data into a pretty-printed JSON string.
---@param data any
---@return string
function JSONClass.encode_pretty(data) end

---@type JSONClass
JSON = {}

-- ─────────────────────────────────────────────────────────────────────────────
-- Wait
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for scheduling deferred function calls.
---@class WaitClass
---@field COLLECT_DUPLICATE string Error constant: duplicate ID added to collect.
---@field COLLECT_UNKNOWN string Error constant: unknown ID added to collect.
local WaitClass = {}

---Creates a collect_table that tracks progress across multiple entities (e.g. players).
---@param expected_ids table List of IDs to wait for.
---@param on_finished fun(results: table) Called when all IDs have been added.
---@param on_add fun(id: any, ...)? Called on each individual add.
---@param on_error fun(error: string, id: any, ...)? Called on error.
---@return table collect_table
function WaitClass.collect(expected_ids, on_finished, on_add, on_error) end

---Schedules a function after a condition is met.
---@param toRunFunc fun() Function to execute when condition is true.
---@param conditionFunc fun(): boolean Returns true when condition is met.
---@param timeout number? Seconds before cancellation (default: never).
---@param timeoutFunc fun()? Called if timeout is reached.
---@return number id Unique ID to stop this wait.
function WaitClass.condition(toRunFunc, conditionFunc, timeout, timeoutFunc) end

---Schedules a function after a number of frames.
---@param toRunFunc fun()
---@param numberFrames number
---@return number id
function WaitClass.frames(toRunFunc, numberFrames) end

---Cancels a scheduled Wait function by its ID.
---@param id number
---@return boolean
function WaitClass.stop(id) end

---Cancels all scheduled Wait functions.
function WaitClass.stopAll() end

---Schedules a function after a number of seconds, with optional repetitions.
---@param toRunFunc fun()
---@param seconds number
---@param repetitions number?
---@return number id
function WaitClass.time(toRunFunc, seconds, repetitions) end

---@type WaitClass
Wait = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Timer (Deprecated - use Wait instead)
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for delayed function execution (deprecated; use Wait).
---@class TimerClass
---@deprecated Use Wait instead.
local TimerClass = {}

---Creates a Timer. Auto-deletes once repetitions are complete.
---@param parameters {identifier: string, function_name: string, function_owner: TTSObject?, parameters: table?, delay: number?, repetitions: number?}
---@return boolean
function TimerClass.create(parameters) end

---Destroys a Timer by its identifier string.
---@param identifier string
---@return boolean
function TimerClass.destroy(identifier) end

---@type TimerClass
---@deprecated Use Wait instead.
Timer = {}

-- ─────────────────────────────────────────────────────────────────────────────
-- Turns
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class controlling the in-game turn system.
---@class TurnsClass
---@field enable boolean Enable/disable the turns system.
---@field type number Turn order type: 1=auto, 2=custom.
---@field order string[] Custom player turn order.
---@field reverse_order boolean Enable/disable reversing turn order direction.
---@field skip_empty_hands boolean Skip players with empty hands.
---@field disable_interactations boolean Block interactions when it is not a player's turn.
---@field pass_turns boolean Allow players to pass their turn.
---@field turn_color string Color of the player whose turn it is.
local TurnsClass = {}

---Ends the current player's turn.
---@return boolean
function TurnsClass.endTurn() end

---Returns the Player Color string of the next player in turn order.
---@return string
function TurnsClass.getNextTurnColor() end

---Returns the Player Color string of the previous player in turn order.
---@return string
function TurnsClass.getPreviousTurnColor() end

---Returns the current turn order as a table of color strings.
---@return string[]
function TurnsClass.getTurnOrder() end

---@type TurnsClass
Turns = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Physics
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for physics casts and gravity control.
---@class PhysicsClass
---@field play_area number The play area size [0-1]. Default 0.5.
local PhysicsClass = {}

---Performs a physics cast and returns hit information.
---  type: 1=Ray, 2=Sphere, 3=Box
---@param parameters {origin: Vector, direction: Vector, type: number, size: Vector?, orientation: Vector?, max_distance: number?, debug: boolean?}
---@return {point: Vector, normal: Vector, distance: number, hit_object: TTSObject}[]
function PhysicsClass.cast(parameters) end

---Returns a Vector of the current gravity direction.
---@return Vector
function PhysicsClass.getGravity() end

---Sets the gravity direction.
---@param direction Vector
---@return boolean
function PhysicsClass.setGravity(direction) end

---@type PhysicsClass
Physics = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Notes
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for the on-screen notes and notebook tabs.
---@class NotesClass
local NotesClass = {}

---Adds a notebook tab. Returns its index, or -1 on failure. Indexes start at 0.
---@param parameters {title: string, body: string?, color: string?}
---@return number
function NotesClass.addNotebookTab(parameters) end

---Edits an existing notebook tab.
---@param parameters {index: number, title: string?, body: string?, color: string?}
---@return boolean
function NotesClass.editNotebookTab(parameters) end

---Returns a table of all notebook tabs.
---@return {index: number, title: string, body: string, color: string}[]
function NotesClass.getNotebookTabs() end

---Removes a notebook tab by its index.
---@param index number
---@return boolean
function NotesClass.removeNotebookTab(index) end

---Returns the contents of the on-screen notes field.
---@return string
function NotesClass.getNotes() end

---Replaces the on-screen notes content with the given string.
---@param notes string
---@return boolean
function NotesClass.setNotes(notes) end

---@type NotesClass
Notes = {}

-- ─────────────────────────────────────────────────────────────────────────────
-- Info
-- ─────────────────────────────────────────────────────────────────────────────

---Global object for manipulating game/mod metadata (Options -> Info).
---@class InfoClass
---@field complexity string Complexity of the game/mod.
---@field name string Name of the game/mod.
---@field number_of_players table Number of players the game allows.
---@field playing_time table Amount of time the game takes.
---@field tags table Tags associated with the game/mod.
---@field type string Category of the mod.

---@type InfoClass
Info = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Lighting
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for in-game lighting control.
---@class LightingClass
---@field ambient_intensity number Strength of ambient light [0-4].
---@field ambient_type number Source of ambient light: 1=background, 2=gradient.
---@field light_intensity number Strength of the directional light [0-4].
---@field lut_contribution number How much the LUT contributes to the light.
---@field lut_index number LUT index of the light.
---@field lut_url string URL of the LUT.
---@field reflection_intensity number Strength of background reflections [0-1].
local LightingClass = {}

---Applies all pending Lighting changes.
---@return boolean
function LightingClass.apply() end

---Returns the gradient equator ambient Color.
---@return Color
function LightingClass.getAmbientEquatorColor() end

---Returns the gradient ground ambient Color.
---@return Color
function LightingClass.getAmbientGroundColor() end

---Returns the gradient sky ambient Color.
---@return Color
function LightingClass.getAmbientSkyColor() end

---Returns the directional light Color.
---@return Color
function LightingClass.getLightColor() end

---Sets the gradient equator color.
---@param tint Color
---@return boolean
function LightingClass.setAmbientEquatorColor(tint) end

---Sets the gradient ground color.
---@param tint Color
---@return boolean
function LightingClass.setAmbientGroundColor(tint) end

---Sets the gradient sky color.
---@param tint Color
---@return boolean
function LightingClass.setAmbientSkyColor(tint) end

---Sets the directional light color.
---@param tint Color
---@return boolean
function LightingClass.setLightColor(tint) end

---@type LightingClass
Lighting = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- MusicPlayer
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class controlling in-game music playback.
---@class MusicPlayerClass
---@field loaded boolean Whether all players have loaded the current audioclip (read-only).
---@field player_status string Current state: "Stop"|"Play"|"Loading"|"Ready" (read-only).
---@field playlist_index number Current playlist index; -1 if none playing.
---@field playlistIndex number Deprecated. Use playlist_index.
---@field repeat_track boolean Whether the current track repeats.
---@field shuffle boolean Whether the playlist shuffles.
local MusicPlayerClass = {}

---Gets the currently loaded audioclip.
---@return {url: string, title: string}
function MusicPlayerClass.getCurrentAudioclip() end

---Gets the current playlist.
---@return {url: string, title: string}[]
function MusicPlayerClass.getPlaylist() end

---Pauses the current track. Returns true if paused.
---@return boolean
function MusicPlayerClass.pause() end

---Plays the current track. Returns true if playing.
---@return boolean
function MusicPlayerClass.play() end

---Sets/loads a specific audioclip.
---@param parameters {url: string, title: string}
---@return boolean
function MusicPlayerClass.setCurrentAudioclip(parameters) end

---Sets the current playlist.
---@param parameters {url: string, title: string}[]
---@return boolean
function MusicPlayerClass.setPlaylist(parameters) end

---Skips to the beginning of the current track or previous track if < 3s in.
---@return boolean
function MusicPlayerClass.skipBack() end

---Skips to the next track in the playlist.
---@return boolean
function MusicPlayerClass.skipForward() end

---@type MusicPlayerClass
MusicPlayer = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Grid
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for controlling the in-game grid.
---@class GridClass
---@field type number Grid type: 1=Rectangles, 2=Horizontal hexes, 3=Vertical hexes.
---@field show_lines boolean Whether grid lines are visible.
---@field color Color Color of the grid lines.
---@field opacity number Opacity of the grid lines.
---@field thick_lines boolean false=Thin, true=Thick grid lines.
---@field snapping number Snapping method: 1=Off, 2=Lines, 3=Center, 4=Both.
---@field offsetX number X offset of the grid origin.
---@field offsetY number Y offset of the grid origin.
---@field sizeX number Width of grid cells.
---@field sizeY number Height of grid cells.

---@type GridClass
Grid = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Hands
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for controlling Hand Zones.
---@class HandsClass
---@field enable boolean Whether hand zones hold objects.
---@field disable_unused boolean Whether hand zones without a seated player are disabled.
---@field hiding number 1=owner only sees own hand, 2=reverse (others see it), 3=all see all.
local HandsClass = {}

---Returns a table of all Hand Zone Objects in the game.
---@return TTSObject[]
function HandsClass.getHands() end

---@type HandsClass
Hands = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Event Handler stubs (define these in your scripts)
-- ─────────────────────────────────────────────────────────────────────────────

-- ── Universal Event Handlers (Global script and Object scripts) ──────────────

---Called when a player puts on or takes off their blindfold.
---@param player Player
---@param blindfolded boolean
function onBlindfold(player, blindfolded) end

---Called when a user sends an in-game chat message. Return false to suppress.
---@param message string
---@param sender Player
---@return boolean|nil
function onChat(message, sender) end

---Called when a custom message is received from an external process.
---@param data table
function onExternalMessage(data) end

---Called every physics tick (90 times per second).
function onFixedUpdate() end

---Called when a save has completely finished loading.
---@param script_state string Previously saved script state string.
function onLoad(script_state) end

---Called when an Object starts colliding with a collision-registered Object.
---@param registered_object TTSObject The object registered for collisions.
---@param collision_info {collision_object: TTSObject, contact_points: Vector[], relative_velocity: Vector}
function onObjectCollisionEnter(registered_object, collision_info) end

---Called when an Object stops colliding with a collision-registered Object.
---@param registered_object TTSObject
---@param collision_info {collision_object: TTSObject, contact_points: Vector[], relative_velocity: Vector}
function onObjectCollisionExit(registered_object, collision_info) end

---Called every frame an Object is colliding with a collision-registered Object.
---@param registered_object TTSObject
---@param collision_info {collision_object: TTSObject, contact_points: Vector[], relative_velocity: Vector}
function onObjectCollisionStay(registered_object, collision_info) end

---Called whenever an object is about to be destroyed.
---@param object TTSObject
function onObjectDestroy(object) end

---Called when an object is dropped by a player.
---@param player_color string
---@param object TTSObject
function onObjectDrop(player_color, object) end

---Called when an object enters a container.
---@param container TTSObject
---@param object TTSObject
function onObjectEnterContainer(container, object) end

---Called when an object enters a zone.
---@param zone TTSObject
---@param object TTSObject
function onObjectEnterZone(zone, object) end

---Called when a player flicks an object.
---@param object TTSObject
---@param player_color string
---@param impulse Vector
function onObjectFlick(object, player_color, impulse) end

---Called when the object being hovered changes (per-player).
---@param player_color string
---@param object TTSObject
function onObjectHover(player_color, object) end

---Called when an object leaves a container.
---@param container TTSObject
---@param object TTSObject
function onObjectLeaveContainer(container, object) end

---Called when an object leaves a zone.
---@param zone TTSObject
---@param object TTSObject
function onObjectLeaveZone(zone, object) end

---Called when a looping effect of an AssetBundle is activated.
---@param object TTSObject
---@param index number
function onObjectLoopingEffect(object, index) end

---Called when a player types a number while hovering over an object.
---@param object TTSObject
---@param player_color string
---@param number number
---@param alt boolean
function onObjectNumberTyped(object, player_color, number, alt) end

---Called when a Custom PDF object changes page.
---@param object TTSObject
function onObjectPageChange(object) end

---Called when a player peeks at an Object.
---@param object TTSObject
---@param player_color string
function onObjectPeek(object, player_color) end

---Called when a player picks up an Object.
---@param player_color string
---@param object TTSObject
function onObjectPickUp(player_color, object) end

---Called when an Object is randomized (shuffled deck, shaken dice, etc.).
---@param object TTSObject
---@param player_color string
function onObjectRandomize(object, player_color) end

---Called when a player rotates an object.
---@param object TTSObject
---@param spin number New spin value.
---@param flip number New flip value.
---@param player_color string
---@param old_spin number Previous spin value.
---@param old_flip number Previous flip value.
function onObjectRotate(object, spin, flip, player_color, old_spin, old_flip) end

---Called when a search is finished on a container.
---@param object TTSObject
---@param player_color string
function onObjectSearchEnd(object, player_color) end

---Called when a search is started on a container.
---@param object TTSObject
---@param player_color string
function onObjectSearchStart(object, player_color) end

---Called when an object is spawned/created.
---@param object TTSObject
function onObjectSpawn(object) end

---Called after an object changes state.
---@param object TTSObject
---@param old_state_guid string
function onObjectStateChange(object, old_state_guid) end

---Called when a trigger effect of an AssetBundle is activated.
---@param object TTSObject
---@param index number
function onObjectTriggerEffect(object, index) end

---Called when a player attempts to perform an action.
---@param player Player
---@param action any Player.Action constant
---@param targets TTSObject[]
---@return boolean|nil Return false to prevent the action.
function onPlayerAction(player, action, targets) end

---Called when a player changes color or connects for the first time.
---@param player_color string
function onPlayerChangeColor(player_color) end

---Called when a player changes team.
---@param player_color string
---@param team string
function onPlayerChangeTeam(player_color, team) end

---Called when a player starts or stops typing in chat.
---@param player Player
---@param typing boolean
function onPlayerChatTyping(player, typing) end

---Called when a Player connects to a game.
---@param player Player
function onPlayerConnect(player) end

---Called when a Player disconnects.
---@param player Player
function onPlayerDisconnect(player) end

---Called when a Player makes a choice in hand select mode.
---@param player_color string
---@param label string
---@param objects TTSObject[]
---@param was_confirmed boolean
function onPlayerHandChoice(player_color, label, objects, was_confirmed) end

---Called when a player pings a location.
---@param player Player
---@param position Vector
---@param object TTSObject|nil
function onPlayerPing(player, position, object) end

---Called at the start of a player's turn.
---@param player Player
---@param previous_player Player
function onPlayerTurn(player, previous_player) end

---Called whenever a script needs to save state. Return a string to persist.
---@return string
function onSave() end

---Called when a scripting button is pressed (numpad by default, index 1-10).
---@param index number
---@param player_color string
function onScriptingButtonDown(index, player_color) end

---Called when a scripting button is released.
---@param index number
---@param player_color string
function onScriptingButtonUp(index, player_color) end

---Called every game frame.
function onUpdate() end

-- ── Global-only Event Handlers ───────────────────────────────────────────────

---Called when sorting is required for a layout zone group. Return false for default sort.
---@param zone TTSObject
---@param group TTSObject[]
---@param reversed boolean
---@return boolean|nil
function onZoneGroupSort(zone, group, reversed) end

---Called when an object attempts to enter a container.
---@param container TTSObject
---@param object TTSObject
---@return boolean|nil Return false to prevent entry.
function tryObjectEnterContainer(container, object) end

---Called when a player attempts to randomize an Object.
---@param object TTSObject
---@param player_color string
---@return boolean|nil Return false to prevent randomization.
function tryObjectRandomize(object, player_color) end

---Called when a player attempts to rotate an object.
---@param object TTSObject
---@param spin number
---@param flip number
---@param player_color string
---@param old_spin number
---@param old_flip number
---@return boolean|nil Return false to prevent rotation.
function tryObjectRotate(object, spin, flip, player_color, old_spin, old_flip) end

---Called when an object is about to change state.
---@param object TTSObject
---@param new_state_index number
---@param player_color string
---@return boolean|nil Return false to prevent state change.
function tryObjectStateChange(object, new_state_index, player_color) end

-- ── Object-only Event Handlers (Object scripts only) ────────────────────────

---Called when an Object starts colliding with the script-owner Object.
---@param collision_info {collision_object: TTSObject, contact_points: Vector[], relative_velocity: Vector}
function onCollisionEnter(collision_info) end

---Called when an Object stops colliding with the script-owner Object.
---@param collision_info {collision_object: TTSObject, contact_points: Vector[], relative_velocity: Vector}
function onCollisionExit(collision_info) end

---Called every frame an Object is colliding with the script-owner Object.
---@param collision_info {collision_object: TTSObject, contact_points: Vector[], relative_velocity: Vector}
function onCollisionStay(collision_info) end

---Called when the script-owner Object is about to be destroyed.
function onDestroy() end

---Called when a player drops the script-owner Object.
---@param player_color string
function onDrop(player_color) end

---Called when a player flicks the script-owner Object.
---@param player_color string
---@param impulse Vector
function onFlick(player_color, impulse) end

---Called when sorting is needed for the script-owner layout zone.
---@param group TTSObject[]
---@param reversed boolean
---@return boolean|nil
function onGroupSort(group, reversed) end

---Called when a player hovers their pointer over the script-owner Object.
---@param player_color string
function onHover(player_color) end

---Called when a player types a number while hovering over the script-owner Object.
---@param player_color string
---@param number number
---@param alt boolean
function onNumberTyped(player_color, number, alt) end

---Called when the script-owner Custom PDF's page changes.
function onPageChange() end

---Called when a player peeks at the script-owner Object.
---@param player_color string
function onPeek(player_color) end

---Called when a player picks up the script-owner Object.
---@param player_color string
function onPickUp(player_color) end

---Called when the script-owner Object is randomized.
---@param player_color string
function onRandomize(player_color) end

---Called when a player rotates the script-owner Object.
---@param spin number
---@param flip number
---@param player_color string
---@param old_spin number
---@param old_flip number
function onRotate(spin, flip, player_color, old_spin, old_flip) end

---Called when a player finishes searching the script-owner Object.
---@param player_color string
function onSearchEnd(player_color) end

---Called when a player starts searching the script-owner Object.
---@param player_color string
function onSearchStart(player_color) end

---Called when the script-owner Object spawned as a result of a state change.
---@param old_state_guid string
function onStateChange(old_state_guid) end

---Called when another object attempts to enter this container.
---@param object TTSObject
---@return boolean|nil Return false to prevent entry.
function tryObjectEnter(object) end

---Called when a player attempts to randomize the script-owner Object.
---@param player_color string
---@return boolean|nil Return false to prevent randomization.
function tryRandomize(player_color) end

---Called when a player attempts to rotate the script-owner Object.
---@param spin number
---@param flip number
---@param player_color string
---@param old_spin number
---@param old_flip number
---@return boolean|nil Return false to prevent rotation.
function tryRotate(spin, flip, player_color, old_spin, old_flip) end

---Called when the script-owner Object is about to change state.
---@param new_state_index number
---@param player_color string
---@return boolean|nil Return false to prevent state change.
function tryStateChange(new_state_index, player_color) end

-- ─────────────────────────────────────────────────────────────────────────────
-- `self` global available in Object scripts
-- ─────────────────────────────────────────────────────────────────────────────

---In an Object script, `self` refers to the script-owner TTSObject.
---@type TTSObject
self = nil

-- ─────────────────────────────────────────────────────────────────────────────
-- Browser
-- ─────────────────────────────────────────────────────────────────────────────

---Browser behavior present on Tablet objects.
---@class Browser
---@field url string URL which the browser currently wants to display.
---@field pixel_width integer The pixel width the browser is virtually rendering to.
Browser = {}

-- ─────────────────────────────────────────────────────────────────────────────
-- LayoutZone
-- ─────────────────────────────────────────────────────────────────────────────

---Options table used by LayoutZone.getOptions / LayoutZone.setOptions.
---@class LayoutZoneOptions
---@field allow_swapping boolean When moving an object from one full group to another, the object you drop on will be moved to the original group.
---@field alternate_direction boolean Objects added to a group will be aligned up or right, different from the preceding object.
---@field cards_per_deck integer Sets the size of decks made by the layout zone when combining newly added cards.
---@field combine_into_decks boolean Whether cards added to the zone should be combined into decks.
---@field direction integer The direction the groups in the zone expand into.
---@field horizontal_group_padding number How much horizontal space is inserted between groups.
---@field horizontal_spread number How far each object in a group is moved horizontally from the previous object.
---@field instant_refill boolean When a group is removed, the rest of the layout triggers to fill the gap.
---@field manual_only boolean Zone will not automatically lay out objects; must be triggered manually.
---@field max_objects_per_group integer Each group may not contain more than this number of objects.
---@field max_objects_per_new_group integer New objects are gathered into groups of this many objects.
---@field meld_direction integer The direction objects within a group expand into.
---@field meld_reverse_sort boolean When enabled the sort order inside a group is reversed.
---@field meld_sort integer How groups are sorted internally.
---@field meld_sort_existing boolean When enabled all groups are sorted when laid out, not only newly added ones.
---@field new_object_facing integer Determines whether newly added objects are turned face-up or face-down.
---@field randomize boolean Objects will be randomized whenever they are laid out.
---@field split_added_decks boolean Decks added to the zone will be split into individual cards.
---@field sticky_cards boolean When picked up, cards above the grabbed card will also be lifted.
---@field trigger_for_face_down boolean Face-down objects dropped on zone will be laid out.
---@field trigger_for_face_up boolean Face-up objects dropped on zone will be laid out.
---@field trigger_for_non_cards boolean Non-card objects dropped on zone will be laid out.
---@field vertical_group_padding number How much vertical space is inserted between groups.
---@field vertical_spread number How far each object in a group is moved vertically from the previous object.

---LayoutZone behavior present on Layout Zone objects.
---@class LayoutZone
LayoutZone = {}

---Returns the layout zone's current options.
---@return LayoutZoneOptions
function LayoutZone.getOptions() end

---Causes the layout zone to (re)layout.
---@return boolean
function LayoutZone.layout() end

---Sets the layout zone's options. Unspecified options remain unchanged.
---@param options LayoutZoneOptions
---@return boolean
function LayoutZone.setOptions(options) end

-- ─────────────────────────────────────────────────────────────────────────────
-- WebRequest
-- ─────────────────────────────────────────────────────────────────────────────

---Represents an in-progress, completed, or failed web request.
---@class WebRequestInstance
---@field download_progress number Download percentage in range 0–1.
---@field error string Reason why the request failed to complete (network error, not HTTP 4xx/5xx).
---@field is_error boolean Whether the request failed due to an error.
---@field is_done boolean Whether the request completed or failed.
---@field response_code number HTTP response status code.
---@field text string Response body text.
---@field upload_progress number Upload percentage in range 0–1.
---@field url string The request's target URL (original URL even if redirected).
WebRequestInstance = {}

---Attempts to abort the request and dispose of it early. Requests are automatically disposed after completion.
function WebRequestInstance.dispose() end

---Returns the value of the specified response header, or nil if it does not exist.
---@param name string
---@return string|nil
function WebRequestInstance.getResponseHeader(name) end

---Returns a table of all response headers (keys and values are strings).
---@return table<string, string>
function WebRequestInstance.getResponseHeaders() end

---Static global class for sending HTTP web requests (from the game host's computer only).
---@class WebRequestClass
WebRequest = {}

---Performs a custom HTTP request with the specified method, data, and headers.
---@param url string
---@param method string HTTP method (e.g. "POST", "PATCH").
---@param download boolean Whether to download the response body (must be true to read `text`).
---@param data string Request body.
---@param headers table<string, string> Request headers.
---@param callback_function fun(request: WebRequestInstance)|nil Called when the request completes or fails.
---@return WebRequestInstance
function WebRequest.custom(url, method, download, data, headers, callback_function) end

---Performs an HTTP DELETE request.
---@param url string
---@param callback_function fun(request: WebRequestInstance)|nil
---@return WebRequestInstance
function WebRequest.delete(url, callback_function) end

---Performs an HTTP GET request.
---@param url string
---@param callback_function fun(request: WebRequestInstance)|nil
---@return WebRequestInstance
function WebRequest.get(url, callback_function) end

---Performs an HTTP HEAD request.
---@param url string
---@param callback_function fun(request: WebRequestInstance)|nil
---@return WebRequestInstance
function WebRequest.head(url, callback_function) end

---Performs an HTTP POST request, sending the specified form data.
---@param url string
---@param form table<string, string>|string Form data (table will be URL-encoded automatically).
---@param callback_function fun(request: WebRequestInstance)|nil
---@return WebRequestInstance
function WebRequest.post(url, form, callback_function) end

---Performs an HTTP PUT request, sending the specified data as binary.
---@param url string
---@param data string Request body.
---@param callback_function fun(request: WebRequestInstance)|nil
---@return WebRequestInstance
function WebRequest.put(url, data, callback_function) end

-- ─────────────────────────────────────────────────────────────────────────────
-- Backgrounds
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for interacting with the scene background.
---@class BackgroundsClass
Backgrounds = {}

---Returns the current background name.
---@return string
function Backgrounds.getBackground() end

---Returns the image URL of the current custom background, or nil if not custom.
---@return string|nil
function Backgrounds.getCustomURL() end

---Replaces the current background with the one matching the given name.
---@param name string
---@return boolean
function Backgrounds.setBackground(name) end

---Replaces the current background with a custom background loaded from the given URL.
---@param url string
---@return boolean
function Backgrounds.setCustomURL(url) end

-- ─────────────────────────────────────────────────────────────────────────────
-- Tables
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class for interacting with the Table object.
---@class TablesClass
Tables = {}

---Returns the image URL of the current custom table, or nil if not a Custom Table.
---@return string|nil
function Tables.getCustomURL() end

---Returns the current table's name (equivalent to getTableObject().name).
---@return string
function Tables.getTable() end

---Returns the current Table object.
---@return TTSObject
function Tables.getTableObject() end

---Sets the image URL for the current Custom Table. No effect if not a Custom Table.
---@param url string
---@return boolean
function Tables.setCustomURL(url) end

---Replaces the current Table with the Table matching the given name.
---@param name string Table internal name (e.g. "Table_Poker") or human-readable name (e.g. "Poker").
---@return boolean
function Tables.setTable(name) end

-- ─────────────────────────────────────────────────────────────────────────────
-- Time
-- ─────────────────────────────────────────────────────────────────────────────

---Static global class providing access to Unity's time information.
---@class TimeClass
---@field time number Current time (more accurate than os.time()). Read-only.
---@field delta_time number Time in seconds since the last frame. Read-only.
---@field fixed_delta_time number Interval in seconds between physics updates. Read-only.
Time = {}
