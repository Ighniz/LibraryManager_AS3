/*
	TODO: Usar esta clase ( u otra ), para hacer que cada frame ejecute un código especifico, emulando así
	el hecho de que cada fotograma pueda tener un código personalizado.
*/

package com.andyx.data
{
	public final class FrameData
	{
		//Propiedades.
		public var label:String;
		public var action:Class;
		
		//Constructor.
		public function FrameData( $label:String, $action:Class )
		{
			label = $label;
			action = $action;
		}
	}
}