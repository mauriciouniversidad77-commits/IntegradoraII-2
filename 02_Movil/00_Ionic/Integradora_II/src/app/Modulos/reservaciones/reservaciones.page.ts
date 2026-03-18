import { Component, OnInit, ChangeDetectorRef } from '@angular/core';
import { ReservacionesService } from './reservaciones.service';
import { AlertController, NavController } from '@ionic/angular'; // <-- Importamos NavController

@Component({
  standalone: false,
  selector: 'app-reservaciones',
  templateUrl: './reservaciones.page.html',
  styleUrls: ['./reservaciones.page.scss'],
})
export class ReservacionesPage implements OnInit {

  reservaciones: any[] = [];
  
  totalReservas: number = 0;
  pendientes: number = 0;
  activas: number = 0;

  isModalOpen: boolean = false;
  nuevaReserva = { matricula: '', edificio: '', salon: '', fecha: '' };

  // <-- Agregamos navCtrl aquí para que deje de marcar el error
  constructor(
    private reservacionesService: ReservacionesService,
    private alertController: AlertController,
    private navCtrl: NavController, 
    private cdr: ChangeDetectorRef 
  ) {}

  ngOnInit() {
    this.cargarDatos();
  }

  cargarDatos() {
    // Datos de prueba
    this.reservaciones = [
      { id: 1, matricula: '2024ADM01', edificio: 'Edificio D', salon: 'Aula A-101', fecha: '2026-02-12 10:00:00', estatus: 'PENDIENTE' },
      { id: 2, matricula: '2024COR02', edificio: 'Edificio E', salon: 'Aula B-201', fecha: '2026-02-13 08:30:00', estatus: 'ACTIVO' }
    ];
    this.calcularTotales();
  }

  calcularTotales() {
    this.totalReservas = this.reservaciones.length;
    this.pendientes = this.reservaciones.filter(r => r.estatus === 'PENDIENTE').length;
    this.activas = this.reservaciones.filter(r => r.estatus === 'ACTIVO').length;
  }

  abrirModal() {
    this.isModalOpen = true;
  }

  cerrarModal() {
    this.isModalOpen = false;
    this.nuevaReserva = { matricula: '', edificio: '', salon: '', fecha: '' };
  }

  guardarReserva() {
    if (this.nuevaReserva.matricula && this.nuevaReserva.salon) {
      this.reservaciones.unshift({
        id: new Date().getTime(),
        matricula: this.nuevaReserva.matricula,
        edificio: this.nuevaReserva.edificio || 'Edificio D',
        salon: this.nuevaReserva.salon,
        fecha: this.nuevaReserva.fecha || '2026-03-01 10:00:00',
        estatus: 'PENDIENTE'
      });
      this.calcularTotales();
      this.cerrarModal();
    }
  }

  async cancelarReserva(id: number) {
    const alert = await this.alertController.create({
      header: '¿Cancelar reserva?',
      message: 'Esta acción cambiará el estatus a cancelado.',
      buttons: [
        { text: 'No, mantener', role: 'cancel' },
        {
          text: 'Sí, cancelar',
          role: 'destructive',
          handler: () => {
            // Método infalible para que Angular repinte la pantalla: Recreamos el arreglo
            this.reservaciones = this.reservaciones.map(reserva => {
              if (reserva.id === id) {
                // Copiamos la reserva pero le forzamos el nuevo estatus
                return { ...reserva, estatus: 'CANCELADO' }; 
              }
              return reserva;
            });
            
            this.calcularTotales(); 
            this.cdr.detectChanges(); // Forzamos la vista
          }
        }
      ]
    });
    await alert.present();
  }

  // --- FUNCIÓN DE CERRAR SESIÓN ---
  cerrarSesion() {
    console.log("Cerrando sesión...");
    this.navCtrl.navigateRoot('/home'); 
  }

  getBadgeColor(estatus: string) {
    switch(estatus) {
      case 'PENDIENTE': return 'warning';
      case 'ACTIVO': return 'success';
      case 'CANCELADO': return 'danger'; // Color rojo
      case 'RECHAZADO': return 'danger';
      case 'FINALIZADO': return 'tertiary';
      default: return 'primary';
    }
  }
}