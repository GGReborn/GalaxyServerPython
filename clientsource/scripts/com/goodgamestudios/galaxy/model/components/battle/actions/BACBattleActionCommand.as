package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionFireVO;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionHpVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   
   public class BACBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BACBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!param1)
         {
            return;
         }
         battleModel.workOffOldLists();
         for(_loc2_ in param1)
         {
            battleModel.executeActionCommand(_loc2_.toLowerCase(),param1[_loc2_]);
         }
         this.mapObjectToTarget();
         this.notifyUnmappedHpChanges();
         _loc3_ = int(battleModel.fireList.length);
         _loc4_ = Math.min(int(1000 / GalaxyLayoutManager.getInstance().backgroundComponent.disp.stage.frameRate),GalaxyBattleData.MAX_BATTLE_ACTION_UPDATE_DELAY);
         battleModel.actionsPerFrame = Math.max(3,Math.ceil(_loc3_ / _loc4_));
         battleModel.updateInterval = GalaxyBattleData.MAX_BATTLE_ACTION_UPDATE_DELAY;
      }
      
      private function mapObjectToTarget() : void
      {
         var _loc3_:BattleActionFireVO = null;
         var _loc4_:BattleActionHpVO = null;
         var _loc1_:Vector.<BattleActionFireVO> = battleModel.fireList;
         var _loc2_:Vector.<BattleActionHpVO> = battleModel.hpChangeList;
         for each(_loc3_ in _loc1_)
         {
            for each(_loc4_ in _loc2_)
            {
               if(_loc3_.targetID == _loc4_.objectID)
               {
                  _loc4_.mapped = true;
                  _loc3_.effectedTargetBattleActionHpVO = _loc4_;
               }
            }
         }
      }
      
      private function notifyUnmappedHpChanges() : void
      {
         var _loc1_:BattleActionHpVO = null;
         for each(_loc1_ in battleModel.hpChangeList)
         {
            if(!_loc1_.mapped)
            {
               GalaxyModel.battleData.hpInstantSignal.signal(_loc1_);
            }
         }
      }
   }
}

