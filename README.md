Node CRUD App
=============

Files included:
- server.js
- package.json
- .env.example (copy to /etc/node-crud.env and edit)
- public/index.html, styles.css, app.js
- node-crud.service (systemd unit file)
- schema.sql (create DB/table)
- seed.sql (sample data)

Quick setup on EC2 (RHEL 9):
1. Upload & extract to /home/ec2-user/node-crud-app
2. Create environment file (as root):
   sudo cp .env.example /etc/node-crud.env
   sudo chown root:root /etc/node-crud.env
   sudo chmod 0640 /etc/node-crud.env
   # Edit if you changed DB creds
3. Install dependencies:
   cd /home/ec2-user/node-crud-app
   npm install --production
4. Initialize database (run as root or mysql user):
   sudo mysql -u root -p < schema.sql
   sudo mysql -u root -p < seed.sql
   # Or run the SQL lines manually in mysql shell
5. Install systemd service:
   sudo cp node-crud.service /etc/systemd/system/
   sudo systemctl daemon-reload
   sudo systemctl enable --now node-crud
   sudo journalctl -u node-crud -f

Access the app at: http://EC2_PUBLIC_IP/

Security notes:
- Keep /etc/node-crud.env readable by root only.
- Do not open MySQL (3306) to the public internet.