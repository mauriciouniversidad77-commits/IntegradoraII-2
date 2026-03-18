import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common'; // Asegúrate de importar esto
import { IonicModule } from '@ionic/angular'; // Asegúrate de importar esto

@Component({
  selector: 'app-header',
  templateUrl: './header.component.html',
  styleUrls: ['./header.component.scss'],
  standalone: true, // 1. AGREGA ESTA LÍNEA (Es obligatoria si usas 'imports')
  imports: [IonicModule, CommonModule],
})
export class HeaderComponent implements OnInit {
  constructor() {}

  ngOnInit() {}
}
