package com.goodgamestudios.galaxy.view.panels.intro
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.*;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.stringhelper.TextFieldHelper;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class GalaxyIntroComicPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyIntroComicPanel";
      
      private const TEXT_ID:String = "tutorial_intro_copy_pic0";
      
      private const TUTORIAL_INTRO_TT_CONTINUE:String = "tutorial_intro_tt_continue";
      
      private const INTROCOMICASSET_CLASS_NAME:String = "IntroComicAsset";
      
      private const INTROCOMICASSET_FILE_NAME:String = "IntroComicAsset_Layer";
      
      private const INTROCOMIC_LAYERS_CONFIGURATION:Array = [2,4,3];
      
      private var introComicIndex:int;
      
      private var bg:Sprite;
      
      public function GalaxyIntroComicPanel(param1:DisplayObject)
      {
         super(param1);
         index = int.MAX_VALUE;
      }
      
      public static function onFinishIntroComic() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(onFinishIntroComic);
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this.preloadLayersAssets();
      }
      
      private function preloadLayersAssets() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:GoodgameDisplayObjectClipExternal = null;
         var _loc1_:int = 1;
         for each(_loc2_ in this.INTROCOMIC_LAYERS_CONFIGURATION)
         {
            _loc3_ = 1;
            while(_loc3_ <= _loc2_)
            {
               _loc4_ = _loc1_ + "_" + _loc3_;
               _loc5_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.INTROCOMICASSET_FILE_NAME + _loc4_);
               _loc6_ = new GoodgameDisplayObjectClipExternal(this.INTROCOMICASSET_CLASS_NAME + _loc4_,_loc5_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_TOP);
               _loc3_++;
            }
            _loc1_++;
         }
      }
      
      override public function show() : void
      {
         super.show();
         layoutManager.lockScreens();
         this.panel.btn_next.visible = false;
         this.introComicIndex = 1;
         this.initBackGround();
         this.selectIntroComicLayerByIndex();
      }
      
      override public function hide() : void
      {
         layoutManager.unlockScreens();
         this.removeBackground();
         super.hide();
      }
      
      private function onBGAddedToStage(param1:Event) : void
      {
         if(!this.bg)
         {
            return;
         }
         this.bg.removeEventListener(Event.ADDED_TO_STAGE,this.onBGAddedToStage);
         this.bg.x = -disp.x;
         this.bg.y = -disp.y;
         this.bg.width = this.bg.stage.stageWidth;
         this.bg.height = this.bg.stage.stageHeight;
      }
      
      private function removeBackground() : void
      {
         if(this.bg)
         {
            if((disp as Sprite).contains(this.bg))
            {
               (disp as Sprite).removeChild(this.bg);
            }
            this.bg = null;
         }
      }
      
      private function initBackGround() : void
      {
         this.bg = new Sprite();
         this.bg.graphics.beginFill(0,0.6);
         this.bg.graphics.drawRect(0,0,1,1);
         this.bg.graphics.endFill();
         this.bg.addEventListener(Event.ADDED_TO_STAGE,this.onBGAddedToStage);
         (disp as Sprite).addChildAt(this.bg,0);
      }
      
      private function selectIntroComicLayerByIndex() : void
      {
         this.panel.layer1.visible = false;
         this.panel.layer2.visible = false;
         this.panel.layer3.visible = false;
         switch(this.introComicIndex)
         {
            case 1:
               this.initFirstIntroComicPanel();
               break;
            case 2:
               this.initSecondIntroComicPanel();
               break;
            case 3:
               this.initThirdIntroComicPanel();
               break;
            default:
               this.hide();
               onFinishIntroComic();
               return;
         }
         textFieldManager.saveAndSetText(this.panel.txt_site,Constants_XML_Ids.TERMS_COPY_PAGESWITCH,[this.introComicIndex,"3"]);
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.INTRO_COMIC_PANEL + this.introComicIndex);
         ++this.introComicIndex;
      }
      
      private function initFirstIntroComicPanel() : void
      {
         var _loc1_:MovieClip = this.panel.layer1;
         _loc1_.visible = true;
         this.loadIntroComicAssets(_loc1_.holder1,1,1);
         this.loadIntroComicAssets(_loc1_.holder2,1,2);
         this.panel.btn_next.visible = true;
         textFieldManager.saveAndSetText(this.panel.btn_next.textField,GenericTextIds.BUTTON_CONTINUE);
         this.panel.btn_next.toolTipText = this.TUTORIAL_INTRO_TT_CONTINUE;
         textFieldManager.saveAndSetText(_loc1_.txt_copy1,this.TEXT_ID + "1_1");
         textFieldManager.saveAndSetText(_loc1_.txt_copy2,this.TEXT_ID + "2_1");
      }
      
      private function initSecondIntroComicPanel() : void
      {
         var _loc1_:MovieClip = this.panel.layer2;
         _loc1_.visible = true;
         this.loadIntroComicAssets(_loc1_.holder1,2,1);
         this.loadIntroComicAssets(_loc1_.holder2,2,2);
         this.loadIntroComicAssets(_loc1_.holder3,2,3);
         this.loadIntroComicAssets(_loc1_.holder4,2,4);
         this.panel.btn_next.visible = true;
         textFieldManager.saveAndSetText(this.panel.btn_next.textField,GenericTextIds.BUTTON_CONTINUE);
         this.panel.btn_next.toolTipText = this.TUTORIAL_INTRO_TT_CONTINUE;
         textFieldManager.saveAndSetText(_loc1_.txt_copy1,this.TEXT_ID + "3_1");
         textFieldManager.saveAndSetText(_loc1_.txt_copy2,this.TEXT_ID + "4_1");
         textFieldManager.saveAndSetText(_loc1_.txt_copy3,this.TEXT_ID + "4_2");
         textFieldManager.saveAndSetText(_loc1_.txt_copy5,this.TEXT_ID + "5_1");
         textFieldManager.saveAndSetText(_loc1_.txt_copy4,this.TEXT_ID + "6_1");
      }
      
      private function initThirdIntroComicPanel() : void
      {
         var _loc1_:MovieClip = this.panel.layer3;
         _loc1_.visible = true;
         this.loadIntroComicAssets(_loc1_.holder1,3,1);
         this.loadIntroComicAssets(_loc1_.holder2,3,2);
         this.loadIntroComicAssets(_loc1_.holder3,3,3);
         this.panel.btn_next.visible = true;
         this.panel.btn_next.toolTipText = Constants_XML_Ids.TUTORIAL_INTRO_TT_LETSGO;
         textFieldManager.saveAndSetText(this.panel.btn_next.textField,GenericTextIds.REGISTER_LETSGO);
         textFieldManager.saveAndSetText(_loc1_.txt_copy1,this.TEXT_ID + "7_1");
         textFieldManager.saveAndSetText(_loc1_.txt_copy2,this.TEXT_ID + "8_1",[GalaxyModel.userData.userName]);
         TextFieldHelper.changeVerticalAlignInMultiLineTextfield(_loc1_.txt_copy2);
         textFieldManager.saveAndSetText(_loc1_.txt_copy3,this.TEXT_ID + "9_1");
         TextFieldHelper.changeVerticalAlignInMultiLineTextfield(_loc1_.txt_copy3);
      }
      
      protected function loadIntroComicAssets(param1:emptyMC, param2:int, param3:int) : void
      {
         param1.clear();
         var _loc4_:String = param2 + "_" + param3;
         var _loc5_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(this.INTROCOMICASSET_FILE_NAME + _loc4_);
         var _loc6_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal(this.INTROCOMICASSET_CLASS_NAME + _loc4_,_loc5_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_TOP);
         param1.addChild(_loc6_ as DisplayObject);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btn_next:
               this.selectIntroComicLayerByIndex();
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = disp.stage.stageHeight / 2;
            disp.x = disp.stage.stageWidth / 2;
         }
         this.onBGAddedToStage(null);
      }
      
      protected function get panel() : GalaxyIntroComic
      {
         return disp as GalaxyIntroComic;
      }
   }
}

