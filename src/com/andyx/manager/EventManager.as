package com.andyx.manager
{
	import com.andyx.base.BaseToStringClass;
	import com.andyx.data.EventData;
	import com.andyx.model.ModelLocator;
	
	import flash.events.IEventDispatcher;
	import flash.utils.Dictionary;

	public final class EventManager
	{
		//Propiedades.
		private var _eventsList:Dictionary;
		private function get _locator():ModelLocator{ return ModelLocator.instance; }
		
		public function EventManager()
		{
			//Inicializamos los valores.
			_eventsList = new Dictionary();
		}
		
		//Chequea si un objeto "x" ya tiene un evento "x" asignado.
		//Devuelva lo que devuelva, en cualquier caso, significa que existe o que no existe dentro de esta instancia de EventManager.
		public function hasEventListener( $dispatcher:IEventDispatcher, $handler:Function ):Boolean
		{
			if( _eventsList[ $dispatcher ] != undefined && _eventsList[ $dispatcher ] ){
				return true;
			}else{
				return false;
			}
		}
		
		//Devuelve "true" si hay un handler asignado a un tipo de evento especificado, en caso de que este exista en esta instancia de EventManager.
		public function thisObjectHasThisHandlerForThisEvent( $dispatcher:IEventDispatcher, $handler:Function, $typeEvent:String ):Boolean
		{
			if( _eventsList[ $dispatcher ] != undefined && _eventsList[ $dispatcher ].getHandler( $typeEvent ) == $handler ){
				return true;
			}else{
				return false;
			}
		}
		
		//Agrega un evento a la lista de eventos.
		public function addEventListener( $objectDispatcher:IEventDispatcher, $type:String, $listener:Function, $listParam:Array=null, $useCapture:Boolean=false, $priority:int=0, $useWeakReference:Boolean=false ):void
		{
			//Chequeamos si existe este objeto en la lista de eventos.
			if( _eventsList[ $objectDispatcher ] == undefined ){
				//Agregamos el evento.
				var eventData:EventData = new EventData();
				eventData.add( $objectDispatcher, $type, $listener, $listParam, $useCapture, $priority, $useWeakReference );
				_eventsList[ $objectDispatcher ] = eventData;
			}else{
				if( _eventsList[ $objectDispatcher ].hasEventListener( $type ) == false ){
					_eventsList[ $objectDispatcher ].add( $objectDispatcher, $type, $listener, $listParam, $useCapture, $priority, $useWeakReference );
				}else{
					_locator.tracer.showWarningMessage( this, "El evento ya existe para este objeto.\nEvento: " + $type + "\nObjeto: " + $objectDispatcher );
				}
			}
		}
		
		//Quita un evento especifico de la lista.
		public function removeEventListener( $objectDispatcher:IEventDispatcher, $type:String, $listener:Function, $useCapture:Boolean = false ):void
		{
			if( _eventsList != null && _eventsList[ $objectDispatcher ] != undefined ){
				//Quitamos el evento de la lista de eventos.
				_eventsList[ $objectDispatcher ].removeEvent( $type, $listener );
				
				//Quitamos el listener del objeto.
				$objectDispatcher.removeEventListener( $type, $listener );
				
				//Quitamos el objeto del diccionario, en caso de que no tenga asignado más listeners.
				if( _eventsList[ $objectDispatcher ].listeners.length == 0 ){
					delete _eventsList[ $objectDispatcher ];
				}
			}else{
				_locator.tracer.showWarningMessage( this, "No existe el evento o el objeto.\nEvento: " + $type + "\nObjeto: " + $objectDispatcher );
			}
		}
		
		//Quita todos los eventos de un objeto determinado.
		public function removeAllOf( $objectDispatcher:IEventDispatcher ):void
		{
			if( _eventsList[ $objectDispatcher ] != undefined ){
				_eventsList[ $objectDispatcher ].removeAll();
				delete _eventsList[ $objectDispatcher ];
			}
		}
		
		//Quita todos los eventos.
		public function removeAll():void
		{
			if( _eventsList != null ){
				for each( var events:EventData in _eventsList ){
					events.removeAll();
				}
			}
		}
		
		//Sobreescribimos el método "toString" para que muestre el mensaje que nosotros queramos.
		public function toString():String
		{
			return BaseToStringClass.normalizeToString( this );
		}
	}
}