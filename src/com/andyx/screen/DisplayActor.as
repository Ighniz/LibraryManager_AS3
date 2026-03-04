/*
	Para que esta clase funcione, una clase debe heredarla y sobreescribir al menos el getter LINKAGE.
*/

package com.andyx.screen
{
	import com.andyx.base.BaseClass;
	import com.andyx.customEvents.ActorEvent;
	import com.andyx.interfaces.IDisplayActor;
	import com.andyx.manager.SoundManager;
	
	import flash.display.DisplayObjectContainer;
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.geom.Rectangle;

	public class DisplayActor extends BaseClass implements IDisplayActor
	{
		//Propiedades.
		//Almacena la cantidad de instancias que se crearon de esta clase.
		private static var _numInstances:uint;
			public static function get numInstance():uint{ return _numInstances; }
		
		//Almacena el número de instancia de este objeto.
		private var _instanceID:uint;
			public function get instanceID():uint{ return _instanceID; }
		
		//Controla si la clase se actualiza permanentemente.
		private var _updateClass:Boolean = false;
			public function get updateClass():Boolean{ return _updateClass }
			public function set updateClass( $value:Boolean ):void{
				if( $value && !_updateClass && container != null ){
					//Agregamos el evento ENTER_FRAME, para actualizar.
					_locator.stageController.addHandler( Event.ENTER_FRAME, updating );
				}else if( !$value && _updateClass ){
					_locator.stageController.removeHandler( Event.ENTER_FRAME, updating );
				}
				//Seteamos el estado del updating.
				_updateClass = $value;
			}
		
		//Controla si se usa o no el handler "onMouseDown".
		private var _useMouseDown:Boolean;
			public function get useMouseDown():Boolean{ return _useMouseDown; }
			public function set useMouseDown( $value:Boolean ):void{
				if( $value ){
					addListenerToActor( MouseEvent.MOUSE_DOWN, onMouseDown );
				}else{
					addListenerToActor( MouseEvent.MOUSE_DOWN, onMouseDown );
				}
				_useMouseDown = $value;
			}
		
		//Controla si se usa o no el handler "onMouseUp".
		private var _useMouseUp:Boolean;
			public function get useMouseUp():Boolean{ return _useMouseUp; }
			public function set useMouseUp( $value:Boolean ):void{
				if( $value ){
					addListenerToActor( MouseEvent.MOUSE_UP, onMouseUp );
				}else{
					addListenerToActor( MouseEvent.MOUSE_UP, onMouseUp );
				}
				_useMouseUp = $value; 
			}
		
		//Controla si se usa o no el handler "onMouseEnter".
		private var _useMouseEnter:Boolean;
			public function get useMouseEnter():Boolean{ return _useMouseEnter; }
			public function set useMouseEnter( $value:Boolean ):void{
				if( $value ){
					addListenerToActor( MouseEvent.ROLL_OVER, onMouseEnter );
				}else{
					addListenerToActor( MouseEvent.ROLL_OVER, onMouseEnter );
				}
				_useMouseEnter = $value;
			}
		
		//Controla si se usa o no el handler "onMouseEnterInChilds".
		private var _useMouseEnterInChilds:Boolean;
			public function get useMouseEnterInChilds():Boolean{ return _useMouseEnterInChilds; }
			public function set useMouseEnterInChilds( $value:Boolean ):void{
				if( $value ){
					addListenerToActor( MouseEvent.MOUSE_OVER, onMouseEnterInChilds );
				}else{
					addListenerToActor( MouseEvent.MOUSE_OVER, onMouseEnterInChilds );
				}
				_useMouseEnterInChilds = $value;
			}
		
		//Controla si se usa o no el handler "onMouseExit".
		private var _useMouseExit:Boolean;
			public function get useMouseExit():Boolean{ return _useMouseExit; }
			public function set useMouseExit( $value:Boolean ):void{
				if( $value ){
					addListenerToActor( MouseEvent.ROLL_OUT, onMouseExit );
				}else{
					removeListenerFromActor( MouseEvent.ROLL_OUT, onMouseExit );
				}
			}
		
		//Controla si se usa o no el handler "onMouseExitInChilds".
		private var _useMouseExitInChilds:Boolean;
			public function get useMouseExitInChilds():Boolean{ return _useMouseExitInChilds; }
			public function set useMouseExitInChilds( $value:Boolean ):void{
				if( $value ){
					addListenerToActor( MouseEvent.MOUSE_OVER, onMouseExitInChilds );
				}else{
					removeListenerFromActor( MouseEvent.MOUSE_OUT, onMouseExitInChilds );
				}
			}
		
		//Controla si se usa o no el handler "onMouseStay". NO SE EJECUTA SOBRE LOS CHILDS.
		public var useMouseStay:Boolean;
		
		//Devuelve "true" si el Mouse está posado en el actor, o "false" si no lo está.
		private var _isTheMouseInActor:Boolean;
			public function get isTheMouseInActor():Boolean{ return _isTheMouseInActor; }
		
		//Contendrá el contenedor de objectos.
		protected var _container:DisplayObjectContainer;
			public function get container():DisplayObjectContainer{ return _container; }
			public function set container( $container:DisplayObjectContainer ):void{
				if( _container != null && !_updateClass ){
				//Si es desigual a null y el update está activo, quiere decir que tiene un evento o varios activos. Se los quitamos.
			 	eventManager.removeAllOf( _container );
			 }
			 //Creamos el nuevo container.
	 		 _container = $container;
		 	}
																				 	
		//Contendrá la parte visible de este objeto.
		protected var _actor:MovieClip;
			public function get actor():MovieClip{ return _actor; }
			public function set actor( $actor:MovieClip ):void{
				//Si no es null y tiene algún handler asignado, lo borramos.
				if( _actor != null ){
					_eventManager.removeAllOf( _actor );
				}
				
				//Asignamos el nuevo actor.
				_actor = $actor;
				
				//Si no es nulo, agregamos los eventos para saber cuándo se agrega al stage.
				if( $actor != null ){
					addListenerToActor( Event.ADDED_TO_STAGE, onAddedToStage );
					addListenerToActor( Event.REMOVED_FROM_STAGE, onRemovedFromStage );
				}
			}
		
		//Indicará si el actor está en el stage.
		private var _inStage:Boolean;
			public function get inStage():Boolean{ return _inStage; }
		
		//Obtención y seteo de la posición en x del actor.
		public function get x():Number{ return _actor.x; }
		public function set x( $value:Number ):void{
			_actor.x = $value;
		}
		
		//Obtención y seteo de la posición en y del actor.
		public function get y():Number{ return _actor.y; }
		public function set y( $value:Number ):void{
			_actor.y = $value;
		}
		
		//Obtención y seteo del ancho.
		public function get width():Number{ return _actor.width }
		public function set width( $value:Number ):void{
			_actor.width = $value;
		}
		
		//Obtención y seteo del alto.
		public function get height():Number{ return _actor.height; }
		public function set height( $value:Number ):void{
			_actor.height = $value;
		}
		
		//Controla la visibilidad del actor.
		public function get visible():Boolean{ return _actor.visible; }
		public function set visible( $value:Boolean ):void{ _actor.visible = $value; }
		
		//Controla la rotación.
		public function get rotation():Number{ return _actor.rotation; }
		public function set rotation( $value:Number ):void{ _actor.rotation = $value; }
		
		//Contendrá un gestor de sonidos perteneciente a esta clase.
		protected var _soundManager:SoundManager;
			public function get soundManager():SoundManager{ return soundManager; }
		
		//Obtiene o define si este objeto se usa como botón.
		public function get buttonMode():Boolean{ return _actor.buttonMode; }
		public function set buttonMode( $value:Boolean ):void{ _actor.buttonMode = $value; }
		
		//Se usa para saber si está seleccionado.
		protected var _isSelected:Boolean;
			public function get isSelected():Boolean{ return _isSelected; }
		
		//Constructor.
		public function DisplayActor( $container:DisplayObjectContainer=null, $autoinitialize:Boolean=false )
		{
			super();
			
			//Sumamos una instancia.
			_instanceID = ++_numInstances;
			
			//Guardamos el contenedor donde vivira "VISUALMENTE" el actor.
			if( $container != null ){
				container = $container;
			}else{
				container = _locator.stageController.stage;
			}
		
			//Chequeamos si la clase debe autoinicializarse.
			$autoinitialize ? initialize() : void;
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			super.initialize();
			
			//Inicializamos el SoundManager.
			_soundManager = new SoundManager();
			_soundManager.initialize();
			
			//Creamos al actor.
			createActor();
			
			//Agregamos los eventos.
			addListeners();
		}
		
		//Se ejecuta automáticamente cuando se inicializa la clase.
		//Sobreescribir para crear un actor.
		//ATENCIÓN: Si el uso de este método depende de algún valor pasado por parámetro
		//			se deberá setear el "autoinitialize" en "false", ya que este método se llama en ese momento.
		protected function createActor():void
		{
			if( _actor == null )
				_locator.tracer.showWarningMessage( this, "Si no sobreescribe el método \"createActor()\", debe especificar\nmanualmente un actor con la propiedad \"actor\" de esta clase." );
		}
		
		//Se ejecuta automáticamente cuando inicializa la clase.
		//Sobreescribir para agregar eventos.
		protected function addListeners():void
		{
			//
		}
		
		//Agrega un evento al actor.
		public function addListenerToActor( $type:String, $listener:Function, $useCapture:Boolean=false, $priority:int=0, $useWeakReference:Boolean=false):void
		{
			if( _actor != null ){
				_eventManager.addEventListener( _actor, $type, $listener, null, $useCapture, $priority, $useWeakReference );
			}else{
				_locator.tracer.showDebugMessage( this + "El actor es \"" + _actor + "\"." );
			}
		}
		
		//Quita un método del actor.
		public function removeListenerFromActor( $type:String, $listener:Function, $useCapture:Boolean=false ):void
		{
			if( _actor != null ){
				_eventManager.removeEventListener( _actor, $type, $listener, $useCapture );
			}else{
				_locator.tracer.showDebugMessage( this + "El actor es \"" + _actor + "\"." );
			}
		}
		
		//Agrega el actor al contenedor. Si el container es null o el actor ya está en el container, y "$strict" es "true" muestra un mensaje de debugger, y no lo instancia. 
		public function addToContainer( $strict:Boolean=true ):void
		{
			if( _container != null && _actor != null && !_inStage ){
				_container.addChild( _actor );
				_inStage = true;
			}else if( $strict ){
				_locator.tracer.showWarningMessage( this, "El container es null o el actor ya está en el container." );
			}
		}
		
		//Quita un actor del container. Si el container es null o el actor no está agregado, y "$strict" es "true", muestra un mensaje de debugger.
		public function removeFromContainer( $strict:Boolean=true ):void
		{
			if( _container != null && _inStage ){
				_container.removeChild( _actor );
			}else if( $strict ){
				_locator.tracer.showWarningMessage( this, "El container es null o el actor no está en el." );
			}
		} 
		
		//Hace que el actor siga al mouse.
		public function startDrag( $lockCenter:Boolean=false, $bounds:Rectangle=null ):void
		{
			try{
				_actor.startDrag( $lockCenter, $bounds );
			}catch( $e:Error ){
				_locator.errorManager.showError( this, $e, "Verificar que se haya inicializado esta clase." );
			}
		}
		
		//Detiene la operación de drag.
		public function stopDrag():void
		{
			_actor.stopDrag();
		}
		
		/******* Handlers *******/
		//Se ejecuta cuando el actor se agrego al stage.
		protected function onAddedToStage( $e:Event ):void
		{
			//Seteamos que el objeto se ha agregado al stage.
			_inStage = true;
			
			//Quitamos este handler.
			removeListenerFromActor( Event.ADDED_TO_STAGE, onAddedToStage );
		}
		
		//Se ejecuta cuando el actor se quita del stage.
		protected function onRemovedFromStage( $e:Event ):void
		{
			//Seteamos que el objeto ya no está en el stage.
			_inStage = false;
			
			//Quitamos este handler.
			removeListenerFromActor( Event.REMOVED_FROM_STAGE, onRemovedFromStage );
		}
		
		//Ejecuta "update" y "lateUpdate" en ese orden. Es publica para que se pueda ejecutar manualmente.
		public final function updating( $e:Event=null ):void
		{
			update( $e );
			lateUpdate( $e );
		}
		
		//"Updating" ejecuta esta función, antes de "lateUpdate".
		protected function update( $e:Event=null ):void
		{
			//TODO: Implementación.
			var e:ActorEvent = new ActorEvent( ActorEvent.UPDATE );
			dispatchEvent( e );
		}
		
		//Se ejecuta al terminar el handler "update".
		protected function lateUpdate( $e:Event=null ):void
		{
			//TODO: Implementación.
			var e:ActorEvent = new ActorEvent( ActorEvent.LATE_UPDATE );
			dispatchEvent( e );
		}
		
		//Se ejecuta al hacer "MouseDown" sobre el objeto visual.
		protected function onMouseDown( $e:MouseEvent=null ):void
		{
			//TODO: Implementación.
			var e:ActorEvent = new ActorEvent( ActorEvent.MOUSE_DOWN );
			e.name = this._actor.name;
			dispatchEvent( e );
		}
		
		//Se ejecuta al hacer "MouseUp" sobre el objeto visual.
		protected function onMouseUp( $e:MouseEvent=null ):void
		{
			//TODO: Implementación.
			var e:ActorEvent = new ActorEvent( ActorEvent.MOUSE_UP );
			dispatchEvent( e );
		}
		
		//Se ejecuta solo una vez, cuando el Mouse toca el objeto visual.
		protected function onMouseEnter( $e:MouseEvent=null ):void
		{
			//Seteamos que el Mouse entro al objeto visual.
			_isTheMouseInActor = true;
			
			//Chequeamos si está habilitado el uso del handler "onMouseStay".
			if( useMouseStay && !_eventManager.thisObjectHasThisHandlerForThisEvent( _actor, onMouseStay, Event.ENTER_FRAME ) ){
				addListenerToActor( Event.ENTER_FRAME, onMouseStay );
			}
			
			var e:ActorEvent = new ActorEvent( ActorEvent.MOUSE_ENTER );
			dispatchEvent( e );
		}
		
		//Se ejecuta solo una vez, cuando el Mouse toca los childs del objeto objeto visual.
		protected function onMouseEnterInChilds( $e:MouseEvent=null ):void
		{
			//TODO: Implementación.
			var e:ActorEvent = new ActorEvent( ActorEvent.MOUSE_ENTER_IN_CHILDS );
			dispatchEvent( e );
		}
		
		//Se ejecuta mientras el Mouse permanezca dentro del objeto visual.
		protected function onMouseStay( $e:Event=null ):void
		{
			//TODO: Implementación.
			var e:ActorEvent = new ActorEvent( ActorEvent.MOUSE_STAY );
		}
		
		//Se ejecuta solo una vez, cuando el Mouse sale del objeto de visualización.
		protected function onMouseExit( $e:MouseEvent=null ):void
		{
			if( _eventManager.thisObjectHasThisHandlerForThisEvent( _actor, onMouseStay, Event.ENTER_FRAME ) ){
				addListenerToActor( Event.ENTER_FRAME, onMouseStay );
			}
			
			var e:ActorEvent = new ActorEvent( ActorEvent.MOUSE_EXIT );
			dispatchEvent( e );
		}
		
		//Se ejecuta solo una vez, cuando el Mouse sale de uno de los childs del objeto visual.
		protected function onMouseExitInChilds( $e:MouseEvent=null ):void
		{
			//TODO: Implementación.
			var e:ActorEvent = new ActorEvent( ActorEvent.MOUSE_EXIT_IN_CHILDS );
			dispatchEvent( e );
		}
		
		//Quitamos los objetos de esta clase de memoria.
		protected override function removing():void
		{
			//Limpiamos componentes de la superclase.
			super.removing();
			
			//Vaceamos el contenedor.
			for( var i:uint=0; i<_container.numChildren; i++ ){
				_container.removeChildAt( i );
			}
			_container = null;
			
			//Limpiamos el soundManager.
			_soundManager.remove();
			
			//Eliminamos el actor.
			_actor = null;
			
			//Disparamos un evento notificando que este actor se ha eliminado.
			var e:ActorEvent = new ActorEvent( ActorEvent.ACTOR_REMOVED );
			dispatchEvent( e );
		}
	}
}