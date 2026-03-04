package com.andyx.data
{
	public class SequenceData
	{
		//Propiedades.
		public var priority:uint;
		public var action:Function;
		
		private var _isComplete:Boolean
			public function get isComplete():Boolean{ return _isComplete; }
		
		public function SequenceData()
		{
		}
	}
}