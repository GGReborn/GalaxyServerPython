package com.goodgamestudios.galaxy.model.components.basic
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.misc.VectorSortHelper;
   
   public class GalaxyExpansionData
   {
      
      private var _expansions:Vector.<GalaxyWorldObjectVO>;
      
      public function GalaxyExpansionData()
      {
         super();
         this.buildList();
      }
      
      private function buildList() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         this._expansions = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc1_.node == GalaxyWodData.EXPANSIONS)
            {
               _loc2_ = GalaxyModel.worldObjectData.createVObyWOD(_loc1_.wodID) as GalaxyWorldObjectVO;
               this._expansions.push(_loc2_);
            }
         }
         VectorSortHelper.sort(this._expansions,this.sortExpansions);
      }
      
      private function sortExpansions(param1:GalaxyWorldObjectVO, param2:GalaxyWorldObjectVO) : Number
      {
         if(param1.wodId < param2.wodId)
         {
            return -1;
         }
         if(param1.wodId > param2.wodId)
         {
            return 1;
         }
         return 0;
      }
      
      public function getExpansionCostByExpansionAmount(param1:int) : ShopComponent
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:ShopComponent = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._expansions.length)
         {
            if(_loc2_ == param1)
            {
               _loc3_ = this._expansions[_loc2_];
               return _loc3_.getComponent(ShopComponent.TYPE) as ShopComponent;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getNeededLevelForExpansionAmount(param1:int) : int
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:LevelComponent = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._expansions.length)
         {
            if(_loc2_ == param1)
            {
               _loc3_ = this._expansions[_loc2_];
               _loc4_ = _loc3_.getComponent(LevelComponent.TYPE) as LevelComponent;
               return _loc4_.isForLevel;
            }
            _loc2_++;
         }
         return 0;
      }
   }
}

