extends Node

var gameplay_manager : GameplayManager
var hud : HUDManager
var home_quotes : Array[String] = [
	("A place that holds sentimental value, where I feel most welcome and comfortable."),
	("A place that I feel comforted to arrive back to after being out."),
	("I would want to come back"),
	("Place that I actually feel relaxed"),
	("Home is where I feel secure when at rest."),
	("Beyond four walls, home is often a community the people who know your history without needing a backstory, and with whom silence feels comfortable rather than awkward."),
	("The people who are closest to you "),
	("Family, friends, comfort"),
	("Wherever I sleep"),
	("TAIWAN"),
	("Family, friends, comfort"),
	("Home is where you are unconditionally accepted. Home is a place of nostalgia and great emotions past."),
	("A place where you feel safe")
]

var motivation_quotes : Array[String] = [
	("Placing an image of the deceased on the family alter, lighting incense, placing food on the alter."),
	("We have the Jewish traditions, we commemorate the anniversary of a death and we mention their name in the Mourner’s Kaddish."),
	("Wear black when you feel sad"),
	("Need more independence and brave[ry] i say")	
]

var remembrance_quotes : Array[String] = [
	("I learned to reminisce and appreciate things I never thought I would miss about my old home, meanwhile growing fond over the new aspects of my new life in a different place."),
	("Having their favorite food"),
	("Photos i guess"),
	("Feel like I have been away enough to stop me think about it")	
]

var existence_quotes : Array[String] = [
	("So far so good. Trying to find ’home’"),
	("At first, it felt very chaotic and sudden even though it was expected. After several years, I feel content with my decisions to move."),
	("it changed to make me think deeper for relationship[s]."),
	("...The noise from his contribution to the family just became quiet. Life moved on because of how complicated he was. That helped us all process it I think."),
	("...maybe because of the person who died… it was their time. If someone younger or even closer to me died, I wouldn’t be able to accept it, I don’t think."),
	("I am not sure. I sometimes believe but sometimes doubt"),
	("It happens, be with your friends and family and get through it")	
]

var unsorted_quotes : Array[String]
