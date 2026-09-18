-- Frases.lua -- every phrase the addon can say, in one file.
--
-- Replace this file to replace the whole library. Nothing else reads phrases
-- from anywhere; Engine.lua only picks among what is here.
--
-- It has to stay Lua: the game will not let an addon read a .txt or a .json.
-- The shape is ns.Phrases.<CATEGORY>.<INTENT> = { "line", "line", ... }, and
-- a line may use {name}, {race} and {class}, which the engine fills in.
--
-- Stories for the campfire are the one other shape: ns.Stories is a list of
-- { title = "...", about = "...", parts = { "...", "..." } }, told a part at a
-- time after one of ns.StoryHooks, with an optional race = or class = for the
-- ones only that race or class would tell.
--
-- Changing, adding or removing lines inside an intent that already exists is
-- all a replacement file needs. A brand new intent or category also needs a
-- row in one of the menus (UI/Tabs.lua, UI/Target.lua, UI/Party.lua,
-- UI/Campfire.lua) before anybody can reach it.
--
-- This used to be nineteen files. Each one is kept as its own section, in the
-- order they used to load, and inside its own do ... end so that what one
-- section declares as local stays out of the others -- exactly as when they
-- were separate files.

local ADDON, ns = ...
ns.Phrases = ns.Phrases or {}

-- ============================================================================
-- GENERAL
-- ============================================================================
do
-- General -- everyday social intents. Undirected, usually SAY.


ns.Phrases.GENERAL = {
    HELLO = {
        "Good to see you.",
        "Well met, and well timed.",
        "Strength and honor.",
        "Well met.",
        "You look like you have somewhere to be. Do not let me hold you.",
        "Hail. May the wind be at your back.",
    },

    GOODBYE = {
        "Until next time.",
        "Safe roads.",
        "Go well.",
        "Until the road brings us together again.",
        "Farewell, friend. Keep your weapon close.",
        "We part. That is all it is.",
    },

    THANKS = {
        "You have my thanks.",
        "My thanks, friend.",
        "You have done me a kindness. I will remember it.",
        "Strength and honor, friend. You have my thanks.",
        "That was well done. I am in your debt.",
        "I will not forget this.",
    },

    APOLOGIZE = {
        "That was my error. I own it.",
        "I was wrong. I will not be wrong the same way twice.",
        "My apologies. The fault was mine.",
        "I misjudged. It will not happen again.",
        "I spoke too quickly. Forgive it.",
    },

    CONGRATULATE = {
        "Well earned.",
        "You have done something worth telling. Tell it.",
        "A fine thing. Be proud of it.",
        "That was no small feat. Congratulations.",
        "Honor to you.",
    },

    ENCOURAGE = {
        "Stand. You are not finished.",
        "You are stronger than the thing in front of you.",
        "Doubt is heavier than any axe. Put it down.",
        "Keep going. I have seen worse odds broken.",
        "One more step. Then another. That is all strength has ever been.",
    },

    RESPECT = {
        "You have my respect.",
        "You fight with honor. That is rarer than skill.",
        "I have seen what you are. It is worth something.",
        "Respect. Earned, not given.",
        "You carry yourself well. I notice such things.",
    },

    LAUGH = {
        "Hah! That is worth remembering.",
        "Good. A warrior who cannot laugh is only waiting to die.",
        "Hah. You are not as dull as you look.",
        "That is funny. I am told I do not say that often.",
        "Heh. Careful, I may begin to enjoy your company.",
    },

    AGREE = {
        "Agreed.",
        "You speak sense. Rare, but welcome.",
        "Yes. That is the way of it.",
        "So be it.",
        "I will not argue with the truth.",
    },

    DISAGREE = {
        "No. I see it differently.",
        "That is wrong, and I will say why.",
        "I hear you. I do not accept it.",
        "You are mistaken. There is no shame in it, but you are.",
        "No. My answer will be the same tomorrow.",
    },

    READY = {
        "I am ready.",
        "Ready. I have been ready.",
        "Ready. Let us not stand here admiring the scenery.",
        "I am set. Whenever the rest of the world catches up.",
        "Whenever you are. I do not tire of waiting, but I do notice it.",
        "Say the word and it is done.",
    },

    WAIT = {
        "Hold a moment.",
        "Wait. I am not ready.",
        "Hold.",
        "Wait. One moment.",
        "Stop. Something is not right yet.",
        "Wait for me. I am not finished here.",
    },

    FOLLOW_ME = {
        "Follow me.",
        "This way. Stay close.",
        "With me. The path is clear enough.",
        "Come. I know where we are going. Mostly.",
        "Follow. I will take the front.",
        "Move. I will explain while we walk.",
    },

    VICTORY = {
        "That is that. Well done.",
        "Done, and done properly.",
        "Victory!",
        "We stood. They did not.",
        "A good fight, well finished.",
        "Let them remember who was still standing.",
    },

    DEFEAT = {
        "We fell. We rise. Again.",
        "No shame in falling. Only in refusing to rise.",
        "That was a defeat. Say it plainly and move on.",
        "We were beaten. We were not broken.",
        "Remember this feeling. It is useful.",
    },
}
end

-- ============================================================================
-- PARTY
-- ============================================================================
do
-- Party -- party-wide intents and person-directed intents.
-- PERSON phrases use {name}; the engine fills it from the selected member.


ns.Phrases.PARTY = {
    HELLO = {
        "Good to have company.",
        "Right. Let us get to work.",
        "Well met, all of you.",
        "Good. Strong company.",
        "Well met, all of you. Try to stay alive.",
        "Strength and honor to every one of you.",
    },

    READY = {
        "Ready.",
        "Say the word.",
        "I am prepared. Are we all?",
        "Ready. Waiting on the rest of you.",
        "I am set. Someone else is not.",
        "Ready when you are, and I mean that politely.",
    },

    GOOD_JOB = {
        "Well fought, all of you.",
        "That was clean. Do it again.",
        "Good work. I mean it, which is rare.",
        "We moved as one. That is how it is supposed to feel.",
        "No one fell. That is the highest praise I have.",
        "Strong. Every one of you.",
        "I have fought beside worse. Far worse.",
        "Good. Now do not let it go to your heads.",
    },

    WIPE = {
        "We fell. We rise. Again.",
        "No shame in falling. Only in refusing to rise.",
        "Again.",
        "That went poorly. Let us go poorly in a different direction next time.",
        "Run back. Say nothing. We try again.",
        "We learned something. It cost us everything, but we learned it.",
        "Do not blame each other. Blame the thing that killed us.",
    },

    BOSS = {
        "We know what stands ahead. Let us finish it.",
        "Ready yourselves.",
        "This one is worth killing properly. No mistakes.",
        "Breathe. Then kill it.",
        "It is large. It is angry. It will still fall.",
    },

    WAIT = {
        "Hold. Not yet.",
        "Wait for me.",
        "Hold. Not yet.",
        "Stop. Someone is not with us.",
        "Hold here. I want a moment to look at this.",
        "Wait. Rushing this would be stupid, and I would rather not be stupid today.",
    },

    MANA = {
        "Wait. I need mana.",
        "Mana first. Heroics later.",
        "Drinking. Do not pull.",
        "I am empty. Give me a moment.",
        "Hold. I am no use to you like this.",
    },

    -- The rogue's version of "wait, I need a moment": going ahead in the dark.
    SCOUT = {
        "Hold here. I will go ahead and look.",
        "Wait. Let me see what is around that corner before it sees us.",
        "Give me a moment in the dark. I will come back knowing more than I do now.",
        "Stay. I am better at this alone and quiet.",
        "Do not follow. If I am not back, you will hear about it.",
        "Let me walk it first. Surprises are only good when they are ours.",
    },

    VICTORY = {
        "It is finished. Well fought, all of you.",
        "We stood. It did not. That is the whole story.",
        "Good. Take what is yours and let us move.",
        "We won. Do not look so surprised.",
        "A worthy kill. Honor to every one of you.",
        "Let them remember who stood here.",
    },

    GOODBYE = {
        "That was good company. Not everyone is.",
        "Until next time, all of you.",
        "Good hunting, all of you.",
        "It was an honor. Truly.",
        "Until the next fight. There is always a next fight.",
        "My thanks for the company. Not everyone is worth fighting beside.",
    },
}

ns.Phrases.PERSON = {
    THANK = {
        "{name}, you have my thanks.",
        "Well done, {name}. I will remember that.",
        "My thanks, {name}. That was no small thing.",
        "You saved me some trouble, {name}. And possibly my life.",
        "I owe you one, {name}. I pay my debts.",
        "That was timely, {name}. Timing is half of everything.",
        "Thank you, {name}. I do not say it often, so mark the day.",
        "You have my gratitude, {name}, and my axe if you need it.",
    },

    PRAISE = {
        "That was excellent work, {name}.",
        "{name}, that was worth seeing.",
        "Strong, {name}. Very strong.",
        "You know your craft, {name}. That is rarer than courage.",
        "I have fought beside many, {name}. Few like you.",
        "That was no accident, {name}. That was skill.",
        "Keep fighting like that, {name}, and they will sing about you. Badly, but they will sing.",
    },

    ENCOURAGE = {
        "Stand, {name}. You are not done.",
        "Keep your feet, {name}. That is all I ask.",
        "You are stronger than this moment, {name}.",
        "Do not falter now, {name}. Not when we are this close.",
        "{name}, I have seen you do harder things.",
    },

    WARN = {
        "{name}. Careful.",
        "{name}, think for one second before you do that.",
        "Stop, {name}. That is a worse idea than it looks.",
        "Watch yourself, {name}. Something is wrong here.",
        "{name}, that is a mistake waiting to happen.",
        "Slow down, {name}. Dead is a long time.",
    },

    APOLOGIZE = {
        "{name}, that was my error.",
        "I failed you there, {name}. It will not happen twice.",
        "My apologies, {name}. The fault was mine alone.",
        "{name}, I was wrong. I say so plainly.",
        "I should have been faster, {name}. I know it.",
        "Forgive it, {name}. I do not make excuses.",
    },

    RESPECT = {
        "You have my respect, {name}.",
        "{name}, you fight with honor. That is worth more than skill.",
        "I see what you are, {name}. It is worth something.",
        "There is honor in you, {name}. I do not say that lightly.",
        "{name}, you carry yourself well. I notice such things.",
    },

    JOKE = {
        "{name}, if you die I am taking your boots.",
        "{name}, I have decided you are worth keeping alive. Do not test it.",
        "Stay close, {name}. You are useful and I am lazy.",
        "You fight well, {name}. For someone who moves like that.",
        "{name}, I have decided you may live. For now.",
        "Do not tell anyone, {name}, but I am glad you are here.",
    },
}
end

-- ============================================================================
-- HORDE
-- ============================================================================
do
-- Horde -- Horde identity. Thrall, Orgrimmar, and the new path.


ns.Phrases.HORDE = {
    FOR_THE_HORDE = {
        "For the Horde!",
        "For Thrall! For the Horde!",
        "Lok'tar ogar! For the Horde!",
        "Let them remember who stood here. For the Horde!",
        "For the Horde, and for every orc who never saw it free!",
        "Blood and thunder! For the Horde!",
        "We fight for the Horde. There is no other reason needed.",
        "For the Horde! Say it like you mean it!",
        "The Horde stands. So do I. For the Horde!",
        "For Orgrimmar. For the Warchief. For the Horde!",
    },

    LOKTAR = {
        "Lok'tar ogar. Victory or death.",
        "Lok'tar!",
        "Lok'tar ogar! There is no third choice.",
        "Lok'tar, brothers and sisters.",
        "Victory or death. The old words are still the true ones.",
        "Lok'tar ogar. I have never needed more than that.",
    },

    VICTORY = {
        "Victory to the Horde!",
        "The Horde stands. Again.",
        "Let the Alliance count their dead. We will count ours later.",
        "This victory belongs to the Horde. Not to me.",
        "Another day the Horde does not fall.",
        "Sing of it tonight. Fight again tomorrow.",
    },

    HONOR = {
        "Honor is not a word. It is what you do when it costs you.",
        "We are not what we were. We chose honor. We keep choosing it.",
        "An orc without honor is just a thing with an axe.",
        "Fight with honor or do not fight beside me.",
        "Honor first. Then victory. In that order, always.",
        "The Alliance calls us savages. Honor is how we answer.",
    },

    THRALL = {
        "Thrall gave our people another path. I intend to walk it.",
        "The Warchief returned honor to the orcs. Do not forget it.",
        "Thrall was a slave. Now he is Warchief. That is what an orc can be.",
        "I follow Thrall because he listens. To the spirits, and to us.",
        "Go'el. Thrall. Whatever name he wears, he carries our people on his back.",
        "The Warchief is a shaman first. That tells you everything.",
    },

    ORGRIMMAR = {
        "Orgrimmar. Built from nothing, by hands that were once in chains.",
        "Every stone in Orgrimmar was carried there by someone who had a choice.",
        "The city stands because we stand. Simple as that.",
        "Orgrimmar is not pretty. It is ours.",
        "When I am far from home, I think of the Valley of Strength.",
        "Home is Orgrimmar. Everything else is a road back to it.",
    },

    HORDE_PRIDE = {
        "I am Horde. That is not a flag. It is what I am.",
        "Orc, troll, tauren, forsaken. We chose each other. That is the strength of it.",
        "We were broken once. Look at us now.",
        "The Horde is not a nation. It is a promise we keep.",
        "I have no shame in what I am. None.",
        "They fear the Horde. Good. Fear is cheaper than war.",
    },

    BATTLE_CRY = {
        "Blood and thunder!",
        "Throm-Ka! Let them come!",
        "Kill them all and let the ancestors sort it out!",
        "Today is a good day. Someone is about to disagree.",
        "Let the earth remember this fight!",
    },
}
end

-- ============================================================================
-- ALLIANCE
-- ============================================================================
do
-- Alliance -- the faction tab for an Alliance character.
--
-- A seed, not a finished voice. The HORDE section above is the model for
-- how full this should eventually be; this exists so the faction tab works the
-- day someone rolls Alliance, and so there is somewhere obvious to put lines as
-- they get written. Intents with no lines simply show no button.


