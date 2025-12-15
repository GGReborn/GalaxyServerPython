package com.goodgamestudios.galaxy.view.dialogs.ingamehelp
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.GalaxyForumsGroupController;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyScrollableTextComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import com.goodgamestudios.ui.scrolllist.ScrollItemEvent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyIngameHelpDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyIngameHelpDialog";
      
      private var topicList:Vector.<int>;
      
      private var _itemScrollList:ItemScrollList;
      
      private var _helpSite:GalaxyHelpSite;
      
      private var _scrollBar:GalaxyScrollableTextComponent;
      
      public function GalaxyIngameHelpDialog(param1:Sprite)
      {
         super(param1);
         this.helpDialog.mc_helpHolder.mask = this.helpDialog.mc_InputChatMask;
         this.createTopicList();
      }
      
      private function createTopicList() : void
      {
         this.topicList = new Vector.<int>();
         this.topicList.push(1);
         this.topicList.push(2);
         this.topicList.push(3);
         this.topicList.push(5);
         this.topicList.push(6);
         this.topicList.push(7);
         this.topicList.push(8);
         this.topicList.push(9);
         this.topicList.push(10);
         this.topicList.push(11);
         this.topicList.push(12);
         this.topicList.push(13);
         this.topicList.push(14);
         this.topicList.push(20);
         this.topicList.push(15);
         this.topicList.push(16);
         this.topicList.push(17);
         this.topicList.push(18);
         this.topicList.push(19);
      }
      
      override protected function init() : void
      {
         var _loc1_:HelpScrollItemVO = null;
         var _loc3_:int = 0;
         super.init();
         textFieldManager.saveAndSetText(this.helpDialog.txt_forum,Constants_XML_Ids.INGAMEHELP_COPY_FORUM_LINK);
         this.helpDialog.btn_forum.toolTipText = Constants_XML_Ids.INGAMEHELP_TT_FORUM_LINK;
         textFieldManager.saveAndSetText(this.helpDialog.txt_title,Constants_XML_Ids.INGAMEHELP_TITLE_INGAMEHELP);
         textFieldManager.saveAndSetText(this.helpDialog.mc_itemContainer.txt_topics,Constants_XML_Ids.INGAMEHELP_TITLE_OVERVIEW);
         this.helpDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.helpDialog.mc_itemContainer.btn_up.toolTipText = Constants_XML_Ids.INGAMEHELP_TT_OVERVIEW_UP;
         this.helpDialog.mc_itemContainer.btn_down.toolTipText = Constants_XML_Ids.INGAMEHELP_TT_OVERVIEW_DOWN;
         this._helpSite = new GalaxyHelpSite();
         this._helpSite.setup(this.onSwitchState);
         this._helpSite.textField.width = this.helpDialog.mc_InputChatMask.width;
         this._helpSite.textField.height = this.helpDialog.mc_InputChatMask.height;
         this.helpDialog.mc_helpHolder.y = this.helpDialog.mc_InputChatMask.y;
         this._scrollBar = new GalaxyScrollableTextComponent(this.helpDialog,this._helpSite.textField,false,this._helpSite);
         this._itemScrollList = new ItemScrollList(this.helpDialog.mc_itemContainer);
         this._itemScrollList.hideButtons = false;
         this._itemScrollList.scrollItemClass = HelpScrollItem;
         var _loc2_:int = 0;
         while(_loc2_ < this.topicList.length)
         {
            _loc3_ = this.topicList[_loc2_];
            _loc1_ = new HelpScrollItemVO();
            _loc1_.itemText = Constants_XML_Ids.INGAMEHELP_TITLE_CATEGORY + _loc3_;
            this._itemScrollList.pushContent(_loc1_);
            _loc2_++;
         }
         this._itemScrollList.initList();
         MovieClipHelper.clearMovieClip(this.helpDialog.mc_helpHolder);
         this.helpDialog.mc_helpHolder.addChild(this._helpSite);
      }
      
      override public function destroy() : void
      {
         this._itemScrollList.remove();
         super.destroy();
      }
      
      override public function show() : void
      {
         super.show();
         bg.alpha = 0;
         this._itemScrollList.setActiveItemVO(0,true);
         this.showHelpText(1);
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         this.helpDialog.parent.setChildIndex(this.helpDialog,this.helpDialog.parent.numChildren - 1);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this._itemScrollList.addEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
      }
      
      override public function hide() : void
      {
         this._helpSite.removeText();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this._itemScrollList.removeEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         super.removeEventsOnHide();
      }
      
      protected function onScrollItemClick(param1:ScrollItemEvent) : void
      {
         this._itemScrollList.setActiveItemVO(param1.scrollItem.scrollItemVO.id,true);
         this.showHelpText(this.topicList[param1.scrollItem.scrollItemVO.id]);
      }
      
      private function showHelpText(param1:int) : void
      {
         textFieldManager.saveAndSetText(this.helpDialog.txt_category,Constants_XML_Ids.INGAMEHELP_TITLE_CATEGORY + String(param1));
         var _loc2_:String = BasicModel.languageData.getTextById(Constants_XML_Ids.INGAMEHELP_COPY_CATEGORY + String(param1));
         this._helpSite.removeText();
         this._helpSite.createText(_loc2_);
         this.helpDialog.iconHolder.gotoAndStop(param1);
         this._scrollBar.scrollToStart();
      }
      
      private function onSwitchState(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.topicList.length)
         {
            _loc3_ = this.topicList[_loc2_];
            if(_loc3_ == param1)
            {
               this._itemScrollList.initList(_loc2_);
               this._itemScrollList.setActiveItemVO(_loc2_,true);
               break;
            }
            _loc2_++;
         }
         this.showHelpText(param1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.helpDialog.btn_forum:
               if(!GalaxyModel.tutorialData.active)
               {
                  GalaxyForumsGroupController.getInstance().goNews();
               }
               break;
            case this.helpDialog.btn_close:
               this.hide();
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5 + 10;
         }
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      protected function get helpDialog() : GalaxyIngameHelp
      {
         return disp as GalaxyIngameHelp;
      }
   }
}

