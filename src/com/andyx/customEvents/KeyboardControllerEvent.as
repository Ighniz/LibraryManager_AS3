package com.andyx.customEvents
{
	import flash.events.Event;

	public class KeyboardControllerEvent extends Event
	{
		public function KeyboardControllerEvent(type:String, bubbles:Boolean=false, cancelable:Boolean=false)
		{
			super(type, bubbles, cancelable);
		}
	}
}