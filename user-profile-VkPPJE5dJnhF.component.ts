import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  avatarUrl: string;
  bio: string;
  role: string;
  department: string;
  location: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  standalone: true,
  imports: [CommonModule, FormsModule],
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <div class="avatar-section">
          <img 
            *ngIf="user.avatarUrl; else avatarPlaceholder" 
            [src]="user.avatarUrl" 
            [alt]="user.firstName + ' ' + user.lastName"
            class="avatar"
          >
          <ng-template #avatarPlaceholder>
            <div class="avatar-placeholder">
              {{ user.firstName?.charAt(0) }}{{ user.lastName?.charAt(0) }}
            </div>
          </ng-template>
        </div>
        <div class="profile-info">
          <h1 class="profile-name">
            {{ user.firstName }} {{ user.lastName }}
          </h1>
          <p class="profile-role">{{ user.role }} | {{ user.department }}</p>
          <p class="profile-location">{{ user.location }}</p>
        </div>
      </div>

      <div class="profile-body">
        <div class="profile-section">
          <h2>About</h2>
          <p class="bio">{{ user.bio }}</p>
        </div>

        <div class="profile-section contact-info">
          <h2>Contact Information</h2>
          <div class="contact-item">
            <span class="label">Email:</span>
            <span class="value">{{ user.email }}</span>
          </div>
          <div class="contact-item">
            <span class="label">Phone:</span>
            <span class="value">{{ user.phone }}</span>
          </div>
        </div>

        <div class="profile-section">
          <h2>Account Information</h2>
          <div class="info-grid">
            <div class="info-item">
              <span class="label">Join Date:</span>
              <span class="value">{{ user.joinDate | date:'mediumDate' }}</span>
            </div>
            <div class="info-item">
              <span class="label">User ID:</span>
              <span class="value">{{ user.id }}</span>
            </div>
          </div>
        </div>

        <div class="profile-section">
          <h2>Actions</h2>
          <div class="action-buttons">
            <button (click)="editProfile()" class="btn-primary">Edit Profile</button>
            <button (click)="sendMessage()" class="btn-secondary">Message</button>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 800px;
      margin: 0 auto;
      padding: 20px;
      background: #ffffff;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .profile-header {
      display: flex;
      align-items: center;
      padding-bottom: 20px;
      border-bottom: 1px solid #e0e0e0;
    }

    .avatar-section {
      margin-right: 20px;
    }

    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
    }

    .avatar-placeholder {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
    }

    .profile-info {
      flex: 1;
    }

    .profile-name {
      margin: 0 0 8px 0;
      font-size: 24px;
      color: #333;
    }

    .profile-role {
      margin: 0 0 4px 0;
      color: #666;
      font-size: 14px;
    }

    .profile-location {
      margin: 0;
      color: #888;
      font-size: 14px;
    }

    .profile-body {
      padding-top: 20px;
    }

    .profile-section {
      margin-bottom: 24px;
    }

    .profile-section h2 {
      margin: 0 0 12px 0;
      font-size: 18px;
      color: #333;
    }

    .bio {
      color: #666;
      line-height: 1.6;
    }

    .contact-item,
    .info-item {
      display: flex;
      margin-bottom: 8px;
    }

    .contact-item .label,
    .info-item .label {
      font-weight: 600;
      color: #555;
      width: 100px;
    }

    .contact-item .value,
    .info-item .value {
      color: #333;
    }

    .info-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 16px;
    }

    .action-buttons {
      display: flex;
      gap: 12px;
    }

    .btn-primary {
      background: #667eea;
      color: white;
      border: none;
      padding: 10px 20px;
      border-radius: 4px;
      cursor: pointer;
      font-size: 14px;
    }

    .btn-primary:hover {
      background: #5a6fd6;
    }

    .btn-secondary {
      background: #e0e0e0;
      color: #333;
      border: none;
      padding: 10px 20px;
      border-radius: 4px;
      cursor: pointer;
      font-size: 14px;
    }

    .btn-secondary:hover {
      background: #d0d0d0;
    }

    @media (max-width: 600px) {
      .profile-header {
        flex-direction: column;
        align-items: flex-start;
      }

      .avatar-section {
        margin-bottom: 16px;
      }

      .info-grid {
        grid-template-columns: 1fr;
      }

      .action-buttons {
        flex-direction: column;
      }
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@company.com',
    phone: '+1 (555) 123-4567',
    avatarUrl: '',
    bio: 'Software Engineer passionate about building great products. Love coding, coffee, and hiking.',
    role: 'Senior Software Engineer',
    department: 'Engineering',
    location: 'San Francisco, CA',
    joinDate: new Date('2022-03-15')
  };

  constructor() {}

  ngOnInit(): void {
    // Initialize any services or data loading if needed
  }

  editProfile(): void {
    console.log('Edit profile clicked');
    // Implementation for editing profile
  }

  sendMessage(): void {
    console.log('Send message clicked');
    // Implementation for sending message
  }
}
