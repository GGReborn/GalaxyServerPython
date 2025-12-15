package com.goodgamestudios.galaxy.view.dialogs
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.model.vo.InstanceVO;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyComboboxComponentSmallBlue;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyWorldSelectionDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyWorldSelectionDialog";
      
      private var selectionBox:GalaxyComboboxComponentSmallBlue;
      
      public function GalaxyWorldSelectionDialog(param1:Sprite)
      {
         super(param1);
         backGroundWidth = 400;
         backGroundHeight = 300;
      }
      
      override protected function init() : void
      {
         super.init();
         GalaxyModel.smartfoxClient.userForcedDisconnect = false;
         this.selectionBox = new GalaxyComboboxComponentSmallBlue(this.worldSelection.worldcombobox,"",-1,16,16,134,true);
      }
      
      override public function show() : void
      {
         super.show();
         this.fillDialog();
      }
      
      private function fillDialog() : void
      {
         textFieldManager.registerTextField(this.worldSelection.btn_ok.textField,new LocalizationVO("!LOGIN"));
         textFieldManager.saveAndSetText(this.worldSelection.btn_ok.textField,"generic_connect");
         textFieldManager.saveAndSetText(this.worldSelection.btn_live.textField,"Verbinden als Liveclient");
         textFieldManager.saveAndSetText(this.worldSelection.txt_title,"generic_select_world");
         this.initSelectServerCombobox();
         layoutManager.backgroundComponent.showVersion();
      }
      
      private function initSelectServerCombobox() : void
      {
         var _loc3_:InstanceVO = null;
         var _loc4_:Object = null;
         this.selectionBox.clearItems();
         var _loc1_:Vector.<InstanceVO> = BasicModel.instanceProxy.getInstancesForActualCountry();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_] as InstanceVO;
            _loc4_ = {
               "label":_loc3_.serverName,
               "data":_loc3_
            };
            this.selectionBox.addItem(_loc4_);
            _loc2_++;
         }
         this.selectInstance(GalaxyModel.localData.readInstanceId());
      }
      
      private function selectInstance(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.selectionBox.itemData.length)
         {
            if((this.selectionBox.itemData[_loc2_].data as InstanceVO).instanceId == param1)
            {
               this.selectionBox.selectItemIndex(_loc2_);
               return;
            }
            _loc2_++;
         }
         this.selectionBox.selectItemIndex(1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.worldSelection.btn_ok:
               this.selectWorld();
               hide();
               break;
            case this.worldSelection.btn_live:
               EnvGlobalsHandler.globals.isTest = false;
               EnvGlobalsHandler.globals.isDevTest = false;
               this.selectWorld();
               hide();
         }
      }
      
      private function selectWorld() : void
      {
         var _loc1_:InstanceVO = this.selectionBox.selectedData as InstanceVO;
         CommandController.instance.executeCommand(BasicController.COMMAND_CONNECT_TO_INSTANCEVO,_loc1_);
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
         }
      }
      
      private function get worldSelection() : GalaxyWorldSelection
      {
         return disp as GalaxyWorldSelection;
      }
   }
}

