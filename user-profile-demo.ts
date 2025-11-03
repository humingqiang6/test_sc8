// Example of how to use the UserProfileComponent in an Angular application

import { Component } from '@angular/core';
import { UserProfile } from './user-profile.component';

@Component({
  selector: 'app-demo',
  template: `
    <h1>User Profile Demo</h1>
    <app-user-profile [user]="sampleUser"></app-user-profile>
  `
})
export class UserDemoComponent {
  sampleUser: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    username: 'johndoe',
    bio: 'Software developer passionate about Angular and TypeScript',
    avatar: 'https://via.placeholder.com/80',
    joinDate: new Date('2022-01-15'),
    isActive: true
  };
}