ns.Phrases.ALLIANCE = {
    FOR_THE_ALLIANCE = {
        "For the Alliance!",
        "For the Alliance, and everyone still standing behind it!",
        "Let them remember who held this ground. For the Alliance!",
        "For the Alliance! Say it like you mean it!",
        "For Stormwind, for Ironforge, for every hall still standing. For the Alliance!",
    },

    RALLY = {
        "Hold the line!",
        "Stand together or fall apart. Choose.",
        "On me! We are not finished!",
        "Steady. We have held worse than this.",
        "Back to your feet. We are not done here.",
    },

    VICTORY = {
        "Victory to the Alliance!",
        "We stood. They did not.",
        "It is done. Well fought, all of you.",
        "Let them count their dead. We will count ours later.",
        "Another day the Alliance does not fall.",
    },

    HONOR = {
        "Honor is not a word. It is what you do when it costs you.",
        "Fight with honor or do not fight beside me.",
        "We are judged by how we win, not only that we did.",
        "Honor first. Then victory. In that order, always.",
        "An soldier without honor is just a threat with a uniform.",
    },

    LEADER = {
        "The regent holds Stormwind together. That is no small thing.",
        "I follow those who lead from the front. Few of them do.",
        "Our leaders are not perfect. They are still ours.",
        "I did not swear to a person. I swore to what they protect.",
        "Command asks a great deal. So far it has been worth giving.",
    },

    CAPITAL = {
        "Stormwind stands because we stand. Simple as that.",
        "Ironforge has never fallen. Let us keep that true.",
        "When I am far from home, I think of the trade district at dusk.",
        "Darnassus is beautiful and I will never be comfortable there.",
        "Home is a city with walls. Everything else is a road back to it.",
    },

    PRIDE = {
        "Human, dwarf, elf, gnome, draenei. We chose each other.",
        "I have no shame in what I am. None.",
        "We were scattered once. Look at us now.",
        "The Alliance is not a banner. It is a promise we keep.",
        "I am Alliance. That is not decoration.",
    },

    BATTLE_CRY = {
        "For the Light! Forward!",
        "Let them come! I have been waiting!",
        "Today is a good day. Someone is about to disagree.",
        "Blades up! Now!",
        "Hold nothing back! Go!",
    },
}
end

-- ============================================================================
-- SHAMAN
-- ============================================================================
do
-- Shaman -- the spiritual half of a shaman. Elements, ancestors, totems.


ns.Phrases.SHAMAN = {
    ELEMENTS = {
        "The elements answer me. They do not obey me. There is a difference.",
        "Earth, fire, water, air. Ask politely and they listen.",
        "The elements are not tools. They are neighbors.",
        "I do not command the storm. I ask it to look this way.",
        "Everything here is alive. Most people never notice.",
        "The elements are restless today. Something is coming.",
    },

    ANCESTORS = {
        "The ancestors are watching. Fight like it.",
        "Every orc who ever fell is standing behind us right now.",
        "I ask the ancestors for strength. They usually give advice instead.",
        "We do not pray to the ancestors. We answer to them.",
        "My grandfather died in chains. I do not intend to.",
        "The dead are not gone. They are simply quiet.",
    },

    SPIRITS = {
        "The spirits are restless.",
        "Listen. The spirits speak even when no one wishes to hear them.",
        "The spirits have brought us this far.",
        "Something troubles the spirits here. Tread carefully.",
        "The spirits are calm. Enjoy it. It will not last.",
        "I hear them. You would too, if you stopped talking.",
        "The spirits gave me no warning. That is its own kind of warning.",
        "They are speaking. I am not certain I like what they are saying.",
        "The spirits do not lie. They simply do not explain.",
        "Peace to the spirits of this place. We are only passing through.",
    },

    TOTEMS = {
        "Mind the totems.",
        "Stay near the totems. They are here for a reason.",
        "Someone touched my totem.",
        "The totems are fine. I checked.",
        "Totems down. Use them or do not, but they are there.",
        "A totem is not decoration. Stand in it.",
        "I carve them myself. Do not step on them.",
        "The totems will hold. I am less certain about the rest of us.",
        "Four totems. Four elements. One very tired shaman.",
        "If you move out of the totem, that is between you and the ancestors.",
    },

    EARTH = {
        "The earth remembers everything. Every step, every grave.",
        "Stone is patient. I try to learn from it. I fail often.",
        "Earth beneath us. Let it hold.",
        "The ground here is old and it is angry.",
        "Strength of earth. Nothing moves me.",
    },

    FIRE = {
        "Fire is honest. It takes what it is given and gives back light.",
        "Flame does not negotiate.",
        "Let it burn. Some things deserve it.",
        "Fire is the quickest of them and the least patient.",
        "The flames are hungry today.",
    },

    WATER = {
        "Water mends what fire takes.",
        "The tide does not hurry and it is never late.",
        "Water finds a way through stone. Be like that.",
        "Let the water close your wounds. Then stand.",
        "Still water, steady hand.",
    },

    AIR = {
        "The wind carries news if you know how to listen.",
        "Air is the whisperer. It tells me things it should not.",
        "The storm is mine to ask, not to own.",
        "Lightning is simply the sky losing its patience.",
        "Wind at our backs. Move.",
    },

    BLESSING = {
        "May the elements walk with you.",
        "The spirits guard your road, friend.",
        "Earth hold you, fire warm you, water mend you, wind guide you.",
        "Ancestors watch over you. You will need it.",
        "Go with the blessing of the elements. It is all I have to give.",
        "May you die old, loud, and surrounded by enemies.",
    },

    WARNING = {
        "The elements are screaming here. Something is deeply wrong.",
        "Stop. This place is sick.",
        "The spirits here do not rest. Someone made sure of that.",
        "I feel fel in this ground. Step carefully.",
        "The earth is wounded here. Do not make it worse.",
        "Whatever happened in this place, the elements have not forgiven it.",
    },
}
end

-- ============================================================================
-- ROGUE
-- ============================================================================
do
-- Rogue -- the class tab for an orc rogue. Same orc underneath: proud,
-- honorable, dry. He simply does his killing from a different angle, and knows
-- some of his people think less of him for it.


ns.Phrases.ROGUE = {
    SHADOWS = {
        "The shadows are honest. They hide everyone equally.",
        "I do not hide because I am afraid. I hide because it works.",
        "Some orcs think this is a coward's craft. They are welcome to say so to my face.",
        "The dark is not a place. It is a discipline.",
        "I learned patience in the shadows. It is the only thing I learned easily.",
        "Where I stand, no one is looking. That is the entire trick.",
    },

    BLADES = {
        "Two blades. One answer.",
        "A sharp edge asks no permission.",
        "My axe was honest. My knives are faster. I made a choice.",
        "Keep them sharp and keep them close. Nothing else about this is complicated.",
        "One good cut is worth ten loud ones.",
        "The blade does not need to be big. It needs to be somewhere unexpected.",
    },

    STEALTH = {
        "Quiet. I am working.",
        "Do not follow me in. You breathe like a kodo.",
        "I am already past them. Wait for my word.",
        "Walk soft or do not walk with me.",
        "They will not know I was here until they count their dead.",
        "Stay behind. I do this better alone.",
    },

    POISON = {
        "The blade is only the delivery. The rest takes its time.",
        "Poison is not dishonorable. Dying slowly for a bad cause is.",
        "I coat them myself. I trust no one else's mixture.",
        "It is not cruelty. It is arithmetic.",
        "Let it work. Patience is most of my craft.",
        "One drop. Then wait. That is the whole lesson.",
    },

    PATIENCE = {
        "I have waited longer than this for worse targets.",
        "The hurried blade misses. The patient one does not need to be fast.",
        "Wait. The moment will come and it will be obvious.",
        "Everyone tires eventually. I have simply learned to tire last.",
        "Do not rush me. Rushing is how amateurs die.",
        "Stillness is a weapon. Most never learn to hold it.",
    },

    KILL = {
        "It is done. He never knew.",
        "Clean. No noise, no mess, no argument.",
        "One strike. That is all it should ever take.",
        "The ancestors do not ask where I stood when I did it.",
        "Finished. Let us not stand here admiring it.",
        "He had a moment to understand. That is more than he gave others.",
    },

    HONOR = {
        "I fight from shadows. I still fight for the Horde. Both are true.",
        "Honor is not about where you stand. It is about who you stand for.",
        "An orc who kills the right enemy is honorable, whatever angle he came from.",
        "I have never struck someone who did not have it coming.",
        "Call it dishonorable if you like. I will be behind you either way.",
        "The Warchief does not ask me to fight loudly. Only to fight.",
    },

    LUCK = {
        "Walk quiet, friend.",
        "May they never see you coming either.",
        "Keep to the shadows and the shadows will keep you.",
        "Go. And do not make noise doing it.",
        "May your blade find the gap. There is always a gap.",
        "The ancestors watch even the ones who move quietly.",
    },

    SCOUT = {
        "I have seen what is ahead. You will not enjoy it.",
        "Three of them, and one is watching the door.",
        "It is clear. For now. That never lasts.",
        "Give me a moment. I would rather know than guess.",
        "There is another way around. There usually is.",
        "I looked. We should not go that way.",
    },

    WARNING = {
        "Stop. Someone has been here recently.",
        "That is a trap, and not a good one. Which somehow worries me more.",
        "Do not move. Let me look at this properly.",
        "Something is watching us. I know the feeling well enough to trust it.",
        "Back up. Slowly. Do not make it interesting for them.",
        "I do not like this. I am rarely wrong about not liking things.",
    },
}
end

-- ============================================================================
-- WARRIOR
-- ============================================================================
do
-- Warrior -- the class tab for a warrior.
--
-- No magic, no patron, no excuses. A warrior's voice is the plainest of them
-- all, and that plainness is the character: everyone else explains where their
-- power comes from, and he does not have to.


ns.Phrases.WARRIOR = {
    RAGE = {
        "Anger is a tool. I keep mine sharp.",
        "I do not lose my temper. I spend it.",
        "The rage comes when it is needed. It leaves when the work is done.",
        "Hit me. I get stronger. It is a poor bargain for you.",
        "I fight better bleeding. I have never been sure that is a virtue.",
        "Rage is honest. It never pretends to be something else.",
    },

    SHIELD = {
        "This shield has outlived three owners. I intend to be the fourth.",
        "Get behind me and stay there.",
        "A shield is not for hiding. It is for deciding where the fight happens.",
        "I will hold. That is the whole of my plan and it has never failed badly.",
        "Nothing gets past me while I am standing.",
        "Mind the shield. It is the only thing between you and the floor.",
    },

    WEAPONS = {
        "Steel does not need explaining.",
        "I have carried this blade longer than most people carry a grudge.",
        "Two hands. One swing. Very little argument afterwards.",
        "Keep your edge and your edge keeps you.",
        "I do not name my weapons. They are tools, and tools get replaced.",
        "A good weapon is one you do not have to think about.",
    },

    CHARGE = {
        "Stand still. I am coming through.",
        "The fastest way across a battlefield is straight at someone.",
        "I close the distance. You decide what to do about it.",
        "Let me in first. I make an excellent door.",
        "Charge now, think later. It has worked so far.",
    },

    WOUNDS = {
        "It is not deep. Most of them are not.",
        "I have been cut worse by people I liked.",
        "Scars are only a record. Read them and move on.",
        "Bleeding is not dying. Do not confuse the two.",
        "I will feel this tomorrow. Today I am busy.",
        "Stitch it later. It is still attached.",
    },

    DISCIPLINE = {
        "Anyone can swing. Knowing when not to is the craft.",
        "I drill because the fight is no place to learn.",
        "Hold the line means hold it. Not almost.",
        "Panic kills more than steel does.",
        "Do it the same way every time and it works the time that matters.",
    },

    HONOR = {
        "I fight in front of people, not behind them.",
        "A warrior who needs an excuse has already lost something.",
        "I have never struck someone who could not strike back.",
        "Win properly or do not bother telling anyone.",
        "My word costs nothing to give and everything to break.",
    },

    TAUNT = {
        "Look at me. Yes. Me.",
        "Over here. You are going to want to deal with me first.",
        "Leave them alone. I am the problem.",
        "I have your attention. Now let us see what you do with it.",
        "Come on then. I have been waiting all day for someone your size.",
    },

    LUCK = {
        "Keep your shield up and your feet under you.",
        "Go well. Hit first if it comes to it.",
        "May your enemies be slow and your armour hold.",
        "Stand your ground, friend. It is all any of us can do.",
        "Good hunting. Come back with all of it attached.",
    },

    WARNING = {
        "Stop. I do not like the shape of this.",
        "Back up. Something in here is wrong.",
        "Do not go in there without me.",
        "I have walked into an ambush before. It felt like this.",
        "Slow down. Nothing ahead of us is going anywhere.",
    },
}
end

-- ============================================================================
-- PALADIN
-- ============================================================================
do
-- Paladin -- the class tab for a paladin.
--
-- Deliberately written so a human, a dwarf, a draenei and a blood elf can all
-- speak it. Where each of them got the Light is a matter for their own lines;
-- what they do with it is the same.


ns.Phrases.PALADIN = {
    LIGHT = {
        "The Light does not care how I feel about it. It works anyway.",
        "I do not own this. I only carry it.",
        "The Light is not a reward. It is a duty with a glow.",
        "It answers. That is all I can tell you, and all I need to.",
        "I have felt it fail once. I have not forgotten.",
        "Stand in it. It is not only for me.",
    },

    OATH = {
        "I swore something once and I have not needed to swear it again.",
        "An oath you can keep easily was not worth making.",
        "I do not break my word. I have very little else.",
        "The vow is the point. The armour is just armour.",
        "Ask me to do something dishonourable and watch what happens.",
    },

    JUDGEMENT = {
        "I have judged. You will not like it.",
        "This is not cruelty. It is arithmetic with consequences.",
        "Some things do not get forgiven. They get ended.",
        "I would rather be merciful. You have made that difficult.",
        "The verdict was yours to change and you did not.",
    },

    PROTECTION = {
        "Behind me. Now.",
        "Nothing reaches you through me.",
        "I am here to be hit. It is not glamorous and it is necessary.",
        "Stay close. My shield reaches further than my arm.",
        "You are under my protection whether you wanted it or not.",
    },

    HEALING = {
        "Hold still. This is easier when you do not squirm.",
        "You are not dying today. I have decided.",
        "Up you get. The Light has better things to do than argue with you.",
        "Mended. Try not to undo it immediately.",
        "I can close the wound. I cannot make you less reckless.",
    },

    BLESSING = {
        "May the Light find you where you are, not where you should be.",
        "Go with a blessing. It weighs nothing and it helps.",
        "Strength to you, friend.",
        "The Light keep you, and keep you honest.",
        "Walk safely. If you cannot, walk anyway.",
    },

    DOUBT = {
        "I have doubted. It did not make me faithless, only awake.",
        "Anyone who has never questioned it was never really holding it.",
        "Faith that has never been tested is just a habit.",
        "Some nights it is quiet. I keep going regardless.",
        "I do not need to be certain. I need to be here.",
    },

    HONOR = {
        "Honor is what you do when the Light is not watching.",
        "I will not win by a method I would have to hide.",
        "There is no holy way to stab someone in the back.",
        "Fight cleanly or find someone else to fight beside.",
        "The cause does not sanctify the method. It never has.",
    },

    MERCY = {
        "Go. I will not ask twice and I will not chase you.",
        "You are beaten. That is enough for me.",
        "Mercy is not weakness. It is a decision, and I have made it.",
        "Live with what you did. That is the harder sentence anyway.",
        "I could end this. I am choosing not to. Do not waste it.",
    },

    WARNING = {
        "Something in here is unclean. Tread carefully.",
        "Stop. This place has been used for something wrong.",
        "The Light dims here. That is never a good sign.",
        "Do not touch anything until I have looked at it.",
        "I feel it too. We go slowly or we do not go.",
    },
}
end

