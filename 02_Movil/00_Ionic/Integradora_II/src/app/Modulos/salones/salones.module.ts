import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

import { IonicModule } from '@ionic/angular';

import { SalonesPageRoutingModule } from './salones-routing.module';

import { SalonesPage } from './salones.page';
import { SidebarComponent } from '../../components/sidebar/sidebar.component';
import { HeaderComponent } from '../../components/header/header.component';
@NgModule({
  imports: [
    CommonModule,
    FormsModule,
    IonicModule,
    SalonesPageRoutingModule,
    SidebarComponent,
    HeaderComponent 
  ],
  declarations: [SalonesPage]
})
export class SalonesPageModule {}
