package com.goodgamestudios.galaxy.model.components.build
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public class GalaxyDecoShopData
   {
      
      private var _civil:Vector.<GalaxyWorldObjectVO>;
      
      private var _military:Vector.<GalaxyWorldObjectVO>;
      
      private var _defense:Vector.<GalaxyWorldObjectVO>;
      
      private var _booster:Vector.<GalaxyWorldObjectVO>;
      
      private var _decoration:Vector.<GalaxyWorldObjectVO>;
      
      public function GalaxyDecoShopData()
      {
         super();
         this.buildDekoShop();
      }
      
      private function buildDekoShop() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:ShopComponent = null;
         this._civil = new Vector.<GalaxyWorldObjectVO>();
         this._military = new Vector.<GalaxyWorldObjectVO>();
         this._defense = new Vector.<GalaxyWorldObjectVO>();
         this._booster = new Vector.<GalaxyWorldObjectVO>();
         this._decoration = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(!(_loc1_.node == GalaxyWodData.WODS && _loc1_.group == GalaxyWorldObjectCreator.GROUP_BUILDING))
            {
               continue;
            }
            _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc1_.wodID) as GalaxyWorldObjectVO;
            _loc3_ = _loc2_.getComponent(ShopComponent.TYPE) as ShopComponent;
            switch(_loc3_.shopCategory)
            {
               case Constants_Basic.BUILDING_CATEGORY_CIVIL:
                  this._civil.push(_loc2_);
                  break;
               case Constants_Basic.BUILDING_CATEGORY_MILITARY:
                  this._military.push(_loc2_);
                  break;
               case Constants_Basic.BUILDING_CATEGORY_DEFENSE:
                  this._defense.push(_loc2_);
                  break;
               case Constants_Basic.BUILDING_CATEGORY_BOOSTER:
                  this._booster.push(_loc2_);
                  break;
               case Constants_Basic.BUILDING_CATEGORY_DECO:
                  this._decoration.push(_loc2_);
            }
         }
      }
      
      public function get civil() : Vector.<GalaxyWorldObjectVO>
      {
         return this._civil;
      }
      
      public function get military() : Vector.<GalaxyWorldObjectVO>
      {
         return this._military;
      }
      
      public function get defense() : Vector.<GalaxyWorldObjectVO>
      {
         return this._defense;
      }
      
      public function get booster() : Vector.<GalaxyWorldObjectVO>
      {
         return this._booster;
      }
      
      public function get decoration() : Vector.<GalaxyWorldObjectVO>
      {
         return this._decoration;
      }
   }
}

