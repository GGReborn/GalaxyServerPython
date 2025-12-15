package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_Quest;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class BattleDefeatCondition extends AbstractCondition
   {
      
      private var enemyType:String;
      
      private var level:String;
      
      private var operatorLevel:String;
      
      private var factionType:String;
      
      public function BattleDefeatCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         _loc1_ = this.operatorLevel == Constants_Quest.FIXED_LEVEL || Boolean(Constants_Quest.FIXED_LEVEL_ABOVE) ? int(parseInt(this.level)) : int(parseInt(this.level) + GalaxyModel.userData.userLevel);
         _loc2_.push(_loc1_);
         if(this.factionType)
         {
            _loc2_.push(getFactionTextId(this.factionType));
         }
         return _loc2_;
      }
      
      override public function getConditionTextID() : String
      {
         var _loc1_:String = null;
         _loc1_ = this.enemyType ? "_" + this.enemyType.toLowerCase() : "";
         _loc1_ += this.operatorLevel ? "_" + this.operatorLevel.toLowerCase() : "";
         var _loc2_:String = createTextIDbyParams([this.enemyType,this.operatorLevel,this.level,this.factionType]);
         return _loc2_ + _loc1_;
      }
      
      override public function parseCondition(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         super.parseCondition(param1);
         while(param1.length > 0)
         {
            _loc3_ = getNextKeyValuePair(param1);
            _loc2_ = _loc3_[0] as String;
            switch(_loc2_)
            {
               case TARGET_A:
                  this.enemyType = _loc3_[1];
                  break;
               case TARGET_B:
                  this.operatorLevel = _loc3_[1];
                  break;
               case TARGET_C:
                  this.level = String(_loc3_[1]);
                  break;
               case TARGET_D:
                  this.factionType = String(_loc3_[1]);
            }
         }
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_Battle;
      }
   }
}

