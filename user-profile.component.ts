import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  address?: string;
  avatar?: string;
  bio?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="avatar"
          (error)="onImageError($event)"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0).toUpperCase() }}
        </div>
        <div class="user-info">
          <h2>{{ user.name }}</h2>
          <p class="email">{{ user.email }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ user.phone }}</span>
        </div>
        
        <div class="detail-item" *ngIf="user.address">
          <label>Address:</label>
          <span>{{ user.address }}</span>
        </div>
        
        <div class="detail-item" *ngIf="user.bio">
          <label>Bio:</label>
          <p class="bio">{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 15px;
    }
    
    .default-avatar {
      width: 60px;
      height: 60px;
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
    
    .email {
      margin: 0;
      color: #666;
    }
    
    .profile-details .detail-item {
      margin-bottom: 15px;
      display: flex;
      flex-direction: column;
    }
    
    .detail-item label {
      font-weight: bold;
      margin-bottom: 5px;
      color: #555;
    }
    
    .detail-item span, .detail-item p {
      margin: 0;
      color: #333;
    }
    
    .bio {
      white-space: pre-wrap;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
  
  onImageError(event: any) {
    event.target.style.display = 'none';
    const defaultAvatar = event.target.parentElement.querySelector('.default-avatar');
    if (defaultAvatar) {
      defaultAvatar.style.display = 'flex';
    }
  }
}