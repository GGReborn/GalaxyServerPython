package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.limit.LimitVO;
   
   public class BaseDefinitionComponent extends AComponent
   {
      
      public static const TYPE:String = "BASEDEFINITION";
      
      private var _baseID:int;
      
      private var _forBaseID:int;
      
      private const UNLIMITED:int = -1;
      
      public function BaseDefinitionComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get baseID() : int
      {
         return this._baseID;
      }
      
      public function set baseID(param1:int) : void
      {
         this._baseID = param1;
      }
      
      public function getMaxBuildings(param1:int) : int
      {
         var _loc2_:LimitVO = null;
         _loc2_ = GalaxyModel.limitWodData.limitVOBybyBaseAndHqID(this.baseID,param1);
         if(_loc2_)
         {
            return _loc2_.limit;
         }
         return this.UNLIMITED;
      }
      
      public function isBuildingLimited(param1:int) : Boolean
      {
         return this.getMaxBuildings(param1) > this.UNLIMITED;
      }
      
      public function get forBaseID() : int
      {
         return this._forBaseID;
      }
      
      public function set forBaseID(param1:int) : void
      {
         this._forBaseID = param1;
      }
   }
}

