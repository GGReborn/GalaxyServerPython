package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class BattleObtainResourceCondition extends AbstractCondition
   {
      
      private var enemyType:String;
      
      private var ressourceType:String;
      
      private var factionType:String;
      
      public function BattleObtainResourceCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc1_:Array = [];
         if(this.ressourceType)
         {
            _loc2_ = getResourceTextID(this.ressourceType);
            _loc1_.push(_loc2_);
         }
         if(this.factionType)
         {
            _loc3_ = getFactionTextId(this.factionType);
            _loc1_.push(_loc3_);
         }
         return _loc1_;
      }
      
      override public function getConditionTextID() : String
      {
         var _loc1_:String = this.enemyType ? "_" + this.enemyType.toLocaleLowerCase() : "";
         var _loc2_:String = createTextIDbyParams([this.enemyType,this.ressourceType,this.factionType]);
         return _loc2_ + _loc1_;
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
                  this.enemyType = _loc2_[1];
                  break;
               case TARGET_B:
                  this.ressourceType = _loc2_[1];
                  break;
               case TARGET_C:
                  this.factionType = _loc2_[1];
            }
         }
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_CaptureResources;
      }
   }
}

