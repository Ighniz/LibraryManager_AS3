package com.andyx.controllers
{
	import com.andyx.base.BaseClass;
	import com.andyx.manager.EventManager;
	
	import flash.display.DisplayObject;
	import flash.display.Stage;
	import flash.events.Event;
	
	/** Controla el stage y provee métodos para los updates de los DisplayActor. */
	
	public class StageController extends BaseClass
	{
		//Propiedades.
		//Almacenará el Stage.
		/** @private */
		private var _stage:Stage;
			/** Obtiene y define el stage. */
			public function get stage():Stage{ return _stage; }
			public function set stage( $stage:Stage ):void{
				if( $stage != null ){
					_stage = $stage;
				}
			}
		
		//Contiene la lista de handlers que se ejecutaran para MOUSE_LEAVE.
		private var _handlersForMouseLeave:Array;
			/** Obtiene la lista de handlers que se ejecutaran para MOUSE_LEAVE. */
			public function get handlersForMouseLeave():Array{ return _handlersForMouseLeave; }
		
		//Contiene la lista de handlers que se ejecutaran para RESIZE.
		private var _handlersForResize:Array;
			/** Obtiene la lista de handlers que se ejecutaran para RESIZE. */
			public function get handlersForResize():Array{ return _handlersForResize; }
		
		//Contiene la lista de handlers que se ejecutaran para FULLSCREEN.
		private var _handlersForFullScreen:Array;
			/** Obtiene la lista de handlers que se ejecutaran para FULLSCREEN. */
			public function get handlersForFullScreen():Array{ return _handlersForFullScreen; }
		
		//Contiene la lista de handlers que se ejecutaran para ENTER_FRAME.
		private var _handlersForEnterFrame:Array;
			/** Obtiene la lista de handlers que se ejecutaran para ENTER_FRAME. */
			public function get handlersForEnterFrame():Array{ return _handlersForEnterFrame; }
		
		/** Contructor. */
		public function StageController()
		{
			_eventManager = new EventManager();
			_handlersForMouseLeave = new Array();
			_handlersForResize = new Array();
			_handlersForFullScreen = new Array();
			_handlersForEnterFrame = new Array();
		}
		
		/** Agrega un handler para un evento concreto al EventManager.
		 * 
		 * @param $type El tipo de evento que va a activar el handler <b><i>"$listener"</i></b>.
		 * @param $listener El handler que se va a llamar cuando se produzca el tipo de evento especificado en <b><i>"$type"</i></b>
		 * @param $useCapture Determina si el detector funciona en la fase de captura o en las fases de destino y de propagación. Si useCapture se define como true, el detector procesa el evento sólo durante la fase de captura y no en las fases de destino o propagación. Si useCapture es false, el detector procesa el evento sólo durante la fase de destino o de propagación. Para detectar el evento en las tres fases, llame dos veces a addEventListener, una con useCapture definido como true y, a continuación, otra con useCapture definido como false.
		 * @param $priority El nivel de prioridad del detector de eventos. La prioridad viene designada por un entero de 32 bits sin signo. Cuanto mayor sea el número, mayor será la prioridad. Todos los detectores con prioridad n se procesan antes que los detectores con prioridad n-1. Si dos o más detectores comparten la misma prioridad, se procesarán en el orden en el que se añadieron. La prioridad predeterminada es 0.
		 * @param $useWeakReference  Determina si la referencia al detector es fuerte o débil. Una referencia fuerte (valor predeterminado) impide que el detector sea eliminado por el recolector de datos innecesarios. Una referencia débil no lo hace. */
		public override function addEventListener( $type:String, $listener:Function, $useCapture:Boolean=false, $priority:int=0, $useWeakReference:Boolean=false):void
		{
			if( _stage != null ){
				_eventManager.addEventListener( _stage, $type, $listener, null, $useCapture, $priority, $useWeakReference );
			}else{
				_locator.tracer.showWarningMessage( this, "La propiedad \"stage\" no puede ser null." );
			}
		}
		
		/** Quita un handler para un evento concreto del EventManager.
		 * 
		 * @param $type El tipo de evento que escucha el handler a remover.
		 * @param $listener El handler que se va a quitar.
		 * @param $useCapture Especifica si el detector se registró para la fase de captura o para las fases de destino y de propagación. Si el detector se registró tanto para la fase de captura como para las fases de destino y de propagación, se necesitarán dos llamadas a removeEventListener() para eliminar ambos detectores: una llamada con useCapture() definido como true y otra llamada con useCapture() establecido en false. */
		public override function removeEventListener( $type:String, $listener:Function, $useCapture:Boolean=false ):void
		{
			if( _stage != null ){
				_eventManager.removeEventListener( _stage, $type, $listener, $useCapture );
			}else{
				_locator.tracer.showWarningMessage( this, "La propiedad \"stage\" no puede ser null." );
			}
		}
		
		/** Agrega uno o más handlers a la lista de handlers de uno de los tipos concretos de eventos del stage.
		 * El handler debe recibir un parámetro del tipo "Event".
		 * 
		 * @param $eventType El tipo de evento que activa el/los handler/s.
		 * @param $handlers El/los handlers que se activan con el evento especificado.
		 * 
		 * @return Devuelve "true" si el handler se agrego correctamente; "false" si no existe la lista de eventos especificada o si el handler ya se agrego en dicha lista. */
		public function addHandler( $eventType:String, ...$handlers ):Boolean
		{
			//Guarda la cantidad de handlers que hay en la lista donde se va a
			//agregar uno nuevo.
			var numHandlersInList:uint;
			
			//Cursor para acceder a los índices.
			var i:uint=0;
			
			for each( var handler:Function in $handlers ){
				if( handler != null ){
					switch( $eventType ){
						//Si el mouse sale del player.
						case Event.MOUSE_LEAVE:
							if( _handlersForMouseLeave.indexOf( handler ) >= 0 ){
								_locator.tracer.showWarningMessage( this, "El handler especificado ya existe para el tipo de eventos \"" + $eventType + "\"." );
							}else{
								//Agregamos el listener.
								_handlersForMouseLeave = _handlersForMouseLeave.concat( $handlers );
								
								//Si hay un handler en la lista, significa que es el primero que se agrega; en dicho caso, hacemos que se ejecute el evento.
								handlersForMouseLeave.length == 1 ? addEventListener( $eventType, onMouseLeave ) : void;
								
								//Seteamos la cantidad de eventos disponibles en este arreglo.
								numHandlersInList = _handlersForMouseLeave.length;
							}
							break;
						
						//Si se cambia el tamaño del player.
						case Event.RESIZE:
							if( _handlersForResize.indexOf( handler ) >= 0 ){
								_locator.tracer.showWarningMessage( this, "El handler especificado ya existe para el tipo de eventos \"" + $eventType + "\"." );
							}else{
								//Agregamos el listener.
								_handlersForResize = _handlersForResize.concat( $handlers );
								
								//Si hay un handler en la lista, significa que es el primero que se agrega; en dicho caso, hacemos que se ejecute el evento.
								handlersForResize.length == 1 ? addEventListener( $eventType, onResize ) : void;
								
								//Seteamos la cantidad de eventos disponibles en este arreglo.
								numHandlersInList = _handlersForResize.length;
							}
							break;
						
						//Se se pasa al modo FULLSCREEN.
						case Event.FULLSCREEN:
							if( _handlersForFullScreen.indexOf( handler ) >= 0 ){
								_locator.tracer.showWarningMessage( this, "El handler especificado ya existe para el tipo de eventos \"" + $eventType + "\"." );
							}else{
								//Agregamos el listener.
								_handlersForFullScreen = _handlersForFullScreen.concat( $handlers );
								
								//Si hay un handler en la lista, significa que es el primero que se agrega; en dicho caso, hacemos que se ejecute el evento.
								handlersForFullScreen.length == 1 ? addEventListener( $eventType, onFullScreen ) : void;
								
								//Seteamos la cantidad de eventos disponibles en este arreglo.
								numHandlersInList = _handlersForFullScreen.length;
							}
							break;
						
						//Cada vez que entra a un frame.
						case Event.ENTER_FRAME:
							if( _handlersForEnterFrame.indexOf( handler ) >= 0 ){
								_locator.tracer.showWarningMessage( this, "El handler especificado ya existe para el tipo de eventos \"" + $eventType + "\"." );
							}else{
								//Agregamos el listener.
								_handlersForEnterFrame.push( handler );
								
								//Si hay un handler en la lista, significa que es el primero que se agrega; en dicho caso, hacemos que se ejecute el evento.
								handlersForEnterFrame.length == 1 ? addEventListener( $eventType, onEnterFrame ) : void;
								
								//Seteamos la cantidad de eventos disponibles en este arreglo.
								numHandlersInList = _handlersForEnterFrame.length;
							}
							break;
					}
				}else{
					_locator.tracer.showMessage( this, $handlers.length > 1 ? "El handler especificado es null." : "Uno de los handlers especificados es null." );
					return false;
				}
				
			}
			
			_locator.tracer.showMessage( this, "Se " + ($handlers.length > 1 ? "han agregado " + $handlers.length + " elementos " : "ha agregado " + $handlers.length + " elemento ") + "a la lista de handlers \"" + $eventType + "\".\n" + 
					"Ahora hay " + numHandlersInList + (numHandlersInList > 1 ? " elementos" : " elemento") + " en la lista de handlers \"" + $eventType + "\"." );
					
			//Si se llego hasta aquí se deduce que el handler se agrego correctamente en la lista especificada.
			return true;
		}
		
		/** Quita uno o más handlers a la lista de handlers de uno de los tipos concretos de eventos del stage.
		 * 
		 * @param $eventType El tipo de evento en donde está registrado el/los handler/s a quitarse.
		 * @param $handlers Los handlers a quitar de la lista de eventos del tipo especificado.
		 * 
		 * @return Devuelve "true" si se quito el evento correctamente; "false" si el evento no existe en la lista de eventos especificada especificada. */
		public function removeHandler( $eventType:String, ...$handlers ):Boolean
		{
			//Guarda la cantidad de handlers que hay en la lista donde se va a
			//agregar uno nuevo.
			var numHandlersInList:uint;
			
			//Si al final del "for-each" este valor es "true", se muestra un mensaje.
			var deletedMessageDisplay:Boolean = false;
			
			//Almacena el número de índice devuelto por "indexOf".
			var numIndexOfHandler:int=0;
			
			for each( var handler:Function in $handlers ){
				switch( $eventType ){
					//Si el mouse sale del player.
					case Event.MOUSE_LEAVE:
						numIndexOfHandler = _handlersForMouseLeave.indexOf( handler )
						if( numIndexOfHandler >= 0 ){
							_handlersForMouseLeave.splice( numIndexOfHandler, 1 );
							deletedMessageDisplay = true; // -> Hacemos que al final de la función se muestre un mensaje de estadistica.
						}else{
							_locator.tracer.showWarningMessage( this, "El handler para el evento \"MOUSE_LEAVE\" no se ha creado\n" + "o ya se ha creado." );
						}
						break;
					
					//Si se cambia el tamaño del player.
					case Event.RESIZE:
						numIndexOfHandler = _handlersForResize.indexOf( handler )
						if( numIndexOfHandler >= 0 ){
							_handlersForResize.splice( numIndexOfHandler, 1 );
							deletedMessageDisplay = true; // -> Hacemos que al final de la función se muestre un mensaje de estadistica.
						}else{
							_locator.tracer.showWarningMessage( this, "El handler para el evento \"RESIZE\" no se ha creado\n" + "o ya se ha creado." );
						}
						break;
					
					//Se se pasa al modo FULLSCREEN.
					case Event.FULLSCREEN:
						numIndexOfHandler = _handlersForFullScreen.indexOf( handler )
						if( numIndexOfHandler >= 0 ){
							_handlersForFullScreen.splice( numIndexOfHandler, 1 );
							deletedMessageDisplay = true; // -> Hacemos que al final de la función se muestre un mensaje de estadistica.
						}else{
							_locator.tracer.showWarningMessage( this, "El handler para el evento \"FULLSCREEN\" no se ha creado\n" + "o ya se ha creado." );
						}
						break;
					
					//Cada vez que entra a un frame.
					case Event.ENTER_FRAME:
						numIndexOfHandler = _handlersForEnterFrame.indexOf( handler )
						if( numIndexOfHandler >= 0 ){
							_handlersForEnterFrame.splice( numIndexOfHandler, 1 );
							deletedMessageDisplay = true; // -> Hacemos que al final de la función se muestre un mensaje de estadistica.
						}else{
							_locator.tracer.showWarningMessage( this, "El handler para el evento \"ENTER_FRAME\" no se ha creado\n" + "o ya se ha creado." );
						}
						break;
				}
			}
			
			//Si se paso por alguno de los "case", mostramos un mensaje.
			if( deletedMessageDisplay == true ){
				_locator.tracer.showMessage( this, "Se " + ($handlers.length > 1 ? "han quitado " + $handlers.length + " elementos " : "ha quitado " + $handlers.length + " elemento ") + "de la lista de handlers \"" + $eventType + "\"." +
						"Ahora hay " + numHandlersInList + (numHandlersInList > 1 ? " elementos" : " elemento") + " en la lista de handlers \"" + $eventType + "\"." );
				
				return true;
			}else{
				_locator.tracer.showMessage( this, "No existe un handler del tipo \"" + $eventType + "\" para el método especificado." );
				return false;
			}
		}
		
		/** Agrega uno o más objetos DisplayObject al Stage.
		 * 
		 * @param $childs Uno o más objetos DisplayObject. */
		public function addToStage( ...$childs ):void
		{
			for each( var child:DisplayObject in $childs ){
				_stage.addChild( child );
			}
		}
		
		//******* Handlers *******/
		/** Se ejecuta cuando se quita el Mouse del Flash Player. Ejecuta los handlers para este evento. */
		protected function onMouseLeave( $e:Event=null ):void
		{
			//Actualizamos la lista de handlers para este evento.
			for( var i:uint=0; i<_handlersForMouseLeave.length; i++ ){
				_handlersForMouseLeave[i]( $e );
			}
		}
		
		/** Se ejecuta cuando se cambia el tamaño del Player. Ejecuta los handlers para este evento */
		protected function onResize( $e:Event=null ):void
		{
			//Actualizamos la lista de handlers para este evento.
			for( var i:uint=0; i<_handlersForResize.length; i++ ){
				_handlersForResize[i]( $e );
			}
		}
		
		/** Se ejecuta al pasar de modo ventana a fullscreen y viceversa. Ejecuta los handlers para este evento */
		protected function onFullScreen( $e:Event=null ):void
		{
			//Actualizamos la lista de handlers para este evento.
			for( var i:uint=0; i<_handlersForFullScreen.length; i++ ){
				_handlersForFullScreen[i]( $e );
			}
		}
		
		/** Se ejecuta FrameRate veces por segundo. Ejecuta los handlers para este evento */
		protected function onEnterFrame( $e:Event=null ):void
		{
			//Actualizamos la lista de handlers para este evento.
			for( var i:uint=0; i<_handlersForEnterFrame.length; i++ ){
				_handlersForEnterFrame[i]( $e );
			}
		}
	}
}