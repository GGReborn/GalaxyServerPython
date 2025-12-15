package com.goodgamestudios.galaxy.controller.clientCommands.connection
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.commands.BasicCommand;
   import com.goodgamestudios.basic.event.SmartfoxEvent;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.utils.DictionaryUtil;
   
   public class GalaxyExtensionResponseCommand extends SimpleCommand
   {
      
      public function GalaxyExtensionResponseCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc4_:BasicCommand = null;
         var _loc2_:SmartfoxEvent = param1 as SmartfoxEvent;
         var _loc3_:int = int(_loc2_.params.shift());
         if(DictionaryUtil.containsKey(BasicController.commandDict,_loc2_.cmdId))
         {
            _loc4_ = BasicController.commandDict[_loc2_.cmdId];
            _loc4_.executeCommand(_loc3_,_loc2_.params);
            BasicController.getInstance().serverMessageArrived(_loc2_.cmdId);
         }
      }
   }
}

