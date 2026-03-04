package com.andyx.parser
{
	import com.andyx.base.BaseMatrix;
	
	public class StateMachineParser
	{
		//Propiedades.
		protected var _stateMachineParsed:BaseMatrix;
		
		/** Constructor. Recibe el xml a parsear.
		 *  
		 * @param $xml XML en formato de StateMachine. */
		public function StateMachineParser( $xml:XML )
		{
			_stateMachineParsed = new BaseMatrix();
		}
	}
}