package com.andyx.model
{
	import com.andyx.base.BaseToStringClass;
	import com.andyx.controllers.StageController;
	import com.andyx.interfaces.ISingleton;
	import com.andyx.manager.AssetManager;
	import com.andyx.manager.ErrorManager;
	import com.andyx.manager.LoaderManager;
	import com.andyx.manager.ScreenManager;
	import com.andyx.utils.Tracer;
	import com.andyx.utils.Utilities;
	
	public class ModelLocator implements ISingleton
	{
		//Propiedades.
		private static var _instance:ModelLocator;
		private static var _wasInitialized:Boolean;
			public static function get wasInitialized():Boolean{ return _wasInitialized; }
			
		private static var _internalInit:Boolean;
		
		//Modelos.
		private var _tracer:Tracer;
			public function get tracer():Tracer{ return _tracer; }
		
		private var _errorManager:ErrorManager;
			public function get errorManager():ErrorManager{ return _errorManager; }
		
		private var _screenManager:ScreenManager;
			public function get screenManager():ScreenManager{ return _screenManager; }
		
		private var _loaderManager:LoaderManager;
			public function get loaderManager():LoaderManager{ return _loaderManager; }
		
		private var _assetManager:AssetManager;
			public function get assetManager():AssetManager{ return _assetManager; }
		
		private var _utilities:Utilities;
			public function get utilities():Utilities{ return _utilities; }
			
		private var _stageController:StageController;
			public function get stageController():StageController{ return _stageController; }
		
		public function ModelLocator()
		{
			if( !_internalInit ){
				var e:String = BaseToStringClass.normalizeToString( ModelLocator );
				throw e + "******* No se puede crear una instancia de una clase singleton. *******"
			}
			
			//Una vez iniciado el singleton, ponemos esta propiedad en "false" para que no se pueda
			//crear una instancia de esta clase.
			_internalInit = false;
		}
		
		//Inicializa los modelos.
		private function initializeAllModels():void
		{
			//Inicializamos modelos.
			//Tracer.
			_tracer = new Tracer();
			_tracer.initialize();
			_tracer.activate = true;
			_tracer.activeDebugger = true;
			
			//ErrorManager.
			_errorManager = new ErrorManager();
			_errorManager.initialize();
			_errorManager.activate = true;
			
			//LoaderManager.
			_loaderManager = new LoaderManager();
			_loaderManager.initialize();
			
			//AssetManager.
			_assetManager = new AssetManager();
			_assetManager.initialize();
			
			//Utilities.
			_utilities = new Utilities();
			_utilities.initialize();
			
			//StageController.
			_stageController = new StageController();
			_stageController.initialize();
		}
		
		/******* INIT SINGLETON *******/
		//Inicialize( por única vez ), esta clase.
		public static function initialize():void
		{
			if( !_wasInitialized ){
				_internalInit = true;
				_instance = new ModelLocator;
				
				//Notificamos que la instancia ya se ha creado para que los modelos que la emplean
				//ya la puedan utilizar, al pedirla por medio de instance.
				_wasInitialized = true;
				
				_instance.initializeAllModels();
			}
		}
		
		//Devuelve la única instancia existente de esta clase.
		public static function get instance():ModelLocator
		{
			if( !_wasInitialized ){
				var e:String = BaseToStringClass.normalizeToString( ModelLocator );
				throw e + "******* Debe inicializar esta clase. *******"
			}
			return _instance;
		}
		
		//Destruye la instancia de esta clase.
		public function destroy():void
		{
			if( _instance != null ){
				_instance = null
				
				//Destruimos los modelos.
				_tracer.remove();
				_tracer = null;
				
				_errorManager.remove();
				_errorManager = null;
				
				_loaderManager.remove();
				_loaderManager = null;
				
				_utilities.remove();
				_utilities = null;
				
				//Hacemos que "isInitialized" devuelva "false" para que se pueda volver a inicializar esta clase.
				_wasInitialized = false;
			}
		}
		/******* END SINGLETON *******/
	}
}