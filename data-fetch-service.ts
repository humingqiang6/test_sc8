import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Define a generic interface for data response
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl: string = ''; // You can set your base URL here

  constructor(private http: HttpClient) { }

  /**
   * Fetch data from the specified endpoint
   * @param endpoint The API endpoint to fetch data from
   * @returns Observable of the response data
   */
  fetchData<T = DataResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Fetch data with custom headers
   * @param endpoint The API endpoint to fetch data from
   * @param headers Optional headers to include in the request
   * @returns Observable of the response data
   */
  fetchDataWithHeaders<T = DataResponse>(endpoint: string, headers: HttpHeaders): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.get<T>(url, { headers });
  }

  /**
   * Post data to the specified endpoint
   * @param endpoint The API endpoint to post data to
   * @param body The data to send in the request body
   * @returns Observable of the response data
   */
  postData<T = DataResponse>(endpoint: string, body: any): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.post<T>(url, body);
  }

  /**
   * Put data to the specified endpoint
   * @param endpoint The API endpoint to update data at
   * @param body The data to send in the request body
   * @returns Observable of the response data
   */
  putData<T = DataResponse>(endpoint: string, body: any): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.put<T>(url, body);
  }

  /**
   * Delete data at the specified endpoint
   * @param endpoint The API endpoint to delete data from
   * @returns Observable of the response data
   */
  deleteData<T = DataResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.delete<T>(url);
  }
}