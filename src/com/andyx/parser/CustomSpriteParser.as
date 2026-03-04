package com.andyx.parser
{
	import com.andyx.interfaces.ISingleton;
	
	public final class CustomSpriteParser implements ISingleton
	{
		//Propiedades.
		private static var _instance:CustomSpriteParser;			
		
		public function CustomSpriteParser()
		{
			//
		}
		
		/******* INIT SINGLETON *******/
		public static function instance():CustomSpriteParser
		{
			if( _instance == null ){
				_instance = new CustomSpriteParser();
			}
			
			return _instance;
		}
		
		public function destroy():void
		{
			if( _instance != null ){
				_instance = null;
			}
		}
		/******* END SINGLETON *******/
	}
}