package com.goodgamestudios.galaxy.model.components.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public class GalaxyUnitShopData
   {
      
      private var _unit:Vector.<GalaxyWorldObjectVO>;
      
      public function GalaxyUnitShopData()
      {
         super();
         this.buildUnitShop();
      }
      
      private function buildUnitShop() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:ShopComponent = null;
         this._unit = GalaxyModel.worldObjectData.worldObjectCreator.disposeList(this._unit);
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(_loc1_.node != GalaxyWodData.UNITS)
            {
               continue;
            }
            _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc1_.wodID) as GalaxyWorldObjectVO;
            _loc3_ = _loc2_.getComponent(ShopComponent.TYPE) as ShopComponent;
            switch(_loc3_.shopCategory)
            {
               case Constants_Basic.UNIT_CATEGORY_UNIT:
                  this._unit.push(_loc2_);
            }
         }
      }
      
      public function get unit() : Vector.<GalaxyWorldObjectVO>
      {
         return this._unit;
      }
      
      public function set unit(param1:Vector.<GalaxyWorldObjectVO>) : void
      {
         this._unit = param1;
      }
   }
}

