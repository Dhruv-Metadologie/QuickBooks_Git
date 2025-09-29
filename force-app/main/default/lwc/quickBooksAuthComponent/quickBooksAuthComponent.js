import { LightningElement } from 'lwc';

export default class QuickBooksAuthComponent extends LightningElement {
    name = "Text for testing!!!";
    click="Click test button";
    // handleClick(){
    //     console.log('Button Clicked!!!');
    //     this.click = "Test Button Clicked";
    // }

    handleClick() {
        console.log('Button clicked, opening VF page');
        // Opens the Visualforce page in a new tab or window
        window.open('/apex/qboOAuthRedirect', '_blank');
    }
} 