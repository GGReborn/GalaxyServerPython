package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class BattleAttackCondition extends AbstractCondition
   {
      
      private var simpleAttack:Boolean;
      
      private var enemyType:String;
      
      private var level:String;
      
      private var operatorLevel:String;
      
      private var multipleAttackWaves:Boolean;
      
      public function BattleAttackCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         return [int(this.level) + GalaxyModel.userData.userLevel];
      }
      
      override public function getConditionTextID() : String
      {
         var _loc1_:String = "";
         var _loc2_:String = "";
         if(this.simpleAttack)
         {
            return createTextIDbyParams([]);
         }
         _loc1_ = this.enemyType ? "_" + this.enemyType.toLowerCase() : ("" + this.operatorLevel ? "_" + this.operatorLevel.toLowerCase() : "");
         _loc2_ = createTextIDbyParams([this.enemyType,this.operatorLevel,this.level]);
         return _loc2_ + _loc1_;
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_Battle;
      }
      
      override public function parseCondition(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:Boolean = false;
         super.parseCondition(param1);
         if(param1.length == 0)
         {
            this.simpleAttack = true;
         }
         else
         {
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
                     this.level = _loc3_[1];
                     break;
                  case TARGET_D:
                     _loc4_ = _loc3_[1];
                     break;
                  case TARGET_E:
                     _loc5_ = String(_loc3_[1]).toLowerCase() == "true" ? true : false;
                     break;
                  case TARGET_F:
                     this.multipleAttackWaves = String(_loc3_[1]).toLowerCase() == "true" ? true : false;
               }
            }
         }
      }
   }
}

