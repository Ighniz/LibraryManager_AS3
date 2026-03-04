package {
	import com.andyx.base.BaseEntryPoint;
	import com.andyx.effects.particles.ParticleSystem;
	import com.andyx.manager.EventManager;
	import com.andyx.model.ModelLocator;
	
	import flash.display.MovieClip;
	import flash.events.MouseEvent;
	
	[SWF( width="700", height="500", frameRate="30", backgroundColor="0xFFFFFF" )]
	
	/** Esta clase se usa para Testear la libreria. */
	
	public class LibraryManager extends BaseEntryPoint
	{
		private var _particleSystem:ParticleSystem;
		
		/** Constructor. */
		public function LibraryManager()
		{
		}
		
		/** Este método se llama cuándo los assets del primer estado se cargaron correctamente. */
		protected override function start():void
		{
			var mc1:MovieClip = ModelLocator.instance.assetManager.getMovieClipByLinkage( "com.valhalla.Box1" );
			var mc2:MovieClip = ModelLocator.instance.assetManager.getMovieClipByLinkage( "com.valhalla.Box2" );
			var mc3:MovieClip = ModelLocator.instance.assetManager.getMovieClipByLinkage( "com.valhalla.Box3" );
			_particleSystem = new ParticleSystem( [mc1, mc2, mc3] );
			_particleSystem.initialize();
			_particleSystem.x = 200;
			_particleSystem.y = 200;
			_particleSystem.numParticles = 7;
			_particleSystem.startDrag( true );
			_particleSystem.buttonMode = true;
			_particleSystem.addToContainer();
			_particleSystem.start();
			
			var _eventManager:EventManager = new EventManager();
			_eventManager.addEventListener( stage, MouseEvent.CLICK, onClick, null );
		}
		
		protected function onClick( $e:MouseEvent ):void
		{
			trace( "AAAAAAAAAAAAAAAA" );
		}
	}
}
