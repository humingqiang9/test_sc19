import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  location?: string;
  joinedDate?: Date;
}

@Component({
  selector: 'app-user-profile',
  standalone: true,
  template: `
    <div class="user-profile-card">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'assets/default-avatar.png'" 
          [alt]="user.name"
          class="avatar"
        />
        <h2 class="user-name">{{ user.name }}</h2>
        <p class="user-email">{{ user.email }}</p>
      </div>
      
      <div class="profile-body" *ngIf="user.bio || user.location">
        <p class="bio" *ngIf="user.bio">{{ user.bio }}</p>
        <p class="location" *ngIf="user.location">
          <span class="icon">📍</span> {{ user.location }}
        </p>
      </div>
      
      <div class="profile-footer" *ngIf="user.joinedDate">
        <small>Joined: {{ user.joinedDate | date:'MMMM yyyy' }}</small>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      background: #ffffff;
      border-radius: 12px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 24px;
      max-width: 400px;
      margin: 0 auto;
      text-align: center;
    }

    .profile-header {
      margin-bottom: 20px;
    }

    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      border: 4px solid #e0e0e0;
      margin-bottom: 16px;
    }

    .user-name {
      font-size: 24px;
      font-weight: 600;
      color: #333;
      margin: 0 0 8px 0;
    }

    .user-email {
      font-size: 14px;
      color: #666;
      margin: 0;
    }

    .profile-body {
      border-top: 1px solid #e0e0e0;
      padding-top: 16px;
      margin-bottom: 16px;
    }

    .bio {
      font-size: 14px;
      color: #555;
      line-height: 1.6;
      margin: 0 0 12px 0;
    }

    .location {
      font-size: 14px;
      color: #777;
      margin: 0;
    }

    .profile-footer {
      border-top: 1px solid #e0e0e0;
      padding-top: 16px;
      color: #999;
      font-size: 12px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}
