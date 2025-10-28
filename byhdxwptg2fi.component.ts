import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  bio?: string;
  avatar?: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="'Avatar of ' + user.name"
          class="avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <div class="user-info">
          <h2>{{ user.name }}</h2>
          <p class="username">@{{ user.username }}</p>
          <p class="email">{{ user.email }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item" *ngIf="user.bio">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="detail-item">
          <label>Member Since:</label>
          <p>{{ user.joinDate | date:'longDate' }}</p>
        </div>
        
        <div class="detail-item">
          <label>Status:</label>
          <span 
            [class]="'status ' + (user.isActive ? 'active' : 'inactive')"
          >
            {{ user.isActive ? 'Active' : 'Inactive' }}
          </span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      background-color: #f9f9f9;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 15px;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin-right: 15px;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 5px 0;
    }
    
    .email {
      color: #007bff;
      margin: 0;
    }
    
    .profile-details {
      border-top: 1px solid #ddd;
      padding-top: 15px;
    }
    
    .detail-item {
      margin-bottom: 15px;
    }
    
    .detail-item label {
      font-weight: bold;
      display: inline-block;
      width: 100px;
      color: #555;
    }
    
    .status {
      padding: 2px 8px;
      border-radius: 4px;
      font-size: 0.9em;
    }
    
    .active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}