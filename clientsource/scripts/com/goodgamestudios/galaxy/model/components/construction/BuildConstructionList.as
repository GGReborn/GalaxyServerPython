package com.goodgamestudios.galaxy.model.components.construction
{
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class BuildConstructionList extends ConstructionList
   {
      
      public var changeConstructionListSignal:NoneValueSignal = new NoneValueSignal();
      
      public var openListSignal:NoneValueSignal = new NoneValueSignal();
      
      public function BuildConstructionList()
      {
         super();
      }
      
      public function parse_SCL(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         parseList(param1.OIDL);
         this.changeConstructionListSignal.signal();
         if(!hasFreeSlots)
         {
            this.openListSignal.signal();
         }
      }
   }
}

