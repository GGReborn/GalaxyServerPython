package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class AmmoPackageComponent extends AComponent
   {
      
      public static const TYPE:String = "AMMOPACKAGE";
      
      private var _ammunitionBaseID:int;
      
      private var _count:int;
      
      public function AmmoPackageComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get ammunitionBaseID() : int
      {
         return this._ammunitionBaseID;
      }
      
      public function set ammunitionBaseID(param1:int) : void
      {
         this._ammunitionBaseID = param1;
      }
      
      public function get count() : int
      {
         return this._count;
      }
      
      public function set count(param1:int) : void
      {
         this._count = param1;
      }
   }
}

