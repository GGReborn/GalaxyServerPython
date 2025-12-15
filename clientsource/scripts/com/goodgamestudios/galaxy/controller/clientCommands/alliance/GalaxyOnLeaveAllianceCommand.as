package com.goodgamestudios.galaxy.controller.clientCommands.alliance
{
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceChangeNameDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceCompensatePremiumForEffectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceCompensateResourcesForEffectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceIncreaseEffectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceInviteMemberDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceMassMailingDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceRessourceDonationDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceUseOwnResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyUseOwnPremiumForResourcesDialog;
   import com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.GalaxyAllianceMenuPanel;
   
   public class GalaxyOnLeaveAllianceCommand extends SimpleCommand
   {
      
      public function GalaxyOnLeaveAllianceCommand(param1:Boolean = false)
      {
         super(param1);
      }
      
      override public function execute(param1:Object = null) : void
      {
         super.execute(param1);
         this.layoutManager.hidePanel(GalaxyAllianceMenuPanel.NAME);
         this.layoutManager.hideDialog(GalaxyAllianceChangeNameDialog);
         this.layoutManager.hideDialog(GalaxyAllianceCompensatePremiumForEffectDialog);
         this.layoutManager.hideDialog(GalaxyAllianceCompensateResourcesForEffectDialog);
         this.layoutManager.hideDialog(GalaxyAllianceIncreaseEffectDialog);
         this.layoutManager.hideDialog(GalaxyAllianceInviteMemberDialog);
         this.layoutManager.hideDialog(GalaxyAllianceMassMailingDialog);
         this.layoutManager.hideDialog(GalaxyAllianceRessourceDonationDialog);
         this.layoutManager.hideDialog(GalaxyAllianceUseOwnResourcesDialog);
         this.layoutManager.hideDialog(GalaxyUseOwnPremiumForResourcesDialog);
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance() as GalaxyLayoutManager;
      }
   }
}

