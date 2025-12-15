package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.utils.DictionaryUtil;
   
   public class UBUBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function UBUBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this.updateUnit(param1);
      }
      
      private function updateUnit(param1:Object) : void
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:MovementComponent = null;
         var _loc2_:int = int(param1.OID);
         if(DictionaryUtil.containsKey(battleModel.unitsInFight,_loc2_))
         {
            _loc3_ = battleModel.unitsInFight[_loc2_] as GalaxyWorldObjectVO;
            _loc4_ = _loc3_.getComponent(MovementComponent.TYPE) as MovementComponent;
            _loc4_.x = param1.X;
            _loc4_.y = param1.Y;
            _loc3_.updateValues(param1);
         }
      }
   }
}

