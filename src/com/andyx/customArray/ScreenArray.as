package com.andyx.customArray
{
	import com.andyx.base.BaseArray;
	import com.andyx.data.ScreenData;
	import com.andyx.interfaces.IGeneral;
	import com.andyx.model.ModelLocator;
	
	/** Esta clase guarda pantallas ( objetos del tipo Screen ), como un arreglo.
	 * 
	 * Utiliza métodos para facilitar la obtención de las pantallas y sus datos.
	 * 
	 * @see #Screen */
	
	public dynamic final class ScreenArray extends BaseArray implements IGeneral
	{
		/** Constructor.
		 * 
		 * @param numElements Número de pantallas en el arreglo */
		public function ScreenArray(numElements:int=0)
		{
			super(numElements);
		}
		
		/** Inicializa la clase. */
		public function initialize():void
		{
			//
		}
		
		/** Devuelve el "ScreenData" de un objeto dentro de este Array. En caso de que no exista, devuelve null.
		 * 
		 * @see #ScreenData */
		public function getScreen( $typeEventCaller:String ):ScreenData
		{
			for each( var screen:ScreenData in this ){
				if( screen.typeScreen == $typeEventCaller ){
					return screen;
				}
			}
			
			return null;
		}
		
		/** Limpia la clase de memoria. */
		public function remove():void
		{
			
		}
		
	}
}