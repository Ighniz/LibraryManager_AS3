package com.andyx.customEvents
{
	//Importamos clases de Flash.
	import flash.events.Event;

	public final class GeneralEvent extends Event
	{
		//******* PROPIEDADES *******/
		public static const INITIALIZED_CLASS:String = "Initialized Class";
		
		private var _origen:Array;
		
		public function GeneralEvent(type:String, bubbles:Boolean=false, cancelable:Boolean=false)
		{
			super(type, bubbles, cancelable);
			initialize();
		}
		
		//Prepara la estructura de la clase.
		private function initialize():void
		{
			_origen = new Array( 1 );
		}
		
		/******* Setters *******/
		public function set origin( $valor:* ):void
		{
			_origen[0] = $valor;
		}
		
		/******* Getters *******/
		public function get origin():*
		{
			return _origen[0];
		}
		
	}
}