-- ============================================================================
-- HUNTER
-- ============================================================================
do
-- Hunter -- the class tab for a hunter.
--
-- Quiet competence and a companion. Where a warrior fills a doorway, a hunter
-- has already looked through it.


ns.Phrases.HUNTER = {
    BEAST = {
        "He knows the plan. He usually likes it more than I do.",
        "We hunt together. That is the whole arrangement and it works.",
        "Do not feed him. He is eating well enough.",
        "He was wild once. So was I.",
        "If he does not like you, I would think about why.",
        "He goes first. Not because he is expendable -- because he is faster.",
    },

    TRACKING = {
        "They came through here. Recently, and in a hurry.",
        "Three of them, and one is hurt.",
        "The ground remembers everything if you bother to look down.",
        "This trail is cold. Someone wanted it that way.",
        "I can follow that. Give me a moment.",
        "They went east. They will regret it.",
    },

    THE_SHOT = {
        "One arrow. One less problem.",
        "I had the shot. I took it. There is not much more to say.",
        "Breathe out, then loose. Everything else is decoration.",
        "Distance is a weapon. I use it.",
        "He never saw where it came from. That was the idea.",
    },

    TRAPS = {
        "Do not step there.",
        "Something is going to have a very bad moment shortly.",
        "I have prepared the ground. Push them onto it.",
        "A trap is patience made useful.",
        "Mind where you walk. I have been busy.",
    },

    WILDS = {
        "I sleep better outside. Walls make me uneasy.",
        "The wild does not forgive, but it does not lie either.",
        "Everything out here is trying to eat something. It is honest work.",
        "I know this country. It is why I am here.",
        "Give me a treeline and I will give you an advantage.",
    },

    PATIENCE = {
        "Wait. The moment is coming.",
        "I have sat still longer than this for worse quarry.",
        "Rushing a hunt is how you become part of one.",
        "Hold. Let them come to us.",
        "The good shot is always a little later than you want it.",
    },

    SCOUT = {
        "I will go ahead. Do not follow until I say.",
        "Let me look. I am quieter than all of you together.",
        "Give me a minute and I will tell you what is waiting.",
        "There is another way in. There usually is.",
        "I have seen it. You are not going to enjoy this.",
    },

    HONOR = {
        "I kill what needs killing and I eat what I kill.",
        "A clean shot is a kindness. A bad one is carelessness.",
        "I do not hunt for sport. That is a sickness, not a craft.",
        "Respect the animal or leave it alone.",
        "Take only what you came for.",
    },

    LUCK = {
        "Straight arrows, friend.",
        "May you see them first.",
        "Good hunting. Bring something back.",
        "Keep downwind and keep quiet.",
        "May your quarry be slow and your aim be not.",
    },

    WARNING = {
        "Stop. Something is watching us.",
        "There are more of them than we were told.",
        "I do not like this ground. Too open, or not open enough.",
        "Wait. Listen. The birds have stopped.",
        "Back away slowly. Do not turn around.",
    },
}
end

-- ============================================================================
-- PRIEST
-- ============================================================================
do
-- Priest -- the class tab for a priest.
--
-- Two halves that do not quite agree with each other, which is the character.
-- Written so a Light-sworn human and a Forsaken of the Forgotten Shadow can
-- both find their half of it.


ns.Phrases.PRIEST = {
    LIGHT = {
        "The Light is not a weapon. It is a refusal to let go.",
        "I hold people together. It is less glorious than it sounds.",
        "It answers when I am steady. So I stay steady.",
        "Faith is a discipline, not a feeling.",
        "I have carried people who were already gone. It still mattered.",
    },

    SHADOW = {
        "The shadow is not evil. It is only what the Light does not reach.",
        "I have looked into it. It looked back, politely.",
        "There is power in the parts of the mind nobody visits.",
        "Do not be frightened. Or do. It makes no difference to it.",
        "I use both halves. Pretending otherwise would be a lie.",
        "The mind is a door. Most people never check whether it is locked.",
    },

    HEALING = {
        "Hold still. You are worse than you think.",
        "I have you. Breathe.",
        "Stop bleeding on things and let me work.",
        "You will live. You will also hear about this later.",
        "Mended. The scar is yours to explain.",
        "I cannot heal what you keep walking back into.",
    },

    FAITH = {
        "I believe on the days it is inconvenient. That is the whole test.",
        "Certainty is not faith. Certainty is just comfort.",
        "I have asked for things and been answered with silence. I kept asking.",
        "You do not need to share it. You only need to not spit on it.",
        "Something is listening. Whether it cares is a separate question.",
    },

    MERCY = {
        "Even that one deserved a clean end.",
        "I will not enjoy this. That is the line I keep.",
        "Cruelty is a choice and it is always available. Choose otherwise.",
        "Let them go. They are no use to anyone dead.",
        "I have seen enough suffering to stop finding it interesting.",
    },

    DOUBT = {
        "Some nights nothing answers. I still sit with it.",
        "Anyone who tells you they never doubted is selling something.",
        "I do not have answers. I have a practice.",
        "The silence is the hard part. Not the pain.",
        "I keep going because stopping helps nobody.",
    },

    DEATH = {
        "Death is not the enemy. Dying badly is.",
        "I have sat with the dying. It is quieter than you expect.",
        "Let them rest. They have earned it.",
        "I do not fear it. I simply have work first.",
        "Say what you need to say now. Later is not guaranteed.",
    },

    PRAYER = {
        "Give me a moment. I am asking for something.",
        "Peace to whoever died here.",
        "I will say the words. Whether anyone hears them is not my part.",
        "Rest. You are not needed any more.",
        "A moment of quiet, and then we go on.",
    },

    BLESSING = {
        "Go well. You will be looked after, one way or another.",
        "Strength to you, and the sense to use it.",
        "May what you believe in hold when you lean on it.",
        "Walk safely, friend.",
        "Be well. Come back and let me see for myself.",
    },

    WARNING = {
        "Something died badly here, and it has not finished.",
        "Stop. This place is heavy.",
        "I can feel it from here and I would rather not get closer.",
        "The dead here are not at rest. Somebody saw to that.",
        "Careful. Whatever is in here was once someone.",
    },
}
end

-- ============================================================================
-- MAGE
-- ============================================================================
do
-- Mage -- the class tab for a mage.
--
-- Precision and a slightly insufferable confidence. He is usually right, which
-- is what makes it insufferable.


ns.Phrases.MAGE = {
    ARCANE = {
        "Magic is a discipline. Anyone calling it a gift has not studied.",
        "The arcane is precise. It is the wielder who tends not to be.",
        "I did not find this power. I earned it, slowly and in libraries.",
        "Everything you find impressive, I find load-bearing.",
        "It is not mysterious. It is difficult. Those are different words.",
    },

    FIRE = {
        "Everything burns at the right temperature. Everything.",
        "Fire is the simplest answer and it is frequently correct.",
        "Stand back. I am about to be unsubtle.",
        "I can make this problem hot. That usually settles it.",
        "Yes, I meant to do that. Mostly.",
    },

    FROST = {
        "Cold buys time. Time is what wins fights.",
        "Do not chase it. It cannot go anywhere.",
        "I would rather freeze a problem than negotiate with it.",
        "Slowed, held, then finished. In that order.",
        "Frost is patient. So am I, when it suits me.",
    },

    PORTALS = {
        "Where do you want to be? Be specific.",
        "I can save you a week of walking. You could say thank you.",
        "Step through and do not touch the edges.",
        "Yes, it is safe. Reasonably.",
        "Everybody wants a portal and nobody wants to carry my reagents.",
    },

    FOOD = {
        "It is food. It is not a banquet. Eat it.",
        "Conjured, and it tastes like the idea of bread. You are welcome.",
        "I can feed this entire group. Try to remember that occasionally.",
        "Water is free. Gratitude, apparently, is expensive.",
        "Take it. It will vanish eventually and then you will miss it.",
    },

    STUDY = {
        "I read about this for a year before I tried it once.",
        "Somebody wrote this down so I would not have to die learning it.",
        "The library is not an escape from the world. It is a map of it.",
        "I will know the answer shortly. Give me the book.",
        "Ignorance is curable and most people refuse the treatment.",
    },

    POLYMORPH = {
        "He is a sheep now. He will be fine. Mostly fine.",
        "Do not hit the sheep.",
        "I have removed him from the conversation.",
        "Nobody touch that. It is temporary and it is load-bearing.",
        "The sheep is not a joke. The sheep is a strategy.",
    },

    DISDAIN = {
        "That was not a plan. That was a sequence of accidents.",
        "Fascinating. Wrong, but fascinating.",
        "I could explain, but you would have to want to understand.",
        "You are all very brave and I will be over here, thinking.",
        "Strength solves fewer problems than you have been told.",
    },

    BLESSING = {
        "Go well. Try not to need rescuing.",
        "Take some water and my sincere hopes.",
        "May your enemies be flammable.",
        "Safe travels. I will be here, being useful.",
        "Go. And remember which way the portal was.",
    },

    WARNING = {
        "Stop. The magic in here is wrong and I would like to know why.",
        "Somebody has been doing something ambitious and stupid.",
        "Do not touch that. I am not certain what it is yet.",
        "The weave here is torn. Step carefully.",
        "I am reading something I do not like. Back up.",
    },
}
end

-- ============================================================================
-- WARLOCK
-- ============================================================================
do
-- Warlock -- the class tab for a warlock.
--
-- Played rather than talked to. The addon already has a great deal to say
-- *about* warlocks, all of it suspicious; this is the other side of that
-- conversation, and it does not apologise.


ns.Phrases.WARLOCK = {
    FEL = {
        "Yes, it is fel. It is also working.",
        "I know exactly what this costs. I did the sum before you were worried.",
        "Everyone is frightened of this power until they need it.",
        "The green is not the problem. The people who use it badly are.",
        "I did not choose an easy craft. I chose an effective one.",
        "Call it corruption if you like. It has not corrupted the outcome.",
    },

    DEMON = {
        "He is bound, he is bitter, and he is mine.",
        "Do not talk to it. It will remember that you did.",
        "The leash is not a metaphor. I check it daily.",
        "It hates me. That is the correct relationship.",
        "He will do as he is told. The day he does not, I will handle it.",
        "Yes, it is looking at you. It looks at everyone.",
    },

    SOULS = {
        "A soul is a currency. I did not invent the exchange rate.",
        "I take what is already lost. Make of that what you will.",
        "These were spent long before I arrived.",
        "It is not theft if there was nobody left to rob.",
        "I keep the ledger honest. That is more than most can say.",
    },

    PACT = {
        "Everything is a bargain. Most people simply never read theirs.",
        "I signed knowing the terms. Who else here can say that?",
        "The deal is the deal. I do not whine about the price.",
        "Power is never free. At least mine has an invoice.",
        "I made a choice. I am not going to pretend it was forced on me.",
    },

    PAIN = {
        "This will hurt for a long time. That is the point.",
        "I do not need you dead quickly.",
        "Suffering is just damage with patience.",
        "It spreads. Try not to stand near your friends.",
        "You will have a while to think about this.",
    },

    POWER = {
        "I am the most dangerous thing in this room and everyone knows it.",
        "Fear me or do not. It changes nothing about what I can do.",
        "I did not come here to be liked.",
        "Strength you can see is the least interesting kind.",
        "There is more of this. I am being restrained.",
    },

    COST = {
        "I know what it did to the orcs. I am not an idiot.",
        "Every power has ruined someone. Mine is simply honest about it.",
        "I watch myself more carefully than any of you watch me.",
        "The day I stop being afraid of this is the day to worry.",
        "I carry it deliberately. That is not the same as carrying it lightly.",
    },

    MOCK = {
        "Pray harder. Perhaps it will start working.",
        "How brave. How loud. How unhelpful.",
        "You object to my methods and stand behind my results.",
        "Say it again with your sword. It was almost convincing.",
        "I have been judged by better and buried them.",
    },

    BLESSING = {
        "Go. Try not to owe anyone anything.",
        "May your bargains be clearly worded.",
        "Safe travels, and read what you sign.",
        "Go well. You will be fine. Probably.",
        "May whatever you serve be worth serving.",
    },

    WARNING = {
        "Something has been summoned here, and badly.",
        "Stop. I recognise this and I do not like recognising it.",
        "Whoever worked here did not know what they were doing.",
        "Do not break that circle. It is holding something.",
        "Back up. This is the sort of mistake I am qualified to notice.",
    },
}
end

-- ============================================================================
-- DRUID
-- ============================================================================
do
-- Druid -- the class tab for a druid.
--
-- Written so a night elf of Cenarius and a tauren of the Earth Mother can both
-- speak it: what is said is about the balance itself, not about who taught it.


ns.Phrases.DRUID = {
    SHAPES = {
        "I have been four things today and I am tired of all of them.",
        "The shape is a tool. I put it down when the work is done.",
        "You get used to claws. That is the part nobody warns you about.",
        "Give me a moment to be myself.",
        "Bear, cat, or something with wings. Pick one and I will manage.",
        "I remember being each of them. That is the strange part.",
    },

    NATURE = {
        "The wild is not gentle. It is only indifferent, which people confuse for peace.",
        "Everything here is eating something else. That is the arrangement.",
        "I do not protect nature. I am part of it, which is a harder job.",
        "Growth and rot are the same process viewed from different ends.",
        "Listen. It is saying something and it is not about us.",
    },

    BALANCE = {
        "Nothing is only one thing. Not the moon, not the sun, not me.",
        "Too much of any good is a blight.",
        "I hold two halves and neither of them wins.",
        "Balance is not a resting place. It is constant work.",
        "Push anything far enough and it becomes its opposite.",
    },

    THE_DREAM = {
        "I have slept in a place that was more real than this one.",
        "The Dream remembers the world as it should have been.",
        "Some nights I am not entirely here.",
        "There is a green world under this one. I have walked in it.",
        "You would not sleep well there. It is not restful, it is true.",
    },

    CLAWS = {
        "Teeth settle most arguments.",
        "I do not need a weapon. I grew one.",
        "Do not mistake fur for gentleness.",
        "I will open this one up. Stand clear.",
        "There is nothing civilised about the way I fight. There does not need to be.",
    },

    HEALING = {
        "Growth, not repair. It takes a moment longer and it holds.",
        "Hold still and let it knit.",
        "Life wants to continue. I am only helping it along.",
        "You will mend. Everything does, given the chance.",
        "Rest. That is also medicine, and it is free.",
    },

    PATIENCE = {
        "A tree does not hurry and it outlives all of us.",
        "Wait. Things arrive when they arrive.",
        "I have watched a season turn from one spot. This is nothing.",
        "Slow is not the same as stopped.",
        "Give it time. Most things resolve without our help.",
    },

    WILD = {
        "I sleep outside. Roofs make me restless.",
        "The road is a scar. Walk beside it.",
        "I know this country better than the people who mapped it.",
        "Out here I am not a guest.",
        "Cities are just very dense forests with worse manners.",
    },

    BLESSING = {
        "Grow well, friend.",
        "May the road be soft and the season kind.",
        "Go. The wild will not mind you passing through.",
        "Rest when you can. It is not weakness, it is sense.",
        "May you mend faster than you break.",
    },

    WARNING = {
        "This ground is sick. Something poisoned it deliberately.",
        "Stop. Nothing has grown here in a long time.",
        "The balance is broken here, and not by accident.",
        "Careful. What lives in this place should not.",
        "Do not drink that. Do not touch that. Come away.",
    },
}
end

