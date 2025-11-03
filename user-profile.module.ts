// Example module file showing how to import and use the UserProfileComponent

import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { UserProfileComponent } from './user-profile.component';
import { UserDemoComponent } from './user-profile-demo';

@NgModule({
  declarations: [
    UserProfileComponent,
    UserDemoComponent
  ],
  imports: [
    BrowserModule
  ],
  providers: [],
  bootstrap: [UserDemoComponent]
})
export class UserProfileModule { }