import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = '';
  
  constructor(private http: HttpClient) {}

  /**
   * GET request
   */
  get<T>(url: string, options?: { params?: HttpParams | { [param: string]: string | string[] }; headers?: HttpHeaders | { [header: string]: string | string[] } }): Observable<ApiResponse<T>> {
    return this.http.get<T>(this.baseUrl + url, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * POST request
   */
  post<T>(url: string, body: any, options?: { headers?: HttpHeaders | { [header: string]: string | string[] } }): Observable<ApiResponse<T>> {
    return this.http.post<T>(this.baseUrl + url, body, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * PUT request
   */
  put<T>(url: string, body: any, options?: { headers?: HttpHeaders | { [header: string]: string | string[] } }): Observable<ApiResponse<T>> {
    return this.http.put<T>(this.baseUrl + url, body, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * DELETE request
   */
  delete<T>(url: string, options?: { headers?: HttpHeaders | { [header: string]: string | string[] } }): Observable<ApiResponse<T>> {
    return this.http.delete<T>(this.baseUrl + url, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      ) as Observable<ApiResponse<T>>;
  }

  /**
   * Error handling
   */
  private handleError(error: any) {
    let errorMessage = '';
    if (error.error instanceof ErrorEvent) {
      // Client Error
      errorMessage = error.error.message;
    } else {
      // Server Error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    console.error(errorMessage);
    return throwError(() => errorMessage);
  }
}