import { NgModule } from '@angular/core';
import { Routes, RouterModule } from '@angular/router';

import { InventarioReportesPage } from './inventario-reportes.page';

const routes: Routes = [
  {
    path: '',
    component: InventarioReportesPage
  }
];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule],
})
export class InventarioReportesPageRoutingModule {}
