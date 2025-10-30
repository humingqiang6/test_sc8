# Chef recipe to create a user

# Create a user with specified attributes
user 'chefdemo' do
  comment 'Chef Demo User'
  uid 1234
  gid 'users'
  home '/home/chefdemo'
  shell '/bin/bash'
  password '$1$somepassword$hash'  # This is a placeholder hash
  action :create
end

# Create the user's home directory
directory '/home/chefdemo' do
  owner 'chefdemo'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add the user to additional groups if needed
group 'additional_group' do
  action :modify
  members 'chefdemo'
  append true
end