import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root',
})
export class DashboardService {
  private apiUrl = './api/dashboard/resumen';

  constructor(private http: HttpClient) {}

  obtenerResumen(): Observable<any> {
    return this.http.get(this.apiUrl);
  }

  // Los accesos rápidos se quedan estáticos porque son solo menús
  obtenerAccesos() {
    return [
      {
        nombre: 'Inventario',
        link: '/inventarios',
        icono: 'cube',
        bgClass: 'bg-success-light',
        colorClass: 'text-success',
      },
      {
        nombre: 'Reservaciones',
        link: '/reservaciones',
        icono: 'calendar',
        bgClass: 'bg-purple-light',
        colorClass: 'text-purple',
      },
      {
        nombre: 'Reportes',
        link: '/reportes',
        icono: 'document-text',
        bgClass: 'bg-orange-light',
        colorClass: 'text-orange',
      },
      {
        nombre: 'Salones',
        link: '/salones',
        icono: 'business',
        bgClass: 'bg-pink-light',
        colorClass: 'text-pink',
      },
    ];
  }
}
