package com.andyx.base
{
	import com.andyx.customEvents.AssetEvent;
	import com.andyx.manager.EventManager;
	import com.andyx.model.ModelLocator;
	
	import flash.display.Sprite;
	
	/** Es la base inicial del engine.
	 * 
	 * Para inicializar el engine el proyecto en donde se utilizara deberá extender de esta clase.
	 * Al finalizar la carga e inicialización del engine, se ejecutará el método <b><i>start()</i></b>
	 * de esta clase, el cual podrá sobreescribirse en la clase inicial de cada proyecto, para comenzar la ejecución
	 * una vez que el engine esté inicializado. */
	
	public class BaseEntryPoint extends Sprite
	{
		//Propiedades.
		/** @private */
		private var _eventManager:EventManager;
		
		/** Constructor. Inicializa el engine. */
		public function BaseEntryPoint()
		{
			//Inicializamos las propiedades.
			_eventManager = new EventManager();
			
			//Inicializamos la estructura principal del engine, junto con todos los modelos.
			ModelLocator.initialize();
			
			//Pasamos el stage a la clase StageController.
			ModelLocator.instance.stageController.stage = stage;
			
			//Cuando los nuevos assets se seteen correctamente, llamamos al método "start".
			//_eventManager.addEventListener( ModelLocator.instance.assetManager, AssetEvent.NEW_STATE, finallyInitialProgress );
			_eventManager.addEventListener( ModelLocator.instance.assetManager, AssetEvent.NEW_STATE, finallyInitialProgress );
		}
		
		//******* Handlers *******/
		/** Se activa al finalizar la inicialización de la clase, destruyendo lo que no sirva. Luego llama al método <b><i>start()</i></b> */
		protected function finallyInitialProgress( $e:AssetEvent ):void
		{
			//Destruimos las propiedades y eventos que ya no usaremos.
			_eventManager.removeAll();
			_eventManager = null;
			
			//Comenzamos.
			start();
		}
		
		/** Se activa una vez que la clase está lista. */
		protected function start():void{}
	}
}