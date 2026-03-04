package com.andyx.utils
{
	import com.andyx.base.BaseToStringClass;
	import com.andyx.loader.CustomLoader;
	
	public class Tracer
	{
		//Constantes.
		public static const EMITTER_UNSPECIFIED:String = "<< No especificado. >>";
		
		//Propiedades.
		public var activate:Boolean;
		public var activeDebugger:Boolean;
		
		public function Tracer()
		{
			//
		}
		
		//Inicializa el tracer.
		public function initialize():void
		{
			//
		}
		
		//Muestra un mensaje.
		public function showMessage( $emitter:Object, ...parameters ):void
		{
			if( activate ){
				trace( "******* Mensaje *******" );
				trace( "Emitido por:", $emitter );
				trace( "Mensaje:", joinParameters( parameters ) + "\n**************\n" );
			}
		}
		
		//Muestra un mensaje en consola de flash y si los errores están activos, lo muestra como error.
		public function showDebugMessage( ...parameters ):void
		{
			if( activeDebugger ){
				var message:String = joinParameters( parameters );
				trace( message );
				throw String( "******* MENSAJE DEL DEPURADOR: *******\n" + message + "\n**************" );
			}
		}
		
		//Muestra un mensaje de advertencia.
		public function showWarningMessage( $emitter:Object, ...parameters ):void
		{
			var emitter:String = $emitter != null ? String($emitter) : EMITTER_UNSPECIFIED; 
			trace( "******* ADVERTENCIA: *******\n\n" + "Emitida por: " + emitter + "\n\n" + "Mensaje: " + joinParameters( parameters ) + "\n" );
			trace( "****************************\n" );
		}
		
		//Muestra un mensaje de carga para un archivo.
		public function showLoadMessage( $emitter:CustomLoader, $message:String ):void
		{
			if( $emitter != null ){
				trace( "******* MENSAJE DE CARGA DE ARCHIVO *******\n" );
				trace( "Emitida por:", $emitter );
				trace( "NameID:", $emitter.nameID );
				trace( "Url:", $emitter.url );
				if( $emitter.percentage < 100 && $emitter.percentage > 0 ){
					trace( "Porcentaje:", $emitter.percentage + "%" );
				}else{
					trace( "Tamaño:", $emitter.size, "bytes" );
				}
				trace( "Mensaje:", $message );
				trace( "*******************************************\n" );
			}else{
				showWarningMessage( this, "No se puede mostrar el mensaje porque el \"CustomLoader\" es null." );
			}
		}
		
		//Une todos los parámetros, y forma una única cadena con todos.
		private function joinParameters( ...parameters ):String
		{
			var message:String = "";
			
			for( var i:uint=0; i<parameters.length; i++ ){
				message = message + parameters[i] + " ";
			}
			
			return message;
		}
		
		//Cambiamos lo que se mostrara al ejecutarse el método "toString".
		public function toString():String
		{
			return BaseToStringClass.normalizeToString( this );
		}
		
		//Limpia la clase de memoria.
		public function remove():void
		{
			
		}
	}
}