package com.andyx.math
{
	import flash.geom.Point;
	
	public class MathUtils
	{
		//Constantens.
		/** El valor completo de la gravedad. */
		public static const GRAVITY:Number = 9.780327;
		
		/** Devuelve un entero sin signo aleatorio entre un mínimo y un máximo.
		 * 
		 * @param $min Mínimo valor posible.
		 * @param $max Máximo valor posible.
		 * 
		 * @return Número flotante pseudoaleatorio entre el mínimo y máximo especificado. */
		public static function randomUint( $min:uint, $max:uint ):uint
		{
			return Math.floor(Math.random() * ( $max - $min + 1)) + $min;
		}
		
		/** Devuelve un número flotante aleatorio entre un mínimo y un máximo.
		 * 
		 * @param $min Mínimo valor posible.
		 * @param $max Máximo valor posible.
		 * 
		 * @return Entero sin signo pseudoaleatorio entre el mínimo y máximo especificado. */
		public static function randomNumber( $min:Number, $max:Number ):Number
		{
			return Math.random() * ( $max - $min + 1 ) + $min;
		}
		
		/** Calcula un valor en grados y devuelve su equivalente en radianes.
		 * 
		 * @param $degrees Valor en grados a convertir.
		 * 
		 * @return Equivalente en radianes. */
		public static function getRadians( $degrees:Number ):Number
		{
			return $degrees * Math.PI / 180;
		}
		
		/** Calcula un valor en radianes y devuelve su equivalente en grados.
		 * 
		 * @param $radians Valor en radianes a convertir.
		 * 
		 * @return Equivalente en grados. */
		public static function getDegrees( $radians:Number ):Number
		{
			return $radians * 180 / Math.PI;
		}
		
		/** Para tiro oblicuo, devuelve la velocidad inicial en el eje X.
		 * 
		 * @param $v0 Velocidad inicial en el eje X.
		 * @param $degrees Inclinación en grados del vector de dirección teniendo en cuenta que 0º = →; 90 = ↓; 180 = ←; 270 = ↑
		 * 
		 * @return Velocidad en X. */
		public static function getV0XForObliqueShot( $v0:Number, $degrees:Number ):Number
		{
			return $v0 * Math.cos( getRadians( $degrees ) );
		}
		
		/** Para tiro oblicuo, devuelve la velocidad inicial en el eje Y.
		 * 
		 * @param $v0 Velocidad inicial en el eje Y.
		 * @param $degrees Inclinación en grados del vector de dirección teniendo en cuenta que 0º = →; 90 = ↓; 180 = ←; 270 = ↑
		 * 
		 * @return Velocidad en Y. */
		public static function getV0YForObliqueShot( $v0:Number, $degrees:Number ):Number
		{
			return $v0 * Math.sin( getRadians( $degrees ) );
		}
		
		public static function getVxForObliqueShot( $v0:Number, $degrees:Number ):Number
		{
			//Por ahora, solo devuelve la velocidad inicial en X.
			return getV0XForObliqueShot( $v0, $degrees );
		}
		
		public static function getXForObliqueShot( $v0:Number, $degrees:Number, $t:Number, $x0:Number=0, $t0:Number=0 ):Number
		{
			return $x0 + getV0XForObliqueShot( $v0, $degrees ) * ( $t - $t0 );
		}
		
		/** Calcula y devuelve la velocidad en el eje Y para tiro oblicuo.
		 * 
		 * @param $v0 Velocidad inicial.
		 * @param $degrees Inclinación en grados del vector de dirección teniendo en cuenta que 0º = →; 90 = ↓; 180 = ←; 270 = ↑
		 * @param $t El tiempo actual.
		 * @param $t0 El tiempo inicial. Predeterminadamente es 0.
		 * @param $gravity Valor de la gravedad. Predeterminadamente es el valor de la constante GRAVITY.
		 * 
		 * @param Valor que representa la velocidad en el eje Y en punto flotante. */
		public static function getVyForObliqueShot( $v0:Number, $degrees:Number, $t:Number, $t0:Number=0, $gravity:Number = GRAVITY ):Number
		{
			return getV0YForObliqueShot( $v0, $degrees ) - $gravity * ( $t - $t0 );
		}
		
		/** Calcula y devuelve la posición de un objeto dados unos parámetros propios del mismo.
		 * 
		 * @param $v0 Velocidad inicial.
		 * @param $degrees Inclinación en grados del vector de dirección teniendo en cuenta que 0º = →; 90 = ↓; 180 = ←; 270 = ↑
		 * @param $t El tiempo actual.
		 * @param $t0 El tiempo inicial. Predeterminadamente es 0.
		 * @param $gravity Valor de la gravedad. Predeterminadamente es el valor de la constante GRAVITY.
		 * 
		 * @param Valor que representa la velocidad en el eje Y en punto flotante. */
		public static function getYForObliqueShot( $v0:Number, $degrees:Number, $t:Number, $y0:Number=0, $t0:Number=0, $gravity:Number = GRAVITY ):Number
		{
			//Calculamos la posición inicial.
			var v0y:Number = getV0YForObliqueShot( $v0, $degrees );
			
			//Calculamos la posición actual.
			var posY:Number = v0y * ( $t - $t0 ) + ( 0.5 * GRAVITY * Math.pow( $t - $t0, 2 ) );
			
			//Calculamos la velocidad.
			var vy:Number = getVyForObliqueShot( $v0, $degrees, $t, $t0 );
			
			//Multiplicamos por "-1" porque el eje y es positivo hacia abajo.
			return $y0 + posY * vy * -1;
		}
	}
}