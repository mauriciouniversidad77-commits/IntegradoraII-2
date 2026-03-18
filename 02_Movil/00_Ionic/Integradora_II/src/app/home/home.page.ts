import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { AuthService } from '././login.service';

@Component({
  selector: 'app-home',
  templateUrl: 'home.page.html',
  styleUrls: ['home.page.scss'],
  standalone: false,
})
export class HomePage {
  matricula = '';
  password = '';
  error = '';

  constructor(
    private authService: AuthService,
    private router: Router,
  ) {}

  iniciarSesion() {
    this.error = '';

    if (!this.matricula || !this.password) {
      this.error = 'Por favor completa todos los campos.';
      return;
    }

    // ✅ Nombres de campo correctos
    this.authService
      .login({
        matricula: this.matricula,
        contrasenia: this.password,
      })
      .subscribe({
        next: (res) => {
          if (res.error) {
            this.error = res.error; // "Credenciales inválidas..."
          } else {
            this.authService.guardarSesion(res);
            this.router.navigate(['/dashboard']);
          }
        },
        error: (err) => {
          console.error(err);
          console.log('STATUS:', err.status);
          console.log('URL:', err.url);
          console.log('MENSAJE:', err.message);
          console.log('ERROR COMPLETO:', err);
          this.error = `Error ${err.status}: ${err.message}`;
        },
      });
  }
}
