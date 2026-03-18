import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';
import { LoginRequest, LoginResponse } from '../Modelos/usuario';

@Injectable({ providedIn: 'root' })
export class AuthService {
  constructor(private http: HttpClient) {}

  login(credenciales: LoginRequest): Observable<LoginResponse> {
    const headers = new HttpHeaders({ 'Content-Type': 'application/json' });
    // Agrega la URL completa de tu servidor local
    return this.http.post<LoginResponse>(`/api/usuario/login`, credenciales, {
      headers,
    });
  }

  // Guarda todos los datos del usuario en localStorage
  guardarSesion(usuario: LoginResponse): void {
    localStorage.setItem('id_usuario', String(usuario.id_usuario));
    localStorage.setItem('matricula', usuario.matricula || '');
    localStorage.setItem('id_rol', usuario.id_rol || '');
    localStorage.setItem('id_turno', usuario.id_turno || '');
    localStorage.setItem('nombre', usuario.nombre || '');
    localStorage.setItem('apellido_paterno', usuario.apellido_paterno || '');
    localStorage.setItem('apellido_materno', usuario.apellido_materno || '');
    localStorage.setItem('nombreUsuario', usuario.nombreUsuario || '');
  }

  // Obtener datos guardados
  obtenerSesion(): LoginResponse {
    return {
      id_usuario: Number(localStorage.getItem('id_usuario')),
      matricula: localStorage.getItem('matricula') || '',
      id_rol: localStorage.getItem('id_rol') || '',
      id_turno: localStorage.getItem('id_turno') || '',
      nombre: localStorage.getItem('nombre') || '',
      apellido_paterno: localStorage.getItem('apellido_paterno') || '',
      apellido_materno: localStorage.getItem('apellido_materno') || '',
      nombreUsuario: localStorage.getItem('nombreUsuario') || '',
    };
  }

  // Verificar si hay sesión activa
  estaLogueado(): boolean {
    return !!localStorage.getItem('id_usuario');
  }

  // Cerrar sesión
  cerrarSesion(): void {
    localStorage.clear();
  }
}
