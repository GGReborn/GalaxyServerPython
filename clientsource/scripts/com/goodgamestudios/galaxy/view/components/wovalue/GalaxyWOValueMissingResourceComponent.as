package com.goodgamestudios.galaxy.view.components.wovalue
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueMissingVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.helper.GalaxyTimeStringHelper;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyWOValueMissingResourceComponent extends GalaxyFlashUIComponent
   {
      
      protected const MAXVALUES:int = 3;
      
      private var amount:int;
      
      public function GalaxyWOValueMissingResourceComponent(param1:DisplayObject)
      {
         super(param1 as DisplayObject);
         this.component.mouseEnabled = true;
         this.component.mouseChildren = true;
      }
      
      public function addValues(param1:ShopComponent, param2:int = 1) : void
      {
         var _loc3_:Vector.<GalaxyWOValueMissingVO> = null;
         var _loc4_:int = 0;
         var _loc5_:WOValueMissingResourceComponentItem = null;
         var _loc6_:GalaxyWOValueMissingVO = null;
         this.clearValues();
         this.amount = param2;
         if(param1)
         {
            textfieldManager.saveAndSetText(this.component.txt_resources,Constants_XML_Ids.ALERT_COPY_MISSING_RESOURCES);
            textfieldManager.saveAndSetText(this.component.txt_time,Constants_XML_Ids.ALERT_COPY_MISSING_RESOURCES_PRODUCTION_REMAIN);
            _loc3_ = this.collectValues(param1);
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = this.component.getChildByName("v" + _loc4_) as WOValueMissingResourceComponentItem;
               _loc6_ = _loc3_[_loc4_];
               textfieldManager.setText(_loc5_.txt_resource,_loc6_.value.toString());
               textfieldManager.setText(_loc5_.txt_resourceIn,GalaxyTimeStringHelper.getToolTipTime(_loc6_.timeInSecondsToProduceNeededValue));
               _loc5_.iconHolder.replaceIcon(_loc6_.icon);
               _loc5_.iconHolder.toolTipText = _loc6_.type.toLowerCase();
               _loc5_.iconHolder.mouseChildren = false;
               _loc5_.visible = true;
               _loc4_++;
            }
         }
      }
      
      protected function collectValues(param1:ShopComponent) : Vector.<GalaxyWOValueMissingVO>
      {
         var _loc3_:Number = NaN;
         var _loc4_:GalaxyWOValueMissingVO = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:Vector.<GalaxyWOValueMissingVO> = new Vector.<GalaxyWOValueMissingVO>();
         if(param1)
         {
            if(param1.costTitan * this.amount > GalaxyModel.stationData.stationResource.titan)
            {
               _loc3_ = param1.costTitan * this.amount - GalaxyModel.stationData.stationResource.titan;
               _loc4_ = new GalaxyWOValueMissingVO();
               _loc4_.icon = Icon_Titan;
               _loc4_.value = _loc3_;
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
               _loc5_ = GalaxyModel.stationData.stationResource.titanProductionPerSecond;
               _loc4_.timeInSecondsToProduceNeededValue = Math.ceil(_loc3_ / _loc5_);
               _loc2_.push(_loc4_);
            }
            if(param1.costEnergy * this.amount > GalaxyModel.stationData.stationResource.energy)
            {
               _loc3_ = param1.costEnergy * this.amount - GalaxyModel.stationData.stationResource.energy;
               _loc4_ = new GalaxyWOValueMissingVO();
               _loc4_.icon = Icon_Energy;
               _loc4_.value = _loc3_;
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
               _loc6_ = GalaxyModel.stationData.stationResource.energyProductionPerSecond;
               _loc4_.timeInSecondsToProduceNeededValue = Math.ceil(_loc3_ / _loc6_);
               _loc2_.push(_loc4_);
            }
            if(param1.costSilicon * this.amount > GalaxyModel.stationData.stationResource.silicon)
            {
               _loc3_ = param1.costSilicon * this.amount - GalaxyModel.stationData.stationResource.silicon;
               _loc4_ = new GalaxyWOValueMissingVO();
               _loc4_.icon = Icon_Silicon;
               _loc4_.value = _loc3_;
               _loc4_.type = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
               _loc7_ = GalaxyModel.stationData.stationResource.siliconProductionPerSecond;
               _loc4_.timeInSecondsToProduceNeededValue = Math.ceil(_loc3_ / _loc7_);
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      private function clearValues() : void
      {
         var _loc2_:WOValueMissingResourceComponentItem = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.MAXVALUES)
         {
            _loc2_ = this.component.getChildByName("v" + _loc1_) as WOValueMissingResourceComponentItem;
            textfieldManager.setText(_loc2_.txt_resource,"");
            textfieldManager.setText(_loc2_.txt_resourceIn,"");
            _loc2_.visible = false;
            _loc1_++;
         }
      }
      
      protected function get component() : WOValueMissingResourceComponent
      {
         return disp as WOValueMissingResourceComponent;
      }
   }
}

