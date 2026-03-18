import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';

@Injectable({
  providedIn: 'root',
})
export class ReservacionesService {
  private API_URL = '/api/reservaciones';
  
  constructor(private http: HttpClient) {}

  getAll() {
    return this.http.get<any[]>(`${this.API_URL}/getAll`);
  }

  crear(datos: any) {
    return this.http.post(`${this.API_URL}/crear`, datos);
  }

  cancelar(idReserva: number) {
    return this.http.put(`${this.API_URL}/cancelar/${idReserva}`, {});
  }
}