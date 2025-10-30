import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';

import { ExampleComponent } from './angular-component';
import { ExampleService } from './angular-service';

@NgModule({
  declarations: [
    ExampleComponent
  ],
  imports: [
    BrowserModule,
    CommonModule
  ],
  providers: [
    ExampleService
  ],
  bootstrap: [ExampleComponent]
})
export class ExampleModule { }