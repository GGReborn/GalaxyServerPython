package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.shared.BuffType;
   
   public class BuffComposite extends GalaxyComposite
   {
      
      public static const TYPE:String = "BUFFCOMPOSITE";
      
      public function BuffComposite()
      {
         super();
         type = TYPE;
      }
      
      override public function add(param1:AComponent) : void
      {
         var _loc3_:AComponent = null;
         var _loc2_:BuffComponent = param1 as BuffComponent;
         for each(_loc3_ in aChildren)
         {
            if(_loc3_ is BuffComponent && (_loc3_ as BuffComponent).buffType == _loc2_.buffType)
            {
               this.safeRemove(_loc3_);
            }
         }
         super.add(_loc2_);
         parentNode.observerManager.subscripe(_loc2_);
         this.onChangeBuff(_loc2_);
         _loc2_.buffChangeSignal.add(this.onChangeBuff);
      }
      
      override protected function safeRemove(param1:AComponent) : void
      {
         parentNode.observerManager.unsubscripe(param1);
         if(param1.getComposite())
         {
            param1.remove(param1);
         }
         else
         {
            param1.removeParentRef();
            if(param1 is BuffComponent)
            {
               (param1 as BuffComponent).buffChangeSignal.remove(this.onChangeBuff);
            }
         }
      }
      
      private function onChangeBuff(param1:BuffComponent) : void
      {
         if(param1.buffComplete)
         {
            this.safeRemove(param1);
         }
         else
         {
            switch(param1.buffType)
            {
               case BuffType.UNDEFINED:
            }
         }
      }
   }
}

