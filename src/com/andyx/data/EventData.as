package com.andyx.data
{
	import com.andyx.customEvents.ActorEvent;
	
	import flash.events.Event;
	import flash.events.IEventDispatcher;
	
	public final class EventData
	{
		private var _objectDispatcher:IEventDispatcher;
			public function get objectDispatcher():IEventDispatcher{ return _objectDispatcher; }
		
		private var _listeners:Array;
			public function get listeners():Array{ return _listeners; }
		
		private var _listenersType:Array;
			public function get listenersType():Array{ return _listenersType; }
		
		public function EventData()
		{
			//Inicializamos los valores de la clase.
			_listeners = new Array();
			_listenersType = new Array();
		}
		
		//Agrega un tipo de evento y un listener a cada lista correspondiente.
		public function add( $objectDispatcher:IEventDispatcher, $type:String, $listener:Function, $listParam:Array=null, $useCapture:Boolean=false, $priority:uint=0, $useWeakReference:Boolean = false ):void
		{
			_listenersType.push( $type );
			_listeners.push( $listener );
			
			//Chequeamos si este objeto ya se agrego, para no agregarlo nuevamente.
			if( _objectDispatcher == null || _objectDispatcher != $objectDispatcher ){
				_objectDispatcher = $objectDispatcher;
			}
			
			//Creamos el evento. Si se recibe un parámetro opcional "$data" agregamos un disparador
			//para que al ejecutar el evento, se envíe también el "$data".
			if( $listParam == null ){
				_objectDispatcher.addEventListener( $type, $listener, $useCapture, $priority, $useWeakReference );
			}else{
				_objectDispatcher.addEventListener( $type, createCallback( $listener, $listParam ), $useCapture, $priority, $useWeakReference );
			}
		}
		
		/** Crea una función que reciba los parámetros especificados
		 * 
		 * La clase <b><i>EventData</i></b> usa este método para crear un handler al 
		 * que se le pasen los objetos especificados en el parámetro <b><i>$listParam</b></i> en el método <b><i>add()</i></b> como 
		 * 
		 * @param $handler Se refiere al handler original, el cual se llamara pasandole los parámetros especificados.
		 * @param $parameters Contiene los objetos que se pasarán como parámetro al nuevo handler devuelto.
		 * 
		 * @return Devuelve un handler que ejecutará el handler original, pero pasandole como parámetro los objetos dentro del arreglo. */
		public function createCallback( $handler:Function, $parameters:Array ):Function
		{
			//Es "restParam" para que se pueda concatenar. Además de que va a recibir un parámetro del tipo "Event"
			//o una subclase de esta en primer lugar.
			var handler:Function = function( $e:Event ):void{
										var param:Array = new Array(); // Lista de parámetros que recibirá el handler original.
										param.push( $e ); //Agregamos en primer lugar el evento que recibirá el handler.
										param = param.concat( $parameters ); // Concatenamos el parámetro de evento con los parámetros adicionales.
										$handler.apply( this, param ); // Hacemos que al ejecutar este handler nuevo se llame al handler original, con los parámetros especificados. 
								   };
			
			return handler;
		}
		
		//Checkea si existe un listener del tipo especificado. Devuelve "true" si existe, o "false" si no.
		public function hasEventListener( $type:String ):Boolean
		{
			for( var i:uint=0; i < _listenersType.length; i++ ){
				if( _listenersType[i] == $type ){
					return true;
				}
			}
			
			return false;
		}
		
		//Devuelve un handler( listener ), de un tipo de evento concreto( si este existe ).
		public function getHandler( $typeEvent:String ):Function
		{
			for( var i:uint=0; i<_listenersType.length; i++){
				if( _listenersType[i] == $typeEvent ){
					return _listeners[i];
				}
			}
			
			return null;
		}
		
		//Quita un tipo de evento y su listener.
		public function removeEvent( $type:String, $listener:Function ):Boolean
		{
			for( var i:uint=0; i<_listenersType.length; i++ ){
				if( _listenersType[i] == $type ){
					//Quitamos el evento.
					_objectDispatcher.removeEventListener( $type, $listener );
					
					_listenersType.splice( i, 1 ); //Eliminamos el tipo de evento.
					_listeners.splice( i, 1 ); //Eliminamos la función listener.
					
					if( _listenersType.length == 0 ){
						//Chequeamos si el objeto hereda a BaseClass, si es así llamamos a la función encargada de limpiar los objetos dentro.
						_objectDispatcher = null;
					}
					
					return true;
				}
			}
			
			return false;
		}
		
		//Quita todos los eventos de los objetos dentro de este EventData.
		public function removeAll():void
		{
			for( var i:uint=0; i<_listenersType.length; i++ ){
				_objectDispatcher.removeEventListener( _listenersType[i], _listeners[i] );
			}
			
			_objectDispatcher = null;
		}
	}
}