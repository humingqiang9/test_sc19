<template>
  <div class="auth-container">
    <div class="auth-card">
      <h2 class="auth-title">Вход в аккаунт</h2>
      
      <form @submit.prevent="onSubmit" class="auth-form">
        <div class="input-group">
          <label for="username">Имя пользователя или Email</label>
          <input
            id="username"
            v-model="credentials.username"
            type="text"
            placeholder="Введите имя пользователя или email"
            required
            class="auth-input"
          />
        </div>
        
        <div class="input-group">
          <label for="password">Пароль</label>
          <input
            id="password"
            v-model="credentials.password"
            type="password"
            placeholder="Введите пароль"
            required
            class="auth-input"
          />
        </div>
        
        <div class="checkbox-group">
          <label class="checkbox-label">
            <input
              v-model="rememberMe"
              type="checkbox"
              class="checkbox-input"
            />
            <span class="checkbox-text">Запомнить меня</span>
          </label>
        </div>
        
        <button 
          type="submit" 
          :disabled="loading" 
          class="auth-button"
        >
          <span v-if="!loading">Войти</span>
          <span v-else>Вход...</span>
        </button>
        
        <div v-if="errorMessage" class="error">
          {{ errorMessage }}
        </div>
      </form>
      
      <div class="auth-footer">
        <a href="#" class="auth-link">Забыли пароль?</a>
        <a href="#" class="auth-link">Создать аккаунт</a>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'UserAuth',
  data() {
    return {
      credentials: {
        username: '',
        password: ''
      },
      rememberMe: false,
      loading: false,
      errorMessage: ''
    }
  },
  methods: {
    async onSubmit() {
      this.loading = true;
      this.errorMessage = '';
      
      try {
        // Simulate API call
        await new Promise(resolve => setTimeout(resolve, 1500));
        
        // Validate credentials (this is just a simulation)
        if (this.credentials.username && this.credentials.password) {
          console.log('Login attempt with:', this.credentials);
          alert(`Добро пожаловать, ${this.credentials.username}!`);
          
          // Here you would typically handle the authentication logic
          // such as storing tokens, redirecting, etc.
        } else {
          this.errorMessage = 'Пожалуйста, заполните все поля';
        }
      } catch (error) {
        this.errorMessage = 'Ошибка при входе. Попробуйте еще раз.';
        console.error('Login error:', error);
      } finally {
        this.loading = false;
      }
    }
  }
}
</script>

<style scoped>
.auth-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  padding: 20px;
}

.auth-card {
  background: white;
  border-radius: 10px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
  padding: 30px;
  width: 100%;
  max-width: 400px;
}

.auth-title {
  text-align: center;
  margin-bottom: 25px;
  color: #333;
  font-size: 24px;
}

.auth-form {
  display: flex;
  flex-direction: column;
}

.input-group {
  margin-bottom: 15px;
}

.input-group label {
  display: block;
  margin-bottom: 5px;
  color: #555;
  font-weight: 500;
}

.auth-input {
  width: 100%;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 5px;
  font-size: 16px;
  transition: border-color 0.3s;
  box-sizing: border-box;
}

.auth-input:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.2);
}

.checkbox-group {
  margin-bottom: 20px;
}

.checkbox-label {
  display: flex;
  align-items: center;
  cursor: pointer;
  font-size: 14px;
  color: #666;
}

.checkbox-input {
  margin-right: 8px;
}

.checkbox-text {
  user-select: none;
}

.auth-button {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  padding: 12px;
  border-radius: 5px;
  font-size: 16px;
  cursor: pointer;
  transition: opacity 0.3s;
  margin-bottom: 15px;
}

.auth-button:hover:not(:disabled) {
  opacity: 0.9;
}

.auth-button:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.error {
  color: #e74c3c;
  text-align: center;
  margin-top: 10px;
  padding: 10px;
  background-color: #ffeaea;
  border-radius: 5px;
  font-size: 14px;
}

.auth-footer {
  display: flex;
  justify-content: space-between;
  margin-top: 20px;
}

.auth-link {
  color: #667eea;
  text-decoration: none;
  font-size: 14px;
}

.auth-link:hover {
  text-decoration: underline;
}
</style>