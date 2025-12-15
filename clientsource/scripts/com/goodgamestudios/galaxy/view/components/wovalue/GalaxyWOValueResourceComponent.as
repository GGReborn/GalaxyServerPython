package com.goodgamestudios.galaxy.view.components.wovalue
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyIconElementToolTip;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyWOValueResourceComponent extends GalaxyFlashUIComponent
   {
      
      protected var amount:int;
      
      protected const MAXVALUES:int = 4;
      
      protected var maxvalues:int;
      
      private var _countValues:int;
      
      public function GalaxyWOValueResourceComponent(param1:MovieClip, param2:int = 4)
      {
         this.maxvalues = param2;
         super(param1);
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:GalaxyTooltipVO = null;
         super.onMouseOver(param1);
         if(param1.target is WOValueComponentItem)
         {
            _loc2_ = param1.target as MovieClip;
            _loc3_ = new GalaxyTooltipVO();
            _loc3_.advancedTooltipProperties = _loc2_.toolTipProperties;
            _loc3_.advancedTooltipID = GalaxyIconElementToolTip.NAME;
            layoutManager.tooltipManager.showAdvancedTooltip(_loc3_,param1.target as DisplayObject);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         if(param1.target is WOValueComponentItem)
         {
            layoutManager.tooltipManager.hideAdvancedTooltip();
         }
         super.onMouseOut(param1);
      }
      
      public function addValues(param1:GalaxyWorldObjectVO, param2:int = 1) : void
      {
         var _loc3_:Vector.<GalaxyWOValueVO> = null;
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         this.clearValues();
         this.amount = Math.max(1,param2);
         if(param1)
         {
            textfieldManager.saveAndSetText(this.component.txt_resources,Constants_XML_Ids.TERMS_COPY_COST);
            _loc3_ = this.collectValues(param1);
            this._countValues = _loc3_.length;
            _loc4_ = 0;
            while(_loc4_ < this._countValues)
            {
               if(_loc4_ < this.maxvalues)
               {
                  _loc5_ = this.component.getChildByName("v" + _loc4_) as MovieClip;
                  _loc5_.iconHolder.replaceIcon(_loc3_[_loc4_].icon);
                  _loc5_.iconHolder.toolTipText = String(_loc3_[_loc4_].type);
                  _loc5_.iconHolder.mouseChildren = false;
                  _loc5_.iconHolder.mouseEnabled = true;
                  textfieldManager.setText(_loc5_.txt_value,_loc3_[_loc4_].value.toString());
                  _loc5_.notEnough.visible = !_loc3_[_loc4_].enough;
                  _loc5_.visible = true;
               }
               _loc4_++;
            }
         }
         else
         {
            textfieldManager.saveAndSetText(this.component.txt_resources,Constants_XML_Ids.TERMS_COPY_COST);
         }
      }
      
      public function collectValues(param1:GalaxyWorldObjectVO) : Vector.<GalaxyWOValueVO>
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc5_:int = 0;
         var _loc2_:Vector.<GalaxyWOValueVO> = new Vector.<GalaxyWOValueVO>();
         var _loc3_:ShopComponent = param1.getComponent(ShopComponent.TYPE) as ShopComponent;
         if(_loc3_)
         {
            if(Math.ceil(_loc3_.modifiedCostPremium) > 0)
            {
               _loc4_ = new GalaxyWOValueVO();
               _loc4_.icon = Icon_Premium;
               _loc4_.type = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
               _loc5_ = _loc3_.costPremium * this.amount;
               _loc4_.value = GalaxyModel.costsData.getFinalCostsPremium(_loc5_);
               _loc4_.enough = GalaxyModel.userData.premium >= _loc4_.value;
               _loc2_.push(_loc4_);
            }
            if(_loc3_.costTitan > 0)
            {
               _loc4_ = new GalaxyWOValueVO();
               _loc4_.icon = Icon_Titan;
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
               _loc4_.value = _loc3_.costTitan * this.amount;
               _loc4_.enough = GalaxyModel.stationData.stationResource.titan >= _loc3_.costTitan * this.amount;
               _loc2_.push(_loc4_);
            }
            if(_loc3_.costEnergy > 0)
            {
               _loc4_ = new GalaxyWOValueVO();
               _loc4_.icon = Icon_Energy;
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
               _loc4_.value = _loc3_.costEnergy * this.amount;
               _loc4_.enough = GalaxyModel.stationData.stationResource.energy >= _loc3_.costEnergy * this.amount;
               _loc2_.push(_loc4_);
            }
            if(_loc3_.costSilicon > 0)
            {
               _loc4_ = new GalaxyWOValueVO();
               _loc4_.icon = Icon_Silicon;
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
               _loc4_.value = _loc3_.costSilicon * this.amount;
               _loc4_.enough = GalaxyModel.stationData.stationResource.silicon >= _loc3_.costSilicon * this.amount;
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      private function clearValues() : void
      {
         var _loc2_:MovieClip = null;
         textfieldManager.setText(this.component.txt_resources,"");
         var _loc1_:int = 0;
         while(_loc1_ < this.maxvalues)
         {
            _loc2_ = this.component.getChildByName("v" + _loc1_) as MovieClip;
            if(_loc2_)
            {
               textfieldManager.setText(_loc2_.txt_value,"");
               _loc2_.visible = false;
            }
            _loc1_++;
         }
      }
      
      protected function get component() : MovieClip
      {
         return disp as MovieClip;
      }
      
      public function get countValues() : int
      {
         return this._countValues;
      }
   }
}

