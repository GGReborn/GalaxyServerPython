package com.goodgamestudios.galaxy.view.dialogs.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectInfoDialog;
   import com.goodgamestudios.galaxy.view.panels.unit.GalaxyUnitStoragePanel;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyUnitInfoDialog extends GalaxyWorldObjectInfoDialog
   {
      
      public static const NAME:String = "GalaxyUnitInfoDialog";
      
      public function GalaxyUnitInfoDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override public function hide() : void
      {
         super.hide();
         layoutManager.showPanel(GalaxyUnitStoragePanel.NAME);
      }
      
      override protected function createOverviewLayer() : void
      {
         overviewLayer = new GalaxyUnitOverviewLayer(dialog.overview);
      }
      
      override protected function setupDialog() : void
      {
         super.setupDialog();
         var _loc1_:BaseDefinitionComponent = dialogProperties.vo.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         textFieldManager.saveAndSetText(dialog.overview.infolayer.txt_title,_loc1_.baseID + Constants_XML_Ids.UNIT_NAME);
         textFieldManager.saveAndSetText(dialog.overview.infolayer.txt_copy,_loc1_.baseID + Constants_XML_Ids.UNIT_DESCRIPTION);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case dialog.btn_help:
               showSimpleHelpDialog(NAME,dialogProperties.vo.group);
         }
         super.onClick(param1);
      }
   }
}