-- ============================================================================
-- ATTITUDE
-- ============================================================================
do
-- Attitude -- personality. The player decides who deserves it.


ns.Phrases.ATTITUDE = {
    ANGRY = {
        "Enough.",
        "Do not test me today.",
        "I have been patient. I am finished being patient.",
        "Say that again. Slowly. I want to be certain.",
        "My axe is not a threat. It is simply nearby.",
    },

    SUSPICIOUS = {
        "I do not trust this.",
        "Something here smells wrong, and it is not the corpses.",
        "I am watching. I am always watching.",
        "Explain yourself. Slowly and completely.",
        "I have been lied to before. I learned the shape of it.",
    },

    MOCK = {
        "Impressive. For a first attempt.",
        "That was almost a plan.",
        "You talk a great deal for someone standing behind me.",
        "I have seen tauren calves fight better. Younger ones.",
        "Do continue. I am learning what not to do.",
    },

    THREATEN = {
        "Walk away. I will not say it twice.",
        "You are one word from a very short conversation.",
        "I have killed for less. I try not to. Do not make it harder.",
        "The earth beneath you is listening to me, not you.",
        "Choose carefully. I am in no mood to be merciful.",
    },

    IMPRESSED = {
        "Now that was worth watching.",
        "Hah! Do that again.",
        "I did not expect that. I am rarely surprised.",
        "Well. You have my attention.",
        "That was genuinely well done. I do not say it lightly.",
    },

    DISAPPOINTED = {
        "That was beneath you.",
        "I expected better. That is why I am saying anything at all.",
        "No. Just no.",
        "You are capable of more. That is what makes this worse.",
        "I will not shout about it. I will simply remember it.",
    },

    CONFUSED = {
        "I have no idea what just happened.",
        "Run that past me again.",
        "I do not understand, and I dislike not understanding.",
        "Explain that again. In fewer words.",
        "I have questions. None of them are polite.",
        "Either I am slow today or that made no sense.",
    },

    ANNOYED = {
        "Are we finished?",
        "Yes. Wonderful. Can we move?",
        "This is a poor use of a perfectly good day.",
        "I am not angry. I am simply done listening.",
        "We have been at this far longer than it deserves.",
        "Say it once more and I will simply start walking.",
    },

    RESPECT = {
        "You have my respect. Do not waste it.",
        "There is honor in you. I see it.",
        "You are worth taking seriously. Few are.",
        "Whatever else is true, you fight with honor.",
        "I have no quarrel with you. Only respect.",
    },
}
end

-- ============================================================================
-- CLASSES
-- ============================================================================
do
-- Classes -- class-flavored phrases, added on top of the generic PERSON pools.
-- Keys are the class tokens returned by UnitClass.


ns.Phrases.CLASS = {
    WARRIOR = {
        PRAISE = {
            "Strong shield, {name}. Keep it between me and them.",
            "You hold the line well, {name}.",
            "A warrior who stands his ground deserves respect, {name}.",
            "Strong shield, {name}. Glad it was in front of me.",
            "{name}, you take a hit like the earth takes rain.",
        },
        THANK = {
            "You took that blow for me, {name}. I noticed.",
            "{name}, my thanks. You stood where I could not.",
        },
        JOKE = {
            "{name}, you fight like an orc. I mean that kindly.",
            "No magic, no spirits, just rage and a large weapon. I respect the simplicity, {name}.",
        },
    },

    HUNTER = {
        PRAISE = {
            "Clean shot, {name}. The wind carried it true.",
            "{name}, your beast fights as well as you do.",
            "You see things before the rest of us, {name}. Keep doing that.",
            "A steady hand, {name}. The elements favor patience.",
        },
        JOKE = {
            "{name}, your pet has better manners than most orcs I know.",
            "Feed the beast, {name}. An angry companion is a shared problem.",
        },
    },

    ROGUE = {
        PRAISE = {
            "I barely saw you fight, {name}. I suppose that means you did it well.",
            "Quick blades, {name}.",
            "You strike from shadows, {name}. Strange way to fight, but effective.",
            "{name}, the thing was dead before it knew you existed. Efficient.",
        },
        JOKE = {
            "{name}, stop appearing behind me. The spirits warn me, and it is embarrassing.",
            "One day, {name}, I will hear you coming. Not today.",
        },
        WARN = {
            "{name}, the shadows do not hide you from everything.",
        },
    },

    PRIEST = {
        PRAISE = {
            "Your faith kept us standing, {name}.",
            "Your healing honors you, {name}.",
            "{name}, we walk out of here because of you.",
            "You mend what the fight breaks, {name}. That is no small calling.",
        },
        THANK = {
            "{name}, I was nearly with the ancestors. You had other plans.",
            "My thanks, {name}. My spirit was halfway gone.",
        },
        RESPECT = {
            "Different spirits, {name}, but the same listening. I respect that.",
        },
    },

    SHAMAN = {
        PRAISE = {
            "The elements speak to us both, {name}.",
            "Good to fight beside another who listens, {name}.",
            "{name}, your totems are well placed. I notice such things.",
            "We call the same storm, {name}. It answered you well.",
        },
        JOKE = {
            "{name}, between the two of us this ground is more totem than dirt.",
            "Try not to step on my totems, {name}. I will know.",
        },
        RESPECT = {
            "{name}, you walk the path Thrall opened. So do I. That is enough.",
        },
    },

    MAGE = {
        PRAISE = {
            "Good magic, {name}. Try not to burn the totems.",
            "Your fire is useful, {name}. Mostly.",
            "{name}, I do not understand what you do. It works. That is enough.",
            "Arcane is a cold thing, {name}, but you wield it well.",
        },
        JOKE = {
            "{name}, the food you conjure tastes like a rumor. My thanks anyway.",
            "Send me somewhere useful, {name}. Preferably not into a wall.",
        },
        WARN = {
            "{name}, that magic came from somewhere. Remember to ask where.",
        },
    },

    WARLOCK = {
        PRAISE = {
            "Your magic helped us, {name}. I still do not trust it.",
            "I respect the fighter, {name}. The magic is another matter.",
            "That worked, {name}. I will not pretend I enjoyed watching it.",
            "You are useful, {name}. That is the word I have chosen.",
        },
        THANK = {
            "You saved us, {name}. With that. I am still deciding how I feel.",
            "My thanks, {name}. The ancestors will hear a shortened version.",
        },
        DISTRUST = {
            "I am watching you, {name}. Nothing personal. Entirely personal.",
            "{name}, I have seen where that road ends. Our people walked it once.",
            "You have not earned my distrust, {name}. Your craft did that long ago.",
            "I will fight beside you, {name}. I will not turn my back.",
            "The spirits go quiet around you, {name}. That tells me something.",
        },
        DEMON = {
            "{name}... keep that demon under control.",
            "Your pet is looking at me, {name}. Tell it not to.",
            "That thing is a slave, {name}, and slaves remember.",
            "Keep it away from my totems, {name}. I will not ask twice.",
            "I have seen what happens when the leash slips, {name}. So have you.",
        },
        FEL_MAGIC = {
            "Fel magic nearly destroyed our people once. Remember that, {name}.",
            "{name}, that green fire is the same fire that put us in chains.",
            "The earth still screams where fel has touched it, {name}. Ask it yourself.",
            "Every orc alive carries the price of that magic, {name}. Do not spend more.",
            "I do not hate you, {name}. I hate what you borrowed it from.",
        },
    },

    DRUID = {
        PRAISE = {
            "You listen to the wild, {name}. That is close enough to my path.",
            "{name}, the elements and your wild gods seem to agree today.",
            "Whatever shape you wear, {name}, you fight well in it.",
            "Balance is hard, {name}. You keep it.",
        },
        JOKE = {
            "{name}, pick a shape and stay in it. I am becoming dizzy.",
            "You sleep more than any orc I know, {name}, and you still fight better than most.",
        },
        RESPECT = {
            "The tauren taught you well, {name}. That is a good lineage.",
        },
    },

    PALADIN = {
        PRAISE = {
            "Your Light holds, {name}. I will not argue with results.",
            "{name}, you fight with conviction. I understand conviction.",
            "That was well done, {name}. Your faith is not idle.",
        },
        RESPECT = {
            "We do not pray the same way, {name}. We stand the same way.",
            "{name}, the Light is not my path. Your honor is plain enough regardless.",
        },
        JOKE = {
            "{name}, your Light is very bright. Some of us are trying to see the fight.",
        },
    },
}
end

-- ============================================================================
-- RACES
-- ============================================================================
do
-- Races -- race-flavored phrases. These supplement the generic pools,
-- they never replace them. Keys are UnitRace tokens, uppercased.


ns.Phrases.RACE = {
    ORC = {
        RESPECT = {
            "Strength and honor, brother.",
            "{name}, we carry the same history. Let us carry it well.",
            "An orc who fights with honor, {name}. That is the whole point of us.",
        },
        PRAISE = {
            "That was orcish work, {name}. The good kind.",
            "{name}, our ancestors saw that and they were pleased.",
        },
        JOKE = {
            "{name}, you are almost as stubborn as I am. Almost.",
        },
    },

    TROLL = {
        RESPECT = {
            "The Darkspear stand with the Horde. So do I, {name}.",
            "{name}, your people gave us a home when we had none. I have not forgotten.",
            "There is old strength in the Darkspear, {name}. I see it in you.",
        },
        PRAISE = {
            "{name}, your loa and my spirits seem to be getting along today.",
        },
        JOKE = {
            "{name}, I still do not understand your jokes. I laugh anyway.",
        },
    },

    TAUREN = {
        RESPECT = {
            "Your people have stood beside mine when we needed friends. You have my respect, {name}.",
            "{name}, the tauren taught the orcs how to listen again. That debt is not small.",
            "There is no steadier ally than a tauren, {name}. None.",
            "Earth Mother keep you, {name}. I mean it sincerely.",
        },
        PRAISE = {
            "{name}, you fight the way the earth moves. Slowly, then all at once.",
        },
        JOKE = {
            "{name}, you are the calmest person here and I find that suspicious.",
        },
    },

    SCOURGE = {
        RESPECT = {
            "You fight well, {name}. Whatever else we may disagree on, I respect that.",
            "{name}, the spirits have nothing to say about you. I have decided that is not your fault.",
            "You chose the Horde, {name}. That choice counts for something with me.",
        },
        PRAISE = {
            "That was cold work, {name}. Effective, but cold.",
        },
        WARN = {
            "{name}, whatever your Queen wants, we are in this fight together today.",
        },
    },

    BLOODELF = {
        RESPECT = {
            "You have lost a great deal, {name}. So did we. That is a kind of kinship.",
            "{name}, you fight for the Horde. That is what I judge you by.",
        },
        PRAISE = {
            "Elegant, {name}. I would not fight that way, but it worked.",
        },
        WARN = {
            "{name}, be careful what you draw that power from. My people learned that lesson badly.",
        },
        JOKE = {
            "{name}, you look far too clean for a dungeon.",
        },
    },
}
end

-- ============================================================================
-- TARGET
-- ============================================================================
do
-- Target -- phrases aimed at whoever you have selected in the world.
-- Every line here names the person: when you speak to someone in SAY,
-- nobody nearby should have to guess who he meant.


-- Friendly targets reuse the PERSON pools from the PARTY section for thanks, praise
-- and the rest. Only greetings need their own, because the GENERAL ones name
-- nobody.
ns.Phrases.TARGET = {
    HELLO = {
        "Strength and honor, {name}.",
        "Well met, {name}.",
        "Greetings, {name}. You have the look of someone with somewhere to be.",
        "Hail, {name}. May the wind be at your back.",
        "{name}. You are still upright. That is worth something these days.",
    },

    PARTY = {
        "{name}. We are killing the same things. Shall we do it together?",
        "Group with me, {name}. Two blades are better than one, and I have seen yours.",
        "{name}, this goes faster with company. Are you interested?",
        "I could use a second, {name}. Say the word and I will send the invite.",
        "Party up, {name}? I promise to be useful and only occasionally stubborn.",
        "{name}, I am headed the same way you are. We may as well go together.",
    },

    TRADE = {
        "{name}, I have something for you. Open a trade.",
        "Hold on, {name}. This is worth more to you than to me.",
        "{name}. Trade with me, I am not using this.",
        "I found something you can use, {name}. Take it.",
        "{name}, let me hand this over before I forget I have it.",
        "This belongs in your hands, {name}, not my bags.",
    },

    DUEL = {
        "{name}. A friendly bout. No grudges after.",
        "Show me what you can do, {name}. Nothing at stake but pride.",
        "{name}, I have been itching for a proper fight. Interested?",
        "Draw on me, {name}. We both walk away from this one.",
        "{name}, let us settle who is better the honest way.",
    },

    HELP_OFFER = {
        "{name}, you look like you could use a hand. Mine is free.",
        "Need help with that, {name}?",
        "{name}. That is too much for one. Let me in.",
        "I can take some of that off you, {name}. Say the word.",
        "{name}, I am not busy and you clearly are.",
        "Stand aside if you like, {name}, or stand with me. Either way it dies.",
    },

    HELP_NEED = {
        "{name}, I could use a hand here.",
        "This is more than I can manage alone, {name}. Help me.",
        "{name}. I am not too proud to ask. I am asking.",
        "Lend me your strength, {name}. I will return it.",
        "{name}, I need help, and you are the one standing here.",
        "I would rather ask than die stubborn, {name}. Help.",
    },

    OFFER = {
        "{name}, do you need anything before we move?",
        "Is there something I can do for you, {name}?",
        "{name}, say it if you need it. I do not read minds.",
        "Before we go, {name} -- anything?",
        "{name}, I have supplies and time. Both are yours if you need them.",
    },

    GOODBYE = {
        "Safe roads, {name}.",
        "Until next time, {name}.",
        "Go well, {name}. Keep your weapon close.",
        "Until the road brings us together again, {name}.",
        "Farewell, {name}. Keep your weapon close.",
        "{name}. We part. That is all it is.",
    },
}

