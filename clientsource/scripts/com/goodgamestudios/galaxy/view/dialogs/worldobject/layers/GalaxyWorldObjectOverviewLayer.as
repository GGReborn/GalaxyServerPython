package com.goodgamestudios.galaxy.view.dialogs.worldobject.layers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.GalaxyWorldObjectVOSweeper;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.BasicValueStepperDelegate;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.components.wolist.GalaxyModuleWOListComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueComponent;
   import com.goodgamestudios.galaxy.view.dialogs.module.GalaxyModuleActivateDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyActivateModulDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ModulesComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.DisplayObject;
   
   public class GalaxyWorldObjectOverviewLayer extends GalaxyFlashUIComponent
   {
      
      protected var objectsOfSameTypeList:Vector.<int>;
      
      protected var moduleList:GalaxyModuleWOListComponent;
      
      protected var valueComponent:GalaxyWOValueComponent;
      
      protected var levelStepper:BasicValueStepperDelegate;
      
      protected var ammoInfoComponent:GalaxyWorldObjectAmmoInfoComponent;
      
      private var infoVO:GalaxyWorldObjectVO;
      
      public function GalaxyWorldObjectOverviewLayer(param1:DisplayObject)
      {
         super(param1);
         this.valueComponent = new GalaxyWOValueComponent(this.infoLayer.valueComponent);
         this.ammoInfoComponent = new GalaxyWorldObjectAmmoInfoComponent(this.infoLayer.ammoComponent);
         this.moduleList = new GalaxyModuleWOListComponent(this.overViewLayer.moduleList);
         this.levelStepper = new BasicValueStepperDelegate(this.infoLayer.levelStepper);
         this.levelStepper.stepLabel = Constants_XML_Ids.TERMS_TT_STAGE;
      }
      
      override public function show() : void
      {
         super.show();
         this.valueComponent.show();
         this.checkAmmo();
         this.checkModule();
         this.setupDialog();
         this.fillObjectInfo(this.infoVO.wodId);
         this.fillModuleList();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.moduleData.changedBoughtModulesSignal.add(this.onModuleBought);
         this.moduleList.onItemClickSignal.add(this.onModuleItemClicked);
         this.levelStepper.stepperSwitchPageSignal.add(this.onStepChanged);
      }
      
      override public function hide() : void
      {
         this.valueComponent.hide();
         this.ammoInfoComponent.hide();
         this.moduleList.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.levelStepper.stepperSwitchPageSignal.remove(this.onStepChanged);
         GalaxyModel.moduleData.changedBoughtModulesSignal.remove(this.onModuleBought);
         this.moduleList.onItemClickSignal.remove(this.onModuleItemClicked);
         super.removeEventsOnHide();
      }
      
      public function setContent(param1:GalaxyWorldObjectVO) : void
      {
         this.infoLayer.levelStepper.btn_leftArrow.toolTipText = GenericTextIds.BUTTON_GOBACK;
         this.infoLayer.levelStepper.btn_rightArrow.toolTipText = GenericTextIds.BUTTON_CONTINUE;
         this.infoVO = param1;
      }
      
      private function checkAmmo() : void
      {
         if(this.ammoInfoComponent.hasAmmo(this.infoVO))
         {
            this.ammoInfoComponent.show();
         }
         else
         {
            this.ammoInfoComponent.hide();
         }
      }
      
      private function checkModule() : void
      {
         var _loc1_:ModulesComponent = this.infoVO.getComponent(ModulesComponent.TYPE) as ModulesComponent;
         if(_loc1_)
         {
            this.overViewLayer.moduleList.visible = true;
            this.moduleList.show();
         }
         else
         {
            this.overViewLayer.moduleList.visible = false;
            this.moduleList.hide();
         }
      }
      
      private function onModuleBought() : void
      {
         this.fillModuleList();
         this.fillObjectInfo(this.infoVO.wodId);
      }
      
      protected function setupDialog() : void
      {
         var _loc1_:BaseDefinitionComponent = this.infoVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         this.objectsOfSameTypeList = GalaxyModel.worldObjectData.getWodListOffSameType(_loc1_.baseID);
         this.textFieldManager.setText(this.infoLayer.txt_copy2,"");
      }
      
      protected function fillObjectInfo(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.objectsOfSameTypeList.length)
         {
            if(this.objectsOfSameTypeList[_loc2_] == param1)
            {
               this.fillSingleObjectInfo(_loc2_);
            }
            _loc2_++;
         }
      }
      
      private function onStepChanged(param1:int) : void
      {
         this.fillSingleObjectInfo(param1);
      }
      
      protected function fillSingleObjectInfo(param1:int) : void
      {
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(this.objectsOfSameTypeList[param1]) as GalaxyWorldObjectVO;
         GalaxyWorldObjectVOSweeper.getInstance().addObject(_loc2_);
         this.addspecificWodPic(_loc2_);
         var _loc3_:LevelComponent = _loc2_.getComponent(LevelComponent.TYPE) as LevelComponent;
         _loc2_.objectID = this.infoVO.objectID;
         if(_loc2_.wodId == this.infoVO.wodId)
         {
            this.valueComponent.addValues(_loc2_);
         }
         else
         {
            this.valueComponent.addValues(_loc2_);
         }
         this.levelStepper.updateSteps(_loc3_.level - 1,this.objectsOfSameTypeList.length - 1,Constants_XML_Ids.TERMS_TT_STAGE);
         this.textFieldManager.registerTextField(this.infoLayer.txt_level,new LocalizationVO(Constants_XML_Ids.TERMS_TT_STAGE,[_loc3_.level.toString()]));
         this.textFieldManager.registerTextField(this.infoLayer.txt_level,new LocalizationVO(Constants_XML_Ids.TERMS_TT_STAGE,[_loc3_.level.toString()]));
         if(this.ammoInfoComponent.hasAmmo(this.infoVO))
         {
            this.ammoInfoComponent.setContent(_loc2_,_loc2_.objectID);
         }
      }
      
      protected function addspecificWodPic(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:StringComponent = param1.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.getPreviewClipClassName,this.infoLayer.assetHolder);
      }
      
      private function onModuleItemClicked(param1:VisualVO) : void
      {
         layoutManager.showDialog(GalaxyModuleActivateDialog.NAME,new GalaxyActivateModulDialogProperties(param1.wodId,this.infoVO.wodId));
      }
      
      private function fillModuleList() : void
      {
         var _loc2_:BaseDefinitionComponent = null;
         var _loc1_:ModulesComponent = this.infoVO.getComponent(ModulesComponent.TYPE) as ModulesComponent;
         if(_loc1_)
         {
            _loc2_ = this.infoVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            this.fillModules(_loc2_.baseID);
         }
      }
      
      private function fillModules(param1:int) : void
      {
         this.moduleList.changeBaseId(param1);
         this.moduleList.fillItemsByGroup();
      }
      
      protected function get infoLayer() : WorldObjectInfoLayer
      {
         return this.overViewLayer.infolayer as WorldObjectInfoLayer;
      }
      
      private function get overViewLayer() : WorldObjectOverviewLayer
      {
         return disp as WorldObjectOverviewLayer;
      }
      
      private function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

