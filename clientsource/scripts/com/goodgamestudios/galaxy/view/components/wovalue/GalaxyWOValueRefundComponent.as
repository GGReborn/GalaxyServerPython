package com.goodgamestudios.galaxy.view.components.wovalue
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.MovieClip;
   
   public class GalaxyWOValueRefundComponent
   {
      
      protected var disp:MovieClip;
      
      protected var amount:int;
      
      protected var factor:Number;
      
      protected const MAXVALUES:int = 3;
      
      public function GalaxyWOValueRefundComponent(param1:MovieClip)
      {
         super();
         this.disp = param1;
      }
      
      public function addValues(param1:GalaxyWorldObjectVO, param2:int = 1, param3:Number = 100) : Boolean
      {
         var _loc4_:* = false;
         var _loc5_:Vector.<GalaxyWOValueVO> = null;
         var _loc6_:int = 0;
         var _loc7_:QuestPanelRewardItem = null;
         this.clearValues();
         this.amount = param2;
         this.factor = param3 / 100;
         if(param1)
         {
            switch(param3)
            {
               case SharedBalancing.DISASSEMBLE_BUILDING_RESOURCE_PERCENT:
                  _loc5_ = this.collectValuesFromAllObjetsSameBaseId(param1);
                  break;
               case SharedBalancing.CANCEL_BUILD_PROGRESS_RESOURCE_PERCENT:
               default:
                  _loc5_ = this.collectValues(param1);
            }
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc7_ = this.component.getChildByName("item" + _loc6_) as QuestPanelRewardItem;
               this.textfieldManager.setText(_loc7_.txt_value,_loc5_[_loc6_].value.toString());
               _loc7_.assetHolder.replaceIcon(_loc5_[_loc6_].icon);
               _loc7_.assetHolder.mouseChildren = false;
               _loc7_.assetHolder.toolTipText = _loc5_[_loc6_].type.toLowerCase();
               _loc7_.visible = true;
               _loc6_++;
            }
            _loc4_ = _loc5_.length > 0;
            if(_loc4_)
            {
               this.textfieldManager.saveAndSetText(this.component.txt_title,Constants_XML_Ids.TERMS_COPY_REFUND);
            }
         }
         return _loc4_;
      }
      
      private function collectValuesFromAllObjetsSameBaseId(param1:GalaxyWorldObjectVO) : Vector.<GalaxyWOValueVO>
      {
         var _loc8_:int = 0;
         var _loc9_:GalaxyWOValueVO = null;
         var _loc10_:GalaxyWorldObjectVO = null;
         var _loc11_:ShopComponent = null;
         var _loc2_:BaseDefinitionComponent = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc3_:Vector.<int> = GalaxyModel.worldObjectData.getWodListOffSameType(_loc2_.baseID);
         var _loc4_:Vector.<GalaxyWOValueVO> = new Vector.<GalaxyWOValueVO>();
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         for each(_loc8_ in _loc3_)
         {
            if(_loc8_ <= param1.wodId)
            {
               _loc10_ = GalaxyModel.worldObjectData.createVObyWOD(_loc8_) as GalaxyWorldObjectVO;
               _loc11_ = _loc10_.getComponent(ShopComponent.TYPE) as ShopComponent;
               if(_loc11_)
               {
                  _loc5_ += Math.round(_loc11_.costTitan * this.amount * this.factor);
                  _loc6_ += Math.round(_loc11_.costEnergy * this.amount * this.factor);
                  _loc7_ += Math.round(_loc11_.costSilicon * this.amount * this.factor);
               }
               _loc10_.destroy();
            }
         }
         if(_loc5_ > 0)
         {
            _loc9_ = new GalaxyWOValueVO();
            _loc9_.type = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
            _loc9_.value = _loc5_;
            _loc9_.icon = Icon_Titan;
            _loc4_.push(_loc9_);
         }
         if(_loc6_ > 0)
         {
            _loc9_ = new GalaxyWOValueVO();
            _loc9_.type = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
            _loc9_.value = _loc6_;
            _loc9_.icon = Icon_Energy;
            _loc4_.push(_loc9_);
         }
         if(_loc7_ > 0)
         {
            _loc9_ = new GalaxyWOValueVO();
            _loc9_.type = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
            _loc9_.value = _loc7_;
            _loc9_.icon = Icon_Silicon;
            _loc4_.push(_loc9_);
         }
         return _loc4_;
      }
      
      protected function collectValues(param1:GalaxyWorldObjectVO) : Vector.<GalaxyWOValueVO>
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc2_:Vector.<GalaxyWOValueVO> = new Vector.<GalaxyWOValueVO>();
         var _loc3_:ShopComponent = param1.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc3_)
         {
            if(_loc3_.costTitan > 0)
            {
               _loc4_ = new GalaxyWOValueVO();
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
               _loc4_.value = Math.round(_loc3_.costTitan * this.amount * this.factor);
               _loc4_.icon = Icon_Titan;
               _loc2_.push(_loc4_);
            }
            if(_loc3_.costEnergy > 0)
            {
               _loc4_ = new GalaxyWOValueVO();
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
               _loc4_.value = Math.round(_loc3_.costEnergy * this.amount * this.factor);
               _loc4_.icon = Icon_Energy;
               _loc2_.push(_loc4_);
            }
            if(_loc3_.costSilicon > 0)
            {
               _loc4_ = new GalaxyWOValueVO();
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
               _loc4_.value = Math.round(_loc3_.costSilicon * this.amount * this.factor);
               _loc4_.icon = Icon_Silicon;
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      private function clearValues() : void
      {
         var _loc2_:QuestPanelRewardItem = null;
         this.textfieldManager.setText(this.component.txt_title,"");
         var _loc1_:int = 0;
         while(_loc1_ < this.MAXVALUES)
         {
            _loc2_ = this.component.getChildByName("item" + _loc1_) as QuestPanelRewardItem;
            this.textfieldManager.setText(_loc2_.txt_value,"");
            _loc2_.visible = false;
            _loc1_++;
         }
      }
      
      protected function get component() : RewardComponent
      {
         return this.disp as RewardComponent;
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