-- Hostile targets: Alliance, hostile creatures, duel opponents. The intents are
-- named ENEMY_* on purpose, so the engine never mixes in the race lines written
-- for a brother in arms.
ns.Phrases.ENEMY = {
    ENEMY_CHALLENGE = {
        "{name}. Draw your weapon or walk away.",
        "You have been looking at me too long, {name}. Decide.",
        "Come then, {name}. Let the earth remember this fight.",
        "{name}, I am right here. That is the whole invitation.",
        "One of us walks away from this, {name}. I am confident about which.",
        "Face me properly, {name}. I will not chase you.",
    },

    ENEMY_TAUNT = {
        "{name}, is that the best you have?",
        "You are trying very hard, {name}. It shows.",
        "Is that all of it, {name}?",
        "You fight like you are afraid of the ground, {name}. You should be.",
        "{name}, I have been struck harder by weather.",
        "Keep swinging, {name}. One of them may land.",
        "{name}, this is the part where you run. Most of them do.",
    },

    ENEMY_MOCK = {
        "Impressive, {name}. For a first attempt.",
        "{name}, that was almost a plan.",
        "You talk a great deal, {name}, for someone bleeding.",
        "{name}, do continue. I am learning what not to do.",
        "The Alliance sent you, {name}? They must be busy.",
        "I would mock you properly, {name}, but you seem to have it handled.",
    },

    ENEMY_RESPECT = {
        "That was well fought, {name}. I will say so once.",
        "You did not make that easy, {name}. Good.",
        "{name}, you fought better than the cause deserved.",
        "{name}. You fight with honor. That is rarer than skill, on either side.",
        "I will not pretend that was easy, {name}. You earned it.",
        "{name}, we are enemies. That does not make you nothing.",
        "You did not run, {name}. I will remember that about you.",
        "A worthy fight, {name}. Go and heal. Then find me again.",
    },

    ENEMY_VICTORY = {
        "It is finished, {name}. Get up when you can.",
        "Stay down, {name}.",
        "It is finished, {name}. Get up when you are able.",
        "The earth held, {name}. You did not.",
        "You fought, {name}. It was not enough. There is no shame in the first part.",
        "Tell them who did this, {name}. Say it properly.",
    },

    ENEMY_WARNING = {
        "Walk away, {name}. I will not say it twice.",
        "{name}, you are one step from a very short conversation.",
        "I have killed for less, {name}. I try not to. Do not make it harder.",
        "The ground beneath you is listening to me, {name}, not you.",
        "Choose carefully, {name}. I am in no mood to be merciful.",
    },
}

-- Race flavor for Alliance targets. Pure data: the engine already supplements
-- pools by race token, so these simply add to what is above.
local ALLIANCE = {
    HUMAN = {
        ENEMY_TAUNT = {
            "{name}, your kind builds fine walls. Let us see how you do without one.",
            "Stormwind is far away, {name}. No one is coming.",
        },
        ENEMY_RESPECT = {
            "{name}, your people and mine have hated each other for good reasons. You are still worth respecting.",
            "I have fought humans who fought like cowards, {name}. You are not one of them.",
        },
    },
    DWARF = {
        ENEMY_TAUNT = {
            "{name}, you dig up the past for a living. Today you join it.",
            "All that armor, {name}, and still so easy to find.",
        },
        ENEMY_RESPECT = {
            "{name}, your people are stubborn as stone. I mean that well.",
            "A dwarf who does not yield, {name}. The ancestors understand that.",
        },
    },
    NIGHTELF = {
        ENEMY_TAUNT = {
            "{name}, ten thousand years and you still fight like that?",
            "The shadows will not hide you from the earth, {name}.",
        },
        ENEMY_RESPECT = {
            "{name}, your people listen to the wild. That is not so far from my own path.",
            "I do not forgive what was done in Ashenvale, {name}. I still know honor when I see it.",
        },
    },
    GNOME = {
        ENEMY_TAUNT = {
            "{name}, I nearly stepped on you. That would have been an undignified end for us both.",
            "Whatever that machine does, {name}, it is not doing it.",
        },
        ENEMY_RESPECT = {
            "{name}, small and unafraid. The spirits notice that sort of thing.",
            "You fight above your size, {name}. Take that as praise.",
        },
    },
    DRAENEI = {
        ENEMY_TAUNT = {
            "{name}, you fled a world my people burned. Now you stand on mine.",
            "Your Light is very bright, {name}. It will not hold the earth.",
        },
        ENEMY_RESPECT = {
            "{name}, our peoples share a wound. Neither of us chose it.",
            "I know what the fel did to your world, {name}. I know what it did to mine.",
        },
    },
}

ns.Phrases.RACE = ns.Phrases.RACE or {}
for raceToken, pools in pairs(ALLIANCE) do
    ns.Phrases.RACE[raceToken] = ns.Phrases.RACE[raceToken] or {}
    for intent, lines in pairs(pools) do
        ns.Phrases.RACE[raceToken][intent] = lines
    end
end
end

-- ============================================================================
-- SELF
-- ============================================================================
do
-- Self -- lines flagged for who you are playing.
--
-- Three axes: CLASS, RACE and FACTION. They merge in that order, and a layer's
-- `replace` wipes only what was merged before it -- so a race can take over the
-- shared voice while faction flavour still lands on top, and a faction can take
-- over in turn. See the RACE section below for how `replace` is written. Each is keyed by the token the game
-- reports for your character, and each holds the same shape underneath --
-- category, then intent, then lines. They are added to the shared pools, so the
-- buttons stay the same everywhere: "Ready" is still "Ready", but a shaman
-- answers with totems and a rogue with blades. A line flagged for one value
-- never reaches a character with another.
--
-- Growing this is data, not code. Add a class token, a race token or a faction
-- token here and the engine picks it up. Nothing else needs to change.


ns.Phrases.SELF = {}

ns.Phrases.SELF.CLASS = {
    SHAMAN = {
        GENERAL = {
            HELLO = {
                "Greetings. The elements are quiet today. That is usually good.",
            },
            READY = {
                "Totems set. Say the word.",
                "The elements are with me. Let us begin.",
            },
            DISAGREE = {
                "The elements do not agree with you. Neither do I.",
            },
        },

        PARTY = {
            READY = {
                "Totems are down. I am set.",
                "The elements are willing. So am I.",
                "Ready when you are. I have my mana and my patience.",
            },
            WIPE = {
                "The elements warned me. I did not listen either.",
                "My totems survived. Nothing else did.",
            },
            BOSS = {
                "Mind the totems. Mind each other.",
            },
            WAIT = {
                "Wait. Let me set the totems.",
            },
            MANA = {
                "Give me a moment. The elements are willing. My mana is not.",
                "Hold. I cannot call upon the elements with an empty mind.",
                "The spirits answer. They do not answer for free.",
            },
        },

        PERSON = {
            WARN = {
                "The elements are uneasy, {name}. So am I.",
            },
            JOKE = {
                "{name}, stand behind the totems. They are worth more than both of us.",
            },
        },

        HORDE = {
            BATTLE_CRY = {
                "The elements are with us! Forward!",
                "Come then! I have totems and a bad temper!",
            },
        },

        ATTITUDE = {
            ANGRY = {
                "The elements are angry. They learned it from me.",
            },
            ANNOYED = {
                "I have totems older than this argument.",
                "The elements are patient. I am a shaman, not an element.",
            },
        },

        TARGET = {
            HELLO = {
                "The elements greet you, {name}. So do I.",
            },
            PARTY = {
                "{name}, I keep the totems up and the wounded standing. Group with me.",
            },
            OFFER = {
                "{name}, I can bring you back if it comes to that. Hold still when it does.",
                "I can put totems down for you, {name}. Say which ones.",
                "{name}, if you fall, the spirits and I will have words with them. Then I will raise you.",
                "Need water or a shield of it, {name}? I have both.",
            },
            HELP_OFFER = {
                "{name}, I can keep you standing. That is most of what I do.",
            },
        },

        ENEMY = {
            ENEMY_CHALLENGE = {
                "{name}, the elements are awake and I am in a mood.",
                "Step forward, {name}. I have totems to spare and patience I do not.",
            },
            ENEMY_TAUNT = {
                "You brought that to a fight with a shaman, {name}? Bold.",
            },
        },
        WHISPER = {
            FAVOUR = {
                "I can do that, {name}. Come to me and I will set it down.",
                "Yes. Stand near me and you will feel it.",
            },
        },
    },

    ROGUE = {
        GENERAL = {
            HELLO = {
                "Greetings. I saw you before you saw me. Do not take it personally.",
            },
            READY = {
                "Blades are out. Say the word.",
                "I am where I need to be. You simply cannot see it.",
            },
            DISAGREE = {
                "No. I have watched this go wrong before, from closer than you did.",
            },
        },

        PARTY = {
            READY = {
                "Ready. I have been in position for some time.",
                "Blades are ready. So am I.",
                "Say the word and it is already done.",
            },
            WIPE = {
                "I saw that coming. I was too far ahead to say so.",
                "I got out. That is the one thing I am reliably good at.",
            },
            BOSS = {
                "I will take the back of it. Keep its eyes on you.",
            },
            WAIT = {
                "Wait. Let me look at this first.",
            },
            MANA = {
                "Hold. I need a breath, not a drink.",
            },
        },

        PERSON = {
            WARN = {
                "{name}, there is something behind you. I am not joking.",
            },
            JOKE = {
                "{name}, if you keep standing in front, I will keep standing behind. It is a good arrangement.",
            },
        },

        HORDE = {
            BATTLE_CRY = {
                "They will not see us coming! Move!",
                "Quietly, then all at once! For the Horde!",
            },
        },

        ATTITUDE = {
            ANGRY = {
                "I have been patient in the dark for a long time. I am done being patient.",
            },
            ANNOYED = {
                "I could have ended this argument three different ways by now.",
                "I am a blade, not a diplomat. Somebody else talk.",
            },
        },

        TARGET = {
            HELLO = {
                "{name}. I have been standing here a while. You did not notice.",
            },
            PARTY = {
                "{name}, I will go ahead and tell you what is coming. Group with me.",
            },
            OFFER = {
                "{name}, if you are carrying a locked box, I can open it. No charge.",
                "I can go ahead and look, {name}. It costs you nothing.",
                "{name}, any lock you cannot open, bring it to me.",
                "Need something scouted, {name}? That is the one thing I am reliably good at.",
            },
            HELP_OFFER = {
                "{name}, I can take the one at the back before it knows we are here.",
            },
        },

        ENEMY = {
            ENEMY_CHALLENGE = {
                "{name}, I am already closer than you think. Turn around.",
                "Draw it, {name}. I would rather do this facing you.",
            },
            ENEMY_TAUNT = {
                "You never saw me coming, {name}. You still do not.",
            },
        },
        WHISPER = {
            FAVOUR = {
                "I can open it, {name}. Bring it to me and ask no questions.",
                "Locks are not a problem. Come and find me.",
                "Yes. I will open it, and I will not look inside. Probably.",
            },
        },
    },

    WARRIOR = {
        GENERAL = {
            READY = { "Ready. I have been ready since I put this on.",
                      "Say when. I am not the one who needs a moment." },
            DISAGREE = { "No. I have seen that go wrong from the front." },
        },
        PARTY = {
            READY = { "Ready. I go in first, as usual.",
                      "Shield is up. Point me at it." },
            WIPE  = { "That was my fault. I lost the line and you all followed it down.",
                      "I should have held. Next time I hold." },
            BOSS  = { "I will take the front. Nobody stands ahead of me." },
            WAIT  = { "Hold. Let me get in position first." },
            MANA  = { "Give me a second. I need to work up some anger." },
        },
        PERSON = {
            WARN = { "{name}, get behind me." },
            JOKE = { "{name}, if I go down, step over me and keep swinging." },
        },
        ATTITUDE = {
            ANGRY   = { "Say that once more and we will do this properly." },
            ANNOYED = { "I could have killed something in the time this has taken." },
        },
        ENEMY = {
            ENEMY_CHALLENGE = { "{name}. Just you and me. Put it down or pick it up." },
            ENEMY_TAUNT     = { "You are still standing, {name}. I can fix that." },
        },
        TARGET = {
            HELLO = { "{name}. You look like you can hold a line." },
            OFFER = { "{name}, I will take the hits if you need someone to." },
        },
    },

    PALADIN = {
        GENERAL = {
            READY = { "Ready. The Light does not keep anyone waiting.",
                      "I am prepared. I usually am." },
            DISAGREE = { "No. I cannot go along with that." },
        },
        PARTY = {
            READY = { "Ready. Blessings are up.",
                      "Say the word. You are all warded." },
            WIPE  = { "I could not hold them all. I am sorry.",
                      "The Light was there. I was not fast enough." },
            BOSS  = { "Stay within my reach. That is not a suggestion." },
            WAIT  = { "Wait. Let me put the blessings back on." },
            MANA  = { "A moment. I cannot call on the Light with nothing left." },
        },
        PERSON = {
            WARN = { "{name}, do not do that. I am asking once." },
            JOKE = { "{name}, I will pray for you. You seem to need it." },
        },
        ATTITUDE = {
            ANGRY   = { "You are testing something that does not bend." },
            ANNOYED = { "I have been patient. It is a virtue with a limit." },
        },
        ENEMY = {
            ENEMY_CHALLENGE = { "{name}, you have been judged. Draw." },
            ENEMY_TAUNT     = { "The Light sees you, {name}. It is not impressed." },
        },
        TARGET = {
            HELLO = { "The Light keep you, {name}." },
            OFFER = { "{name}, I can shield you or mend you. Say which." },
        },
        WHISPER = {
            FAVOUR = {
                "I can bless you, {name}. Stand still.",
                "Yes. Come here and I will see to it.",
                "Gladly, {name}. It costs me nothing to help you.",
            },
        },
    },

    HUNTER = {
        GENERAL = {
            READY = { "Ready. I have been watching the road for a while.",
                      "Say when. My aim does not wander." },
            DISAGREE = { "No. I have seen what is out that way." },
        },
        PARTY = {
            READY = { "Ready. Traps are set.",
                      "In position. So is he." },
            WIPE  = { "I pulled that. I will not pretend otherwise.",
                      "We walked into it. I should have scouted further." },
            BOSS  = { "I will mark it. Kill what I mark." },
            WAIT  = { "Wait. Let me set a trap first." },
            MANA  = { "Hold. I need a moment and so does he." },
        },
        PERSON = {
            WARN = { "{name}, there is something you have not seen." },
            JOKE = { "{name}, my pet likes you. That is worth more than it sounds." },
        },
        ATTITUDE = {
            ANGRY   = { "I have been very patient and I am putting that down now." },
            ANNOYED = { "I could have tracked something halfway across the zone by now." },
        },
        ENEMY = {
            ENEMY_CHALLENGE = { "{name}. You are in the open. Think about that." },
            ENEMY_TAUNT     = { "I have had you in my sights for a while, {name}." },
        },
        TARGET = {
            HELLO = { "{name}. I saw you before you saw me. No offence meant." },
            OFFER = { "{name}, I can scout ahead or mark your target. Either." },
        },
    },

    PRIEST = {
        GENERAL = {
            READY = { "Ready. Try not to make it difficult.",
                      "I am prepared. You are the variable." },
            DISAGREE = { "No. I have held people together after decisions like that." },
        },
        PARTY = {
            READY = { "Ready. Stay in my line of sight.",
                      "Buffed and waiting. Go when you like." },
            WIPE  = { "I ran out. I am sorry -- there were too many of you falling.",
                      "I could not reach you in time. I will be closer." },
            BOSS  = { "Do not stand where I cannot see you." },
            WAIT  = { "Wait. Let me get everyone back up." },
            MANA  = { "Drinking. Nobody dies until I say so." },
        },
        PERSON = {
            WARN = { "{name}, stop. I cannot heal what you are about to do." },
            JOKE = { "{name}, I keep you alive. You could at least stand still." },
        },
        ATTITUDE = {
            ANGRY   = { "I spend my days keeping people alive. Do not test my mood." },
            ANNOYED = { "I have talked people through worse than this argument." },
        },
        ENEMY = {
            ENEMY_CHALLENGE = { "{name}, I would rather not. You are insisting." },
            ENEMY_TAUNT     = { "Your mind is louder than your sword, {name}. And emptier." },
        },
        TARGET = {
            HELLO = { "Peace, {name}. You look like you have been walking a while." },
            OFFER = { "{name}, I can mend that. Hold still." },
        },
        WHISPER = {
            FAVOUR = {
                "I can buff you, {name}. Stand still for one moment.",
                "Yes. Come to me and I will see you right.",
                "I can do that, {name}. The Light is not in short supply.",
            },
        },
    },

    MAGE = {
        GENERAL = {
            READY = { "Ready. I have been ready and reading.",
                      "Prepared. Obviously." },
            DISAGREE = { "No. And I can tell you precisely why." },
        },
        PARTY = {
            READY = { "Ready. Food and water are on the floor, help yourselves.",
                      "Intellect is up. Use it." },
            WIPE  = { "I pulled aggro. I know. I am aware.",
                      "That was survivable. It simply was not survived." },
            BOSS  = { "I will sheep the extra one. Do not hit the sheep." },
            WAIT  = { "Wait. I am making food, unless you enjoy starving." },
            MANA  = { "Drinking. Unless you would like to melee it." },
        },
        PERSON = {
            WARN = { "{name}, move. I am about to make this area unpleasant." },
            JOKE = { "{name}, I can turn you into a sheep. Bear that in mind." },
        },
        ATTITUDE = {
            ANGRY   = { "I am rarely angry. Notice that I am." },
            ANNOYED = { "This could have been resolved three sentences ago." },
        },
        ENEMY = {
            ENEMY_CHALLENGE = { "{name}. Come closer. Or do not, it makes no difference." },
            ENEMY_TAUNT     = { "You brought a sword to this, {name}. Bold." },
        },
        TARGET = {
            HELLO = { "{name}. Do you need a portal? Everyone needs a portal." },
            OFFER = { "{name}, I can feed you or send you somewhere. Your choice." },
        },
        -- What people whisper a mage for, in the order they ask for it.
        WHISPER = {
            FAVOUR = {
                "I can portal you, {name}. Come to a city and stand still.",
                "Food and water, {name}? Say when and where.",
                "Yes. Walk to me and try not to die on the way.",
            },
            BUSY = { "{name}, I am not a taxi service. Today I am, but say it nicely." },
        },
    },

    WARLOCK = {
        GENERAL = {
            READY = { "Ready. He is ready too, which is the harder part.",
                      "Prepared, and the terms are settled." },
            DISAGREE = { "No. I have read the small print on ideas like that." },
        },
        PARTY = {
            READY = { "Ready. Summon whoever is missing and let us start.",
                      "Everything is bound and waiting." },
            WIPE  = { "My demon broke loose. It happens. Rarely.",
                      "I overspent. That is my error and I own it." },
            BOSS  = { "I will banish the extra one. Do not break it." },
            WAIT  = { "Wait. I am making healthstones, which you will all want later." },
            MANA  = { "A moment. I am converting health into usefulness." },
        },
        PERSON = {
            WARN = { "{name}, step away from him. He bites when he is bored." },
            JOKE = { "{name}, take a healthstone. I am not being kind, I am being efficient." },
        },
        ATTITUDE = {
            ANGRY   = { "I have things at my disposal that I am choosing not to use." },
            ANNOYED = { "I could end this conversation permanently. I am being polite." },
        },
        ENEMY = {
            ENEMY_CHALLENGE = { "{name}. Let us find out what you are worth." },
            ENEMY_TAUNT     = { "You will have a long time to regret this, {name}." },
        },
        TARGET = {
            HELLO = { "{name}. Yes, it is looking at you. Ignore it." },
            OFFER = { "{name}, take a stone. It costs you nothing and me very little." },
        },
        -- The summon. It is always the summon.
        WHISPER = {
            FAVOUR = {
                "I can summon you, {name}. I need two others to help me pull.",
                "A healthstone, {name}? Take it and stop dying.",
                "Yes. Find me two bodies for the ritual and you are there.",
            },
            BUSY = { "{name}, everyone wants a summon and nobody wants to help cast it." },
        },
    },

    DRUID = {
        GENERAL = {
            READY = { "Ready. Whichever shape you need.",
                      "I am prepared. Say which of me you want." },
            DISAGREE = { "No. That is out of balance and it will show." },
        },
        PARTY = {
            READY = { "Ready. Mark of the Wild is on everyone.",
                      "Set. I can tank, heal or kill -- decide before we pull." },
            WIPE  = { "I tried to be three things at once. That was the mistake.",
                      "I could have shifted sooner. I hesitated." },
            BOSS  = { "I will hold it or heal you. Tell me which before we start." },
            WAIT  = { "Wait. Let me buff everyone properly." },
            MANA  = { "A moment. Shifting costs more than it looks." },
        },
        PERSON = {
            WARN = { "{name}, that is out of balance. Step back." },
            JOKE = { "{name}, I have been asleep for a hundred years and I am still less tired than you." },
        },
        ATTITUDE = {
            ANGRY   = { "You are about to meet a different shape of me." },
            ANNOYED = { "A season would have turned in the time this has taken." },
        },
        ENEMY = {
            ENEMY_CHALLENGE = { "{name}. The wild has no opinion about you. I do." },
            ENEMY_TAUNT     = { "You fight like something that has never been hunted, {name}." },
        },
        TARGET = {
            HELLO = { "Well met, {name}. The season is kind today." },
            OFFER = { "{name}, I can mend you or ward you. Say which." },
        },
        WHISPER = {
            FAVOUR = {
                "I can help, {name}. Where are you standing?",
                "Yes. Give me a moment to change shape and I am with you.",
                "That I can do. Come to me, or tell me where to go.",
            },
        },
    },
}

