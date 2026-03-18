import { NgModule } from '@angular/core';
import { PreloadAllModules, RouterModule, Routes } from '@angular/router';

const routes: Routes = [
  {
    path: 'home',
    loadChildren: () => import('./home/home.module').then( m => m.HomePageModule)
  },
  {
    path: '',
    redirectTo: 'home',
    pathMatch: 'full'
  },

  {
    path: 'dashboard',
    loadChildren: () => import('./Modulos/dashboard/dashboard.module').then( m => m.DashboardPageModule)
  },
  {
    path: 'inventarios',
    loadChildren: () => import('./Modulos/inventarios/inventarios.module').then( m => m.InventariosPageModule)
  },
  {
    path: 'inventario-reportes',
    loadChildren: () => import('./Modulos/inventario-reportes/inventario-reportes.module').then( m => m.InventarioReportesPageModule)
  },
  {
    path: 'reservaciones',
    loadChildren: () => import('./Modulos/reservaciones/reservaciones.module').then( m => m.ReservacionesPageModule)
  },
  {
    path: 'reportes',
    loadChildren: () => import('./Modulos/reportes/reportes.module').then( m => m.ReportesPageModule)
  },
  {
    path: 'salones',
    loadChildren: () => import('./Modulos/salones/salones.module').then( m => m.SalonesPageModule)
  },
  {
    path: 'prestamos',
    loadChildren: () => import('./Modulos/prestamos/prestamos.module').then( m => m.PrestamosPageModule)
  },
];

@NgModule({
  imports: [
    RouterModule.forRoot(routes, { preloadingStrategy: PreloadAllModules })
  ],
  exports: [RouterModule]
})
export class AppRoutingModule { }
