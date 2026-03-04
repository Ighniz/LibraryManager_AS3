package com.andyx.customEvents
{
	import flash.events.Event;

	public final class ScreenEvent extends Event
	{
		public static const TERMINATE:String = "Terminate Class";
		public static const PAUSE:String = "Pause Class";
		
		public var targetScreen:String = ""; // -> Aquí debera ir el nombre del tipo de evento que llama a la pantalla destino.
		
		public function ScreenEvent(type:String, bubbles:Boolean=false, cancelable:Boolean=false)
		{
			super(type, bubbles, cancelable);
		}
		
		//Sobreescribimos este método porque a veces flash lo ejecuta, devolviendo un valor del tipo de la superclase.
		public override function clone():Event
		{
			return new ScreenEvent( type, bubbles, cancelable );
		}
	}
}