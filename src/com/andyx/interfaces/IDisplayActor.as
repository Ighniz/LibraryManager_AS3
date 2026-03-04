package com.andyx.interfaces
{
	import com.andyx.manager.SoundManager;
	
	import flash.display.MovieClip;
	import flash.events.Event;
	
	public interface IDisplayActor extends IGeneral
	{
		function get updateClass():Boolean
		function set updateClass( $value:Boolean ):void
		
		function get useMouseDown():Boolean;
		function set useMouseDown( $value:Boolean ):void;
		
		function get useMouseUp():Boolean;
		function set useMouseUp( $value:Boolean ):void
		
		function get useMouseEnter():Boolean;
		function set useMouseEnter( $value:Boolean ):void;
		
		function get useMouseEnterInChilds():Boolean;
		function set useMouseEnterInChilds( $value:Boolean ):void;
		
		function get useMouseExit():Boolean;
		function set useMouseExit( $value:Boolean ):void;
		
		function get useMouseExitInChilds():Boolean;
		function set useMouseExitInChilds( $value:Boolean ):void;
		
		function updating( $e:Event=null ):void;
		
		function get visible():Boolean;
		function set visible( $value:Boolean ):void;
		
		function get isTheMouseInActor():Boolean;
		
		function get actor():MovieClip;
		function set actor( $actor:MovieClip ):void;
		
		function get x():Number;
		function set x( $value:Number ):void;
		
		function get y():Number;
		function set y( $value:Number ):void;
		
		function addEventListener(type:String, listener:Function, useCapture:Boolean=false, priority:int=0, useWeakReference:Boolean=false):void;
		function removeEventListener(type:String, listener:Function, useCapture:Boolean=false):void;
		
		function get soundManager():SoundManager;
		
		
	}
}