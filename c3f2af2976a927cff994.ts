// Módulo Angular completo com componentes e serviços
import { NgModule, Component } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';
import { Injectable } from '@angular/core';
import { Observable, of } from 'rxjs';

// Interface para dados do usuário
export interface UserData {
  id: number;
  name: string;
  email: string;
}

// Serviço
@Injectable({
  providedIn: 'root'
})
export class ExampleService {
  private users: UserData[] = [
    { id: 1, name: 'João Silva', email: 'joao@example.com' },
    { id: 2, name: 'Maria Souza', email: 'maria@example.com' },
    { id: 3, name: 'Pedro Costa', email: 'pedro@example.com' }
  ];

  constructor() { }

  getUsers(): Observable<UserData[]> {
    return of(this.users);
  }

  getUserById(id: number): Observable<UserData | undefined> {
    const user = this.users.find(u => u.id === id);
    return of(user);
  }

  addUser(user: UserData): void {
    this.users.push(user);
  }

  updateUser(id: number, updatedUser: UserData): Observable<boolean> {
    const index = this.users.findIndex(u => u.id === id);
    if (index !== -1) {
      this.users[index] = updatedUser;
      return of(true);
    }
    return of(false);
  }

  deleteUser(id: number): Observable<boolean> {
    const initialLength = this.users.length;
    this.users = this.users.filter(u => u.id !== id);
    return of(initialLength !== this.users.length);
  }
}

// Componente
@Component({
  selector: 'app-example',
  template: `
    <div>
      <h2>Exemplo de Componente</h2>
      <p>{{ message }}</p>
      <button (click)="updateMessage()">Atualizar Mensagem</button>
      
      <div>
        <h3>Lista de Usuários</h3>
        <ul>
          <li *ngFor="let user of users">
            {{ user.name }} - {{ user.email }}
          </li>
        </ul>
      </div>
    </div>
  `,
  styles: [`
    div {
      padding: 20px;
      border: 1px solid #ccc;
      margin: 10px 0;
    }
    
    h2, h3 {
      color: #333;
    }
    
    button {
      padding: 8px 16px;
      background-color: #007bff;
      color: white;
      border: none;
      cursor: pointer;
    }
    
    ul {
      list-style-type: none;
      padding: 0;
    }
    
    li {
      padding: 5px 0;
      border-bottom: 1px solid #eee;
    }
  `]
})
export class ExampleComponent {
  message: string = 'Esta é uma mensagem inicial do componente.';
  users: UserData[] = [];

  constructor(private exampleService: ExampleService) { }

  ngOnInit() {
    this.exampleService.getUsers().subscribe(data => {
      this.users = data;
    });
  }

  updateMessage() {
    this.message = 'A mensagem foi atualizada!';
  }
}

// Módulo
@NgModule({
  declarations: [
    ExampleComponent
  ],
  imports: [
    BrowserModule,
    CommonModule
  ],
  providers: [
    ExampleService
  ],
  bootstrap: [ExampleComponent]
})
export class ExampleModule { }