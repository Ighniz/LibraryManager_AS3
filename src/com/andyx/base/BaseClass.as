package com.andyx.base
{
	import com.andyx.interfaces.IGeneral;
	import com.andyx.manager.EventManager;
	import com.andyx.model.ModelLocator;
	
	import flash.events.EventDispatcher;
	
	/** Es la clase base del engine.
	 * 
	 * Cuando se llame al método <b><i>remove</i></b> desde cualquier clase propia del engine, se ejecutará el método <b><i>removing</i></b>
	 * de la clase desde la cual se llama a <b><i>remove</i></b>, y este se encargara de seguir la cadena hasta llegar al <b><i>remove</i></b>
	 * de esta clase.*/
	
	public class BaseClass extends EventDispatcher implements IGeneral
	{
		/** Almacena la clase Singleton que contiene los modelos. */
		protected function get _locator():ModelLocator{ return ModelLocator.instance; }
		
		protected var _isInitialize:Boolean = false;
			public function get isInitialize():Boolean{ return _isInitialize; }
		
		//Crea y gestiona eventos.
		/** @private */
		protected var _eventManager:EventManager;
			/** Contiene métodos y propiedades para la gestión de eventos. */
			public function get eventManager():EventManager{ _eventManager == null? _eventManager = new EventManager() : "";
															 return _eventManager; }
		/** Constructor. */
		public function BaseClass()
		{
			//TODO: Implementación.
		}
		
		/** Inicializa la clase.
		En todas las subclases debe agregarse la linea "super.initialize". para no perder la cadena de inicialización. */
		public function initialize():void
		{
			_isInitialize = true;
			_eventManager = new EventManager();
		}
		
		/** Sobreescribimos el método "toString" para que muestre el mensaje que nosotros queramos.
		 * 
		 * @see #BaseToStringClass
		 * @return Una cadena con el nombre normalizado. */
		public override function toString():String
		{
			return BaseToStringClass.normalizeToString( this );
		}
		
		/** Este método debe sobreescribirse y ejecutarse al terminar la clase.
		En el caso de usarlo en una clase <b><i>Screen</i></b>, el objeto <b><i>ScreenManager</i></b> ejecuta esta función de manera automática.
		Para una completa limpieza, es conveniente que cada vez que se sobreescriba este método, se llama a <b><i>super.remove</i></b>. */
		public final function remove():void
		{
			//Este método se llama siempre desde aquí.
			removing();
			
			_locator.tracer.showMessage( this, "Se quitaron los datos de memoria." );
		}
		
		/** Este método lo ejecuta <b><i>remove</i></b>, sin necesidad de que lo llame la clase que lo implementa. */
		protected function removing():void
		{
			//Quitamos todos los eventos.
			_eventManager.removeAll();
			_eventManager = null;
		}
	}
}