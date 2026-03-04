package com.andyx.controllers
{
	import com.andyx.base.BaseClass;
	
	import flash.display.DisplayObjectContainer;
	import flash.events.KeyboardEvent;
	
	/** Contiene propiedades y métodos para la gestión del teclado. */
	public class KeyboardController extends BaseClass
	{
		//Propiedades.
		protected var _target:DisplayObjectContainer;
			/** Devuelve una referencia al objeto sobre el cual se detectan las teclas. */
			public function get target():DisplayObjectContainer{ return _target; }
		
		/** Constructor.
		 * 
		 * @param $target Objeto sobre el cuál se detectarán los eventos de teclado. */
		public function KeyboardController( $target:DisplayObjectContainer=null )
		{
			super();
			
			//Si no se pasa ningún parámetro, el target será el stage.
			if( $target != null ){
				_target = $target;
			}else{
				_target = _locator.stageController.stage;
			}
		}
		
		/** Inicializa el controlador de teclado. */
		public override function initialize():void
		{
			//Agregamos los eventos sobre el contenedor.
			_eventManager.addEventListener( _target, KeyboardEvent.KEY_DOWN, onKeyPressed );
			_eventManager.addEventListener( _target, KeyboardEvent.KEY_UP, onKeyReleased );
		}
		
		//******* Handlers *******/
		/** Se activa cuando se presiona una tecla con el target activo. */
		protected function onKeyPressed( $e:KeyboardEvent ):void
		{
			
		}
		
		/** Se activa cuando se suelta una tecla con el target activo. */
		protected function onKeyReleased( $e:KeyboardEvent ):void
		{
			
		}
	}
}