package com.andyx.interfaces
{
	/** Su uso está orientado para generalizar el uso de objetos data, obligando
	 * a cada objeto data a usar métodos propios de un data, como hacer que implemente
	 * el método "toString()" para mostrar los datos de la clase, en vez de su nombre. */
	public interface IData
	{
		/** Muestra los datos del objeto. */
		function toString():String
	}
}