package com.goodgamestudios.galaxy.controller.clientCommands.battlereport
{
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.GalaxyAttackerBattleReportDialog;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.GalaxyDefenderBattleReportDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyBattleReportDialogProperties;
   
   public class GalaxyShowBattleReportCommand extends SimpleCommand
   {
      
      public function GalaxyShowBattleReportCommand(param1:Boolean = false)
      {
         super(param1);
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc5_:String = null;
         super.execute(param1);
         var _loc2_:GalaxyBattleLogData = param1[0] as GalaxyBattleLogData;
         var _loc3_:Boolean = Boolean(param1[1]);
         var _loc4_:* = _loc2_.attackerID == GalaxyModel.userData.playerID;
         if(_loc4_)
         {
            _loc5_ = GalaxyAttackerBattleReportDialog.NAME;
         }
         else
         {
            _loc5_ = GalaxyDefenderBattleReportDialog.NAME;
         }
         if(_loc3_)
         {
            GalaxyLayoutManager.getInstance().showDialog(_loc5_,new GalaxyBattleReportDialogProperties(_loc2_));
         }
         else
         {
            GalaxyDialogHandler.getInstance().registerDialogs(_loc5_,new GalaxyBattleReportDialogProperties(_loc2_));
         }
      }
   }
}

