import { Component, OnInit } from '@angular/core';

@Component({
  selector: 'app-reportes',
  templateUrl: './reportes.page.html',
  styleUrls: ['./reportes.page.scss'],
  standalone: false
})
export class ReportesPage implements OnInit {
  pendientes: number = 10;
  solucionados: number = 25;
  bajas: number = 5;
  total: number = 40;

  userName: string = 'Marco';
  userRole: string = 'Administrador';

  listaReportes: any[] = [
    { 
      codigo: 'UTL-102', 
      material: 'Silla Ergonómica', 
      salon: 'B-201', 
      prioridad: 'Alta', 
      estatus: 'Pendiente' 
    },
    { 
      codigo: 'UTL-504', 
      material: 'Mesa de Trabajo', 
      salon: 'A-105', 
      prioridad: 'Critica', 
      estatus: 'Baja Definitiva' 
    },
    { 
      codigo: 'UTL-201', 
      material: 'Proyector Epson', 
      salon: 'C-302', 
      prioridad: 'Media', 
      estatus: 'Solucionado' 
    },
    { 
      codigo: 'UTL-882', 
      material: 'Pintarrón Blanco', 
      salon: 'D-101', 
      prioridad: 'Baja', 
      estatus: 'Pendiente' 
    }
  ];

  constructor() { }

  ngOnInit() { }

  abrirModalNuevo() {
    console.log('Abriendo modal...');
  }

  aplicarFiltros() {
    console.log('Filtrando...');
  }

  limpiarFiltros() {
    console.log('Limpiando filtros...');
  }

  cerrarSesion() {
    localStorage.clear();
    window.location.href = "/";
  }

  mostrarDetalle(reporte: any) {
    console.log('Mostrando detalle de:', reporte.codigo);
  }
}