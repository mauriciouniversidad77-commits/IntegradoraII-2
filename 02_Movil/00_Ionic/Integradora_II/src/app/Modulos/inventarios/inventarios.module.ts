import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

import { IonicModule } from '@ionic/angular';

import { InventariosPageRoutingModule } from './inventarios-routing.module';

import { InventariosPage } from './inventarios.page';
import { SidebarComponent } from '../../components/sidebar/sidebar.component';
import { HeaderComponent } from '../../components/header/header.component';

@NgModule({
  imports: [
    CommonModule,
    FormsModule,
    IonicModule,
    InventariosPageRoutingModule,
    SidebarComponent,
    HeaderComponent 
  ],
  declarations: [InventariosPage]
})
export class InventariosPageModule {}
