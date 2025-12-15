package com.goodgamestudios.galaxy.view.dialogs.quest
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SQuestAccomplishedVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.IQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.StarterQuestProxy;
   import com.goodgamestudios.galaxy.model.components.quest.starter.StarterItemVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.quest.properties.GalaxyQuestDialogProperties;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.easing.Quintic;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class GalaxyQuestStoryNewDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyQuestStoryNewDialog";
      
      private const STEP_X:int = 440;
      
      private const SLIDE_TIME:Number = 0.4;
      
      private const HOLDER_ORIGIN:Point = new Point(-219.5,-50.95);
      
      private var _entries:Vector.<GalaxyQuestNewDialogEntry>;
      
      private var _activeEntry:int = 0;
      
      private var _tween:GTween;
      
      public function GalaxyQuestStoryNewDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         var _loc1_:IQuestProxy = this.questProperties.questProxy;
         this.parseQuestVO(_loc1_ as StarterQuestProxy);
      }
      
      private function parseQuestVO(param1:StarterQuestProxy) : void
      {
         var _loc5_:StarterItemVO = null;
         var _loc6_:GalaxyQuestNewDialogEntry = null;
         var _loc2_:MovieClip = this.dialog.holder_dialog;
         while(_loc2_.numChildren > 0)
         {
            _loc2_.removeChildAt(0);
         }
         this._entries = new Vector.<GalaxyQuestNewDialogEntry>();
         _loc2_.x = this.HOLDER_ORIGIN.x;
         _loc2_.y = this.HOLDER_ORIGIN.y;
         this._activeEntry = 0;
         var _loc3_:* = false;
         var _loc4_:int = 0;
         for each(_loc5_ in param1.starterVOList)
         {
            _loc6_ = new GalaxyQuestNewDialogEntry(new QuestNewDialogEntry(),_loc5_,_loc3_);
            _loc3_ = !_loc3_;
            _loc2_.addChild(_loc6_.item);
            _loc6_.item.x = _loc4_++ * this.STEP_X;
            this._entries.push(_loc6_);
         }
         this.updateButtons();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:Object = null;
         var _loc4_:AbstractCondition = null;
         switch(param1.target)
         {
            case this.dialog.btn_close:
               _loc2_ = this.questProperties.questProxy;
               _loc3_ = new Object();
               _loc4_ = _loc2_.conditions[0];
               _loc3_.QID = _loc2_.wodId;
               _loc3_.CID = _loc4_.id;
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestAccomplishedVO(_loc3_));
               hide();
               break;
            case this.dialog.btn_back:
               this.goBackEntry();
               break;
            case this.dialog.btn_next:
               this.goNextEntry();
         }
         super.onClick(param1);
      }
      
      private function goNextEntry() : void
      {
         var _loc2_:IQuestProxy = null;
         var _loc3_:Object = null;
         var _loc4_:AbstractCondition = null;
         if(this._activeEntry == this._entries.length - 1)
         {
            _loc2_ = this.questProperties.questProxy;
            _loc3_ = new Object();
            _loc4_ = _loc2_.conditions[0];
            _loc3_.QID = _loc2_.wodId;
            _loc3_.CID = _loc4_.id;
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestAccomplishedVO(_loc3_));
            hide();
            return;
         }
         if(this._activeEntry < this._entries.length - 1)
         {
            ++this._activeEntry;
         }
         var _loc1_:int = this.HOLDER_ORIGIN.x + this._activeEntry * this.STEP_X * -1;
         if(this._tween)
         {
            this._tween.end();
         }
         this._tween = new GTween(this.dialog.holder_dialog,this.SLIDE_TIME,{
            "x":_loc1_,
            "ease":Quintic.easeInOut
         });
         this.updateButtons();
      }
      
      private function goBackEntry() : void
      {
         if(this._activeEntry > 0)
         {
            --this._activeEntry;
         }
         var _loc1_:int = this.HOLDER_ORIGIN.x + this._activeEntry * this.STEP_X * -1;
         if(this._tween)
         {
            this._tween.end();
         }
         this._tween = new GTween(this.dialog.holder_dialog,this.SLIDE_TIME,{
            "x":_loc1_,
            "ease":Quintic.easeInOut
         });
         this.updateButtons();
      }
      
      private function updateButtons() : void
      {
         if(this._activeEntry == 0)
         {
            textFieldManager.saveAndSetText(this.dialog.btn_back.textField,GenericTextIds.BUTTON_GOBACK);
            textFieldManager.saveAndSetText(this.dialog.btn_next.textField,GenericTextIds.BUTTON_CONTINUE);
            this.dialog.btn_back.toolTipText = GenericTextIds.BUTTON_GOBACK;
            this.dialog.btn_next.toolTipText = GenericTextIds.BUTTON_CONTINUE;
            this.dialog.btn_back.enableButton = this.dialog.btn_back.visible = false;
            this.dialog.btn_next.enableButton = this.dialog.btn_next.visible = true;
         }
         if(this._activeEntry == this._entries.length - 1)
         {
            textFieldManager.saveAndSetText(this.dialog.btn_back.textField,GenericTextIds.BUTTON_GOBACK);
            textFieldManager.saveAndSetText(this.dialog.btn_next.textField,Constants_XML_Ids.QUESTMENU_BTN_QUESTSTARTER_TAKE);
            this.dialog.btn_back.toolTipText = GenericTextIds.BUTTON_GOBACK;
            this.dialog.btn_next.toolTipText = Constants_XML_Ids.QUESTMENU_TT_QUESTSTARTER_TAKE;
            if(this._activeEntry > 0)
            {
               this.dialog.btn_back.enableButton = this.dialog.btn_back.visible = true;
            }
            else
            {
               this.dialog.btn_back.enableButton = this.dialog.btn_back.visible = false;
            }
            this.dialog.btn_next.enableButton = this.dialog.btn_next.visible = true;
         }
         else if(this._activeEntry != 0)
         {
            textFieldManager.saveAndSetText(this.dialog.btn_back.textField,GenericTextIds.BUTTON_GOBACK);
            textFieldManager.saveAndSetText(this.dialog.btn_next.textField,GenericTextIds.BUTTON_CONTINUE);
            this.dialog.btn_back.toolTipText = GenericTextIds.BUTTON_GOBACK;
            this.dialog.btn_next.toolTipText = GenericTextIds.BUTTON_CONTINUE;
            this.dialog.btn_back.enableButton = this.dialog.btn_back.visible = true;
            this.dialog.btn_next.enableButton = this.dialog.btn_next.visible = true;
         }
      }
      
      public function get questProperties() : GalaxyQuestDialogProperties
      {
         return properties as GalaxyQuestDialogProperties;
      }
      
      public function get dialog() : QuestNewDialog
      {
         return disp as QuestNewDialog;
      }
   }
}

