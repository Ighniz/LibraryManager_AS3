package com.andyx.customEvents
{
	import flash.events.Event;

	public final class LoaderEvent extends Event
	{
		//Constantes.
		public static const FIRST_LOAD_COMPLETE:String = "First Load Complete";
		public static const CONFIGURATION_LOAD_COMPLETE:String = "Configuration Load Complete";
		public static const WAITING_FOR_COLLECTION_DATA:String = "Waitintg For Collection Data";
		public static const FULL_DATA_COLLECTION:String = "Full Data Collection";
		public static const PROGRESS:String = "Progress";
		public static const COMPLETE:String = "Complete";
		public static const ALL_COMPLETE:String = "All Complete";
		public static const IO_ERROR:String = "io error";
		
		//Propiedades.
		public var standardObject:*;
		public var lastObject:*;
		public var bytesLoaded:Number;
		public var size:Number;
		
		public function LoaderEvent(type:String, bubbles:Boolean=false, cancelable:Boolean=false)
		{
			super(type, bubbles, cancelable);
		}
		
		//Sobreescribimos este método para que se devuelva un LoaderEvent en lugar de un Event.
		public override function clone():Event
		{
			return new LoaderEvent( type, bubbles, cancelable );
		}
	}
}