package com.goodgamestudios.isocore.signal.isoobject
{
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.signal.GoodgameSignal;
   
   public class IsoObjectSignal extends GoodgameSignal
   {
      
      public function IsoObjectSignal()
      {
         super(IsoObject);
      }
      
      public function signal(param1:IsoObject) : void
      {
         super.dispatch(param1);
      }
   }
}

