package com.goodgamestudios.galaxy.view.panels.dailyquest.dailymission
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.DisplayObject;
   
   public class GalaxyDailyMissionComponent extends GalaxyFlashUIComponent
   {
      
      private var rewardComponent:GalaxyDailyQuestRewardComponent;
      
      private var conditionComponent:GalaxyDailyQuestConditionComponent;
      
      public function GalaxyDailyMissionComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textfieldManager.saveAndSetText(this.layer.txt_description,Constants_XML_Ids.DAILYMISSION_COPY_DESCRIPTION);
         this.rewardComponent = new GalaxyDailyQuestRewardComponent(this.layer.reward_component);
         this.conditionComponent = new GalaxyDailyQuestConditionComponent(this.layer.condition_component);
      }
      
      override public function show() : void
      {
         super.show();
         this.rewardComponent.show();
         this.conditionComponent.show();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.sessionData.timeTillMidnightSignal.add(this.onTimeUpdate);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.sessionData.timeTillMidnightSignal.remove(this.onTimeUpdate);
         super.removeEventsOnHide();
      }
      
      private function onTimeUpdate(param1:Number) : void
      {
         var _loc2_:String = TimeStringHelper.getShortTimeStringBySeconds(param1 * Constants_Time.MILLISEC2SEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         textfieldManager.setText(this.layer.txt_counter,_loc2_);
      }
      
      override public function hide() : void
      {
         this.rewardComponent.hide();
         this.conditionComponent.hide();
         super.hide();
      }
      
      private function get layer() : DailyQuestLayer
      {
         return disp as DailyQuestLayer;
      }
   }
}

