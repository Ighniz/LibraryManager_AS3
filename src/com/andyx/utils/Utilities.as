package com.andyx.utils
{
	import com.andyx.base.BaseClass;
	
	import flash.display.DisplayObjectContainer;
	
	/** Contiene métodos de utilidad para el trabajo con objetos complejos. */
	public class Utilities extends BaseClass
	{
		/** Dado un objeto duplica la clase.
		 * 
		 * @param $target El objeto a duplicar.
		 * 
		 * @return La clase del objeto duplicado. */
		public function duplicateClass( $target:* ):Class
		{
			return $target.constructor;
		}
		
		/** Duplica un objecto.
		 * 
		 * @param $target El objeto a duplicar.
		 * 
		 * @return El objeto duplicado. */
		public function duplicateObject( $target:Object ):Object
		{
			var objectClass:Class = $target.constructor;
			var objectDuplicated:Object = new objectClass();
			return objectDuplicated;
		}
		
		/** Ordena los objetos de un contenedor por su respectivo orden Z.
		 * 
		 * @param $container El contenedor con los objetos a ordenar. */
		public function zSort( $container:DisplayObjectContainer ):void
		{
			var displayList:Array = new Array();
			var i:uint;
			
			//Capturamos todos los childs.
			for( i=0; i<$container.numChildren; i++ ){
				displayList.push( $container.getChildAt( i ) );
				$container.removeChildAt( i );
			}
			
			//Reordenamos el arreglo por el eje Z.
			displayList.sortOn( "z", Array.NUMERIC );
			
			//Renderizamos los childs ordenados.
			for( i=0; i<displayList.length; i++ ){
				$container.addChildAt( displayList[i], i );
			}
		}
	}
}