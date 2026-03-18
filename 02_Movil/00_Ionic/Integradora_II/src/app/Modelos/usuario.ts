export interface LoginRequest {
  matricula: string;
  contrasenia: string;
}

export interface LoginResponse {
  id_usuario?: number;
  matricula?: string;
  id_rol?: string;
  id_turno?: string;
  nombre?: string;
  apellido_paterno?: string;
  apellido_materno?: string;
  nombreUsuario?: string;
  contrasenia?: string;
  error?: string;
}
