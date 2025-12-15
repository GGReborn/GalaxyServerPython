package com.goodgamestudios.galaxy.view.dialogs.building
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectInfoDialog;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyBuildingInfoDialog extends GalaxyWorldObjectInfoDialog
   {
      
      public static const NAME:String = "GalaxyBuildingInfoDialog";
      
      public function GalaxyBuildingInfoDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function createOverviewLayer() : void
      {
         overviewLayer = new GalaxyBuildingOverviewLayer(dialog.overview);
      }
      
      override protected function setupDialog() : void
      {
         super.setupDialog();
         var _loc1_:BaseDefinitionComponent = dialogProperties.vo.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         if(dialogProperties.vo.type == GalaxyWorldObjectCreator.TYPE_DECORATION)
         {
            textFieldManager.saveAndSetText(dialog.overview.infolayer.txt_copy,Constants_XML_Ids.DECORATION_DESCRIPTION_FUNCTION);
            textFieldManager.saveAndSetText(dialog.overview.infolayer.txt_copy2,dialogProperties.vo.wodId + Constants_XML_Ids.BUILDING_DESCRIPTION);
            dialog.overview.infolayer.txt_copy2.y = dialog.overview.infolayer.txt_copy.y + dialog.overview.infolayer.txt_copy.textHeight + 10;
         }
         else
         {
            textFieldManager.saveAndSetText(dialog.overview.infolayer.txt_copy,_loc1_.baseID + Constants_XML_Ids.BUILDING_DESCRIPTION);
         }
         textFieldManager.saveAndSetText(dialog.overview.infolayer.txt_title,_loc1_.baseID + Constants_XML_Ids.BUILDING_NAME);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case dialog.btn_help:
               showSimpleHelpDialog(NAME,dialogProperties.vo.type);
         }
      }
   }
}

