import { Component } from '@angular/core';

@Component({
  selector: 'app-example',
  template: `
    <div>
      <h2>Exemplo de Componente</h2>
      <p>{{ message }}</p>
      <button (click)="updateMessage()">Atualizar Mensagem</button>
    </div>
  `,
  styles: [`
    div {
      padding: 20px;
      border: 1px solid #ccc;
      margin: 10px 0;
    }
    
    h2 {
      color: #333;
    }
    
    button {
      padding: 8px 16px;
      background-color: #007bff;
      color: white;
      border: none;
      cursor: pointer;
    }
  `]
})
export class ExampleComponent {
  message: string = 'Esta é uma mensagem inicial do componente.';

  updateMessage() {
    this.message = 'A mensagem foi atualizada!';
  }
}