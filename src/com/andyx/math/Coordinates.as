package com.andyx.math
{
	public class Coordinates
	{
		//Propiedades.
		public var x:Number;
		public var y:Number;
		public var z:Number;
		
		//Constructor.
		public function Coordinates( $x:Number=0, $y:Number=0, $z:Number=0 )
		{
			x = $x;
			y = $y;
			z = $z;
		}
		
		public function toString():String
		{
			return "[x:" + x + ", " + "y:" + y + ", " + "z:" + z + "]";
		}
	}
}