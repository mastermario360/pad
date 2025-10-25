function onCreate()
precacheImage('BadMorningBG1');
precacheImage('BadMorningBG2');
makeAnimatedLuaSprite('BadMorningBG1', 'BadMorningBG1', -500, -200);
addAnimationByPrefix('BadMorningBG1', 'Idle', 'Idle', 24, true)
scaleObject('BadMorningBG1', 0.8, 0.8)
setProperty('BadMorningBG1.alpha', 1)
addLuaSprite('BadMorningBG1', false)
objectPlayAnimation('Idle', false)

makeAnimatedLuaSprite('BadMorningBG2', 'BadMorningBG2', -500, -200);
addAnimationByPrefix('BadMorningBG2', 'Idle','Idle' , 24, true)
addLuaSprite('BadMorningBG2', false)
scaleObject('BadMorningBG2', 0.8, 0.8)
setProperty('BadMorningBG2.alpha', 0)
objectPlayAnimation('Idle', false)
end

function onEvent(n,v1,v2)
	if n == 'change' then
	if v1 == 'on' then
setProperty('BadMorningBG2.alpha', 1)
setProperty('BadMorningBG1,alpha', 0)
end
	if v1 == 'off' then
setProperty('BadMorningBG2.alpha', 0)
setProperty('BadMorningBG1.alpha', 1)
end
end
end