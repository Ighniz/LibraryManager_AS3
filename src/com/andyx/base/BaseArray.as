package com.andyx.base
{
	import com.andyx.model.ModelLocator;
	
	/** Esta clase se usa para crear un Array con un número fijo de indices, el cual no podrá variar. */
	public dynamic class BaseArray extends Array
	{
		/** Devuelve una referencia al objeto localizador. */
		protected function get _locator():ModelLocator{ return ModelLocator.instance; }
		
		/** Crea un objeto BaseArray con un número fijo de elementos.
		 * 
		 * NOTA: El número de elementos especificado no podrá cambiar ni se podrán agregar más de
		 * esos elementos. */
		public function BaseArray(numElements:int=0)
		{
			super(numElements);
		}
		
		/** Borra todos los indices. */
		public function removeAllIndex():void
		{
			this.splice( 0, length );
		}
	}
}