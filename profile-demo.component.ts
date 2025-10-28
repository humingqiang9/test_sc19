import { Component } from '@angular/core';
import { UserProfile, UserProfileComponent } from './user-profile.component';

@Component({
  selector: 'app-profile-demo',
  template: `
    <div class="demo-container">
      <h1>User Profile Component Demo</h1>
      <app-user-profile [user]="sampleUser"></app-user-profile>
      
      <div class="sample-users">
        <h2>More Examples:</h2>
        <app-user-profile 
          *ngFor="let user of sampleUsers" 
          [user]="user"
          class="profile-item">
        </app-user-profile>
      </div>
    </div>
  `,
  styles: [`
    .demo-container {
      padding: 20px;
      max-width: 800px;
      margin: 0 auto;
    }
    
    h1 {
      text-align: center;
      color: #333;
    }
    
    .sample-users {
      margin-top: 30px;
    }
    
    .profile-item {
      margin-top: 20px;
    }
  `]
})
export class ProfileDemoComponent {
  sampleUser: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, Anytown, USA',
    avatar: 'https://via.placeholder.com/150',
    bio: 'Software developer with 5+ years of experience in web development.'
  };

  sampleUsers: UserProfile[] = [
    {
      id: 2,
      name: 'Jane Smith',
      email: 'jane.smith@example.com',
      phone: '+1 (555) 987-6543',
      bio: 'UI/UX designer passionate about creating beautiful interfaces.'
    },
    {
      id: 3,
      name: 'Robert Johnson',
      email: 'robert.j@example.com',
      phone: '+1 (555) 456-7890',
      address: '456 Oak Ave, Another City, USA'
    }
  ];
}