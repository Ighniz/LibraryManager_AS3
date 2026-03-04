package com.andyx.customSprites
{
	//Importamos interfaces.
	import com.andyx.data.FrameData;
	import com.andyx.interfaces.IGeneral;
	import com.andyx.screen.DisplayActor;
	
	import flash.display.DisplayObject;
	import flash.display.DisplayObjectContainer;
	import flash.events.TimerEvent;
	import flash.utils.Dictionary;
	import flash.utils.Timer;
	import flash.utils.clearInterval;
	import flash.utils.setInterval;

	public class CustomTimeLine extends DisplayActor implements IGeneral
	{
		/******* Propiedades *******/
		//Contiene la linea de tiempo.
		private var _timeLine:Array;
			public function get timeLine():Array{ return _timeLine; }
		
		//Contiene el número de frame activo.
		private var _currentFrame:uint = 1;
			public function set currentFrame( $nFrame:uint ):void{ _currentFrame = $nFrame; }
			public function get currentFrame():uint{ return _currentFrame; }
		
		//Contiene el primer frame al que se va a loopear, en caso de que "loop" sea "true".
		private var _firstFrameLoop:uint = 0;
			public function set firstFrameLoop( $nFrame:uint ):void{ $nFrame >= 0 ? _firstFrameLoop = $nFrame : _firstFrameLoop = 0; }
			public function get firstFrameLoop():uint{ return _firstFrameLoop; }
		
		//Contiene el último frame al que se va a loopear, en caso de que "loop" sea "true".
		private var _lastFrameLoop:uint = 0;
			public function set lastFrameLoop( $nFrame:uint ):void{ $nFrame <= totalFrames ? _lastFrameLoop = $nFrame : _lastFrameLoop = totalFrames; }
			public function get lastFrameLoop():uint { return _lastFrameLoop; }
		
		//Cuando esta variable sea "true", el cabezal loopeara cuando se llegue a "lastFrameLoop".
		private var _loop:Boolean = false;
			public function set loop( $bValor:Boolean ):void{ _loop = $bValor; }
			public function get loop():Boolean{ return _loop; }
		
		//Contiene el estado de la linea de tiempo. Si está o no activa.
		private var _timeLineActivate:Boolean = false;
			public function set bTimeLineActivate( $valor:Boolean ):void{ _timeLineActivate = $valor; }
			public function get bTimeLineActivate():Boolean{ return _timeLineActivate; }
		
		//Almacena un valor booleano que indica si los métodos como "nextFrame", "prevFrame", etc, pueden ejecutarse.
		private var _delayComplete:Boolean = true;
		
		//Contiene el retardo entre el pasaje de frames, para mostrarse una velocidad "REAL" de FPS.
		private var tTimer:Timer;
		
		//Almacena los FPS.
		protected var _fps:Number;
			public function get fps():Number{ return _fps; }
		
		//Almacena el ID del intervalo seteado para la repetición de "nextFrame" en el método "play".
		private var _idInterval:uint = 0;
		
		//Valor booleano que almacena "true" se ha llamado al método "play", y almacena "false" al llamarse al método "stop".
		private var _playing:Boolean;
		
		//Devuelve la cantidad de frames en la linea de tiempo. Llama al getter "timeLine".
		public function get totalFrames():uint{ return timeLine.length; }
		
		//Contiene información sobre los frames que contienen acciones y/o etiquetas.
		public var _actions:Dictionary;
		
		//Constructor.
		public function CustomTimeLine( $container:DisplayObjectContainer )
		{
			super( $container );
		}
		
		//Inicializa las variables.
		public override function initialize():void
		{
			super.initialize();
			
			//Creamos la estructura de la linea de tiempo.
			_timeLine = new Array();
			
			//Inicializamos el contenedor de acciones.
			_actions = new Dictionary();
		}
		
		//Mueve el cabezal hacia el siguiente frame.
		public function nextFrame():void
		{
			if( _timeLineActivate && _delayComplete ){
				//Chequeamos si el "loop" está activo.
				if( loop ){
					if( currentFrame < totalFrames ){ // -> En caso de estarlo, chequeamos si estamos en el último frame del loop.
						_container.removeChild( _timeLine[currentFrame - 1] );
						currentFrame++;
						RenderFrame();
					}else{ // -> Si no es así, avanzamos un frame.
						_container.removeChild( _timeLine[currentFrame - 1] );
						currentFrame = 1;
						RenderFrame();
					}
					
				//Si "loop" es false, chequeamos si estamos en el final de la linea de tiempo. De no ser así, avanzamos un frame.
				}else if( currentFrame < totalFrames - 1 ){
					_container.removeChild( _timeLine[currentFrame] );
					currentFrame++;
					RenderFrame();
				}
			}
		}
		
		//Mueve el cabezal hacia el frame anterior.
		public function prevFrame():void
		{
			if( _timeLineActivate && _delayComplete ){
				//Chequeamos si el "loop" está activo.
				if( loop ){
					if( currentFrame > firstFrameLoop ){ // -> En caso de estarlo, chequeamos si estamos en el último frame del loop.
						currentFrame--;
						RenderFrame();
					}else{ // -> Si no es así, avanzamos un frame.
						currentFrame = lastFrameLoop;
						RenderFrame();
					}
					
				//Si "loop" es false, chequeamos si estamos en el final de la linea de tiempo. De no ser así, avanzamos un frame.
				}else if( currentFrame > 0 ){
					currentFrame--;
					RenderFrame();
				}
			}
		}
		
		//Agrega un frame a la linea de tiempo.
		public function addFrame( $Frame:DisplayObject ):uint
		{
			var posicion:uint = 0;
			
			if( $Frame != null ){
				posicion = _timeLine.push( $Frame ) - 1; // -> Hacemos esta resta, porque una vez que se agrega algo, "push" la longitur, o sea, uno más.
				if( posicion == 0 ){
					currentFrame = 1;
					RenderFrame();
				}
			}else{
				throw "El parámetro no puede ser \"null\"";
			}
			
			return posicion;
		}
		
		//Muestra un frame determinado en pantalla.
		protected function RenderFrame():void
		{
			//Si existe, quitamos el frame actual.
			try{
				_container.removeChild( _timeLine[currentFrame - 2] );
			}catch( $e:Error ){
				//
			}
			
			//Renderizamos el frame actual.
			_container.addChild( _timeLine[currentFrame - 1] );
			
			//En caso de que alla una acción en ese frame, la ejecutamos.
			_actions[currentFrame - 1] != undefined ? _actions[currentFrame - 1].run() : "";
			
			//Hacemos que esta función no se pueda ejecutar hasta que el retardo no se produzca nuevamente.
			_delayComplete = false;
			
			//Inicializamos el retardo.
			tTimer = new Timer( 1000 / fps, 1 );
			tTimer.start();
			
			//Agregamos el evento para el retardo.
			tTimer.addEventListener( TimerEvent.TIMER_COMPLETE, evDelayComplete );
		}
		
		//Reproduce el cabezal hasta que se de la orden de detenerse.
		public function play():void
		{
			//Si ya hay un método "play" o "playReverse" reproduciendo, lo anulamos, e iniciamos nuevamente.
			if( _playing ){
				clearInterval( _idInterval );
			}
			
			//Comenzamos la ejecución.
			_idInterval = setInterval( nextFrame, 1000/fps );
			
			//Notificamos que se moverá el cabezal automáticamente.
			_playing = true;
		}
		
		//Reproduce el cabezal hacia atras hasta que se de la orden de detenerse.
		public function playReverse():void
		{
			//Si hay un método "play" o "playReverse" reproduciendo, lo anulamos, e iniciamos nuevamente.
			if( _playing ){
				clearInterval( _idInterval );
			}
			
			//Comenzamos la ejecución.
			_idInterval = setInterval( prevFrame, 1000/fps );
			
			//Notificamos que se moverá el cabezal automáticamente.
			_playing = true;
		}
		
		//Detiene una reproducción actual.
		public function stop():void
		{
			if( _playing ){
				clearInterval( _idInterval );
				_playing = false;
			}
		}
		
		//Va hasta un determinado frame, y comienza la reproducción a partir de ahi. Devuelve "true" si la operación se realiza correctamente.
		public function gotoAndPlay( $Destino:uint ):Boolean
		{
			var retorno:Boolean = false;
			try{
				//Quitamos el frame actual.
				_container.removeChild( _timeLine[currentFrame] );
				
				//Movemos el cabezal al frame indicado.
				currentFrame = $Destino;
				
				//Hacemos un render del frame.
				RenderFrame();
				
				//Iniciamos el movimiento automático.
				play();
				
				//Seteamos el retorno en "true", ya que llegado a esta instancia, la ejecución se realizo de manera correcta.
				retorno = true;
			}catch( e:Error ){
				//Seteamos el retorno en "false", ya que si estámos en esta instancia, quiere decir que hubo un error.
				retorno = false;
			}
			
			return retorno;
		}
		
		//Va hasta un determinado frame, y comienza la reproducción EN REVERSA. Devuelve "true", si la operación se realizo correctamente.
		public function gotoAndPlayReverse( $Destino:uint ):Boolean
		{
			var retorno:Boolean = false;
			try{
				//Quitamos el frame actual.
				_container.removeChild( _timeLine[currentFrame] );
				
				//Movemos el cabezal al frame indicado.
				currentFrame = $Destino;
				
				//Hacemos un render del frame.
				RenderFrame();
				
				//Iniciamos el movimiento automático EN REVERSA.
				playReverse();
				
				//Seteamos el retorno en "true", ya que llegado a esta instancia, la ejecución se realizo de manera correcta.
				retorno = true;
			}catch( e:Error ){
				//Seteamos el retorno en "false", ya que si estámos en esta instancia, quiere decir que hubo un error.
				retorno = false;
			}
			
			return retorno;
		}
		
		//Agrega un script a un frame determinado.
		public function addAction( $frame:uint, $action:Class, $overwrite:Boolean ):void
		{
			if( _actions[ $frame ] == undefined ){
				_actions[ $frame ] = new FrameData( "", $action );
			}else if( _actions[ $frame ] != undefined && $overwrite ){
				_actions[ $frame ].action = $action;
			}
		}
		
		/******* Eventos *******/
		private function evDelayComplete( $e:TimerEvent=null ):void
		{
			//Hacemos que las funciones dependientes de este retardo, se puedan ejecutar.
			_delayComplete = true;
			
			//Quitamos este evento.
			tTimer.removeEventListener( TimerEvent.TIMER_COMPLETE, evDelayComplete );
		}
		
		/******* Métodos implementados de la interface "IGeneral" *******/
		//Limpia la memoria.
		protected override function removing():void
		{
			super.removing();
		}
		
	}
}