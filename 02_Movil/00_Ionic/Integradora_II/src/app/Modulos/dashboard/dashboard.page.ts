import { Component, OnInit } from '@angular/core';
import { DashboardService } from './dashboard.service';

@Component({
  selector: 'app-dashboard',
  templateUrl: './dashboard.page.html',
  styleUrls: ['./dashboard.page.scss'],
  standalone: false,
})
export class DashboardPage implements OnInit {
  metricas: any[] = [];
  accesos: any[] = [];
  actividades: any[] = [];

  // Variables para el Modal
  isModalOpen = false;
  actividadSeleccionada: any = {};

  constructor(private dashboardService: DashboardService) {}

  ngOnInit() {
    this.accesos = this.dashboardService.obtenerAccesos();
    this.cargarDashboard();
  }

  cargarDashboard() {
    this.dashboardService.obtenerResumen().subscribe({
      next: (data) => {
        // Llenamos las tarjetas de 2 en 2 con los datos reales de Java
        this.metricas = [
          {
            titulo: 'Inventario total',
            valor: data.totalMobiliario,
            icono: 'cube-outline',
            colorClass: 'text-success',
          },
          {
            titulo: 'Reservaciones Activas',
            valor: data.activas,
            icono: 'calendar-outline',
            colorClass: 'text-purple',
          },
          {
            titulo: 'Reportes Generados',
            valor: data.reporteSemanal,
            icono: 'document-text-outline',
            colorClass: 'text-orange',
          },
          {
            titulo: 'Usuarios',
            valor: data.totalUsuarios,
            icono: 'people-outline',
            colorClass: 'text-primary',
          },
        ];

        // Procesamos la actividad reciente
        this.actividades = data.actividades.map((act: any) => ({
          ...act,
          tiempoTranscurrido: this.calcularTiempo(act.fechaActividad),
        }));
      },
      error: (err) => {
        console.error('Error al conectar con Java:', err);
        // Valores por defecto si el servidor está apagado
        this.metricas = [
          {
            titulo: 'Inventario total',
            valor: '-',
            icono: 'cube-outline',
            colorClass: 'text-success',
          },
          {
            titulo: 'Reservaciones Activas',
            valor: '-',
            icono: 'calendar-outline',
            colorClass: 'text-purple',
          },
          {
            titulo: 'Reportes Generados',
            valor: '-',
            icono: 'document-text-outline',
            colorClass: 'text-orange',
          },
          {
            titulo: 'Usuarios',
            valor: '-',
            icono: 'people-outline',
            colorClass: 'text-primary',
          },
        ];
      },
    });
  }

  calcularTiempo(fechaSQL: string): string {
    if (!fechaSQL) return '';
    const fechaEvento = new Date(fechaSQL.replace(' ', 'T'));
    const ahora = new Date();

    const diferenciaSegundos = Math.floor(
      (ahora.getTime() - fechaEvento.getTime()) / 1000,
    );
    const minutos = Math.floor(diferenciaSegundos / 60);
    const horas = Math.floor(minutos / 60);
    const dias = Math.floor(horas / 24);

    if (minutos < 1) return 'Hace un momento';
    if (minutos < 60) return `Hace ${minutos} min`;
    if (horas < 24) return `Hace ${horas} hora${horas > 1 ? 's' : ''}`;
    return `Hace ${dias} día${dias > 1 ? 's' : ''}`;
  }

  abrirModal(actividad: any) {
    this.actividadSeleccionada = {
      titulo: actividad.titulo,
      descripcion: actividad.descripcion,
      fecha: actividad.fechaActividad,
      autor:
        actividad.autor && actividad.autor !== 'null'
          ? actividad.autor
          : 'Sistema',
    };
    this.isModalOpen = true;
  }

  cerrarModal() {
    this.isModalOpen = false;
  }
}
