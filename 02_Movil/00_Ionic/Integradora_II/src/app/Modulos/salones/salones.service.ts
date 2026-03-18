import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Salones } from 'src/app/Modelos/salones.model';

@Injectable({
  providedIn: 'root',
})

export class SalonesService {
  private API_URL = '/api/salones';
  constructor(private http: HttpClient) {}

  getAll() {
    return this.http.get<Salones[]>(`${this.API_URL}/getAll`);
  }

  getDetalle(idSalon: number) {
    return this.http.get<any[]>(`${this.API_URL}/detalle/${idSalon}`);
  }
}
