package com.andyx.customEvents
{
	import flash.events.Event;

	public final class ScreenGameEvent extends Event
	{
		//Constantes que indican los tipos de evento.
		public static const NEXT:String = "Next Screen";
		public static const PREV:String = "Prev Screen";
		public static const OPTION_MENU:String = "Option Menu";
		public static const SETTING_MENU:String = "Setting Menu";
		public static const MAIN_MENU:String = "Main Menu";
		public static const GAME_OVER_MENU:String = "Game Over Menu";
		public static const KEY_CONFIG_MENU:String = "Key Config Menu";
		
		//Propiedades.
		public var destiny:String;
		
		public function ScreenGameEvent(type:String, bubbles:Boolean=false, cancelable:Boolean=false)
		{
			super(type, bubbles, cancelable);
		}
		
		//Sobreescribimos este método porque a veces flash lo ejecuta, devolviendo un valor del tipo de la superclase.
		public override function clone():Event
		{
			return new ScreenGameEvent( type, bubbles, cancelable );
		}
		
	}
}