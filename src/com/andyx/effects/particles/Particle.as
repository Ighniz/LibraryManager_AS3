package com.andyx.effects.particles
{
	import com.andyx.customEvents.ParticleEvent;
	import com.andyx.data.ParticleData;
	import com.andyx.data.Speed2DData;
	import com.andyx.game.GameObject;
	import com.andyx.math.MathUtils;
	
	import flash.display.DisplayObjectContainer;
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.utils.clearTimeout;
	import flash.utils.setTimeout;

	public class Particle extends GameObject
	{
		//Propiedades.
		//Obtiene y define los datos de la particula iniciales.
		private var _data:ParticleData;
			public function get data():ParticleData{ return _data; }
			public function set data( $data:ParticleData ):void{
				if( $data != null ){
					_data = $data;
				}else{
					remove(); // -> Borramos el contenido de la instancia creada.
					_locator.errorManager.showError( this, new Error( "La propiedad \"data\" es null" ), "La propiedad \"data\" es necesaria para procesar la particula y no puede ser null." );
				}
			}
		
		//Contiene los datos de la particula actuales.
		protected var _currentSpeedData:Speed2DData;
			public function get currentSpeedData():Speed2DData{ return _currentSpeedData; }
			public function get currentSpeedX():Number{ return _currentSpeedData.speedX; }
			public function get currentSpeedY():Number{ return _currentSpeedData.speedY; }
			public function get currentSpeedRotation():Number{ return _currentSpeedData.speedRotation; }
			
		//Obtiene la vida actual.
		protected var _currentLife:Number;
			public function get currentLife():Number{ return _currentLife; }
		
		//Obtiene el peso.
		public function get weight():Number{ return _data.weight; }
		
		//Obtiene la vida inicial.
		public function get initialLife():Number{ return _data.life; }
		
		//Obtiene el ángulo de dispersión.
		public function get scatteringAngle():uint{ return _data.scatteringAngle; }
		public function set scatteringAngle( $value:uint ):void{ _data.scatteringAngle = $value; }
		
		//Obtiene la velocidad inicial.
		public function get v0():Number{ return _data.speed; }
		
		//Obtiene la aceleración.
		public function get speedUp():Number{ return _data.speedUp }
		
		//Obtiene la velocidad angular.
		public function get speedRotation():Number{ return _data.speedRotation; }
		
		//Almacena el identificador del intervalo de la vida.
		protected var _idIntervalLife:uint;
		
		//Almacena "true" si el sistema está en marcha, y "false" si está detenido o pausado.
		protected var _isStart:Boolean;
			public function get isStart():Boolean{ return _isStart; }
			
		//Almacena la posición inicial en X.
		protected var _x0:Number;
			public function get x0():Number{ return _x0; }
		
		//Almacena la posición inicial en X.
		protected var _y0:Number;
			public function get y0():Number{ return _y0; }
		
		//Constructor.
		public function Particle( $data:ParticleData, $particleModel:MovieClip, $container:DisplayObjectContainer=null, $autoinitialize:Boolean=false )
		{
			super( $container, false );
			
			//Guardamos los datos de la particula.
			data = $data;
			
			data.scatteringAngle;
			
			//Guardamos el modelo de particula.
			_actor = $particleModel;
			
			//Si se eligio autoinicializar la clase, la inicializamos ahora.
			$autoinitialize ? initialize() : void;
		}
		
		//Inicializa la particula.
		public override function initialize():void
		{
			super.initialize();
			
			//Seteamos la velocidad actual.
			/* _currentSpeedData = new Speed2DData();
			_currentSpeedData.speedX = MathUtils.getV0XForObliqueShot( v0, scatteringAngle );
			_currentSpeedData.speedY = MathUtils.getV0YForObliqueShot( v0, scatteringAngle );
			_currentSpeedData.speedRotation = speedRotation; */
			
			//Seteamos la vida actual.
			_currentLife = 0;
		}
		
		//Comienza movimiento de la particula.
		public function start():void
		{
			if( !_isStart && _isInitialize ){
				_isStart = true;
				
				//Seteamos la posición inicial.
				_x0 = x;
				_y0 = y;
				
				//Comenzamos el timer de vida.
				_idIntervalLife = setTimeout( kill, data.life * 1000 );
			}else{
				_locator.tracer.showWarningMessage( this, "La clase no se ha inicializado." );
			}
		}
		
		//Detiene el movimiento de la particula, y lo lleva al principio.
		public function stop():void
		{
			_isStart = false;
		}
		
		//Pone en pausa el movimiento de la particula.
		public function pause():void
		{
			
		}
		
		/** Mata a la particula. Si "$strict" es "true", la quita también de memoria, ejecutando "remove".
		 * NOTA: Si "$strict" es "false", se quitara del container pero seguirá estando en mémoria.
		 * 
		 * @param $strict Especifica si debe quitarse también de memoria. */
		public function kill( $strict:Boolean=false ):void
		{
			//Paramos el movimiento.
			stop();
			
			//Detenemos el timer de la vida.
			clearTimeout( _idIntervalLife );
			
			
			//Chequeamos si se quita también de memoria o solo del contenedor.
			if( $strict ){
				remove();
			}else if( inStage ){
				removeFromContainer();
			}
			
			//Disparamos un evento notificando que la particula termino su trayecto de vida.
			var e:ParticleEvent = new ParticleEvent( ParticleEvent.PARTICLE_DELETED );
			dispatchEvent( e );
		}
		
		/******* Handlers *******/
		//Actualiza la instancia.
		protected override function update( $e:Event=null ):void
		{
			_currentLife += 1/_locator.stageController.stage.frameRate;
			if( _isStart ){
				//Chequeamos si quitamos la particula.
				if( initialLife == 0 ){
					
				}else if( currentLife < data.life ){
					applyPhysics();
				}else{
					
				}
			}
		}
		
		//Aplica la fisica correspondiente a la particula.
		protected function applyPhysics():void
		{
			//Moviemiento en X.
			_actor.x = MathUtils.getXForObliqueShot( data.speed, data.scatteringAngle, _currentLife, x0 );
			
			//Moviemiento en Y.
			_actor.y = MathUtils.getYForObliqueShot( data.speed, data.scatteringAngle, _currentLife, y0 );
		}
		
		//Quita la particula de la memoria.
		protected override function removing():void
		{
			super.removing();
			
			//Destruimos los datos de la particula.
			_data = null;
		}
	}
}