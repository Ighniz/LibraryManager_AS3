package com.andyx.game
{
	import com.andyx.base.BaseArray;
	import com.andyx.customEvents.ActorEvent;
	import com.andyx.data.TriggerZoneData;
	import com.andyx.screen.DisplayActorContainer;
	
	import flash.display.DisplayObject;
	import flash.display.DisplayObjectContainer;
	import flash.display.MovieClip;
	import flash.events.Event;

	public class GameObject extends DisplayActorContainer
	{
		//Controla si se va a comprovar o no la colisión con el TriggerZone.
		public var useTriggerZone:Boolean;
		
		//Contendrá la/las zona/as de trigger.
		protected var _triggerZoneList:BaseArray;
			public function get triggerZoneList():BaseArray{ return _triggerZoneList; }
		
		//Contiene instanciados a todos los TriggersZone.
		protected var _triggerContainer:DisplayObjectContainer;
		
		//Devuelve la cantidad de TriggersZone almacenados.
		public function get numTriggers():uint{ return _triggerZoneList.length; }
		
		//Controla que el handler "onTriggerEnter" se ejecute solo una vez( cuando entra al TriggerZone ).
		private var _executeTriggerEnter:Boolean;
		
		//Controla que el handler "onTriggerExit" se ejecute solo una vez( cuando sale del TriggerZone ).
		private var _executeTriggerExit:Boolean;
		
		//Maquina de estados.
		protected var _stateMachine:StateMachine;
			public function get stateMachine():StateMachine{ return _stateMachine; }
		
		public function GameObject($container:DisplayObjectContainer=null, $autoinitialize:Boolean=false)
		{
			super($container, $autoinitialize);
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			//Inicializamos la superclase.
			super.initialize();
			
			//Creamos la estructura del trigger.
			_triggerContainer = new MovieClip();
			_triggerZoneList = new BaseArray();
			
			//Iniciamos la maquina de estados.
			_stateMachine = new StateMachine( 5, 5 );
			_stateMachine.initialize();
			
			_executeTriggerEnter = true;
			_executeTriggerExit = false;
		}
		
		//Agrega un TriggerZone a la lista de Triggers.
		public function addTriggerZone( $triggerZone:DisplayObject, $nameID:String=null ):void
		{
			if( $triggerZone != null ){
				//Creamos y agregamos el TriggerZone a la lista de triggers.
				var trigger:TriggerZoneData = new TriggerZoneData();
				trigger.triggerZone = $triggerZone;
				trigger.nameID = $nameID == null ? $triggerZone.name : $nameID;
				_triggerZoneList.push( trigger );
			}
		}
		
		//Chequea si el actor colisiono con alguno de los TriggersZone.
		protected function checkCollisionWithTrigger():Boolean
		{
			for each( var trigger:TriggerZoneData in _triggerZoneList ){
				if( _actor.hitTestObject( trigger.triggerZone ) ){
					return true;
				}
			}
			return false;
		}
		
		/******* Handlers *******/
		//Método de actualización.
		protected override function update( $e:Event=null ):void
		{
			//Ejecutamos el handler de la super clase.
			super.update( $e );
			
			//Comprobamos colisión con TriggerZone.
			if( useTriggerZone && _triggerZoneList.length > 0 ){
				if( checkCollisionWithTrigger() ){
					//Si el actor colisiona con el TriggerZone, chequeamos si se debe ejecutar el handler "onTriggerEnter".
					if( _executeTriggerEnter ){
						onTriggerEnter( $e );
					}else{
						//Si el handler "onTriggerEnter" ya se ejecuto, la proxima vez se debe ejecutar "onTriggerStay"
						onTriggerStay();
					}
				}else if( _executeTriggerExit ){
					//Si el actor dejo de colisionar con el TriggerZone, ejecutamos el handler "onTriggerExit".
					onTriggerExit();
				}
			}
		}
		
		//Se activa solo una vez, cuando el actor entra a la zona de trigger.
		protected function onTriggerEnter( $e:Event=null ):void
		{
			var triggerListHit:Array = new Array();
			
			//Chequeamos los triggers con los que puede estar colisionando.
			for each( var trigger:TriggerZoneData in _triggerZoneList ){
				if( _actor.hitTestObject( trigger.triggerZone ) ){
					triggerListHit.push( trigger );
				}
			}
			
			//Notificamos que este handler no se tiene que ejecutar hasta que el actor no entre de nuevo.
			_executeTriggerEnter = false;
			
			//Notificamos que el handler "onTriggerExit" deberá ejecutarse al salir el actor del TriggerZone.
			_executeTriggerExit = true;
			
			//Disparamos un evento "ActorEvent.TRIGGER_ENTER".
			var e:ActorEvent = new ActorEvent( ActorEvent.TRIGGER_ENTER );
			e.triggerListHit = triggerListHit;
			dispatchEvent( e );
		}
		
		//Se activa mientras el actor se encuentre en la zona de trigger.
		protected function onTriggerStay( $e:Event=null ):void
		{
			//Disparamos un evento "ActorEvent.TRIGGER_STAY".
			var e:ActorEvent = new ActorEvent( ActorEvent.TRIGGER_STAY );
			dispatchEvent( e );
		}
		
		//Se activa solo una vez, cuando el actor sale de la zona de trigger.
		protected function onTriggerExit( $e:Event=null ):void
		{
			//Notificamos que este handler no se tiene que ejecutar hasta que el actor entre de nuevo y vuelva a salir.
			_executeTriggerExit = false;
			
			//Notificamos que puede volver a ejecutarse el handler "onTriggerEnter" cuando el actor entre de nuevo.
			_executeTriggerEnter = true;
			
			//Disparamos un evento "ActorEvent.TRIGGER_EXIT".
			var e:ActorEvent = new ActorEvent( ActorEvent.TRIGGER_EXIT );
			dispatchEvent( e );
		}
	}
}