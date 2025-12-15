package com.goodgamestudios.galaxy.controller.commandVO.constructionlist
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SMoveConstructionItemVO extends BasicCommandVO
   {
      
      public var OID:int;
      
      public var NS:int;
      
      public function C2SMoveConstructionItemVO(param1:int, param2:int)
      {
         super();
         this.OID = param1;
         this.NS = param2;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_MOVE_CONSTRUCTION_ITEM;
      }
   }
}

