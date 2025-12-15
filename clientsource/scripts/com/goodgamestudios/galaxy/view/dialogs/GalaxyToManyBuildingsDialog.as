package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyToManyBuildingsDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyToManyBuildingsDialog";
      
      public function GalaxyToManyBuildingsDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         var _loc5_:int = 0;
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.ALERT_TITLE_MAX_NUMBER_BUILDING);
         var _loc1_:GalaxyWorldObjectVO = this.dialogProperties.vo;
         var _loc2_:int = GalaxyModel.limitWodData.getMaxAmountLimitOfVO(_loc1_);
         var _loc3_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc4_:int = GalaxyModel.stationData.getBuildingAmountInStationByBaseID(_loc3_.baseID);
         if(_loc4_ >= _loc2_)
         {
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.ALERT_COPY_MAX_NUMBER_BUILDING);
         }
         else
         {
            _loc5_ = GalaxyModel.limitWodData.getNeededHQLevelForMoreBuildings(_loc1_);
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.ALERT_COPY_MAX_NUMBER_BUILDING_UPGRADE_HQ,[_loc5_]);
         }
      }
      
      override public function show() : void
      {
         super.show();
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.saveAndSetText(this.dialog.btn_ok.textField,GenericTextIds.BUTTON_OKAY);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
               hide();
               break;
            case this.dialog.btn_ok:
               hide();
         }
      }
      
      protected function get dialogProperties() : GalaxyWorldObjectDialogProperties
      {
         return properties as GalaxyWorldObjectDialogProperties;
      }
      
      protected function get dialog() : GalaxyStandardOk
      {
         return disp as GalaxyStandardOk;
      }
   }
}

