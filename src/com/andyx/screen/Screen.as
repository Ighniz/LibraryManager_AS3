/*
	Todas las pantallas deben extender de esta clase para que el "ScreenManager" las pueda gestionar.
	
	Para cambiar entre una y otra, las clases deberán sobreescribir el método "remove", y en el disparar
	un evento "ScreenEvent.TERMINATE" y setear los parámetros para indicar a qué pantalla debe llamar al destruirse esta misma.
	
	También, en cualquier momento, pueden disparar un método del tipo "ScreenEvent.PAUSE" para llamar a otra pantalla, y poner
	a la actual en modo "PAUSE". O también puede crear un ScreenManager dentro de la pantalla propia.
*/
package com.andyx.screen
{
	import flash.display.DisplayObjectContainer;
	
	/** Crea una pantalla que podrá ser instanciada por el ScreenManager o individualmente.
	 * 
	 * @see #ScreenManager */
	
	public class Screen extends DisplayActorContainer
	{
		public function Screen( $container:DisplayObjectContainer )
		{
			super( $container );
		}

	}
}