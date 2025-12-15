package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   
   public class ResourceSendCondition extends AbstractCondition
   {
      
      private var _resourceType:String;
      
      private var ressourceTarget:String;
      
      public function ResourceSendCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:String = getResourceTextID(this._resourceType);
         return [requiredValue,_loc1_];
      }
      
      override public function getConditionTextID() : String
      {
         var _loc1_:* = createTextIDbyParams([this._resourceType]);
         if(this.ressourceTarget)
         {
            if(this.ressourceTarget == Constants_Quest.ALLI)
            {
               _loc1_ += "_alli";
            }
            else if(this.ressourceTarget == Constants_Quest.FRIEND)
            {
               _loc1_ += "_friend";
            }
         }
         return _loc1_;
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_Trade;
      }
      
      override public function parseCondition(param1:Array) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         super.parseCondition(param1);
         while(param1.length > 0)
         {
            _loc2_ = getNextKeyValuePair(param1);
            _loc3_ = _loc2_[0] as String;
            switch(_loc3_)
            {
               case TARGET_A:
                  this._resourceType = _loc2_[1];
                  break;
               case TARGET_B:
                  this.ressourceTarget = _loc2_[1];
            }
         }
      }
      
      public function get ressourceType() : String
      {
         return this._resourceType;
      }
   }
}

