/*
	Esta clase contiene propiedades y métodos para la correcta gestión
	de los sonidos de un actor, y para su mayor rendimiento.
	
	Todos los DisplayActor implementan una instancia de esta clase.
	
	Se puede implementar por separado, al igual que EventManager,
	para utilizarse con otros fines.
*/

package com.andyx.manager
{
	import com.andyx.base.BaseClass;
	import com.andyx.interfaces.IGeneral;

	public final class SoundManager extends BaseClass implements IGeneral
	{
		//Constructor.
		public function SoundManager()
		{
			
		}
		
		//Inicializamos la clase.
		public override function initialize():void
		{
			super.initialize();
		}
		
		protected override function removing():void
		{
			super.removing();
		}
		
	}
}