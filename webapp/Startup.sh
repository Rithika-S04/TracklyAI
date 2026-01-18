#!/bin/bash
ROOTDIRECTORY=$(cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
cd "$ROOTDIRECTORY"/TracklyAi.Models
echo "The current directory is : Expecting Model folder"
pwd
echo cma@2020# | sudo -S  dotnet build
cd "$ROOTDIRECTORY"/TracklyAi.DAL
echo "The current directory is : Expecting DAL folder"
pwd
echo cma@2020# | sudo -S  dotnet build
cd "$ROOTDIRECTORY"/
echo cma@2020# | sudo -S  rm -f "$ROOTDIRECTORY"/TracklyAi.sln
echo cma@2020# | sudo -S  dotnet new sln --name TracklyAi
echo cma@2020# | sudo -S  dotnet sln add "$ROOTDIRECTORY"/TracklyAi.Models/TracklyAi.Models.csproj
echo cma@2020# | sudo -S  dotnet sln add "$ROOTDIRECTORY"/TracklyAi.DAL/TracklyAi.DAL.csproj
echo cma@2020# | sudo -S  dotnet sln add "$ROOTDIRECTORY"/Storage.Interface/Storage.Interface.csproj
echo cma@2020# | sudo -S  dotnet sln add "$ROOTDIRECTORY"/Storage.Azure/Storage.Azure.csproj

                    cd "$ROOTDIRECTORY"/TracklyAiWebApi
                    echo cma@2020# | sudo -S  dotnet build
                    echo cma@2020# | sudo -S  dotnet publish -o "$ROOTDIRECTORY"/Publish/WebApi
cd "$ROOTDIRECTORY"
                cd "$ROOTDIRECTORY"/Admin
                echo cma@2020# | sudo -S  dotnet build
                echo cma@2020# | sudo -S  dotnet publish -o "$ROOTDIRECTORY"/Publish/Admin
                echo cma@2020# | sudo -S  mkdir "$ROOTDIRECTORY"/Publish/Admin/wwwroot/uploads
                echo cma@2020# | sudo -S  cp /home/ubuntu/Automaton/AutomatonClient/wwwroot/BackupFiles/TracklyAi/AdminUploads/*.* "$ROOTDIRECTORY"/Publish/Admin/wwwroot/uploads


echo "Setting up the Publish Evnrionment"
                        cd /home/ubuntu/Automaton/AutomatonClient/wwwroot/PublishedFiles
                        echo cma@2020# | sudo -S  chown -R ubuntu TracklyAi
                        cd "$ROOTDIRECTORY"
                        echo cma@2020# | sudo -S  rm -f /etc/nginx/sites-enabled/mahatinternal
                        echo cma@2020# | sudo -S  rm -f /etc/supervisor/conf.d/TracklyAiWebApi.conf
                        echo cma@2020# | sudo -S  rm -f /etc/supervisor/conf.d/TracklyAiClient.conf
                        echo cma@2020# | sudo -S  rm -f /etc/supervisor/conf.d/TracklyAiAdmin.conf
                        echo cma@2020# | sudo -S  cp "$ROOTDIRECTORY"/PublishRequisites/*.conf /etc/supervisor/conf.d/
                        echo cma@2020# | sudo -S  cp "$ROOTDIRECTORY"/PublishRequisites/mahatinternal /etc/nginx/sites-enabled/
                        echo cma@2020# | sudo -S  supervisorctl reread
                        echo cma@2020# | sudo -S  supervisorctl update
                        echo cma@2020# | sudo -S  supervisorctl restart TracklyAiWebApi
                        echo cma@2020# | sudo -S  supervisorctl restart TracklyAiClient
                        echo cma@2020# | sudo -S  supervisorctl restart TracklyAiAdmin 
                        echo cma@2020# | sudo -S  service nginx reload
curl -v --header "Connection: keep-alive" "https://live.mahat.ai/ContactUs/sentPublishedNotification?projectid=41d49d68-9c45-4bf1-8219-04154d03d1aa"
sudo -s /home/ubuntu/Automaton/AutomatonClient/wwwroot/git.sh TracklyAi "2026-01-18 04:08" https://mahatinternal:glpat-NbG_UYhSSHfsTrXdDfYbTG86MQp1OmMH.01.0w0oj27rv@git.mahat.ai/mahatinternal/TracklyAi mahatinternal glpat-NbG_UYhSSHfsTrXdDfYbTG86MQp1OmMH.01.0w0oj27rv

