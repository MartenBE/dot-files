# README

```
sudo systemctl link /home/martijn/borg/borgbackup.service
sudo systemctl link /home/martijn/borg/borgbackup.timer
sudo systemctl daemon-reload
sudo systemctl enable --now borgbackup.timer
```
