package com.andyx.interfaces
{
	import com.andyx.screen.DisplayActor;
	
	public interface IDisplayActorContainer extends IDisplayActor
	{
		function addActor( $actor:IDisplayActor, $index:int=-1, $replace:Boolean=false ):uint
		function addActors( $actors:Array ):uint;
		function removeActor( $actor:IDisplayActor ):uint
		
		function getActorByIndex( $index:uint ):DisplayActor;
	}
}