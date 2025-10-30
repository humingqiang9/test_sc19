/**
 * Tipo TypeScript para una respuesta de API estándar
 */
type ApiResponse<T = any> = {
  success: boolean;
  data?: T;
  error?: {
    code: string;
    message: string;
    details?: any;
  };
  message?: string;
  status: number;
  timestamp: string;
};

// Ejemplo de uso:
// type User = { id: number; name: string; email: string; };
// type GetUserResponse = ApiResponse<User>;
// type GetUsersResponse = ApiResponse<User[]>;

export type { ApiResponse };