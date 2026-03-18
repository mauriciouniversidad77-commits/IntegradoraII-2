import { Component, OnInit } from '@angular/core';
import { SalonesService } from './salones.service';
import { Salones } from 'src/app/Modelos/salones.model';

@Component({
  standalone: false,
  selector: 'app-salones',
  templateUrl: './salones.page.html',
  styleUrls: ['./salones.page.scss'],
})
export class SalonesPage implements OnInit {

  salones: Salones[] = [];
  salonesActivos: number = 0;
  salonesInactivos: number = 0;

  // Variables para el modal
  isModalOpen: boolean = false;
  salonSeleccionado: Salones | null = null;
  detalleSalon: any[] = []; 
  totales = { general: 0, disponible: 0, enUso: 0 };

  constructor(private salonesService: SalonesService) {}

  ngOnInit() {
    this.salonesService.getAll().subscribe({
      next: (data) => {
        this.salones = data;
        console.log(this.salones);
        this.salonesActivos = this.salones.filter(s => s.estatus === 'Activo').length;
        this.salonesInactivos = this.salones.filter(s => s.estatus === 'Inactivo').length;
      },
      error: (err) => console.error('Error al cargar salones', err)
    });
  }

  abrirModal(salon: Salones) {
    this.salonSeleccionado = salon;
    this.isModalOpen = true;

    // Llamada al backend para detalle
    this.salonesService.getDetalle(salon.idSalon).subscribe({
      next: (data) => {
        this.detalleSalon = data;
console.log(this.detalleSalon);
        // Calcula totales
        this.totales.general = data.reduce((sum, item) => sum + (item.totalMobiliario || 0), 0);
        this.totales.disponible = data.reduce((sum, item) => sum + (item.disponibles || 0), 0);
        this.totales.enUso = data.reduce((sum, item) => sum + (item.enUso || 0), 0);
      },
      error: (err) => console.error('Error al cargar detalle', err)
    });
  }

  cerrarModal() {
    this.isModalOpen = false;
    this.salonSeleccionado = null;
    this.detalleSalon = [];
    this.totales = { general: 0, disponible: 0, enUso: 0 };
  }
}
