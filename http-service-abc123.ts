import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, map } from 'rxjs/operators';

export interface ApiResponse {
  data?: any;
  message?: string;
  error?: string;
}

@Injectable({
  providedIn: 'root'
})
export class HttpService {

  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Пример API

  constructor(private http: HttpClient) { }

  // GET запрос
  getData(endpoint: string): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<ApiResponse>(url).pipe(
      catchError(this.handleError)
    );
  }

  // POST запрос
  postData(endpoint: string, data: any): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<ApiResponse>(url, data).pipe(
      catchError(this.handleError)
    );
  }

  // PUT запрос
  updateData(endpoint: string, data: any): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<ApiResponse>(url, data).pipe(
      catchError(this.handleError)
    );
  }

  // DELETE запрос
  deleteData(endpoint: string): Observable<ApiResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<ApiResponse>(url).pipe(
      catchError(this.handleError)
    );
  }

  // Обработка ошибок
  private handleError(error: any) {
    let errorMessage = '';
    if (error.error instanceof ErrorEvent) {
      errorMessage = `Error: ${error.error.message}`;
    } else {
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    console.error(errorMessage);
    return throwError(() => new Error(errorMessage));
  }
}
