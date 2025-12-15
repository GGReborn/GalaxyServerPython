package com.goodgamestudios.ui.scrolllist
{
   public class ScrollItemVO
   {
      
      private var _id:int;
      
      private var _active:Boolean = false;
      
      public function ScrollItemVO()
      {
         super();
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get active() : Boolean
      {
         return this._active;
      }
      
      public function set active(param1:Boolean) : void
      {
         this._active = param1;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
   }
}

