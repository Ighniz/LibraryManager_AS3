package com.andyx.customSprites
{
	import com.andyx.customEvents.GeneralEvent;
	import com.andyx.interfaces.IGeneral;
	
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.display.DisplayObjectContainer;
	import flash.display.Loader;
	import flash.events.Event;
	import flash.events.IOErrorEvent;
	import flash.events.ProgressEvent;
	import flash.geom.Rectangle;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.utils.ByteArray;

	public class SpriteSheet extends CustomTimeLine implements IGeneral
	{
		//Contiene la plantilla de Sprite que se cargara.
		private var _loaderSprite:Loader;
		
		//Contiene el seteo del Sprite que se cargara.
		private var _loaderConfig:URLLoader;
		
		//Contienen el tamaño de la plantilla.
		private var _widthPlantilla:Number;
		private var _heightPlantilla:Number;
		
		//Contienen el tamaño de cada sprite dentro de la plantilla.
		private var _width:Number;
		private var _height:Number;
		
		//Contiene el formato de la plantilla.
		private var _spriteFormat:String;
		
		//Contiene el formato del archivo de configuración.
		private var _configFormat:String = "xml";
		
		//Contiene la URL del Sprite.
		private var _urlSprite:URLRequest;
		
		//Contiene la URL del archivo de seteo del sprite.
		private var _urlConfig:URLRequest;
		
		//En el caso de que el parámetro "$GuardarPlantillaEnMemoria" del constructor sea "true", esta variable almacenara una copia de la plantilla.
		private var _template:Bitmap;
		
		//Almacena un valor booleano que indica si la carga del sprite se ha hecho correctamente.
		private var _spriteLoaded:Boolean = false;
		
		//Almacena un valor booleano que indica si la carga del archivo de seteo se ha hecho correctamente.
		private var _configLoaded:Boolean = false;
		
		//Almacena el archivo de seteo.
		private var xmlConfig:XML;
		
		//Almacena las medidas del sprite.
		private var _areaCute:Rectangle;
		
		public function SpriteSheet( $container:DisplayObjectContainer, $Url:String, $dimensions:Rectangle=null, $saveTemplateInMemory:Boolean=false )
		{
			//Llamamos a la superclase ( en este caso, al constructor de CustomTimeLine ).
			super( $container );
			
			//Seteamos el formato de la plantilla.
			_spriteFormat = $Url.split( "." )[1];
			
			//Seteamos la dirección y el nombre del archivo.
			_urlSprite = new URLRequest( $Url );
			
			//Seteamos la dirección y el nombre del archivo, para cargar su configuración.
			_urlConfig = new URLRequest ( String( $Url.split( "." )[0] + "." + _configFormat ) );
			
			//Guardamos las medidas de la plantilla. En el caso de que no se pasen parámetros, el método "CortarPlantilla" seteara los valores de la plantilla entera como area de corte.
			_areaCute = $dimensions;
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			//Inicializamos la superclase.
			super.initialize();
			
			//Cargamos el Sprite.
			_loaderSprite = new Loader();
			_loaderSprite.load( _urlSprite );
			_loaderSprite.contentLoaderInfo.addEventListener( ProgressEvent.PROGRESS, evProgress );
			_loaderSprite.contentLoaderInfo.addEventListener( Event.COMPLETE, evComplete );
			_loaderSprite.contentLoaderInfo.addEventListener( IOErrorEvent.IO_ERROR, evErrorLoading );
			
			//Cargamos los datos de seteo del Sprite.
			trace( _urlConfig.url );
			_loaderConfig = new URLLoader();
			_loaderConfig.load( _urlConfig );
			_loaderConfig.addEventListener( ProgressEvent.PROGRESS, evProgress );
			_loaderConfig.addEventListener( Event.COMPLETE, evComplete );
			_loaderConfig.addEventListener( IOErrorEvent.IO_ERROR, evErrorLoading );
		}
		
		//Dado una plantilla, la corta según las coordenadas de ancho y alto por sprite, seteadas en el constructor.
		private function cutTemplate( $Plantilla:Bitmap ):void
		{
			var baDatosBitmap:ByteArray = new ByteArray();
			
			//Seteamos los FPS.
			_fps = Number( xmlConfig.generalInfo.@fps );
			
			//Almacenamos el ancho y alto de cada sprite dentro de la plantilla.
			widthForSprite = Number( xmlConfig.dimentions.@width );
			heightForSprite = Number( xmlConfig.dimentions.@height );
			
			//Almacenamos el ancho y alto de la plantilla, o las medidas del area de corte de la misma.
			_areaCute = _areaCute == null ? new Rectangle( 0, 0, $Plantilla.width, $Plantilla.height ) : _areaCute;
			
			//Chequeamos si los valores del sprite son correctos.
			if( _areaCute.width % width == 0 && _areaCute.height % heightForSprite == 0 ){
				for( var columna:uint=1; columna<=_areaCute.height / heightForSprite; columna++ ){
					for( var fila:uint=1; fila<=_areaCute.width / widthForSprite; fila++ ){
						//Seteamos el area a recortar.
						var posSprite:Rectangle = new Rectangle( (fila*widthForSprite)-widthForSprite + _areaCute.x, (columna*height)-heightForSprite + _areaCute.y, widthForSprite, heightForSprite );
						
						//Copiamos los binarios de esa area, y desplazamos el puntero a la posición 0.
						baDatosBitmap = $Plantilla.bitmapData.getPixels( posSprite );
						baDatosBitmap.position = 0;
						
						//Creamos un objeto "BitmapData", con la nueva estructura extraida de la plantilla.
						var bdDatosBitmap:BitmapData = new BitmapData( widthForSprite, heightForSprite, true, 0 );
						bdDatosBitmap.setPixels( new Rectangle( 0, 0, widthForSprite, heightForSprite ), baDatosBitmap );
						
						//Creamos el Sprite.
						var sSprite:Bitmap = new Bitmap();
						sSprite.bitmapData = bdDatosBitmap;
						this.addFrame( sSprite );
					}
				}
				
				//Habilitamos la linea de tiempo.
				this.bTimeLineActivate = true;
				
				//Disparamos el evento CLASE_LISTA, para indicar que la clase se ha cargado he inicializado correctamente.
				var dispatcher:GeneralEvent = new GeneralEvent( GeneralEvent.INITIALIZED_CLASS );
				dispatcher.origin = this;
				this.dispatchEvent( dispatcher );
			}else{
				throw "La plantilla y/o las medidas son invalidas."
			}
		}
		
		/******* Eventos *******/
		//Listener para el progreso de carga.
		private function evProgress( $e:ProgressEvent=null ):void
		{
			switch( String( $e.currentTarget) ){
				case "[object LoaderInfo]":
					//
					break;
					
				case "[object URLLoader]":
					//
					break;
			}
		}
		
		//Listener que se activa al completarse la carga del sprite.
		private function evComplete( $e:Event=null ):void
		{
			switch( String( $e.currentTarget) ){
				case "[object LoaderInfo]":
					//Seteamos que la carga de la plantilla se ha hecho con éxito.
					_spriteLoaded = true;
					break;
					
				case "[object URLLoader]":
					//Seteamos que la carga del archivo de seteo se ha hecho con éxito.
					_configLoaded = true;
					
					//Almacenamos el archivo de configuración.
					xmlConfig = XML( $e.target.data );
					break;
			}
			
			//Si la plantilla y el archivo de seteo se han cargado correctamente, inicializamos el corte de la plantilla.
			_spriteLoaded && _configLoaded ? cutTemplate( _loaderSprite.content as Bitmap ) : null;
		}
		
		//Listener que se activa al encontrarse un error en la carga.
		private function evErrorLoading( $e:IOErrorEvent=null ):void
		{
			switch( $e.text.split( _urlSprite.url.split( "." )[0] )[1] ){
				case ".png":
				case ".jpg":
					throw "No se encuentra la ruta de la plantilla especificada. Chequea que el nombre y/o formato sea el correcto."
					break;
					
				case ".xml":
					throw "No se encuentra el archivo de seteo del sprite ( " + _urlConfig.url + " ). Chequee el formato y que exista. Debe estar al lado del sprite, y tener su nombre. El formato debe ser \"" + this._configFormat + "\"";
					break;
			}
		}
		
		/******* Setters *******/
		//Setea el ancho del sprite. 
		public function set widthForSprite( $valor:Number ):void
		{
			if( $valor > 0 ){
				_width = $valor;				
			}else{
				//Invertir el frame con "scaleX = -1".
			}
		}
		
		//Setea el alto del sprite.
		public function set heightForSprite( $valor:Number ):void
		{
			if( $valor > 0 ){
				_height = $valor;
			}else{
				//Invertir el frame con "scaleY = -1".
			}
		}
		
		/******* Getters *******/
		//Devuelve el ancho del sprite.
		public function get widthForSprite():Number
		{
			return _width;
		}
		
		//Devuelve el alto del sprite.
		public function get heightForSprite():Number
		{
			return _height;
		}
		
		//Devuelve el formato de la plantilla.
		public function get cFormatoSprite():String
		{
			return _spriteFormat;
		}
		
		/******* Métodos implementados de la interface "IGeneral" *******/
		//Limpia la memoria.
		protected override function removing():void
		{
			super.removing();
		}
		
	}
}