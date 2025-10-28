import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: string;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img 
            *ngIf="user.avatar" 
            [src]="user.avatar" 
            [alt]="user.name" 
            class="profile-avatar">
          <div *ngIf="!user.avatar" class="default-avatar">
            {{ user.name.charAt(0) }}
          </div>
          <h2 class="profile-name">{{ user.name }}</h2>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Email:</strong>
            <span>{{ user.email }}</span>
          </div>
          
          <div class="detail-item" *ngIf="user.location">
            <strong>Location:</strong>
            <span>{{ user.location }}</span>
          </div>
          
          <div class="detail-item">
            <strong>Member Since:</strong>
            <span>{{ user.joinDate | date }}</span>
          </div>
          
          <div class="detail-item" *ngIf="user.bio">
            <strong>Bio:</strong>
            <p>{{ user.bio }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 30px;
      max-width: 500px;
      width: 100%;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 25px;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 40px;
      font-weight: bold;
      margin: 0 auto 15px;
    }
    
    .profile-name {
      margin: 0;
      color: #333;
      font-size: 24px;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
      margin-bottom: 0;
      padding-bottom: 0;
    }
    
    .detail-item strong {
      display: block;
      color: #555;
      margin-bottom: 5px;
    }
    
    .detail-item p {
      margin: 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User = {
    id: 0,
    name: '',
    email: '',
    joinDate: new Date().toISOString()
  };
}