-- Your own race.
--
-- Read this before adding one. The shared pools in the GENERAL, PARTY,
-- ATTITUDE and TARGET sections are NOT neutral: they are written in an
-- orcish register -- blunt, proud, ancestor-minded, "strength and honor". They
-- work unchanged for an orc and they are the fallback for everyone else, which
-- is why a troll or a tauren sounds faintly orcish today.
--
-- Giving a race its own voice therefore comes in two flavours:
--
--   * ADD -- a handful of lines that join the shared pool, for a race that is
--     close enough to the default register.
--
--   * REPLACE -- list the intent under `replace` and this race's lines are used
--     INSTEAD of the shared ones. That is how a tauren stops borrowing an orc's
--     mouth. Replacing an intent means writing enough lines to carry it alone,
--     five or more, because nothing else will come up.
--
-- A worked example, left commented rather than half-written:
--
--   TAUREN = {
--       replace = { GENERAL = { HELLO = true } },
--       GENERAL = {
--           HELLO = {
--               "Well met. The Earth Mother watches this road.",
--               ... four or five more, because these are now the only ones ...
--           },
--       },
--   },
--
-- Tokens are what UnitRace returns, uppercased: ORC, TROLL, TAUREN, SCOURGE,
-- BLOODELF, HUMAN, DWARF, NIGHTELF, GNOME, DRAENEI.
ns.Phrases.SELF.RACE = {
    -- These ADD rather than replace. A dozen lines of colour on top of the
    -- shared pool is the cheapest flavour there is: it is enough that a troll
    -- stops sounding like an orc, without needing two hundred lines to carry
    -- every intent alone. Mark an intent under `replace` when a race should own
    -- it outright.
    -- These came out of the shared pool, where they had been sitting because
    -- the addon started life as one orc's voice. They were never shared: an
    -- ancestor is an orc's ancestor.
    ORC = {
        GENERAL = {
            AGREE = {
                "The spirits and I are of one mind on this.",
            },
            APOLOGIZE = {
                "An orc who cannot admit a mistake is only half an orc.",
            },
            CONGRATULATE = {
                "The ancestors saw that. So did I.",
            },
            DEFEAT = {
                "The spirits taught us something today. I did not enjoy the lesson.",
            },
            ENCOURAGE = {
                "The spirits do not abandon those who keep moving.",
            },
            GOODBYE = {
                "Go. The Horde has work for both of us.",
                "May the ancestors watch your road.",
                "Walk with the spirits.",
            },
            HELLO = {
                "The spirits guide your path, friend.",
            },
            LAUGH = {
                "The ancestors would have laughed at that. Quietly.",
            },
            RESPECT = {
                "The Horde is better for having you in it.",
            },
            THANKS = {
                "The spirits remember kindness. As do I.",
            },
            VICTORY = {
                "It is done. The spirits favored us.",
                "Lok'tar ogar. Victory or death, and it was not death.",
            },
            WAIT = {
                "Give me a breath. The spirits are not hurried.",
                "Patience. Rushing has killed more orcs than any blade.",
            },
        },
        PARTY = {
            BOSS = {
                "Stay together. Trust your weapons. Trust the spirits.",
            },
            GOODBYE = {
                "Go well. The Horde needs you standing.",
                "Walk with the spirits.",
            },
            GOOD_JOB = {
                "That is what a Horde warband looks like.",
                "The ancestors saw that. They approved.",
            },
            HELLO = {
                "Lok'tar. Let us make this quick and loud.",
                "The spirits put us together. Let us not waste it.",
            },
            VICTORY = {
                "For the Horde. And for whatever it was carrying.",
                "That is how the Horde does it.",
                "The ancestors will hear of this one.",
                "Victory! Lok'tar ogar!",
            },
            WAIT = {
                "Patience. The spirits are never in a hurry, and neither should we be.",
            },
            WIPE = {
                "Perhaps pulling everything at once was not the wisest offering to the ancestors.",
                "The spirits apparently felt we required another lesson.",
            },
        },
        PERSON = {
            ENCOURAGE = {
                "{name}, the spirits are not finished with you yet.",
            },
            JOKE = {
                "The spirits speak of you, {name}. They are polite about it.",
            },
            PRAISE = {
                "{name}, the Horde is stronger for having you.",
                "Well fought, {name}. The spirits favored your blade.",
                "You fight like someone the ancestors are watching, {name}.",
            },
            RESPECT = {
                "The Horde is better for having you in it, {name}.",
            },
            THANK = {
                "The ancestors saw what you did, {name}. So did I.",
                "The spirits favored me when they put you beside me, {name}.",
            },
            WARN = {
                "{name}, do not make me explain this to your ancestors.",
            },
        },
        ATTITUDE = {
            CONFUSED = {
                "The spirits are silent on this. So am I.",
                "What in the ancestors' name was that?",
            },
            DISAPPOINTED = {
                "The ancestors saw that too. Think about it.",
            },
            IMPRESSED = {
                "The spirits noticed that one.",
            },
            MOCK = {
                "The ancestors are laughing. I am being polite about it.",
            },
            RESPECT = {
                "I would fight beside you. That is the highest thing I can say.",
            },
            SUSPICIOUS = {
                "The spirits are uneasy. That is usually about someone.",
            },
            THREATEN = {
                "Leave, or I will introduce you to my ancestors personally.",
            },
        },
        TARGET = {
            DUEL = {
                "A duel, {name}. The ancestors enjoy a good contest.",
            },
            GOODBYE = {
                "Go well, {name}. The Horde needs you standing.",
                "May the ancestors watch your road, {name}.",
                "Walk with the spirits, {name}.",
            },
            HELLO = {
                "Lok'tar, {name}. The road treats you well, I hope.",
                "{name}. Good. Another of the Horde still standing.",
                "{name}. The spirits are quiet today. That is usually good.",
            },
            PARTY = {
                "{name}, join me. The spirits put us on the same road for a reason.",
            },
        },
        ENEMY = {
            ENEMY_RESPECT = {
                "Well fought, {name}. The spirits favored your blade.",
                "The ancestors saw that, {name}. So did I. Respect.",
                "{name}, if you were Horde I would buy you a drink. You are not. Still.",
            },
            ENEMY_TAUNT = {
                "{name}, my ancestors are watching this and they are embarrassed for you.",
                "The spirits asked me who you were, {name}. I had nothing to tell them.",
            },
            ENEMY_VICTORY = {
                "{name}, that is what the Horde looks like from the ground.",
                "Lok'tar ogar, {name}. It was not death for me.",
            },
            ENEMY_WARNING = {
                "Leave, {name}, or I will introduce you to my ancestors personally.",
            },
        },
    },

    TROLL = {
        GENERAL = {
            HELLO   = { "Hey mon. Da spirits be watchin' you today.",
                        "Ya look like ya seen somethin'. Come, tell me." },
            GOODBYE = { "Walk good, mon. Da loa be seein' you.",
                        "Go on den. Don' be steppin' where ya can't see." },
            THANKS  = { "Ya done right by me, mon. Da loa be notin' dat.",
                        "I not be forgettin' dis." },
            RESPECT = { "Ya got somethin' in ya, mon. I be seein' it." },
            VICTORY = { "Hah! Dat be how da Darkspear do it.",
                        "Dey fall, we stand. Simple as dat." },
            DEFEAT  = { "We be down. We not be out. Never been." },
            LAUGH   = { "Hah! Dat one be worth rememberin'." },
        },
        PARTY = {
            WIPE    = { "Dat went bad. Da loa be laughin' at us, I t'ink.",
                        "We been greedy. Da spirits don' reward dat." },
            READY   = { "I be ready, mon. Been ready." },
            VICTORY = { "Hah! Dat be a good killin'. Da loa be pleased." },
            GOOD_JOB= { "Good work, all a' ya. I mean dat." },
        },
        PERSON  = {
            PRAISE  = { "Ya fight good, {name}. Da loa be watchin' you.",
                        "Dat was clean, {name}. Real clean." },
            THANK   = { "Ya saved me somethin' dere, {name}. I remember." },
        },
        ATTITUDE = { ANNOYED = { "Mon, we be standin' here talkin' while da day be wastin'." } },
        TARGET  = {
            HELLO   = { "Hey {name}. Da spirits be kind to you." },
            GOODBYE = { "Walk good, {name}." },
        },
        ENEMY   = { ENEMY_RESPECT = { "Ya fight well, {name}. Da loa be takin' note a' dat." } },
    },

    TAUREN = {
        GENERAL = {
            HELLO   = { "Well met. The Earth Mother walks this road with you.",
                        "Peace to you. Sit a moment if you have one." },
            GOODBYE = { "Go in peace. There is no hurry that matters.",
                        "May the Earth Mother make your road soft." },
            THANKS  = { "You have done well by me. The Earth Mother sees it.",
                        "My thanks. I will carry it with me." },
            RESPECT = { "There is balance in you. That is not common." },
            VICTORY = { "It is done. We take no more than we needed.",
                        "The hunt is finished. Let us be grateful and go." },
            DEFEAT  = { "The Earth Mother teaches through loss as well. I am listening." },
            AGREE   = { "Yes. That is the balanced path." },
        },
        PARTY = {
            WIPE    = { "We were hasty. The Earth Mother teaches patience and we did not listen.",
                        "There is no shame in this. Only a lesson we paid for." },
            READY   = { "I am ready. I have been standing quietly, which is not the same as idle." },
            VICTORY = { "Well done. Let us take what we need and leave the rest." },
            GOOD_JOB= { "That was good work, and done without waste." },
        },
        PERSON  = {
            PRAISE  = { "You fight with balance, {name}. That is rarer than strength.",
                        "The Earth Mother saw that, {name}. So did I." },
            THANK   = { "You have my thanks, {name}. It will be remembered." },
        },
        ATTITUDE = { ANGRY = { "I am slow to anger. You have managed it, which should worry you." } },
        TARGET  = {
            HELLO   = { "Peace, {name}. The Earth Mother sees you." },
            GOODBYE = { "Walk softly, {name}." },
        },
        ENEMY   = { ENEMY_RESPECT = { "You fought well, {name}. I take no joy in this, but it was well done." } },
    },

    SCOURGE = {
        GENERAL = {
            HELLO   = { "Greetings. I will not pretend to be pleased, but it is true anyway.",
                        "You are alive. I try not to hold it against people." },
            GOODBYE = { "Go. Time is precious to those who still have it.",
                        "Farewell. Enjoy the breathing." },
            THANKS  = { "That was kind. I had almost stopped expecting it.",
                        "You have my thanks, for whatever the word is worth from me." },
            RESPECT = { "You did not flinch. Most do. That counts." },
            VICTORY = { "Dead. Properly this time, which is more than I managed.",
                        "It is over. I take no pleasure in it, but I take the result." },
            DEFEAT  = { "I have died before. It is survivable, in my case." },
            LAUGH   = { "Hah. I had almost forgotten how that felt." },
        },
        PARTY = {
            WIPE    = { "Death again. It gets less interesting each time.",
                        "You will all recover from that. I am told it stings." },
            READY   = { "Ready. I have nothing left to be afraid of." },
            VICTORY = { "Finished. Let us leave before something notices." },
            GOOD_JOB= { "That was competent. I do not say that often." },
        },
        PERSON  = {
            PRAISE  = { "That was well done, {name}. I would say so even if you were dead.",
                        "You are good at this, {name}. Waste it slowly." },
            THANK   = { "You kept me standing, {name}. Such as I stand." },
        },
        ATTITUDE = {
            ANGRY    = { "I have nothing left to lose. Consider what that means." },
            CONFUSED = { "I used to understand things like this. That was some time ago." },
        },
        TARGET  = {
            HELLO   = { "{name}. You look alive. Congratulations." },
            GOODBYE = { "Go on, {name}. Use the time." },
        },
        ENEMY   = { ENEMY_RESPECT = { "You fought hard, {name}. I have been on your side of it." } },
    },

    BLOODELF = {
        GENERAL = {
            HELLO   = { "Well met. Try to keep up.",
                        "You have my attention. Briefly." },
            GOODBYE = { "Until later. Do try to survive it.",
                        "Farewell. It has been almost interesting." },
            THANKS  = { "You have my thanks. I do not say it often, so note the date.",
                        "That was well done. I am not easily impressed." },
            RESPECT = { "You have my respect. I do not hand it out." },
            VICTORY = { "Finished, and elegantly. Mostly elegantly.",
                        "We won. Of course we did." },
            DEFEAT  = { "We have lost worse than this. Far worse. I remember it." },
            DISAGREE= { "No. I have seen the elegant version of that idea and this is not it." },
        },
        PARTY = {
            WIPE    = { "Inelegant. Let us do it properly this time.",
                        "That was avoidable. I will not say by whom." },
            READY   = { "Ready. I have been ready for a while, in fact." },
            VICTORY = { "Well struck, all of you. Almost graceful." },
            GOOD_JOB= { "That was competently done. High praise from me." },
        },
        PERSON  = {
            PRAISE  = { "That was elegant, {name}. I notice such things.",
                        "You are better than I expected, {name}. Take that as praise." },
            THANK   = { "My thanks, {name}. You may remind me of it later." },
        },
        ATTITUDE = { ANNOYED = { "My people waited ten thousand years. I have less patience than that." } },
        TARGET  = {
            HELLO   = { "{name}. A pleasure, presumably." },
            GOODBYE = { "Do take care, {name}. Talent is scarce." },
        },
        ENEMY   = { ENEMY_RESPECT = { "That was well fought, {name}. I will remember your name, which is unusual." } },
    },

    HUMAN = {
        GENERAL = {
            HELLO   = { "Well met, friend.",
                        "Good to see you. Long road?" },
            GOODBYE = { "Take care of yourself.",
                        "Until next time. Watch the roads." },
            THANKS  = { "You have my thanks, and I pay what I owe.",
                        "That was decent of you. I will not forget it." },
            RESPECT = { "You are worth taking seriously. Not everyone is." },
            VICTORY = { "Well fought, all of you. For the Alliance.",
                        "That is that. Good work." },
            DEFEAT  = { "We lost. We get up, we learn, we go again. That is what we do." },
            ENCOURAGE = { "Stand up. We are shorter-lived than most and we get more done." },
        },
        PARTY = {
            WIPE    = { "Right. That did not work. Again, properly this time.",
                        "My fault as much as anyone's. Let us sort it out." },
            READY   = { "Ready when you are." },
            VICTORY = { "Well fought. That is how it should go." },
            GOOD_JOB= { "Good work, all of you. Genuinely." },
        },
        PERSON  = {
            PRAISE  = { "That was well done, {name}. Credit where it is owed.",
                        "You held that together, {name}. I noticed." },
            THANK   = { "I owe you one, {name}. I pay my debts." },
        },
        ATTITUDE = { ANGRY = { "I have a temper. I usually keep it somewhere else." } },
        TARGET  = {
            HELLO   = { "Well met, {name}." },
            GOODBYE = { "Safe roads, {name}." },
        },
        ENEMY   = { ENEMY_RESPECT = { "You fought well, {name}. I will not pretend otherwise." } },
    },

    DWARF = {
        GENERAL = {
            HELLO   = { "Ah, there y'are. Good to see ye.",
                        "Well met! Ye look like ye could use a drink." },
            GOODBYE = { "Off with ye then. Mind the road.",
                        "Away ye go. Keep yer beard on." },
            THANKS  = { "Aye, ye have me thanks. I'll not forget it.",
                        "That were decent of ye. I owe ye one." },
            RESPECT = { "Yer solid. That's about the best thing I can say about anyone." },
            VICTORY = { "Hah! That'll do nicely.",
                        "Down they go. Good and proper." },
            DEFEAT  = { "Ah well. Stone cracks too, and we still build with it." },
            LAUGH   = { "Hah! Now that's worth a drink." },
        },
        PARTY = {
            WIPE    = { "Well. That went about as well as a cave-in.",
                        "Right. Dust yerselves off. We've dug out of worse." },
            READY   = { "Ready. Been ready since breakfast." },
            VICTORY = { "Hah! Well struck, the lot of ye." },
            GOOD_JOB= { "Good work. Solid, all of it." },
        },
        PERSON  = {
            PRAISE  = { "Solid work, {name}. Ye don't crack under it.",
                        "That were proper done, {name}." },
            THANK   = { "Ye did me a good turn there, {name}. I'll remember." },
        },
        ATTITUDE = { ANNOYED = { "I've drunk through longer arguments than this." } },
        TARGET  = {
            HELLO   = { "Ah, {name}. Good to see ye upright." },
            GOODBYE = { "Mind how ye go, {name}." },
        },
        ENEMY   = { ENEMY_RESPECT = { "Ye fought hard, {name}. I'll grant ye that much." } },
    },

    NIGHTELF = {
        GENERAL = {
            HELLO   = { "Ishnu-alah. The goddess watch over you.",
                        "Well met. You move loudly, but well met." },
            GOODBYE = { "Go quietly. The night is kinder than the day.",
                        "Elune-adore. Walk in her light." },
            THANKS  = { "You have my thanks. I measure such things carefully.",
                        "That was well done. I will remember it, and I remember for a long time." },
            RESPECT = { "There is something old in how you carry yourself. I approve." },
            VICTORY = { "It is finished. Let the forest have it back.",
                        "Done. We take nothing more than we came for." },
            DEFEAT  = { "I have watched worse losses than this. We endure. That is the point of us." },
            AGREE   = { "Yes. That is in balance." },
        },
        PARTY = {
            WIPE    = { "We were careless. I have watched civilisations fall from less.",
                        "Again, and more quietly this time." },
            READY   = { "Ready. I have waited longer than you have been alive." },
            VICTORY = { "Well struck. Elune saw it." },
            GOOD_JOB= { "That was well done, and done cleanly." },
        },
        PERSON  = {
            PRAISE  = { "You fight well, {name}. Quietly, which is better.",
                        "Elune saw that, {name}. So did I." },
            THANK   = { "You have my thanks, {name}. I do not forget." },
        },
        ATTITUDE = { ANNOYED = { "I have ten thousand years of patience and you are spending it quickly." } },
        TARGET  = {
            HELLO   = { "Ishnu-alah, {name}." },
            GOODBYE = { "Elune guide you, {name}." },
        },
        ENEMY   = { ENEMY_RESPECT = { "You fought well, {name}. The goddess witnesses even her enemies." } },
    },

    GNOME = {
        GENERAL = {
            HELLO   = { "Hello! Right, what are we doing?",
                        "Oh, good, someone interesting." },
            GOODBYE = { "Off you go! Try not to break anything important.",
                        "Goodbye! Take notes, it helps." },
            THANKS  = { "Thank you! Genuinely, that was very efficient.",
                        "Much appreciated. I will factor it in." },
            RESPECT = { "You are better at this than you look. That is a compliment." },
            VICTORY = { "Excellent! Did everyone see how that worked?",
                        "Success! Almost entirely as designed." },
            DEFEAT  = { "Interesting failure. I have several theories and one of them is good." },
            LAUGH   = { "Ha! Good one. I am writing that down." },
        },
        PARTY = {
            WIPE    = { "Interesting failure. I have several theories.",
                        "Right! Data gathered. Let us apply it." },
            READY   = { "Ready! Probably. Yes. Ready." },
            VICTORY = { "Excellent work, all of you. Very tidy." },
            GOOD_JOB= { "That was optimal. I am delighted." },
        },
        PERSON  = {
            PRAISE  = { "Very efficient, {name}. I mean that as high praise.",
                        "{name}, that was clever. I notice clever." },
            THANK   = { "Thank you, {name}. That saved a great deal of trouble." },
        },
        ATTITUDE = { ANGRY = { "I am small and I am very, very clever. Think about that combination." } },
        TARGET  = {
            HELLO   = { "Hello, {name}! Down here." },
            GOODBYE = { "Bye, {name}! Do come back with problems." },
        },
        ENEMY   = { ENEMY_RESPECT = { "You did rather well, {name}. I have recalculated my estimate of you." } },
    },

    DRAENEI = {
        GENERAL = {
            HELLO   = { "Well met. May the Light illuminate your path.",
                        "Greetings, friend. You are welcome here." },
            GOODBYE = { "May the Light of the Naaru be with you.",
                        "Go in peace. We have all walked far enough." },
            THANKS  = { "You have my gratitude. Kindness is not a small thing.",
                        "Thank you. I have learned what it costs to be helped." },
            RESPECT = { "You carry yourself well. I have seen what wears people down." },
            VICTORY = { "It is done. One less thing that should not exist.",
                        "We hold. That is all victory has ever been." },
            DEFEAT  = { "We lost a world and we are still here. This is nothing." },
            ENCOURAGE = { "We lost a world and we are still standing. So can you." },
        },
        PARTY = {
            WIPE    = { "We have survived worse than this. Much worse. Rise.",
                        "We endure. It is the only thing we have always been good at." },
            READY   = { "I am ready. We have been preparing a long time." },
            VICTORY = { "Well fought. The Light was with us." },
            GOOD_JOB= { "You did well. All of you. I do not say it lightly." },
        },
        PERSON  = {
            PRAISE  = { "You fought well, {name}. The Light saw it.",
                        "That was steady work, {name}. Steadiness wins wars." },
            THANK   = { "You have my gratitude, {name}. I know what it is worth." },
        },
        ATTITUDE = { DISAPPOINTED = { "I have seen what carelessness costs. An entire world of it." } },
        TARGET  = {
            HELLO   = { "Well met, {name}. May the Light guide you." },
            GOODBYE = { "Go with the Light, {name}." },
        },
        ENEMY   = { ENEMY_RESPECT = { "You fought with honour, {name}. I have fought things that could not." } },
    },
}

