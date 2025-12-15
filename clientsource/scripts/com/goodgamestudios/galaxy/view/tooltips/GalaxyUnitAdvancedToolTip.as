package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueComponent;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyUnitAdvancedToolTipPropertie;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyUnitAdvancedToolTip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxyUnitAdvancedToolTip";
      
      private const MINHIGHT:int = 29;
      
      private const ITEMHIGHT:int = 23;
      
      private const MODULEHIGHT:Number = 17.3;
      
      public function GalaxyUnitAdvancedToolTip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         var _loc4_:GalaxyWOValueVO = null;
         var _loc1_:GalaxyWOValueComponent = new GalaxyWOValueComponent(this.advancedTooltip.valueComponent);
         _loc1_.highLiteModuleBoostValues = true;
         _loc1_.addValues(this.advancedTooltipProperties.vo);
         var _loc2_:SizeComponent = this.advancedTooltipProperties.vo.getComponent(SizeComponent.TYPE) as SizeComponent;
         if(_loc2_)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.type = Constants_XML_Ids.VALUES_TT_UNITSTORAGE_OCCUPANCY;
            _loc4_.value = _loc2_.size;
            _loc4_.icon = Info_Size;
            _loc1_.addSeperateValue(this.advancedTooltipProperties.vo,_loc4_);
         }
         var _loc3_:BaseDefinitionComponent = this.advancedTooltipProperties.vo.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         textFieldManager.saveAndSetText(this.advancedTooltip.txt_title,_loc3_.baseID + Constants_XML_Ids.UNIT_NAME);
         this.advancedTooltip.bg.height = this.MINHIGHT + _loc1_.valueAmount * this.ITEMHIGHT;
         this.advancedTooltipProperties.vo.destroy();
      }
      
      protected function get advancedTooltip() : WorldObjectInfoTooltip
      {
         return disp as WorldObjectInfoTooltip;
      }
      
      protected function get advancedTooltipProperties() : GalaxyUnitAdvancedToolTipPropertie
      {
         return properties as GalaxyUnitAdvancedToolTipPropertie;
      }
   }
}

