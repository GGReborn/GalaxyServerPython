package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class ResourceUseCondition extends AbstractCondition
   {
      
      private var _ressourceType:String;
      
      public function ResourceUseCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:String = null;
         if(this._ressourceType)
         {
            _loc1_ = getResourceTextID(this._ressourceType);
            return [_loc1_];
         }
         return super.getConditionTextParams();
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this._ressourceType]);
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_DonateResources;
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
                  this._ressourceType = _loc2_[1];
            }
         }
      }
   }
}

