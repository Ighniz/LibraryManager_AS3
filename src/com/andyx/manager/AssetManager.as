package com.andyx.manager
{
	import com.andyx.base.BaseClass;
	import com.andyx.customEvents.AssetEvent;
	import com.andyx.interfaces.IGeneral;
	import com.andyx.loader.CustomLoader;
	
	import flash.display.Bitmap;
	import flash.display.MovieClip;
	import flash.utils.Dictionary;
	
	public class AssetManager extends BaseClass implements IGeneral
	{
		//Propiedades.
		private var _assetCurrentState:Dictionary;
			public function get assetCurrentState():Dictionary{ return _assetCurrentState; }
			public function set assetCurrentState( $assets:Dictionary ):void{
				try{
					for each( var asset:CustomLoader in $assets ){
						//
					}
				}catch( $e:Error ){
					_locator.errorManager.showError( this, $e , "Los assets especificados no son válidos." );
				}
				
				//Grabamos los nuevos assets para este estado.
				_assetCurrentState = $assets;
				
				//Notificamos estado.
				_locator.tracer.showMessage( this, "Los assets para el estado actual se setearon correctamente." );
				
				//Disparamos un evento para notificar que se ha seteado un nuevo estado y que ya se puede usar.
				var e:AssetEvent = new AssetEvent( AssetEvent.NEW_STATE );
				dispatchEvent( e );
			}
		
		//Constructor.
		public function AssetManager()
		{
			//TODO: Implementación.
			_assetCurrentState = new Dictionary();
		}
		
		//Dado un "nameID" devuelve el asset correspondiente.
		public function getAssetByNameID( $nameID:String ):CustomLoader
		{
			for each( var asset:CustomLoader in _assetCurrentState ){
				if( asset.nameID == $nameID ){
					return asset;
				}
			}
			
			return null;
		}
		
		//Dado un linkage devuelve un objeto linkeado dentro de un swf.
		//Si no se ha cargado el swf o no existe el linkage, devuelve "null"
		//si "$strict" vale "false", si no, lanza un error.
		public function getClassFromLinkage( $linkage:String, $strict:Boolean=false ):Class
		{
			for each( var asset:CustomLoader in _assetCurrentState ){
				if( asset.format == "swf" ){
					try{
						return asset.file.contentLoaderInfo.applicationDomain.getDefinition( $linkage );
					}catch( $e:Error ){
						_locator.tracer.showMessage( this, "En el asset \"" + asset.nameID + "\" no está el linkage \"" + $linkage + "\"." );
					}
				}
			}
			
			//Si está habilitado el modo estricto( "$strict=true" ), lanzamos un error.
			if( $strict ){
				_locator.errorManager.showError( this, new Error( "No se encuentra la clase." ), "No existe una clase con ese linkage. [LINKAGE = " + $linkage + "]" );
			}
			
			return null;
		}
		
		//Dado un linkage, devuelve un MovieClip;
		public function getMovieClipByLinkage( $linkage:String ):MovieClip
		{
			var classMC:Class = getClassFromLinkage( $linkage );
			return new classMC();
		}
		
		//Dado un ID devuelve una imagen.
		public function getImageByID( $id:String, $strict:Boolean=false ):Bitmap
		{
			for each( var asset:CustomLoader in _assetCurrentState ){
				if( asset.nameID == $id && asset.typeClass is Bitmap ){
					return asset.file as Bitmap;
				}
			}
			
			//Si está habilitado el modo estricto( "$strict=true" ), lanzamos un error.
			if( $strict ){
				_locator.errorManager.showError( this, new Error( "No se encuentra la imagen." ), "No existe una imagen con ese id. [NameID = " + $id + "]" );
			}
			
			return null;
		}
		
		//Quita de memoria los objetos de esta clase.
		protected override function removing():void
		{
			super.removing();
		}
	}
}