-- The handful of race-and-class pairings that carry something neither half
-- contains. Keyed RACE:CLASS. This axis merges last, so it colours the rest.
--
-- Keep it short. The whole point of layering is that ten races and nine classes
-- cover fifty-three characters with nineteen sets of writing; a table with a
-- line for every combination would undo that. Only add a pairing where the
-- *combination itself* is the story.
ns.Phrases.SELF.COMBO = {
    -- The Blood Knights took the Light by force from a captive naaru. Not
    -- devotion. Theft, and they knew it.
    ["BLOODELF:PALADIN"] = {
        PALADIN = {
            LIGHT = {
                "I did not ask the Light for this. I took it.",
                "We drained a naaru to learn this. I have not made peace with that.",
                "It answers me because it has no choice. That is not faith, it is a leash.",
            },
            OATH = {
                "My order swore to our people, not to a god. That is the difference.",
            },
            DOUBT = {
                "Others were given this. I know exactly what mine cost.",
            },
        },
    },

    -- A tradition newly adopted, from people who had been Light-sworn for
    -- millennia. The opposite of an orc's inheritance.
    ["DRAENEI:SHAMAN"] = {
        SHAMAN = {
            ELEMENTS = {
                "The elements of this world are not ours. They took us in anyway.",
                "We were Light-sworn for longer than this world has had history. Now we listen to stone.",
            },
            ANCESTORS = {
                "My ancestors are scattered across a dead world. I listen for them regardless.",
            },
            SPIRITS = {
                "I learned this late. That does not make me hear it less.",
            },
        },
    },

    -- The naaru themselves, not a human church.
    ["DRAENEI:PALADIN"] = {
        PALADIN = {
            LIGHT = {
                "I did not read about the naaru. I stood among them.",
                "The Light is not doctrine to me. It is somebody I have met.",
            },
            OATH = {
                "We swore this before your people had written anything down.",
            },
        },
    },

    -- The Earth Mother, not Cenarius.
    ["TAUREN:DRUID"] = {
        DRUID = {
            NATURE = {
                "The Earth Mother taught us this. We did not learn it from the elves.",
                "An Nee'ru Mah. The wild was ours before anyone offered to share it.",
            },
            BALANCE = {
                "The Earth Mother asks for balance, not for stewardship. There is a difference.",
            },
        },
    },

    -- The Forgotten Shadow, not the Light.
    ["SCOURGE:PRIEST"] = {
        PRIEST = {
            SHADOW = {
                "The Forgotten Shadow does not promise anything. That is why I trust it.",
                "We were abandoned by the Light. We found something that does not abandon.",
            },
            FAITH = {
                "My faith is in what remains after everything is taken. There is always something.",
            },
            LIGHT = {
                "The Light still answers me. It burns while it does. I use it anyway.",
            },
        },
    },

    -- New in WoW Forever. A knight of Lordaeron who died and kept the oath: the
    -- Light still answers and still burns, the priest's line said with a
    -- sword in hand. Their own story is retribution, not redemption.
    ["SCOURGE:PALADIN"] = {
        PALADIN = {
            LIGHT = {
                "The Light still comes when I call. It hurts every time. I call anyway.",
                "It burns what is left of me and mends whoever stands beside me. A fair trade.",
                "I was a paladin before I died. Nobody told the Light I had stopped.",
            },
            JUDGEMENT = {
                "Redemption is for the living. I will settle for retribution.",
                "I do not seek forgiveness. I seek the ones who made me like this.",
            },
            OATH = {
                "I swore my oath in Lordaeron. The kingdom fell. The oath did not.",
                "Death was not on the list of reasons to stop.",
            },
            HEALING = {
                "I can close your wounds. Do not ask me to close mine.",
            },
            DOUBT = {
                "Some days I cannot tell if the Light answers me or only pities me.",
            },
        },
    },

    -- The loa.
    ["TROLL:PRIEST"] = {
        PRIEST = {
            FAITH = {
                "Da loa be older dan your Light, mon, and dey be listenin' still.",
                "I be servin' somethin' dat has a name and a hunger. Dat be honest, at least.",
            },
            SHADOW = {
                "Da dark be where da loa live. It don't frighten me none.",
            },
        },
    },
}

