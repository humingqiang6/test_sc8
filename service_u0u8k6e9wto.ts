import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = ''; // You can set your base URL here

  constructor(private http: HttpClient) { }

  /**
   * GET request
   */
  getData<T = DataResponse>(url: string, options?: any): Observable<T> {
    return this.http.get<T>(this.baseUrl + url, options);
  }

  /**
   * POST request
   */
  postData<T = DataResponse>(url: string, body: any, options?: any): Observable<T> {
    return this.http.post<T>(this.baseUrl + url, body, options);
  }

  /**
   * PUT request
   */
  putData<T = DataResponse>(url: string, body: any, options?: any): Observable<T> {
    return this.http.put<T>(this.baseUrl + url, body, options);
  }

  /**
   * DELETE request
   */
  deleteData<T = DataResponse>(url: string, options?: any): Observable<T> {
    return this.http.delete<T>(this.baseUrl + url, options);
  }

  /**
   * PATCH request
   */
  patchData<T = DataResponse>(url: string, body: any, options?: any): Observable<T> {
    return this.http.patch<T>(this.baseUrl + url, body, options);
  }
}