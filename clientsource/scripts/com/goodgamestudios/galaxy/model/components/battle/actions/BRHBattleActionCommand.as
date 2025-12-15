package com.goodgamestudios.galaxy.model.components.battle.actions
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleData;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class BRHBattleActionCommand extends BasicBattleActionCommand
   {
      
      public function BRHBattleActionCommand(param1:GalaxyBattleData)
      {
         super(param1);
      }
      
      override public function parseData(param1:Object) : void
      {
         var _loc4_:GalaxyInteractiveFloorObject = null;
         var _loc5_:GalaxyWorldObjectVO = null;
         if(!param1 || !param1.ID)
         {
            return;
         }
         var _loc2_:Number = Number(param1.A);
         battleModel.battleHonorChanged.signal(_loc2_);
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         var _loc3_:int = int(param1.ID);
         if(battleModel.isPlayerAttacker)
         {
            _loc4_ = GalaxyLayoutManager.getInstance().isoScreen.isoWorld.objectCollection.getObjectByGroupAndId(GalaxyWorldObjectCreator.GROUP_BUILDING,_loc3_) as GalaxyInteractiveFloorObject;
            if(!_loc4_)
            {
               return;
            }
            _loc5_ = _loc4_.getVisualVO() as GalaxyWorldObjectVO;
            if(!_loc5_)
            {
               return;
            }
            if(_loc5_.name == GalaxyWorldObjectCreator.NAME_HQ)
            {
               return;
            }
         }
         battleModel.battleHonoredItemDestroyed.signal(_loc3_);
      }
   }
}

