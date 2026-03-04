package com.andyx.customArray
{
	import com.andyx.base.BaseArray;
	
	import flash.display.DisplayObjectContainer;
	
	/** Crea una arreglo de objetos Raker.
	 * 
	 * Posee propiedades y métodos para gestionar y estructurar los rastros ( Rakers ),
	 * calcular su nivel de alpha correspondiente, agregar, quitar, etc.
	 * 
	 * @see #Raker */
	
	public dynamic class RakerArray extends BaseArray
	{
		//Constantes.
		/** Cantidad máxima de rastros. Más de 8 hace que desde el rastro 9 en adelante, tengan alfa 0. */
		public static const MAX_RAKERS:uint = 8;
		
		//Propiedades.
		//Contiene el objeto principal al cual se le va a aplicar el rastro.
		protected var _mainDisplayObject:DisplayObjectContainer;
			/** Obtiene el objeto principal al cual se le va a aplicar el rastro. */
			public function get mainDisplayObject():DisplayObjectContainer{ return _mainDisplayObject; }
		
		/** Obtiene y define la cantidad de Rakers que tiene el mainDisplayObject. */
		public function get numRakers():int{ return length; }
		public function set numRakers( $num:int ):void{
			if( numRakers >= 0 && numRakers<=MAX_RAKERS ){
				if( $num < length ){
					splice( 0, length - $num );
				}else if( $num > length ){
					for( var i:uint=0; length<$num; i++ ){
						push( _locator.utilities.duplicateObject( _mainDisplayObject ) );
						this[ length-1 ].x = _mainDisplayObject.x;
						this[ length-1 ].y = _mainDisplayObject.y;
					}
				}
				
				calculateRakerAlpha(); // -> Calculamos el grado de alfa de cada rastro.
			}
		}
		
		/** Constructor.
		 * 
		 * @param Objecto principal que se va a usar para crear los rastros. */
		public function RakerArray( $mainDisplayObject:DisplayObjectContainer )
		{
			super( 0 );
			
			//Guardamos el objeto al que se le va a aplicar el rastro.
			_mainDisplayObject = $mainDisplayObject;
		}
		
		/** Agrega un rastro.
		 * 
		 * @return Cantidad actual de rastros. */
		public function addRaker():uint
		{
			return ++numRakers;
		}
		
		/** Quita un rastro.
		 * 
		 * @return Cantidad actual de rastros. */
		public function removeRaker():uint
		{
			return --numRakers;
		}
		
		/** Calcula el grado de alfa de cada rastro, dependiendo de la cantidad que haya. */
		protected function calculateRakerAlpha():void
		{
			for( var i:uint=0; i<length; i++ ){
				if( i==0 ){
					this[ i ].alpha = _mainDisplayObject.alpha / 2;
				}else{
					this[ i ].alpha = this[ i-1 ].alpha / 2;
				}
			}
			
			this.reverse();
		}
	}
}