import { Component, Input } from '@angular/core';

export interface UserProfileData {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  avatarUrl?: string;
  bio?: string;
  memberSince: Date;
  city?: string;
  country?: string;
  isOnline: boolean;
}

@Component({
  selector: 'app-profile-display',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <div class="avatar-wrapper">
            <img 
              *ngIf="profile.avatarUrl" 
              [src]="profile.avatarUrl" 
              [alt]="profile.firstName + ' ' + profile.lastName"
              class="profile-avatar">
            <div class="default-avatar" *ngIf="!profile.avatarUrl">
              {{ profile.firstName.charAt(0) + profile.lastName.charAt(0) }}
            </div>
            <div class="online-status" [class.online]="profile.isOnline"></div>
          </div>
          
          <div class="profile-basic-info">
            <h1>{{ profile.firstName }} {{ profile.lastName }}</h1>
            <p class="profile-email">{{ profile.email }}</p>
            <div class="location" *ngIf="profile.city || profile.country">
              <span *ngIf="profile.city">{{ profile.city }}</span>
              <span *ngIf="profile.city && profile.country">, </span>
              <span *ngIf="profile.country">{{ profile.country }}</span>
            </div>
          </div>
        </div>
        
        <div class="profile-body">
          <div class="bio-section" *ngIf="profile.bio">
            <h3>About</h3>
            <p class="profile-bio">{{ profile.bio }}</p>
          </div>
          
          <div class="info-section">
            <div class="info-item">
              <label>Member since</label>
              <span>{{ profile.memberSince | date:'longDate' }}</span>
            </div>
            <div class="info-item">
              <label>Status</label>
              <span [class.online-status]="profile.isOnline" [class.offline-status]="!profile.isOnline">
                {{ profile.isOnline ? 'Online' : 'Offline' }}
              </span>
            </div>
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
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      max-width: 500px;
      width: 100%;
      overflow: hidden;
    }
    
    .profile-header {
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      color: white;
      padding: 30px 20px 20px;
      position: relative;
    }
    
    .avatar-wrapper {
      position: relative;
      display: inline-block;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      border: 3px solid white;
      object-fit: cover;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background-color: #4a90e2;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      font-weight: bold;
      border: 3px solid white;
    }
    
    .online-status {
      position: absolute;
      bottom: 0;
      right: 0;
      width: 24px;
      height: 24px;
      border-radius: 50%;
      border: 2px solid white;
      background-color: #ccc;
    }
    
    .online-status.online {
      background-color: #4CAF50;
    }
    
    .profile-basic-info {
      text-align: center;
      margin-top: 15px;
    }
    
    .profile-basic-info h1 {
      margin: 10px 0 5px;
      font-size: 24px;
    }
    
    .profile-email {
      margin: 5px 0;
      opacity: 0.9;
    }
    
    .location {
      margin-top: 8px;
      font-size: 14px;
      opacity: 0.8;
    }
    
    .profile-body {
      padding: 25px;
    }
    
    .bio-section h3 {
      margin-top: 0;
      margin-bottom: 15px;
      color: #333;
    }
    
    .profile-bio {
      color: #555;
      line-height: 1.6;
      margin-bottom: 25px;
    }
    
    .info-section {
      border-top: 1px solid #eee;
      padding-top: 20px;
    }
    
    .info-item {
      display: flex;
      justify-content: space-between;
      margin-bottom: 12px;
    }
    
    .info-item label {
      font-weight: bold;
      color: #666;
      width: 100px;
    }
    
    .info-item span {
      color: #333;
      flex: 1;
      text-align: right;
    }
    
    .online-status {
      color: #4CAF50;
    }
    
    .offline-status {
      color: #999;
    }
  `]
})
export class ProfileDisplayComponent {
  @Input() profile!: UserProfileData;
}