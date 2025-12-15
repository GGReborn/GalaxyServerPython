package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionHpVO;
   
   public class BHPBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BHPBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         if(param1 is Array)
         {
            this.parseBattleActionHpList(param1 as Array);
         }
         else
         {
            this.parseBHP(param1);
         }
      }
      
      private function parseBattleActionHpList(param1:Array) : void
      {
         var _loc3_:BattleActionHpVO = null;
         var _loc4_:Vector.<BattleActionHpVO> = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         for each(_loc5_ in param1)
         {
            _loc3_ = this.parseBHP(_loc5_);
            if(_loc2_[_loc3_.objectID])
            {
               _loc4_ = _loc2_[_loc3_.objectID];
            }
            else
            {
               _loc4_ = new Vector.<BattleActionHpVO>();
               _loc2_[_loc3_.objectID] = _loc4_;
            }
            _loc4_.push(_loc3_);
         }
         for each(_loc4_ in _loc2_)
         {
            _loc6_ = int.MAX_VALUE;
            for each(_loc3_ in _loc4_)
            {
               _loc6_ = Math.min(_loc6_,_loc3_.hp);
            }
            _loc3_.hp = _loc6_;
            battleModel.hpChangeList.push(_loc3_);
         }
      }
      
      public function parseBHP(param1:Object, param2:Boolean = true) : BattleActionHpVO
      {
         if(!param1)
         {
            return null;
         }
         var _loc3_:BattleActionHpVO = new BattleActionHpVO();
         _loc3_.objectID = param1.OID;
         _loc3_.hp = param1.HP;
         _loc3_.mhp = param1.MHP;
         if(param2)
         {
            battleModel.hpChangeList.push(_loc3_);
         }
         return _loc3_;
      }
   }
}

