package com.andyx.screen
{
	import com.andyx.customEvents.ActorEvent;
	import com.andyx.interfaces.IDisplayActor;
	import com.andyx.interfaces.IDisplayActorContainer;
	
	import flash.display.DisplayObjectContainer;
	import flash.events.Event;
	
	public class DisplayActorContainer extends DisplayActor implements IDisplayActorContainer
	{
		//Propiedades.
		//Contiendra punteros a función que ejecturan un "update" de cada actor que se agregue.
		protected var _displayActorList:Array;
			public function get displapyActorList():Array{ return _displayActorList; }
		
		//Constructor.
		public function DisplayActorContainer( $container:DisplayObjectContainer=null, $autoinitialize:Boolean=false )
		{
			super( $container, $autoinitialize );
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			super.initialize();
			
			//Inicializamos la estructura.
			_displayActorList = new Array();
		}
		
		//Agrega un "DisplayActor" a la lista de actualización. Devuelve la dimensión de la lista de actualización.
		public function addActor( $actor:IDisplayActor, $index:int=-1, $replace:Boolean=false ):uint
		{
			//Chequa si el "DisplayActor" es desigual a null. En dicho caso, no se agregara a la lista de actualización.
			if( $actor != null ){
				//Chequea si se especifico un índice y si este es válido. En dicho caso, se agrega  el "DisplayActor" en el índice especificado.
				if( $index >= 0 ){
					//Chequea si al agregar un child, y en este índice exíste uno, si lo reemplaza o no.
					if( !$replace ){
						_displayActorList[$index] = $actor;
					}
				//En caso de que no se especifique un índice, se lo agrega al final.
				}else{
					_displayActorList.push( $actor );
				}
				
				//Si este es el primer child que se agrega, creamos el listener "updating" que actualizara los child en la lista.
				if( _displayActorList.length == 1 ){
					_locator.stageController.addHandler( Event.ENTER_FRAME, updating );
				}
				
				//Pausamos el "updating" de este actor, ya que lo vamos a actualizar desde acá.
				$actor.updateClass = false;
				
				//Devolvemos la nueva dimensión de la lista de actualización.
				return _displayActorList.length;
			}else{
				//En caso de que el actor se "Null" lanzamos una escepción notificandolo.
				throw new Error( this + "El parámetro \"$actor\" no puede ser \"null\"." );
			}
		}
		
		//Agrega varios actors a la lista de actualización.
		public function addActors( $actors:Array ):uint
		{
			var counter:uint = 0;
			
			//Chequeamos que los actors sean válidos.
			for each( var actor:IDisplayActor in $actors ){
				if( !(actor is IDisplayActor) || actor == null ){
					_locator.tracer.showDebugMessage( this + "El child " + counter + " es inválido." );
				}else{
					//Sumamos un índice solo si es válido.
					counter++;
					
					//Agregamos este actor.
					addActor( actor );
				}
			}
			
			//Devolvemos el nuevo tamaño de la lista de actores.
			return _displayActorList.length;
		}
		
		//Quita un "DisplayActor" de la lista de actualización.
		public function removeActor( $actor:IDisplayActor ):uint
		{
			for( var i:uint=0; i<_displayActorList.length; i++ ){
				if( _displayActorList[i] == $actor ){
					_displayActorList.splice( i, 1 );
					return _displayActorList.length;
				}
			}
			
			if( _displayActorList.length == 0 ){
				_locator.stageController.removeHandler( Event.ENTER_FRAME, updating );
			}
			
			return _displayActorList.length; 
		}
		
		//Devuelve un actor por el indice.
		public function getActorByIndex( $index:uint ):DisplayActor
		{
			return _displayActorList[ $index ];
		}
		
		/******* Handlers *******/
		//Actualiza este actor y todos sus hijos.
		protected override function update( $e:Event=null ):void
		{
			super.update( $e );
			
			//Actualizamos todos los "DisplayActor's".
			for each( var actor:IDisplayActor in _displayActorList ){
				actor.updating( $e );
			}
		}
		
		//Se activa cuando un actor activa su método "remove".
		protected function onActorRemoved( $e:ActorEvent ):void
		{
			
		}
	}
}