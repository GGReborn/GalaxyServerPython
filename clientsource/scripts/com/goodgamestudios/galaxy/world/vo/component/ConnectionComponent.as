package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class ConnectionComponent extends AComponent
   {
      
      public static const TYPE:String = "CONNECTION";
      
      private var _isConnected:Boolean;
      
      private var _connectedDirectly:Boolean;
      
      private var _directionLeft:Boolean;
      
      public function ConnectionComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get directionLeft() : Boolean
      {
         return this._directionLeft;
      }
      
      public function set directionLeft(param1:Boolean) : void
      {
         this._directionLeft = param1;
      }
      
      public function get connectedDirectly() : Boolean
      {
         return this._connectedDirectly;
      }
      
      public function set connectedDirectly(param1:Boolean) : void
      {
         this._connectedDirectly = param1;
      }
      
      public function get isConnected() : Boolean
      {
         return this._isConnected;
      }
      
      public function set isConnected(param1:Boolean) : void
      {
         this._isConnected = param1;
      }
   }
}

