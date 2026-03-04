package com.andyx.data
{
	import com.andyx.interfaces.IData;
	
	import flash.geom.Point;
	
	public class ParticleData implements IData
	{
		//Propiedades.
		public var weight:Number=0;
		public var life:Number=0; // -> En Segundos.
		public var scatteringAngle:uint=0; // -> En grados.
		public var speed:Number=0; // -> En pixeles por frame.
		public var speedRotation:Number=0; // -> En grados por frame.
		public var speedUp:Number=0; // -> En pixeles por frame.
		public var speedUpRotation:Number=0; // -> En grados por frame.
		public var size:Number=0; // -> La cantidad de veces que se agranda desde el original.
		//public var position:Point= new Point(); // La posición de la particula.
		
		public function toString():String
		{
			return String( "(weight: " + weight + "; " +
						   "life: " + life + "; " +
						   "scatteringAngle: " + scatteringAngle + "; " +
						   "speed: " + speed + "; " +
						   "speedUp: " + speedUp + "; " +
						   "speedRotation: " + speedRotation + "; " +
						   "speedUpRotation: " + speedUpRotation + "; " +
						   "size: " + size + ")" );
		}
	}
}