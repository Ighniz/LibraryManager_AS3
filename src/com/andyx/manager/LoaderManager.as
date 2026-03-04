/*
	Esta clase trabaja de la mano con "configuration.xml".
	Carga, gestiona y devuelve los assets que figuran en ese xml.
*/

package com.andyx.manager
{
	import com.andyx.base.BaseClass;
	import com.andyx.customEvents.AssetEvent;
	import com.andyx.customEvents.LoaderEvent;
	import com.andyx.loader.CustomLoader;
	import com.andyx.loader.CustomLoaderList;
	import com.andyx.loader.StatesList;
	
	import flash.utils.Dictionary;
	
	public class LoaderManager extends BaseClass
	{
		//Constantes.
		public static const URL_CONFIGURATION:String = "configuration.xml";
		public static const NAME_CONFIGURATION:String = "configuration.xml";
		public static const LABEL_GROUP:String = "group";
		public static const LABEL_ASSET:String = "asset";
		
		//Propiedades.
		private var _loader:CustomLoader;
		private var _xml:XML;
		private var _loaderList:CustomLoaderList;
		private var _filesLoaded:Dictionary;
		
		private var _currentState:String;
			public function set currentState( $stateID:String ):void{ _currentState = $stateID;
																	  //Chequeamos si el grupo tiene algún asset.
																	  if( _xml.child( LABEL_GROUP ).(@id==_currentState).child( LABEL_ASSET ).length() > 0 ){
																	  	prepareAssets();
																	  }
																	}
			public function get currentState():String{ return _currentState; }
		
		//Constructor.
		public function LoaderManager():void
		{
			_eventManager = new EventManager();
			_loaderList = new CustomLoaderList();
			_loader = new CustomLoader( URL_CONFIGURATION, NAME_CONFIGURATION );
			_filesLoaded = new Dictionary();
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			super.initialize();
			
			//Iniciamos las propiedades.
			_loader.initialize();
			_loaderList.initialize();
			
			//Agregamos un handler para saber cuándo se completa la carga del archivo de configuración.
			_eventManager.addEventListener( _loader, LoaderEvent.COMPLETE, evConfigurationLoadComplete );
		}
		
		//Prepara los assets para la carga.
		//Se hace esto por si se encuentra en el "configuration.xml" un segmento de comodín, o algún dato que pueda
		//alterar la carga.
		private function prepareAssets():void
		{
			var isStateValid:Boolean = true;
			
			//Limpiamos la lista de carga.
			cleanFiles();
			
			//Recorremos el grupo perteneciente al estado actual, para ver qué hay que cargar y cómo.
			for each( var currentAsset:XML in _xml.child( LABEL_GROUP ).(@id==_currentState).child( LABEL_ASSET ) ){
				//Agregamos un el archivo a la lista.
				_loaderList.add( currentAsset.@url,
								 currentAsset.@id,
								 currentAsset.@deleteOnDemand == undefined? false : currentAsset.@deleteOnDemand,
								 currentAsset.@size == undefined ? 0 : currentAsset.@size );
				
				//Si entro acá quiere decir que el estado seteado es válido.
				isStateValid = true;
			}
			
			//Si "isStateValid" es "false", notificamos que hubo un error.
			if( !isStateValid ){
				//Si está controlado el AssetEvent.STATE_ERROR, disparamos un evento del tipo AssetEvent.STATE_ERROR.
				//Si no lo está, notificamos un error.
				if( this.hasEventListener( AssetEvent.STATE_ERROR ) ){
					var e:AssetEvent = new AssetEvent( AssetEvent.STATE_ERROR );
					dispatchEvent( e );
				}else{
					_locator.errorManager.showError( this, new Error( "STATE_ERROR no controlado" ), "El estado especificado no existe o no se puede cargar." );
				}
			}else{
				//Iniciamos la carga.
				initializeLoadAssets();
			}
		}
		
		//Inicia la carga de los assets.
		private function initializeLoadAssets():void
		{
			//TODO: Hacer carga de assets.
			//Iniciamos las cargas de los archivos a la memoria.
			_loaderList.startAll();
			_eventManager.addEventListener( _loaderList, LoaderEvent.ALL_COMPLETE, evStateLoaded );
		}
		
		//Vacea los archivos cargados con anterioridad y prepara la propiedad para un nuevo grupo de archivos.
		//No borra los archivos con "deleteOnDemand" en "true".
		public function cleanFiles():void
		{
			_loaderList.remove();
			_loaderList.initialize();
		}
		
		//Limpia la clase de memoria.
		protected override function removing():void
		{
			super.removing();
			//TODO: Implementar.
		}
		
		/******* Handlers *******/
		//Se activa cuando se completo la carga del "configuration.xml".
		private function evConfigurationLoadComplete( $e:LoaderEvent ):void
		{
			_xml = XML( $e.standardObject );
			
			//Seteamos el primer estado. Y comenzamos así, la carga de assets.
			currentState = StatesList.MAIN_LOAD;
			
			//Disparamos un evento notificando que se cargo el "configuration.xml".
			var e:LoaderEvent = new LoaderEvent( LoaderEvent.CONFIGURATION_LOAD_COMPLETE );
			dispatchEvent( e );
			
			//Quitamos este handler.
			_eventManager.removeEventListener( _loader, LoaderEvent.COMPLETE, evConfigurationLoadComplete );
		}
		
		//Se activa cuando se terminaron de cargar todos los assets correspondientes a el state actual.
		private function evStateLoaded( $e:LoaderEvent ):void
		{
			//Quitamos este handler.
			_eventManager.removeEventListener( _loaderList, LoaderEvent.ALL_COMPLETE, evStateLoaded );
			
			//Le pasamos los objetos cargados al AssetManager, alojado en ModelLocator.
			_locator.assetManager.assetCurrentState = $e.standardObject;
		}
	}
}