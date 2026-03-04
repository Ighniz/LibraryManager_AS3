/*
	Esta clase está limitada a la carga de ciertos tipos de archivos.
	Si no se encuentra el tipo de archivo dentro de la clase, se devuelve el archivo cargado
	dentro de un URLLoader.
*/

package com.andyx.loader
{
	import com.andyx.base.BaseClass;
	import com.andyx.customEvents.LoaderEvent;
	import com.andyx.manager.EventManager;
	import com.andyx.utils.zip.ZipFile;
	
	import flash.display.Bitmap;
	import flash.display.Loader;
	import flash.events.Event;
	import flash.events.IEventDispatcher;
	import flash.events.IOErrorEvent;
	import flash.events.ProgressEvent;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.utils.getDefinitionByName;
	
	public class CustomLoader extends BaseClass
	{
		//Constantes.
		public static const TYPE_XML:String = "flash.net.URLLoader&XML";
		public static const TYPE_IMAGE:String = "flash.display.Loader&flash.display.Bitmap";
		public static const TYPE_SWF:String = "flash.display.Loader&flash.display.Loader";
		public static const TYPE_ZIP:String = "flash.net.URLStream&com.andyx.utils.zip.ZipFile";
		public static const TYPE_DEFAULT:String = "flash.net.URLLoader&flash.net.URLLoader";
		
		//Almacenara una de las constantes, que indican el tipo a usar para cargar el archivo,
		//y el tipo que se va a usar para devolver una vez que el archivo se haya cargado.
		private var _contentType:String;
		
		//Contendrá el tipo de objeto que se usará para cargar.
		private var _typeLoader:String;
			public function get typeLoader():String{ return _typeLoader; }
		
		//Contendrá el tipo de objeto que se devolverá.
		private var _typeClass:String
			public function get typeClass():String{ return _typeClass; }
		
		//Contendrá la clase a implementar para cargar el objeto.
		private var _typeImplement:Object
			public function get typeImplement():Object{ return _typeImplement; }
		
		//Contendrá la clase con la que se almacenara el archivo, una vez cargado.
		private var _file:Object	
			public function get file():Object{ return _file; }
		
		//Contendrá la extensión el archivo a cargar, que se setea en "validateType".
		private var _format:String;
			public function get format():String{ return _format; }
		
		//Contiene la url del objeto a cargar
		private var _url:String;
			public function get url():String{ return _url; }
		
		//Contiene el nombre con el que se identifica al archivo( id ).
		private var _nameID:String;
			public function get nameID():String{ return _nameID; }
		
		//Almacenará el porcentaje de carga.
		private var _percentage:uint;
			public function get percentage():Number{ return _percentage; }
		
		//Define si se obtuvieron datos del archivo antes de comenzar la carga.
		private var _loadDataObtained:Boolean;
			public function get loadDataObtained():Boolean{ return _loadDataObtained; }				
		
		//Almacena la cantidad de bytes cargados.
		private var _bytesLoaded:Number;
			public function get bytesLoaded():Number{ return _bytesLoaded; }
			
		//Almacena el peso total del archivo.
		private var _size:Number;
			public function get size():Number{ return _size; }
			
		//Si es "true" significa que este archivo no se quitara de memoria cuando se cambie de estado.
		//Solo se quitara cuando se pida hacerlo de manera explicita.
		private var _deleteOnDemand:Boolean;
			public function get deleteOnDemand():Boolean{ return _deleteOnDemand; }
		
		public function CustomLoader( $url:String, $nameID:String, $deleteOnDemand:Boolean=false, $size:int=0, $type:String=null )
		{
			super();
			
			//Capturamos la url.
			_url = $url;
			
			//Capturamos el nameID.
			_nameID = $nameID;
			
			//Capturamos el tamaño, si es que lo pasaron.
			$size != 0 ? _size = $size : void;
			
			//Seteamos si el archivo se borrara al cambiar el estado.
			_deleteOnDemand = $deleteOnDemand;
			
			//Capturamos el tipo de contenido.
			if( $type == null ){
				_contentType = validateType( $url );
			}else{
				_contentType = $type;
			}
			
			//Inicializamos objetos de la clase.
			_eventManager = new EventManager();
			_percentage = 0;
		}
		
		//Comienza la carga de los archivos.
		public override function initialize():void
		{
			//Inicializamos la superclase.
			super.initialize();
			
			try{
				//Obtenemos la clase que vamos a usar
				_typeLoader = _contentType.split( "&" )[0];
				_typeClass = _contentType.split( "&" )[1];
				
				//Obtenemos la clase, dependiendo del nombre.
				_typeImplement = new (getDefinitionByName( _typeLoader ));
				
			}catch( $e:Error ){
				_locator.tracer.showDebugMessage( $e );
			}
				
			//Según sea el nombre de la clase, usamos una implementación.
			//La clase "Loader" carga de manera diferente, por eso hacemos este "switch".
			switch( getDefinitionByName( typeLoader ) ){
				case Loader:
					(typeImplement as Loader).load( new URLRequest( _url ) );
					_eventManager.addEventListener( typeImplement.contentLoaderInfo, ProgressEvent.PROGRESS, evProgress );
					_eventManager.addEventListener( typeImplement.contentLoaderInfo, Event.COMPLETE, evComplete );
					_eventManager.addEventListener( typeImplement.contentLoaderInfo, IOErrorEvent.IO_ERROR, evIOError );
					break;
					
				default:
					(typeImplement as URLLoader).load( new URLRequest( _url ) );
					_eventManager.addEventListener( typeImplement as URLLoader, ProgressEvent.PROGRESS, evProgress );
					_eventManager.addEventListener( typeImplement as URLLoader, Event.COMPLETE, evComplete );
					_eventManager.addEventListener( typeImplement as URLLoader, IOErrorEvent.IO_ERROR, evIOError );
			}
		}
		
		//Obtiene los datos del archivo.
		public function getFileData():void
		{
			try{
				//Obtenemos la clase que vamos a usar
				_typeLoader = _contentType.split( "&" )[0];
				_typeClass = _contentType.split( "&" )[1];
				
				//Obtenemos la clase, dependiendo del nombre.
				_typeImplement = new (getDefinitionByName( typeLoader ));
				
			}catch( $e:Error ){
				_locator.tracer.showDebugMessage( $e );
			}
			
			//Según sea el nombre de la clase, usamos una implementación.
			//La clase Loader es la única que presenta una variación en cuanto al handler.
			//En dicho caso, si "typeImplement" es Loader, para el handler se usa "contentLoaderInfo"
			//dentro de Loader.
			switch( getDefinitionByName( typeLoader ) ){
				case Loader:
					(typeImplement as Loader).load( new URLRequest( _url ) );
					_eventManager.addEventListener( typeImplement.contentLoaderInfo, ProgressEvent.PROGRESS, evGetFileData );
					break;
					
				default:
					(typeImplement as URLLoader).load( new URLRequest( _url ) );
			}
		}
		
		//Valida el tipo de dato que se va a cargar cuando se pasa "null" al constructor en "$type".
		private function validateType( $url:String ):String
		{
			//Almacena el valor de retorno.
			var objectReturned:String;
			
			//Obtenemos el formato del archivo de la url.
			_format = $url.substr( $url.lastIndexOf( "." ) ); // -> Obtenemos la extensión( con punto ).
			_format = format.slice( 1, format.length ); // -> Quitamos el punto.
			_format = format.toLowerCase(); // -> Pasamos todo a minusculas.
			
			//Chequeamos el formato.
			switch( format ){
				case "bmp":
				case "jpg":
				case "gif":
				case "png":
					objectReturned = TYPE_IMAGE;
					break;
					
				case "swf":
					objectReturned = TYPE_SWF;
					break;
					
				case "xml":
					objectReturned = TYPE_XML;
					break;
					
				case "zip":
					objectReturned = TYPE_ZIP;
					break;
					
				default:
					objectReturned = TYPE_DEFAULT;
			}
			
			return objectReturned;
		}
		
		/******* Handlers *******/
		
		//Se activa cuando se reciben bytes del archivo que se está cargando, pero solo para obtener sus datos.
		private function evGetFileData( $e:ProgressEvent ):void
		{
			//Guardamos los datos obtenidos.
			_size = $e.bytesTotal;
			
			//Quitamos este listener.
			//La forma de quitarlo será relativa según el "typeImplement", ya que
			//la clase Loader usa "contentLoaderInfo", y las demás no.
			switch( getDefinitionByName( typeLoader ) ){
				case Loader:
					_eventManager.removeEventListener( _typeImplement.contentLoaderInfo as IEventDispatcher, ProgressEvent.PROGRESS, evGetFileData );
					break;
					
				default:
					_eventManager.removeEventListener( _typeImplement as IEventDispatcher, ProgressEvent.PROGRESS, evGetFileData );
			}
			
			//Una vez obtenido el primer dato detenemos la carga.
			_typeImplement.close();
			
			//Disparamos un evento notificando que se hizo el checkeo.
			var e:LoaderEvent = new LoaderEvent( LoaderEvent.FULL_DATA_COLLECTION );
			e.size = _size;
			_locator.tracer.showLoadMessage( this, "Se obtuvo el tamaño de este archivo." );
			dispatchEvent( e );
		}
		
		//Se activa cuando se reciben bytes del archivo que se está cargando.
		private function evProgress( $e:ProgressEvent ):void
		{
			//Redondeamos el porcentaje que lleva cargado este archivo.
			_percentage = Math.round( $e.bytesLoaded * 100 / $e.bytesTotal );
			
			//Seteamos el la cantidad de bytes cargados.
			_bytesLoaded = $e.bytesLoaded;
			
			//Seteamos el peso total del archivo, si aún no se ha seteado.
			_size != $e.bytesTotal ? _size = $e.bytesTotal : null;
			
			//Creamos el evento que vamos a disparar.
			var loaderEvent:LoaderEvent = new LoaderEvent( LoaderEvent.PROGRESS );
			loaderEvent.bytesLoaded = $e.bytesLoaded;
			loaderEvent.size = $e.bytesTotal;
			
			_locator.tracer.showLoadMessage( this, "Cargando..." );
			
			//Disparamos el evento con el porcentaje seteado.
			dispatchEvent( loaderEvent );
		}
		
		//Se activa cuando se completa la carga del archivo.
		private function evComplete( $e:Event ):void
		{
			var loaderEvent:LoaderEvent = new LoaderEvent( LoaderEvent.COMPLETE );
			var standardObject:*;
			
			//Preparamos un objeto, dependiendo del tipo de objeto cargado.
			switch( getDefinitionByName( typeClass ) ){
				case XML:
					standardObject = XML( $e.target.data );
					break;
					
				case Bitmap:
					standardObject = $e.target.content as Bitmap;
					break;
					
				case Loader:
					standardObject = (typeImplement as Loader);
					break;
				
				case ZipFile:
					//TODO: Hacer que devuelva en este caso un archivo ZIP.
					standardObject = new ZipFile( $e.target.data );
					break;
					
				default:
					standardObject = $e.target.content;
			}
			
			//Seteamos el archivo cargado con el tipo correspondiente.
			_file = standardObject;
			
			//Seteamos el evento y lo disparamos.
			loaderEvent.standardObject = standardObject;
			dispatchEvent( loaderEvent );
		}
		
		//Se activa en caso de un error en la carga.
		private function evIOError( $e:IOErrorEvent ):void
		{
			//Disparamos un mensaje de debug, notificando que hubo un error.
			_locator.tracer.showDebugMessage( this, "Error en la carga de...\n", "NameID:", this.nameID, "\nURL:", this.url, "\nError Code:", $e );
			
			dispatchEvent( $e );
		}
		
		//Limpia la clase de la memoria.
		protected override function removing():void
		{
			super.removing();
			
			_contentType = null;
			_eventManager = null;
			_url = null;
			_typeLoader = null;
		}
	}
}