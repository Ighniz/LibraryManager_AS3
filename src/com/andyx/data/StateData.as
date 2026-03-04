package com.andyx.data
{
	import com.andyx.interfaces.IData;
	
	public class StateData implements IData
	{
		public var action:Function;
		public var nameID:String;
		public var id:uint;
		
		public function toString():String
		{
			return String( "(nameID: " + nameID + "; " +
						   "id: " + id + ")" );
		}
	}
}