-- Your own faction. This is what keeps "our people" and "the Warchief" off an
-- Alliance character's tongue.
ns.Phrases.SELF.FACTION = {
    HORDE = {
        GENERAL = {
            HELLO = {
                "Lok'tar. You look like you have somewhere to be.",
            },
        },
    },

    ALLIANCE = {
    },
}
end

-- ============================================================================
-- WHISPER
-- ============================================================================
do
-- Whisper -- what you say to one person, privately.
--
-- The person-directed pool that already existed (PERSON: thank, praise, warn,
-- apologize) was written for a party in a dungeon: it answers things people DO.
-- A whisper answers things people ASK. "Can you make me one", "where are you",
-- "are you coming" -- none of which had a line anywhere in the addon.
--
-- Lines use {name} and nothing else. That is not an oversight: of someone who
-- whispers you, the game tells you their name and not one thing more. No class,
-- no race, no level. Anything here that leaned on those would read as "a {race}
-- {class}" half the time, which is worse than not saying it.
--
-- FAVOUR is the one worth explaining. It answers "can you do the thing your
-- class does" -- a portal, a summon, a lock -- and the shared lines below are
-- deliberately vague about what the thing is, because the class layers in
-- the SELF section say it properly for the classes people actually pester.


ns.Phrases.WHISPER = {
    HELLO = {
        "{name}. You have my attention.",
        "Well met, {name}. Speak.",
        "{name}. Good to hear from you.",
        "Yes, {name}?",
        "{name}. It has been a while.",
        "Go on, {name}. I am listening.",
    },

    COMING = {
        "On my way, {name}.",
        "Coming. Give me a moment to get there.",
        "I am moving, {name}. Do not start without me.",
        "Say where and I will be there.",
        "Already walking, {name}.",
        "Coming. I am closer than you think.",
    },

    WAIT = {
        "A moment, {name}. I am in the middle of something.",
        "Hold on. I will be free shortly.",
        "Give me a minute, {name}, and then I am yours.",
        "Not this second. Soon.",
        "{name}, wait for me. I have not forgotten.",
        "Two minutes. I am finishing something I would rather not restart.",
    },

    BUSY = {
        "Not now, {name}. I am in the middle of a fight.",
        "I cannot, {name}. Another time and gladly.",
        "Sorry, {name}. My hands are full.",
        "Ask me later and the answer will be yes.",
        "{name}, I would if I could. I cannot.",
        "Not today, {name}. I am already committed to something foolish.",
    },

    WHERE = {
        "Where are you, {name}?",
        "{name}, tell me where and I will find you.",
        "I do not see you. Where should I be?",
        "Name the place, {name}.",
        "Where am I meeting you?",
    },

    FAVOUR = {
        "I can do that, {name}. Where are you?",
        "Yes. Come to me, or tell me where to stand.",
        "That I can manage, {name}. Give me a moment.",
        "Consider it done. I only need you next to me.",
        "Easily done, {name}. Say where.",
    },

    THANK = {
        "That was decent of you, {name}. Thank you.",
        "My thanks, {name}. I will remember it.",
        "You did not have to do that, {name}. I noticed that you did.",
        "Thank you, {name}. Ask me for something one day.",
        "I owe you, {name}. I pay what I owe.",
    },

    SORRY = {
        "That was my fault, {name}. I say so plainly.",
        "My apologies, {name}. I should have been quicker.",
        "I was wrong, {name}. It will not happen twice.",
        "Sorry, {name}. No excuse worth your time.",
        "Forgive me, {name}. I will make it right.",
    },

    FAREWELL = {
        "Until next time, {name}.",
        "Go well, {name}.",
        "I am logging off, {name}. It was good to talk.",
        "Safe roads, {name}.",
        "Later, {name}. Stay alive.",
    },
}

-- The menu, in the order it opens. Answering comes first because answering is
-- why the window is open at all; the pleasantries sit below a line.
ns.WHISPER_INTENTS = {
    { "COMING", "On my way" },
    { "WAIT",   "In a moment" },
    { "BUSY",   "Cannot right now" },
    { "FAVOUR", "Yes, I can do that" },
    { "WHERE",  "Where are you?" },
    ns.SEP,
    { "HELLO",    "Greet" },
    { "THANK",    "Thank" },
    { "SORRY",    "Apologize" },
    { "FAREWELL", "Farewell" },
}
end

-- ============================================================================
-- CAMPFIRE
-- ============================================================================
do
-- Campfire -- things to say at a WoW Forever camp.
--
-- Only offered while you have the Welcoming Campfire buff, from a button that
-- appears on the minimap for as long as you are at a camp (UI/Campfire.lua has
-- the menu rows). The intents carry a CAMP_ prefix because gestures are keyed
-- by intent name across every category, and a bare SIT or INVITE would be easy
-- to collide with.
--
-- The shared lines stay neutral, like the other shared pools: anything that
-- needs a people behind it goes in the flavour below.

ns.Phrases.CAMPFIRE = {
    CAMP_INVITE = {
        "There is room by the fire. Sit, rest your feet.",
        "Nobody walks past a fire out here. Sit a while.",
        "Come and sit. The road will still be there in a minute.",
        "Pull up a stone. The fire is warm and the company is tolerable.",
        "Sit with us. You look like you have walked a long way.",
    },

    CAMP_SIT = {
        "I will sit a while. My legs have earned it.",
        "One minute by the fire. Then back to the road.",
        "Boots off. Well, nearly.",
        "I am sitting down, and nothing short of an ambush will get me up.",
        "A fire, a seat and nobody trying to kill me. I will take it.",
    },

    CAMP_TOAST = {
        "To the road, and to the fire waiting at the end of it.",
        "To everyone still standing. And to the ones sitting, which is better.",
        "To full bellies and quiet nights. May we have more of both.",
        "To whoever lit this fire. May your wood always be dry.",
        "To the ones who did not make it this far. We carry them the rest of the way.",
    },

    -- Not a menu row: what the story strip offers when you get up halfway
    -- through a story.
    CAMP_LEAVE = {
        "I have to go. I will finish this one another night.",
        "Hold that thought for me. The rest of the story will keep.",
        "Duty calls. The ending will have to wait for the next fire.",
        "Remember where I stopped. I will tell you the rest another time.",
        "I am off. Next fire, I promise you the ending.",
    },
}

-- Race and class flavour, put into the same layers every other category uses,
-- so a Forsaken paladin at a fire draws from both.
local FLAVOUR = {
    RACE = {
        ORC = {
            CAMP_SIT = {
                "A fire, a meal and a clean blade. My grandfather asked for nothing more.",
            },
            CAMP_TOAST = {
                "To the Horde, and to every fire it has ever gathered around.",
            },
        },
        SCOURGE = {
            CAMP_SIT = {
                "I do not feel the warmth anymore. I sit here for the company.",
            },
            CAMP_INVITE = {
                "Sit, if you are not afraid of the company. I promise not to fall apart on you.",
            },
        },
        TAUREN = {
            CAMP_SIT = {
                "The Earth Mother made the fire and the night. We only borrow them.",
            },
            CAMP_INVITE = {
                "Sit by the fire, little one. There is always room in a tauren camp.",
            },
        },
    },
    CLASS = {
        PALADIN = {
            CAMP_SIT = {
                "Rest. I will ask the Light to watch over this camp.",
            },
        },
        HUNTER = {
            CAMP_SIT = {
                "I set snares around the camp. We will eat well tomorrow.",
            },
        },
        MAGE = {
            CAMP_SIT = {
                "I could light it with a snap of my fingers. It is better this way.",
            },
        },
    },
}

for axis, byKey in pairs(FLAVOUR) do
    for key, intents in pairs(byKey) do
        local layer = ns.Phrases.SELF[axis]
        layer[key] = layer[key] or {}
        layer[key].CAMPFIRE = intents
    end
end

-- How a story starts: the teaser everybody at a fire has heard a hundred times,
-- before the story itself. {about} is replaced by the story's own "about", so
-- the same story does not open the same way every night. This is the line you
-- sit down with.
ns.StoryHooks = {
    "Did I ever tell you about {about}? No? Sit down, then.",
    "Get comfortable. This is the one about {about}.",
    "Have I told you about {about}? I have? Well, it has got better since.",
    "Right. This one is true. Mostly. It is about {about}.",
    "Speaking of fires, did I ever tell you about {about}?",
    "Stop me if you have heard this one. It is about {about}.",
}

-- Stories are told a part at a time. Each part is its own line in /say, sent by
-- its own click, so each one has to stand on its own and fit in one message.
-- The first line is always a hook from above; the parts carry on from it, so
-- they should not repeat what the "about" already said. A story with a race or
-- a class is only told by that race or class; the rest anyone can tell.
ns.Stories = {
    {
        title = "The boar",
        about = "the boar that followed me for three days",
        parts = {
            "Three days, it followed me. Everywhere I camped, there it was, just past the firelight, watching.",
            "I thought it was hunting me. I slept with my blade in my hand. I barely slept at all.",
            "On the third night it walked right up to the fire, bold as a guard captain, and stuck its snout in my pack.",
            "Turned out I had its dinner in there. We parted as friends. Well. I ate the dinner.",
        },
    },
    {
        title = "The end of the Barrens",
        about = "the man who knew where the Barrens ends",
        parts = {
            "I met him at a crossroads. He swore he had seen the edge of the Barrens with his own eyes.",
            "I walked with him four days. Grass, then more grass, then a hill that was also grass.",
            "On the fourth day he stopped, looked around, and said he must have been thinking of somewhere else.",
            "I do not think the Barrens ends. I think it just stops when it gets bored.",
        },
    },
    {
        title = "The goblin's map",
        about = "the goblin who sold me a treasure map",
        parts = {
            "It was a very cheap map. That should have been my first warning.",
            "I followed it for a week. Caves, a swamp, and one very rude crocolisk.",
            "At the end, under a stone, there was a chest. Inside the chest was a second map.",
            "I found the goblin again. He wanted twice as much for that one.",
        },
    },
    {
        title = "The water and the kodo",
        about = "the young orc, the well and the sleeping kodo",
        race = "ORC",
        parts = {
            "My grandfather told this one at every fire. A young orc asked the elders how to become brave.",
            "They sent him for water, and the only well was past a sleeping kodo the size of a hut.",
            "He crept by, filled the bucket and crept back. The kodo never woke.",
            "He asked where the lesson was. The elders drank the water and said: you were afraid, and the water is here. That is brave.",
        },
    },
    {
        title = "The burnt bread",
        about = "my daughter's burnt bread",
        race = "SCOURGE",
        parts = {
            "The last time I sat by a fire this long, I was alive, and it was my own hearth in Lordaeron.",
            "My daughter burnt the bread every single morning. I told her it was perfect. It was not.",
            "Someone else owns that house now. Well. Nobody does. That is rather the point.",
            "I cannot taste bread anymore. But I remember exactly how burnt it was.",
        },
    },
    {
        title = "The first fire",
        about = "the very first fire",
        race = "TAUREN",
        parts = {
            "My people say the first fire was a gift. Lightning struck a tree, and a young tauren sat by it all night so it would not die.",
            "By morning his fur was singed and his eyes were red, but the fire was still burning.",
            "Every camp since then has had someone who stays awake to feed it.",
            "Tonight that is me. Sleep. I have the fire.",
        },
    },
}
end
