package com.andyx.manager
{
	import com.andyx.base.BaseClass;
	import com.andyx.data.SequenceData;
	import com.andyx.interfaces.IGeneral;

	public class SequenceManager extends BaseClass implements IGeneral
	{
		//Propiedades.
		private var _actions:Array;
			public function get actions():Array{ return _actions; }
		
		public function SequenceManager()
		{
			
		}
		
		//Inicializa la clase.
		public override function initialize():void
		{
			_actions = new Array();
		}
		
		//Agrega una acción.
		public function addAction( $action:Function ):void
		{
			
		}
		
		//Agrega un arreglo de acciones. Si hay una acción con la misma prioridad que la especificada
		//y se especifica el parámetro "overwritePriority" en "true" se sobreescribe su prioridad y se
		//la manda una más atras. O sea, se ejecutara primero la última que se haya sobreescrito.
		//TODO: Implementar el poder sobreescribir las prioridades.
		public function addArrayAction( $actions:Array, $startPriority:uint, $overwritePriority:Boolean = false ):void
		{
			//Si tira un error, probablemente sea porque una de las acciones no es una función.
			try{
				var currentPriority:uint = $startPriority;
				
				//Recorremos la lista de acciones que se paso por parámetro.
				for each( var action:Function in $actions ){
					var sequenceData:SequenceData = new SequenceData();
					sequenceData.priority = currentPriority;
					sequenceData.action = action;
					
					//Guardamos la acción en la lista de acciones.
					_actions.push( sequenceData );
					
					//La siguiente acción va a tener la prioridad de esta + 1;
					currentPriority++;
				}
				
				//Ordenamos las acciones por prioridad.
				_actions.sortOn( "priority", Array.NUMERIC );
				
			}catch( $e:Error ){
				_locator.tracer.showDebugMessage( this, "Uno o más parámetros, probablemente, no sean funciones.\n" + $e );
			}
		}
		
		//Limpia la memoria de esta clase.
		protected override function removing():void
		{
			
		}
	}
}