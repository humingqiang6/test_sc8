#
# Cookbook Name:: my_cookbook
# Recipe:: default
#
# Copyright (c) 2023 The Authors, All Rights Reserved.

# Install a package (using 'curl' as an example package)
package 'curl' do
  action :install
end

# Another example - installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# Example of installing a package with specific options
# package 'nginx' do
#   action :install
#   # options '--enablerepo=nginx'
# end