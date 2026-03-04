package com.andyx.loader
{
	import com.andyx.base.BaseClass;
	import com.andyx.customEvents.LoaderEvent;
	import com.andyx.interfaces.IGeneral;
	import com.andyx.manager.EventManager;
	
	import flash.events.IEventDispatcher;
	import flash.utils.Dictionary;
	
	public final class CustomLoaderList extends BaseClass implements IGeneral
	{
		//Almacena la lista.
		private var _listFiles:Dictionary;
		
		//Guarda el tamaño de la lista.
		private var _length:uint;
			public function get length():uint{ return _length; }
			
		//Guarda la cantidad de objetos que se cargaron.
		private var _numLoaded:uint;
			public function get numLoaded():uint{ return _numLoaded; }
			
		//Guarda el número de bytes totales cargados hasta el momento.
		private var _bytesLoaded:Number;
			public function get bytesLoaded():Number{ return _bytesLoaded; }
			
		//Almacena el porcentaje total de carga de todos los archivos.
		private var _percentage:uint;
			public function get percentage():uint{ return _percentage; }
			
		//Define si se usa una obtención de datos, antes de comenzar la carga.
		//Esto es porque cuando se cargan datos desde un servidor, el navegador tiene
		//un número limitado de conecciones a la vez. Si se supera ese número de conexiones
		//el valor de "_percentage", no sera el correcto, ya que no se obtendran
		//los datos de todos los archivos ( como su peso total ), y por lo tanto, no se podrá
		//sacar el porcentaje de todos ellos.
		private var _useObtainingData:Boolean;
			public function get useObtainingData():Boolean{ return _useObtainingData; };
			
		//Almacena la cantidad de objetos que faltan por procesar. Se usa para saber si todos los archivos se checkearon, en caso de haberlo pedido.
		private var _numPending:uint;
			public function get numPending():uint{ return _numPending; }
			
		//Si se llama a "startAll()" y todavía hay archivos checkeandose, se pone en "true" para que al terminar
		//de checkar, se inicie la carga de todos los archivos.
		private var _startAfterCompletionChecker:Boolean = false;
		
		//CONSTRUCTOR.
		public function CustomLoaderList( $useObtainingData:Boolean=true )
		{	
			//Seteamos si se cargaran datos antes de comenzar las descargas.
			_useObtainingData = $useObtainingData;
			
			//Creamos la estructura de la lista de archivos.
			_listFiles = new Dictionary();
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			super.initialize();
			
			_eventManager = new EventManager();
		}
		
		//Agrega un objeto a la lista de carga.
		public function add( $url:String, $nameID:String, $deleteOnDemand:Boolean=false, $size:uint=0, $type:String=null ):void
		{
			var customLoader:CustomLoader = new CustomLoader( $url, $nameID, $deleteOnDemand, $size, $type );
			_listFiles[customLoader] = customLoader;
			_length++;
			
			//Si se pidio obtener datos antes de comenzar a descargar, los obtenemos en este momento.
			if( useObtainingData ){
				//Agregamos uno más a la lista de pendientes.
				_numPending++;
				
				//Agregamos el listener.
				_eventManager.addEventListener( customLoader, LoaderEvent.FULL_DATA_COLLECTION, evCompleteDataCollection );
				
				//Obtenemos datos de carga.
				customLoader.getFileData();
			}
		}
		
		//Comienza la carga de todos los objetos.
		public function startAll():void
		{
			//Si se pidio obtener los datos y ya termino, o si no se pidio la obtención de datos,
			//se procede a iniciar la carga.
			if( (_useObtainingData && _numPending == 0) || !_useObtainingData ){
				initializeProcess()		
			}else{ // -> Caso contrario, asigna que empieze cuando termine de comprobar archivos.
				_startAfterCompletionChecker = true;
				
				_locator.tracer.showWarningMessage( this, "Esperando obtención de datos para iniciar cargas..." );
				
				//Disparamos un evento para notificar que se están obteniendo datos.
				var e:LoaderEvent = new LoaderEvent( LoaderEvent.WAITING_FOR_COLLECTION_DATA );
				dispatchEvent( e );
			}
		}
		
		//Inicializa el proceso de carga.
		private function initializeProcess():void
		{
			for each( var ld:CustomLoader in _listFiles ){
				//Inicializamos la clase para obtener datos sobre el objeto a cargar.
				ld.initialize();
				
				//Agregamos un handler que se active cuando este objeto lanze eventos de progreso y cuando termine de cargar.
				_eventManager.addEventListener( ld, LoaderEvent.COMPLETE, evComplete );
				_eventManager.addEventListener( ld, LoaderEvent.PROGRESS, evProgress );
			}
			
			_locator.tracer.showMessage( this, "Iniciando descarga de archivos..." );
		}
		
		//Limpia la lista de archivos
		
		/******* Handlers *******/
		
		//Se activa cuando se termino la recolección de datos.
		private function evCompleteDataCollection( $e:LoaderEvent ):void
		{
			//Restamos un objeto de los pendientes.
			_numPending--;
			
			//Chequeamos si ya se dio la señal de inicio, y si en dicho caso, todos los chequeos terminaron.
			if( _startAfterCompletionChecker && _numPending == 0 ){
				initializeProcess();
				
				//Disparamos un eventos "FULL_DATA_COLLECTION", que significa
				//que se capturaron los datos de todos los assets.
				var e:LoaderEvent = new LoaderEvent( LoaderEvent.FULL_DATA_COLLECTION );
				dispatchEvent( e );
			}
			
			//Quitamos el listener.
			_eventManager.removeEventListener( $e.currentTarget as IEventDispatcher, LoaderEvent.FULL_DATA_COLLECTION, evCompleteDataCollection );
		}
		
		//Se activa cuando un objeto de la lista notifica que recibio un porcentaje de bytes.
		private function evProgress( $e:LoaderEvent ):void
		{
			var realPercentage:uint = 0;
			
			//Configuramos el evento a descargar.
			var loaderEvent:LoaderEvent = new LoaderEvent( LoaderEvent.PROGRESS );
			loaderEvent.bytesLoaded = 0;
			
			for each( var loaders:CustomLoader in _listFiles ){
				realPercentage += Math.round( loaders.bytesLoaded * 100 / loaders.size );
				loaderEvent.bytesLoaded += bytesLoaded;
			}
			
			//Seteamos el porcentaje REAL; o sea, el promedio de todos.
			_percentage = realPercentage / _length;
			
			//Mostramos un mensaje con la carga parcial.
			_locator.tracer.showMessage( this, "Cargando lista de archivos... " + _percentage + "%" );
			
			//Disparamos el evento.
			dispatchEvent( loaderEvent );
		}
				
		//Se activa cuando un objeto de la lista notifica que termino de cargar su contenido.
		private function evComplete( $e:LoaderEvent ):void
		{
			//Sumamos uno a la cantidad de objetos cargados.
			_numLoaded++;
			
			//Configuramos el evento a disparar.
			var loaderEvent:LoaderEvent = new LoaderEvent( LoaderEvent.COMPLETE );
			loaderEvent.size = 0;
			
			for each( var loader:CustomLoader in _listFiles ){
				loaderEvent.size += loader.size;
			}
			
			//Seteamos el objeto cargado.
			loaderEvent.standardObject = $e.standardObject;
			
			//Disparamos un evento notificando que las descargas terminaron.
			dispatchEvent( loaderEvent );
			
			//Disparamos un evento "ALL_COMPLETE" si todas las cargas de completaron.
			if( _length == _numLoaded ){
				var loaderAllCompleteEvent:LoaderEvent = new LoaderEvent( LoaderEvent.ALL_COMPLETE );
				loaderAllCompleteEvent.standardObject = _listFiles;
				
				//Seteamos el porcentaje en 100%.
				_percentage = 100;
				
				//Disparamos un evento de ALL_COMPLETE.
				dispatchEvent( loaderAllCompleteEvent );
				
				_locator.tracer.showMessage( this, "Todas las cargas se completaron." );
			}
		}
		
		//Limpia de la memoria todos lo objetos de esta clase.
		protected override function removing():void
		{
			for each( var loaders:CustomLoader in _listFiles ){
				
				//Borramos solamente los archivos que no tengan "deleteOnDemand" en "true".
				if( !loaders.deleteOnDemand ){
					//Limpiamos el contenido del objeto.
					loaders.remove();
					
					//Borramos este objeto de la lista.
					delete _listFiles[ loaders ];
					
					//Restamos la cantidad de objetos aquí dentro.
					_length--;
				}
			}
			
			_eventManager.removeAll();
		}
	}
}