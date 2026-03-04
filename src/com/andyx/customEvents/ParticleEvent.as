package com.andyx.customEvents
{
	import flash.events.Event;

	public class ParticleEvent extends Event
	{
		//Constantes.
		public static const PARTICLE_CREATED:String = "Particle Created";
		public static const PARTICLE_DELETED:String = "Particle Deleted";
		
		//Constructor.
		public function ParticleEvent( $type:String, $bubbles:Boolean=false, $cancelable:Boolean=false )
		{
			super( $type, $bubbles, $cancelable );
		}
		
		//Sobreescribimos este método para que devuelva un evento de este tipo.
		public override function clone():Event
		{
			return new ParticleEvent( type, bubbles, cancelable );
		}
	}
}