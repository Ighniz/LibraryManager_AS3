package com.andyx.manager
{
	import com.andyx.base.BaseClass;
	
	public final class ErrorManager extends BaseClass
	{
		//Constantes.
		public static const EMITTER_UNSPECIFIED:String = "<< No especificado. >>";
		
		//Para activar o desactivar la muestra de excepciones.
		public var activate:Boolean;
		
		public function ErrorManager()
		{
			//
		}
		
		//Muestra un mensaje de error.
		//$text: Mensaje del error.
		//$error: Error emitido por flash.
		//$objectEmitter: Objeto que emite el error.
		public function showError( $objectEmitter:*, $error:Error, $advice:String ):void
		{
			if( activate ){
				var emitter:String = $objectEmitter != null ? $objectEmitter : EMITTER_UNSPECIFIED;
				throw "******* ERROR DETECTADO: *******\n\n" + "EMITIDO POR: " + emitter + "\n\n" + "CONSEJO: " + $advice + "\n\n" + "ERROR: " + $error + "\n******* FINAL DEL REPORTE *******";
			}else{
				_locator.tracer.showMessage( this, "Los mensajes de error están desactivados." );
			}
		}
	}
}