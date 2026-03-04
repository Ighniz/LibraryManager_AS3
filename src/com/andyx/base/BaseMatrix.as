package com.andyx.base
{
	public dynamic class BaseMatrix extends Array
	{
		//Propiedades.
		protected var _numRow:uint;
			/** Devuelve el número de filas en la matriz. */
			public function get numRow():uint{ return _numRow; }
		
		protected var _numCol:uint;
			/** Devuelve el número de columnas en la matriz. */
			public function get numCol():uint{ return _numCol; }
		
		/** Constructor. Inicialmente, la matriz se llena con 0.
		 * 
		 * @param $numRow Número de filas.
		 * @param $numCol Número de columnas. */
		public function BaseMatrix( $numRow:uint, $numCol:uint )
		{
			super( 0 );
			
			_numRow = $numRow;
			_numCol = $numCol;
			
			//Inicializamos la matriz.
			for( var i:uint=0; i<$numRow; i++ ){
				this[i] = new Array();
				for( var j:uint=0; j<$numCol; j++ ){
					this[i][j] = 0;
				}
			}
			
			toStringMatrix();
		}
		
		/** Setea un elemento en la matriz.
		 * 
		 * @param $element Elemento a insertar en la matriz.
		 * @param $row Fila en la que se insertara el elemento.
		 * @param $col Columna en la que se insertara el elemento. */
		public function addElement( $element:*, $row:uint, $col:uint ):void
		{
			this[$row][$col] = $element;
		}
		
		/** Devuelve un elemento de la matriz.
		 * 
		 * @param $row Fila en la que se buscará el elemento.
		 * @param $col Columna en la que se buscará el elemento.
		 * 
		 * @return Elemento de la matriz en la fila y columna especificada. Si no existe devuelve "undefined". */
		public function getElement( $row:uint, $col:uint ):*
		{
			return this[$row][$col];
		}
		
		/** Imprime la matriz en consola en formato matricial. */
		public function toStringMatrix():void
		{
			trace( "*******" );
			for( var i:uint=0; i<numRow; i++ ){
				trace( this[i] );
			}
			trace( "*******" );
			trace( "" );
		}
	}
}