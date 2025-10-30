import { Injectable } from '@angular/core';
import { Observable, of } from 'rxjs';

export interface UserData {
  id: number;
  name: string;
  email: string;
}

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