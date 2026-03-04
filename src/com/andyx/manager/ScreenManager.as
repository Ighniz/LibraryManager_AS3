package com.andyx.manager
{
	import com.andyx.customArray.ScreenArray;
	import com.andyx.customEvents.ScreenEvent;
	import com.andyx.data.ScreenData;
	import com.andyx.interfaces.IGeneral;
	import com.andyx.interfaces.IScreen;
	import com.andyx.screen.DisplayActor;
	import com.andyx.screen.Screen;
	
	import flash.display.DisplayObjectContainer;

	public final class ScreenManager extends DisplayActor implements IGeneral
	{
		//Contiene las pantallas a gestionar.
		private var _screens:ScreenArray;
		
		//Almacena la pantalla activa.
		private var _currentScreen:Object;
			public function get currentScreen():Screen{ return _currentScreen as Screen; }
			
		//Si se setea en "true" se ejecuta el método "remove" si no se encuentra ninguna pantalla al destruir la actual.
		private var _removeTheEnd:Boolean;
		
		//Constructor.
		public function ScreenManager( $container:DisplayObjectContainer, $removeTheEnd:Boolean=false )
		{
			super( $container );
			
			//Seteamos si la clase se limpiara cuando no se encuentren más pantallas.
			_removeTheEnd = $removeTheEnd;
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			super.initialize();
			_screens = new ScreenArray();
		}
		
		//Agrega una pantalla y la deja a la escucha del evento correspondiente.
		public function addLink( $class:Class, $typeEventCaller:String ):void
		{
			try{
				//Creamos el objeto "ScreenData".
				var screenData:ScreenData = new ScreenData();
				
				//Seteamos los parámetros del "ScreenData".
				screenData.dataClass = $class;
				screenData.typeScreen = $typeEventCaller;
				
				//Agregamos la pantalla a la lista.
				_screens.add( screenData );
				
			}catch( $e:Error ){
				throw this + " Asegurese de que inicializo esta clase.";
			}
		}
		
		//Inicializa una pantalla.
		public function loadScreen( $typeScreen:String ):Boolean
		{
			//Guardamos una copia acá, para no llamarla más de una vez.
			var screen:ScreenData = _screens.getScreen( $typeScreen );
			
			//Chequeamos si la copia guardada existe o si es null.
			if( screen != null ){
				
				//Si existe, hacemos una copia de la clase a inicializar.
				var classScreen:Class = screen.dataClass;
				
				//Inicializamos la pantalla correspondiente ( deberá ser hija de "Screen" ).
				_currentScreen = new classScreen( _container );
				
				//Chequeamos si la clase implementa la interfaz "IScreen". Si no lo hace, lo notificamos con un error.
				if( _currentScreen is IScreen ){
					//Inicializamos la clase.
					_currentScreen.initializeScreen();
				
					//Inicializamos los listener correspondientes.
					eventManager.addEventListener( _currentScreen as Screen, ScreenEvent.TERMINATE, evTerminateCurrentScreen );
					eventManager.addEventListener( _currentScreen as Screen, ScreenEvent.PAUSE, evPauseCurrentScreen );
					
					//Notificamos que la clase se inicializo.
					_locator.tracer.showMessage( "Se inicializo correctamente a... " + _currentScreen );
					
					//Notificamos que la operación se efectuo correctamente.
					return true;
					
				}else{
					throw this + "Para que ScreenManager pueda utilizar esta clase, debe implementar la interfaz \"IGeneral\"."
				}
				
			}else{
				_locator.tracer.showDebugMessage( this + "La pantalla no existe. Debe agregar la pantalla con el método \"addLink( $class:Class, $typeEventCaller:String )\"." );
			}
			
			return false;
		}
		
		//Limpia de memoria la clase.
		protected override function removing():void
		{
			super.removing();
			
			//Vaciamos la lista de pantallas.
			_screens.removeAllIndex();
		}
		
		/******* LISTENER'S *******/
		//Se activa cuando la pantalla actual dispara un evento indicando que ha terminado.
		private function evTerminateCurrentScreen( $e:ScreenEvent ):void
		{
			//Limpiamos el objeto "Screen" activo.
			$e.currentTarget.removeScreen();
			
			//Chequeamos si hay más pantallas. En caso de haber más, se ejecuta la pantalla que el evento diga que se ejecute.
			if( _screens.getScreen( $e.targetScreen ) != null ){
				loadScreen( $e.targetScreen );
			}else if( _removeTheEnd ){
				//Limpiamos la clase.
				remove();
			}
		}
		
		//Se activa al poner en pausa la pantalla actual.
		private function evPauseCurrentScreen( $e:ScreenEvent ):void
		{
			
		}
		
	}
}