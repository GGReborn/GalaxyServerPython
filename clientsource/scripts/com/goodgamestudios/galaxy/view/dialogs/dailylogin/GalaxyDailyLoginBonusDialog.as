package com.goodgamestudios.galaxy.view.dialogs.dailylogin
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.dailylogin.properties.GalaxyDailyLoginBonusDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   
   public class GalaxyDailyLoginBonusDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyDailyLoginBonusDialog";
      
      private const COLOR_ACTIVE:uint = 16777215;
      
      private const COLOR_SPACECASH:uint = 6286777;
      
      private const COLOR_INACTIVE:uint = 49151;
      
      private const COLOR_BLACK:uint = 0;
      
      private var _glow:GlowFilter = new GlowFilter(this.COLOR_BLACK,1,9,9,1,BitmapFilterQuality.LOW);
      
      public function GalaxyDailyLoginBonusDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.DAILYBONUS_TITLE_WELCOME_BACK);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.DAILYBONUS_COPY_WELCOME_BACK);
         textFieldManager.saveAndSetText(this.dialog.txt_offer,Constants_XML_Ids.DAILYBONUS_COPY_BONUS_CURRENT);
         this.dialog.btn_ok.toolTipText = Constants_XML_Ids.DAILYBONUS_TT_BONUS_CONFIRM;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.updateStepContainer(this.loginBonusProperties.day);
      }
      
      override protected function init() : void
      {
         super.init();
         loadBackGround(NAME);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_ok.textField,Constants_XML_Ids.DAILYBONUS_BTN_BONUS_CONFIRM);
      }
      
      override protected function onBackgroundLoaded(param1:IGoodgameClip) : void
      {
         super.onBackgroundLoaded(param1);
         var _loc2_:MovieClip = (param1.asDisplayObject() as Sprite).getChildAt(0) as MovieClip;
         WodPicHelper.addWodPicWithClassName("Npc_3_Preview",_loc2_.npcLayer.npcHolder,0,0,1,true);
         _loc2_.npcLayer.npcHolder.scaleX *= -1;
      }
      
      private function updateStepContainer(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc2_:int = 1;
         while(_loc2_ < 6)
         {
            _loc4_ = this.dialog["step" + _loc2_] as MovieClip;
            if(_loc2_ == param1)
            {
               _loc4_.gotoAndStop(2);
               _loc3_ = int(this.COLOR_ACTIVE);
            }
            else
            {
               _loc4_.gotoAndStop(1);
               _loc4_.mc_amount.txt_amount.filters = [];
               _loc4_.mc_step.txt_step.filters = [];
               _loc4_.txt_day.filters = [];
               _loc4_.mc_holder.filters = [this._glow];
               if(_loc2_ == 5)
               {
                  _loc3_ = int(this.COLOR_SPACECASH);
               }
               else
               {
                  _loc3_ = int(this.COLOR_INACTIVE);
               }
            }
            _loc4_.mc_banner.visible = _loc2_ < param1;
            _loc4_.txt_day.textColor = _loc3_;
            textFieldManager.saveAndSetText(_loc4_.txt_day,GenericTextIds.COMMON_DAY);
            _loc4_.mc_step.txt_step.text = "0" + _loc2_;
            _loc4_.mc_amount.txt_amount.text = "x" + this.getRewardAmount(_loc2_);
            _loc4_.mc_step.txt_step.textColor = _loc3_;
            _loc4_.mc_amount.txt_amount.textColor = _loc3_;
            (_loc4_.mc_holder as GoodgameMovieClip).clear();
            _loc4_.mc_holder.addChild(this.getRewardIcon(_loc2_));
            _loc2_++;
         }
         this.setDailyMark(this.loginBonusProperties.day,_loc3_);
      }
      
      private function getRewardName(param1:int) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case 1:
               _loc2_ = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
               break;
            case 2:
               _loc2_ = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
               break;
            case 3:
               _loc2_ = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
               break;
            case 4:
               _loc2_ = Constants_XML_Ids.TERMS_TT_TOTAL_XP;
               break;
            case 5:
               _loc2_ = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
               break;
            default:
               _loc2_ = "";
         }
         return _loc2_;
      }
      
      private function getRewardAmount(param1:int) : Number
      {
         var _loc2_:Number = NaN;
         switch(param1)
         {
            case 1:
               _loc2_ = SharedBalancing.calcLoginBonusTitanAndSilicon(this.loginBonusProperties.level);
               break;
            case 2:
               _loc2_ = SharedBalancing.calcLoginBonusTitanAndSilicon(this.loginBonusProperties.level);
               break;
            case 3:
               _loc2_ = SharedBalancing.calcLoginBonusEnergy(this.loginBonusProperties.level);
               break;
            case 4:
               _loc2_ = SharedBalancing.calcLoginBonusXP(this.loginBonusProperties.level);
               break;
            case 5:
               _loc2_ = SharedBalancing.calcLoginBonusPremium();
               break;
            default:
               _loc2_ = 0;
         }
         return _loc2_;
      }
      
      private function getRewardIcon(param1:int) : MovieClip
      {
         var _loc2_:MovieClip = null;
         switch(param1)
         {
            case 1:
               _loc2_ = new Icon_Titan();
               break;
            case 2:
               _loc2_ = new Icon_Silicon();
               break;
            case 3:
               _loc2_ = new Icon_Energy();
               break;
            case 4:
               _loc2_ = new Icon_XP();
               break;
            case 5:
               _loc2_ = new Icon_Premium();
               break;
            default:
               _loc2_ = new emptyMC();
         }
         _loc2_.scaleX = _loc2_.scaleY = 2.5;
         _loc2_.toolTipText = {
            "t":Constants_XML_Ids.DAILYBONUS_TT_BONUS_DAYS,
            "p":[this.getRewardName(param1),this.getRewardAmount(param1)]
         };
         return _loc2_;
      }
      
      private function setDailyMark(param1:int, param2:int) : void
      {
         var _loc4_:TextField = null;
         var _loc3_:int = 1;
         while(_loc3_ < 6)
         {
            _loc4_ = this.dialog["txt_day" + _loc3_] as TextField;
            _loc4_.text = "";
            _loc3_++;
         }
         this.setCurrentDayText(param1);
         this.setNextDayText(param1);
         this.dialog.mc_daily_mark.gotoAndStop(param1);
      }
      
      private function setCurrentDayText(param1:int) : void
      {
         var _loc2_:TextField = this.dialog["txt_day" + param1] as TextField;
         textFieldManager.saveAndSetText(_loc2_,GenericTextIds.COMMON_TODAY);
      }
      
      private function setNextDayText(param1:int) : void
      {
         var _loc2_:int = 0;
         if(param1 != 5)
         {
            _loc2_ = param1 + 1;
         }
         else
         {
            _loc2_ = 1;
         }
         var _loc3_:TextField = this.dialog["txt_day" + _loc2_] as TextField;
         textFieldManager.saveAndSetText(_loc3_,GenericTextIds.COMMON_TOMORROW);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
            case this.dialog.btn_ok:
               hide();
         }
      }
      
      private function get loginBonusProperties() : GalaxyDailyLoginBonusDialogProperties
      {
         return properties as GalaxyDailyLoginBonusDialogProperties;
      }
      
      private function get dialog() : GalaxyDailyLoginBonus
      {
         return disp as GalaxyDailyLoginBonus;
      }
   }
}

