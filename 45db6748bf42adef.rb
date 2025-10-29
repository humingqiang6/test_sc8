# Chef recipe to create a user

user 'myuser' do
  comment 'My User Account'
  uid 1234
  gid 'users'
  home '/home/myuser'
  shell '/bin/bash'
  password '$1$somehashedpassword$hashvalue'
  action :create
end