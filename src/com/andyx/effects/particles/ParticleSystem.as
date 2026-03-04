package com.andyx.effects.particles
{
	import com.andyx.customEvents.ParticleEvent;
	import com.andyx.data.ParticleData;
	import com.andyx.math.MathUtils;
	import com.andyx.math.RangeNumber;
	import com.andyx.math.RangeUint;
	import com.andyx.screen.DisplayActorContainer;
	
	import flash.display.DisplayObjectContainer;
	import flash.display.MovieClip;
	
	public class ParticleSystem extends DisplayActorContainer
	{
		//Constantes.
		public static const DEFAULT_MIN_WEIGHT:Number = 7;
		public static const DEFAULT_MAX_WEIGHT:Number = 7;
		
		/** La duración mínima predeterminada de cada particula en pantalla( en segundos ). */
		public static const DEFAULT_MIN_LIFE:Number = 3;
		
		/** La duración máxima predeterminada de cada particula en pantalla( en segundos ). */
		public static const DEFAULT_MAX_LIFE:Number = 5;
		
		/** La velocidad angular mínima predeterminada. Representa la mínima cantidad de rotación que
		 * se aplica por frame a cada partícula( en píxeles por frame ). */
		public static const DEFAULT_MIN_ANGULAR_SPEED:uint = 7;
		
		/** La velocidad angular máxima predeterminada. Representa la máxima cantidad de rotación que
		 * se aplica por frame a cada partícula( en píxeles por frame ). */
		public static const DEFAULT_MAX_ANGULAR_SPEED:uint = 7;
		
		/** El ángulo mínimo predeterminado hacia donde van a salir las partículas( en grados ). */
		public static const DEFAULT_MIN_SCATTERING_ANGLE:uint = 0;
		
		/** El ángulo máximo predeterminado hacia donde van a salir las partículas( en grados ). */
		public static const DEFAULT_MAX_SCATTERING_ANGLE:uint = 360;
		
		/** La mínima velocidad predeterminada. */
		public static const DEFAULT_MIN_SPEED:Number = 5;
		
		/** La máxima velocidad predeterminada. */
		public static const DEFAULT_MAX_SPEED:Number = 30;
		
		/** La escala predeterminada de cada particula( 1=100%; 2=200%; 2.5=250%; etc ). */
		public static const DEFAULT_SIZE:uint = 1;
		
		//Propiedades.
		/** @private */
		protected var _particlesAsMovieClip:Array;
			/** Obtiene y define la lista de MovieClips que representan las particulas. */
			public function get particlesAsMovieClip():Array{ return _particlesAsMovieClip; }
			public function set particlesAsMovieClip( $particlesList:Array ):void{
				for each( var particle:MovieClip in $particlesList ){
					
				}
			}
			
			//Peso.
			/* public function get weight():Number{ return _particleData.weight; }
			public function set weight( $value:Number ):void{ _particleData.weight = $value; } */
			
			//Tiempo que estará la particula en el escenario. Si es "0", permanecerá hasta salir del stage.
		protected var _life:RangeUint;
			public function get life():RangeUint{ return _life; }
			public function set life( $value:RangeUint ):void{ _life = $value; }
			
		//Angulo mínimo en grados hacia donde van a salir las particulas.
		protected var _scatteringAngle:RangeUint;
			public function get scatteringAngle():RangeUint{ return _scatteringAngle; }
			public function set scatteringAngle( $value:RangeUint ):void{ _scatteringAngle = $value; }
		
			//Velocidad en pixeles por frame.
		protected var _speed:RangeNumber;
			public function get speed():RangeNumber{ return _speed; }
			public function set speed( $value:RangeNumber ):void{ _speed = $value; }
			
			//Aceleración en pixeles por frame.
			/* public function get speedUp():Number{ return _particleData.speedUp; }
			public function set speedUp( $value:Number ):void{ _particleData.speedUp = $value; } */
			
			//Tamaño de la particula. Este valor afecta al "scaleX" y "scaleY" de la particula.
			//1 = tamaño real. 2 = el doble. 3 = el triple... etc.
			/* public function get size():Number{ return _particleData.size; }
			public function set size( $value:Number ):void{ _particleData.size = $value; } */
		
			/** @private */
			protected var _numParticles:uint;
			/** Obtiene y define la cantidad de particulas que lanzara por segundo el sistema de particulas. */
			public function get numParticles():uint{ return _numParticles; }
			public function set numParticles( $value:uint ):void{
				var i:uint;
				
				//Chequeamos si hay que agregar o quitar particulas.
				if( $value > _particles.length ){
					for( i=0; i<$value; i++ ){
						var indexMovieClip:uint = MathUtils.randomUint( 0, _particlesAsMovieClip.length - 1 );
						var model:MovieClip = _locator.utilities.duplicateObject( _particlesAsMovieClip[ indexMovieClip ] ) as MovieClip;
						var particle:Particle = new Particle( generateData(), model, _container );
						_particles.push( particle );
						
						//Si el sistema está en marcha, iniciamos la nueva particula.
						if( _isStart ){
							particle.addToContainer();
							particle.start();
						}
						
						//Inicializamos la particula.
						particle.initialize();
						
						//La agregamos a la lista de actualización.
						addActor( particle );
						
						//Agregamos un handler para saber cuándo se quita la particula.
						_eventManager.addEventListener( particle, ParticleEvent.PARTICLE_DELETED, onRemoveParticle );
					}
				}else if( $value < _particles.length ){
					for( i=0; i<_particles.length - $value; i++ ){
						//Quitamos el contenido de la particula.
						_particles[i].remove();
						
						//Quitamos el índice que contiene la particula.
						_particles.splice( 0, 1 );
					}
				}
				
				//Seteamos el número de partículas actuales.
				_numParticles = _particles.length;
			}
			
		//Obtiene y define si las particulas se van a ver.
		private var _visibleParticle:Boolean;
			public function get visibleParticle():Boolean{ return _visibleParticle; }
			public function set visibleParticle( $isVisible:Boolean ):void{
				for each( var particle:Particle in _particles ){
					particle.visible = $isVisible;
				}
			}
		
		//Contiene todas las particulas generadas.
		protected var _particles:Array;
			public function get particles():Array{ return _particles; }
		
		//Almacena "true" si el sistema está en marcha, y "false" si está detenido o pausado.
		protected var _isStart:Boolean;
			public function get isStart():Boolean{ return _isStart; }
		
		//Almacena el punto de origen de las particulas.
		protected var _originPoint:MovieClip;
			public function get originPoint():MovieClip{ return _originPoint; }
		
		/** Constructor.
		 * 
		 * @param $particles Una lista de MovieClips que van a representar a las particulas.
		 * @param $container DisplayObject donde van a estar almacenadas las particulas. Si no se pasa ningún valor, se toma como referencia al Stage */
		public function ParticleSystem( $particles:Array, $numParticles:uint=3, $container:DisplayObjectContainer=null, $originPoint:MovieClip=null, $autoinitialize:Boolean=false )
		{
			//Enviamos el container, en el caso de haya uno.
			super( $container, $autoinitialize );
			
			//Guardamos el punto de origine si hay uno.
			_originPoint = $originPoint;
			
			//Guardamos la lista de particulas.
			_particlesAsMovieClip = $particles;
			
			//Guardamos la cantidad de particulas a crear.
			_numParticles = $numParticles;
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			//Inicializamos la superclase.
			super.initialize();
			
			//Seteamos los rangos.
			_scatteringAngle = new RangeUint( DEFAULT_MIN_SCATTERING_ANGLE, DEFAULT_MAX_SCATTERING_ANGLE );
			_life = new RangeUint( DEFAULT_MIN_LIFE, DEFAULT_MAX_LIFE );
			_speed = new RangeNumber( DEFAULT_MIN_SPEED, DEFAULT_MAX_SPEED );
			
			//Inicializamos propiedades.
			_particles = new Array();
			
			//Seteamos la cantidad de particulas.
			numParticles = _numParticles;
		}
		
		//Si no se especifico un actor, se crea uno.
		//Este será el origen del sistema.
		protected override function createActor():void
		{
			if( _actor == null ){
				var sprite:MovieClip = new MovieClip();
				sprite.graphics.beginFill( MathUtils.randomUint( 0x000000, 0xFFFFFF ), 1 );
				sprite.graphics.drawCircle( 0, 0, 7 );
				sprite.graphics.endFill();
				_actor = sprite;
			}
		}
		
		//Sobreescribimos este método para que no se use, ya que dispararia un error
		//al intentar poner en pantalla el actor. En su lugar, agregamos las particulas.
		public override function addToContainer($strict:Boolean=true):void
		{
			//Agregamos el origen.
			super.addToContainer();
			
			//Agregamos las particulas.
			for each( var particle:Particle in _particles ){
				particle.x = this.x - particle.width/2;
				particle.y = this.y - particle.height/2;
				particle.addToContainer();
			}
		}
		
		//Sobreescribimos este método para que no se use, ya que dispararia un error
		//al intentar quitar de pantalla el actor. En su lugar, quitamos las particulas.
		public override function removeFromContainer($strict:Boolean=true):void
		{
			//Quitamos el origen.
			super.removeFromContainer();
			
			//Quitamos las particulas.
			for each( var particle:Particle in _particles ){
				particle.removeFromContainer();
			}
		}
		
		//Pone en marcha el sistema de particulas con la configuración seteada.
		public function start():void
		{
			if( !_isStart ){
				//Ponemos en marcha el handler que movera el sistema.
				this.updateClass = true;
				
				//Ponemos en marcha las particulas.
				for each( var particle:Particle in _particles ){
					particle.start();
				}
				
				_isStart = true;
			}
		}
		
		//Detiene el sistema de particulas.
		public function stop():void
		{
			_isStart = false;
		}
		
		//Pone en pausa el sistema.
		public function pause():void
		{
			
		}
		
		//Agrega una particula al sistema.
		public function addParticle( $particleModel:MovieClip ):void
		{
			var particle:Particle = new Particle( generateData(), $particleModel, _container );
			
			//Agregamos un objeto Particle a la lista de particulas.
			_particles.push( particle );
			
			//Si el sistema está en marcha agregamos al container la nueva particula creada.
			if( updateClass ){
				particle.addToContainer();
			}
		}
		
		//Genera un objeto particle data con los intervalos seteados.
		public function generateData():ParticleData
		{
			var data:ParticleData = new ParticleData();
			data.speed = MathUtils.randomNumber( _speed.min, _speed.max );
			data.scatteringAngle = MathUtils.randomUint( _scatteringAngle.min, _scatteringAngle.max );
			data.life = MathUtils.randomUint( _life.min, _life.max );
			
			return data;
		}
		
		//******* Handlers *******
		/** Se activa cuando una particula es quitada del container por terminar su recorrido. */
		protected function onRemoveParticle( $e:ParticleEvent ):void
		{
			trace( "Se quito la particula." );
		}
	}
}