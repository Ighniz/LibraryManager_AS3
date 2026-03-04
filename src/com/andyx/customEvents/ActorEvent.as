package com.andyx.customEvents
{
	import flash.events.Event;

	public class ActorEvent extends Event
	{
		//Constantes.
		public static const MOUSE_DOWN:String = "Mouse Down";
		public static const MOUSE_UP:String = "Mouse Up";
		public static const MOUSE_ENTER:String = "Mouse Enter";
		public static const MOUSE_STAY:String = "Mouse Stay";
		public static const MOUSE_EXIT:String = "Mouse Exit";
		public static const MOUSE_ENTER_IN_CHILDS:String = "Mouse Enter In Childs";
		public static const MOUSE_EXIT_IN_CHILDS:String = "Mouse Exit In Childs";
		
		public static const UPDATE:String = "Update";
		public static const LATE_UPDATE:String = "Late Update";
		public static const REMOVE:String = "Remove";
		
		public static const TRIGGER_ENTER:String = "Trigger Enter";
		public static const TRIGGER_STAY:String = "Trigger Stay";
		public static const TRIGGER_EXIT:String = "Trigger Exit";
		
		public static const FOCUS_IN:String = "Focus In";
		public static const FOCUS_OUT:String = "Focus Out";
		
		public static const ACTOR_REMOVED:String = "Actor Removed";
		
		//Propiedades.
		public var triggerListHit:Array;
		public var name:String;
				
		public function ActorEvent(type:String, bubbles:Boolean=false, cancelable:Boolean=false)
		{
			super(type, bubbles, cancelable);
		}
		
		//Sobreescribimos el método "Clone" para que clone un evento de ESTE tipo.
		public override function clone():Event
		{
			return new ActorEvent( type, bubbles, cancelable );
		}
	}
}