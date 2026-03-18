import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { IonicModule } from '@ionic/angular';
import { Router, RouterModule } from '@angular/router'; // Necesario para navegar al cerrar sesión
import { AuthService } from '../../home/login.service'; // Ajusta la ruta a tu servicio de login

@Component({
  selector: 'app-sidebar',
  templateUrl: './sidebar.component.html',
  styleUrls: ['./sidebar.component.scss'],
  standalone: true, // Esto corrige los errores NG8001
  imports: [IonicModule, CommonModule, RouterModule], // Esto permite usar ion-label, ion-item, etc.
})
export class SidebarComponent implements OnInit {
  constructor(
    private authService: AuthService,
    private router: Router,
  ) {}

  ngOnInit() {}

  // 1. ESTA ES LA FUNCIÓN QUE TE FALTABA (Corrige el error TS2339)
  cerrarSesion() {
    this.authService.cerrarSesion(); // Borra el LocalStorage
    this.router.navigate(['/home']); // Te manda de vuelta al login

    // Opcional: Cerrar el menú automáticamente al hacer click
    const menu = document.querySelector('ion-menu');
    if (menu) {
      menu.close();
    }
  }
}
