package com.andyx.effects
{
	import com.andyx.base.BaseArray;
	import com.andyx.customArray.RakerArray;
	import com.andyx.interfaces.IGeneral;
	import com.andyx.screen.DisplayActorContainer;
	
	import flash.display.DisplayObjectContainer;
	import flash.display.MovieClip;
	import flash.events.Event;

	public class Raker extends DisplayActorContainer implements IGeneral
	{
		//Constantes.
		public static const DEFAULT_NUM_RAKERS:uint = 3;
		
		//Propiedades.
		//Contiene un arreglo de rastros.
		protected var _rakersList:RakerArray;
			public function get rakersList():RakerArray{ return _rakersList; }
		
		//Obtiene y setea la cantidad de rastros.
		public function get numRakers():uint{ return _rakersList.length; }
		public function set numRakers( $numRakers:uint ):void{
			if( $numRakers >= 0 ){
				//Quitamos los rakers actuales de pantalla.
				_rakersInStage ? removeRakersToContainer() : void;
				
				//Seteamos la nueva cantidad.
				_rakersList.numRakers = $numRakers;
				
				//Reiniciamos la posicion de los rakers.
				resetRakersPosition();
				
				//Renderizamos nuevamente los rakers.
				addRakersToContainer();
			}
		}
		
		//Devuelve "true" si los rastros ya están metidos en el container.
		private var _rakersInStage:Boolean;
			public function get rakersInStage():Boolean{ return _rakersInStage; }
		
		//Contiene un arreglo de posiciones, las cuales le corresponden a cada rastro.
		protected var _actorPositionsX:BaseArray;
		protected var _actorPositionsY:BaseArray;
		
		//Obtiene o define si se va a hacer el render de los rakers.
		private var _renderRakers:Boolean;
			public function get renderRakers():Boolean{ return _renderRakers; }
			public function set renderRakers( $render:Boolean ):void{
				for each( var raker:DisplayObjectContainer in _rakersList ){
					raker.visible = $render;
				}
			}
		
		//Constructor.
		public function Raker( $rakerActor:MovieClip, $container:DisplayObjectContainer=null, $autoinitialize:Boolean=false )
		{
			//Seteamos el container.
			super( $container, $autoinitialize );
			
			//Guardamos el objeto al cual se le va a aplicar el rastro.
			_actor = $rakerActor;
		}
		
		//Inicializa los rastros.
		public override function initialize():void
		{
			super.initialize();
			
			//Creamos estructuras de la clase.
			_rakersList = new RakerArray( _actor );
			
			//Creamos la estructura de coordenadas para cada rastro.
			//Inicialmente, todos tienen la misma posición que el actor.
			_actorPositionsX = new BaseArray();
			_actorPositionsY = new BaseArray();
			
			//Creamos una cantidad de rastros por default.
			numRakers = DEFAULT_NUM_RAKERS;
		}
		
		//Reinicia los arreglos de posicionado de los rakers.
		public function resetRakersPosition():void
		{
			for( var i:uint=0; i<_rakersList.length; i++ ){
				_actorPositionsX[ i ] = _actor.x;
				_actorPositionsY[ i ] = _actor.y;
			}
		}
		
		//Agrega los rastros al contenedor.
		public function addRakersToContainer():void
		{
			if( _container != null && !_rakersInStage ){
				for each( var raker:DisplayObjectContainer in _rakersList ){
					raker.x = _actor.x;
					raker.y = _actor.y;
					_container.addChild( raker );
					
					//Definimos si se hace el render o no de los rakers.
					renderRakers = _renderRakers;
				}
				_rakersInStage = true;
			}else{
				_locator.tracer.showWarningMessage( this, "El container es null o los rastros ya están en el container." );
			}
		}
		
		//Quita los rastros del contenedor.
		public function removeRakersToContainer():void
		{
			if( _container != null && _rakersInStage ){
				for each( var raker:DisplayObjectContainer in _rakersList ){
					_container.removeChild( raker );
				}
				_rakersInStage = false;
			}else{
				_locator.tracer.showWarningMessage( this, "El container es null o los rastros ya se quitaron del container." );
			}
		}
		
		//Actualiza la posición de los rastros.
		protected override function update( $e:Event=null ):void
		{
			//Guardamos la posición del actor.
			//Se guardan tantas posiciones como rastros creados.
			setActorPositions();
			
			//Posicionamos cada uno de los rastros.
			setRakersPositions();
		}
		
		//Setea una posición del actor, para que luego la ocupe uno de los rastros.
		protected function setActorPositions():void
		{
			//Creamos las variables temporales para el reordenamiento de las coordenadas de cada rastro.
			var tempX:Number;
			var tempY:Number;
			var hideRakers:Boolean;
			
			//Seteamos una nueva posición para la primer sombra que siga al actor.
			_actorPositionsX[0] = _actor.x;
			_actorPositionsY[0] = _actor.y;
			
			//Ordenamos la lista para que cada uno de los rastros vaya siguiendo
			//la última posición del actor.
			for( var i:uint=0; i<_rakersList.length; i++ ){
				tempX = _actorPositionsX[ i ];
				tempY = _actorPositionsY[ i ];
				
				if( i != _rakersList.length-1 ){
					_actorPositionsX[ i ] = _actorPositionsX[ i+1 ];
					_actorPositionsY[ i ] = _actorPositionsY[ i+1 ];
					_actorPositionsX[ i+1 ] = tempX;
					_actorPositionsY[ i+1 ] = tempY;
					
					//Escondemos las caras superpuestas en el caso de haberlas.
					if( _actorPositionsX[ i ] == _actorPositionsX[ i+1 ] && _actorPositionsY[ i ] == _actorPositionsY[ i+1 ] ){
						_rakersList[ i+1 ].visible = false;
					}else{
						_rakersList[ i+1 ].visible = true;
					}
				}
			}
		}
		
		//Setea la posición de cada uno de los rastros.
		protected function setRakersPositions():void
		{
			for( var i:uint=0; i<_rakersList.length; i++ ){
				_rakersList[i].x = _actorPositionsX[i];
				_rakersList[i].y = _actorPositionsY[i];
			}
		}
		
		//Quita los rastros.
		protected override function removing():void
		{
			super.removing();
			
			//Quitamos los rastros y sus posiciones.
			_rakersList.removeAllIndex();
			_actorPositionsX.removeAllIndex();
			_actorPositionsY.removeAllIndex();
		}
	}
}