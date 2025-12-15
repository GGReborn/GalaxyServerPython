package com.goodgamestudios.galaxy.view.dialogs.alliance.properties
{
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerInfoVO;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   
   public class GalaxyAllianceInviteMemberDialogProperties extends GalaxyStandardYesNoDialogProperties
   {
      
      public var ownerInfo:OwnerInfoVO;
      
      public var inviteName:String;
      
      public function GalaxyAllianceInviteMemberDialogProperties(param1:String, param2:String, param3:String)
      {
         super(param1,param2);
         this.inviteName = param3;
      }
   }
}

