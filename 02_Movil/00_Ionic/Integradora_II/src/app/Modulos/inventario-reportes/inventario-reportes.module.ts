import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

import { IonicModule } from '@ionic/angular';

import { InventarioReportesPageRoutingModule } from './inventario-reportes-routing.module';

import { InventarioReportesPage } from './inventario-reportes.page';
import { SidebarComponent } from '../../components/sidebar/sidebar.component';
import { HeaderComponent } from '../../components/header/header.component';

@NgModule({
  imports: [
    CommonModule,
    FormsModule,
    IonicModule,
    InventarioReportesPageRoutingModule,
    SidebarComponent,
    HeaderComponent 
  ],
  declarations: [InventarioReportesPage]
})
export class InventarioReportesPageModule {}
