import { ComponentFixture, TestBed } from '@angular/core/testing';
import { InventarioReportesPage } from './inventario-reportes.page';

describe('InventarioReportesPage', () => {
  let component: InventarioReportesPage;
  let fixture: ComponentFixture<InventarioReportesPage>;

  beforeEach(() => {
    fixture = TestBed.createComponent(InventarioReportesPage);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
