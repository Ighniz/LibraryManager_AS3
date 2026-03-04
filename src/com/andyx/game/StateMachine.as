package com.andyx.game
{
	import com.andyx.base.BaseClass;
	import com.andyx.base.BaseMatrix;
	
	/** Controla, agrega y quita estados a un GameObject
	 * 
	 * @see #GameObject */
	public class StateMachine extends BaseClass
	{
		//Propiedades.
		//Contiene la maquina de estados.
		protected var _machine:BaseMatrix;
			/** Devuelve la maquina de estados actual. */
			public function get machine():BaseMatrix{ return _machine; };
		
		//Contiene el estado actual.
		protected var _currentState:uint;
			/** Devuelve el estado actual. */
			public function get currentState():uint{ return _currentState; }
		
		//Contiene el nombre de la acción del estado actual.
		protected var _nameCurrentState:String;
			/** Devuelve el nombre del estado actual. */
			public function get nameCurrentState():String{ return _nameCurrentState; }
		
		//Contiene la cantidad de estados.
		protected var _numStates:uint;
			/** Devuelve la cantidad de estados. */
			public function get numStates():uint{ return _numStates; }
		
		//Contiene la cantidad de eventos.
		protected var _numEvents:uint;
			/** Devuelve la cantidad de eventos. */
			public function get numEvents():uint{ return _numEvents; }
		
		/** Constructor. */
		public function StateMachine( $numStates:uint, $numEvents:uint )
		{
			super();
			
			//Seteamos la cantidad de estados y eventos.
			_numStates = $numStates;
			_numEvents = $numEvents;
		}
		
		/** Inicializa la maquina de estados. */
		public override function initialize():void
		{
			super.initialize();
			
			_machine = new BaseMatrix( _numStates, _numEvents );
		}
		
		/** Agrega un estado y un "camino" a dicho estado a la maquina.
		 * 
		 * @param $originState Estado origen.
		 * @param $event Evento con el que se pasa al estado destino.
		 * @param $destinyState Estado al que se pasa desde el origen con el evento especificado. */
		public function addRelation( $originState:uint, $event:uint, $destinyState:uint ):void
		{
			_machine.addElement( $destinyState, $originState, $event );
		}
		
		/** Dado un evento, setea una acción. */
		public function setState( $event:uint ):void
		{
			_currentState = _machine.getElement( _currentState, $event );
		}
	}
}