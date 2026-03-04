package com.andyx.customEvents
{
	import flash.events.Event;

	public class AssetEvent extends Event
	{
		//Constantes.
		public static const NEW_STATE:String = "New State";
		public static const STATE_ERROR:String = "State Error";
		
		//Constructor.
		public function AssetEvent( $type:String, $bubbles:Boolean=false, $cancelable:Boolean=false )
		{
			super( $type, $bubbles, $cancelable );
		}
		
		//Sobreescribimos este método para que devuelva un clone de esta clase.
		public override function clone():Event
		{
			return new AssetEvent( type, bubbles, cancelable );
		}
	}
}