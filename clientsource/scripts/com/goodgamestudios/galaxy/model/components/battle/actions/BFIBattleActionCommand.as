package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.model.components.battle.vo.BattleActionFireVO;
   
   public class BFIBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BFIBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         if(param1 is Array)
         {
            this.parseBattleActionFireList(param1 as Array);
         }
         else
         {
            this.parseBFI(param1);
         }
      }
      
      private function parseBattleActionFireList(param1:Array) : void
      {
         var _loc2_:Object = null;
         for each(_loc2_ in param1)
         {
            this.parseBFI(_loc2_);
         }
      }
      
      private function parseBFI(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:BattleActionFireVO = new BattleActionFireVO();
         _loc2_.attackerID = param1.OID;
         _loc2_.targetID = param1.TID;
         _loc2_.reflected = param1.R;
         _loc2_.ammoBaseId = param1.ABI;
         battleModel.fireList.push(_loc2_);
      }
   }
}

