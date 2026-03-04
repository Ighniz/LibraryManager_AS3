package com.andyx.base
{
	import flash.utils.getQualifiedClassName;
	
	/** Contiene métodos para normalizar los nombres de las clases. */
	
	public class BaseToStringClass
	{
		/** Constructor. */
		public function BaseToStringClass()
		{
		}
		
		/** Este método se hace para que al llamar al método "toString" de cada clase
		se muestre una estructura personalizada y generalizada. */
		public static function normalizeToString( $class:* ):String
		{
			var text:String = String( getQualifiedClassName( $class ) );
			return "« CLASE " + text + " » ";
		}
	}
}