
Search...

Login Sign up
Guest User
Untitled
a guest
May 15th, 2025
194
0
Never
Add comment
Not a member of Pastebin yet? Sign Up, it unlocks many cool features!
1.07 KB | None |  
  
Dockerfile
FROM ubuntu:22.04
 
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && \
    apt-get install -y tmate tzdata expect && \
    ln -fs /usr/share/zoneinfo/Asia/Kathmandu /etc/localtime && \
    dpkg-reconfigure -f noninteractive tzdata && \
    apt-get clean
 
COPY start.sh /start.sh
RUN chmod +x /start.sh
 
CMD ["/start.sh"]
 
start.sh
 
#!/bin/bash
 
# Set non-interactive for timezone
export DEBIAN_FRONTEND=noninteractive
ln -fs /usr/share/zoneinfo/Asia/Kathmandu /etc/localtime
dpkg-reconfigure -f noninteractive tzdata
 
# Install tmate and expect
apt-get update
apt-get install -y tmate expect
 
# Start tmate in background
tmate -S /tmp/tmate.sock new-session -d
tmate -S /tmp/tmate.sock wait tmate-ready
 
# Print SSH and Web (read-write) session links
echo "SSH access:"
tmate -S /tmp/tmate.sock display -p '#{tmate_ssh}'
echo "Web access (read-write):"
tmate -S /tmp/tmate.sock display -p '#{tmate_web}'
 
# Auto type to keep it alive
while true; do
    tmate -S /tmp/tmate.sock send-keys "echo alive && date" C-m
    sleep 300
done
