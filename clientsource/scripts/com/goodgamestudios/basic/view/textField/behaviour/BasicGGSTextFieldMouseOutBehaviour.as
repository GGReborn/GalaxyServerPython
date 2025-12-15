package com.goodgamestudios.basic.view.textField.behaviour
{
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.textfield.textfield.behaviour.IGGSTextFieldBehaviour;
   
   public class BasicGGSTextFieldMouseOutBehaviour implements IGGSTextFieldBehaviour
   {
      
      public function BasicGGSTextFieldMouseOutBehaviour()
      {
         super();
      }
      
      public function execute(param1:Object = null) : void
      {
         if(BasicLayoutManager.getInstance().customCursor != null)
         {
            BasicLayoutManager.getInstance().customCursor.isEnabled = true;
         }
      }
   }
}

