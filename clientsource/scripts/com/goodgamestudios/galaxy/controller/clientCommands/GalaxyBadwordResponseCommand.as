package com.goodgamestudios.galaxy.controller.clientCommands
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   
   public class GalaxyBadwordResponseCommand extends SimpleCommand
   {
      
      public function GalaxyBadwordResponseCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc2_:Array = param1[0] as Array;
         if(_loc2_.length > 0)
         {
            _loc3_ = com.adobe.serialization.json.JSON.decode(_loc2_.shift());
            _loc4_ = _loc3_.BW as Array;
            _loc5_ = [];
            for each(_loc6_ in _loc4_)
            {
               _loc6_ = _loc6_.charAt(0).toUpperCase() + _loc6_.slice(1);
               _loc5_.push(_loc6_);
            }
            _loc7_ = _loc5_.join(" ");
            GalaxyLayoutManager.getInstance().showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_BADWORD,null,GenericTextIds.BUTTON_OKAY,[_loc7_]));
         }
      }
   }
}

