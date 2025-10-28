import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  username: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="user.avatar" alt="{{user.firstName}} {{user.lastName}}" class="avatar">
        <div class="user-info">
          <h1>{{user.firstName}} {{user.lastName}}</h1>
          <p class="username">@{{user.username}}</p>
          <p class="email">{{user.email}}</p>
          <p class="status" [class.active]="user.isActive">
            {{user.isActive ? 'Active' : 'Inactive'}}
          </p>
        </div>
      </div>
      <div class="profile-details">
        <h2>About</h2>
        <p>{{user.bio}}</p>
        <div class="join-date">
          <strong>Member since:</strong> {{user.joinDate | date:'mediumDate'}}
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      font-size: 24px;
    }
    
    .username {
      color: #666;
      font-size: 16px;
      margin: 0 0 5px 0;
    }
    
    .email {
      color: #007bff;
      margin: 0 0 10px 0;
    }
    
    .status {
      padding: 4px 8px;
      border-radius: 4px;
      font-size: 12px;
      display: inline-block;
    }
    
    .status.active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .status:not(.active) {
      background-color: #f8d7da;
      color: #721c24;
    }
    
    .profile-details h2 {
      margin-top: 0;
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
    }
    
    .join-date {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
      color: #666;
      font-size: 14px;
    }
  `]
})
export class UserProfile12345Component implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    username: 'johndoe',
    avatar: 'https://via.placeholder.com/100x100/007bff/ffffff?text=JD',
    bio: 'Software developer passionate about creating amazing user experiences. I enjoy working with Angular, TypeScript, and modern web technologies.',
    joinDate: new Date('2022-01-15'),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
  }
}