# Day 09 – Linux User & Group Management Challenge

## Users & Groups Created

### Users
- `tokyo`
- `berlin`
- `professor`
- `nairobi`

All four users were created with home directories using `useradd -m`, and passwords were configured using `passwd`.

### Groups
- `developers`
- `admins`
- `project-team`

## Group Assignments

| User | Group Membership |
|---|---|
| tokyo | tokyo, developers, project-team |
| berlin | berlin, developers, admins |
| professor | professor, admins |
| nairobi | nairobi, project-team |

Verified group membership using `groups`, `id`, and `getent group`.

## Directories Created

| Directory | Group Owner | Permissions |
|---|---|---|
| `/opt/dev-project` | developers | 2775 |
| `/opt/team-workspace` | project-team | 2775 |

### Shared Directory Testing

**1. `/opt/dev-project`**
- Successfully created files as `tokyo` and `berlin`.
- Verified that `professor` could not create a file because they were not a member of `developers`.
- Initially configured permissions as `775`.
- Changed permissions to `2775` to enable setgid group inheritance.
- Verified that newly created files inherited the `developers` group.

**2. `/opt/team-workspace`**
- Added `nairobi` and `tokyo` to `project-team`.
- Both users successfully created files in the shared directory.
- Verified that both files inherited `project-team` as their group owner.

## Commands Used

### User Management
```bash
sudo useradd -m tokyo
sudo useradd -m berlin
sudo useradd -m professor
sudo useradd -m nairobi

sudo passwd tokyo
sudo passwd berlin
sudo passwd professor
sudo passwd nairobi

getent passwd tokyo berlin professor nairobi
ls -ld /home/tokyo /home/berlin /home/professor /home/nairobi
```

### Group Management
```bash
sudo groupadd developers
sudo groupadd admins
sudo groupadd project-team

sudo usermod -aG developers tokyo
sudo usermod -aG developers,admins berlin
sudo usermod -aG admins professor

sudo usermod -aG project-team nairobi
sudo usermod -aG project-team tokyo

groups tokyo
groups berlin
groups professor
groups nairobi

id tokyo
id berlin
id professor
id nairobi
```

### Directory Permissions and Ownership
```bash
sudo mkdir -p /opt/dev-project
sudo chgrp developers /opt/dev-project
sudo chmod 775 /opt/dev-project

sudo chmod 2775 /opt/dev-project

sudo mkdir -p /opt/team-workspace
sudo chgrp project-team /opt/team-workspace
sudo chmod 2775 /opt/team-workspace

ls -ld /opt/dev-project /opt/team-workspace
```

### Testing Shared Access
```bash
sudo -u tokyo touch /opt/dev-project/tokyo-file.txt
sudo -u berlin touch /opt/dev-project/berlin-file.txt

sudo -u nairobi touch /opt/team-workspace/nairobi-file.txt
sudo -u tokyo touch /opt/team-workspace/tokyo-file.txt

ls -l /opt/dev-project
ls -l /opt/team-workspace
```

### Disk Usage Inspection
```bash
du -sh /opt/team-workspace
ls -lh /opt/team-workspace
find /opt/team-workspace -type f | wc -l
```

## What I Learned

1. Linux users have primary groups and can belong to multiple supplementary groups.
2. `usermod -aG` adds supplementary group membership without replacing existing memberships.
3. Linux directory permissions control who can access, create, and remove files.
4. The setgid bit (`chmod 2775`) on a directory makes newly created files inherit its group ownership.
5. `ls -l` displays file sizes, whereas `du -sh` reports allocated disk usage. Even an apparently empty directory can occupy filesystem blocks.

## Challenges and Observations

- A user outside the `developers` group received `Permission denied` when attempting to create a file in `/opt/dev-project`. This confirmed that group permissions were working.
- Initially, files created in `/opt/dev-project` inherited their creators' primary groups. Enabling setgid corrected this for newly created files.
- The `total 0` output from `ls -l` did not mean the directory consumed zero disk space. `du -sh` reported 4.0K because the directory itself required filesystem storage.

## Conclusion

Successfully completed all five Day 09 challenges on an Ubuntu EC2 instance. Practised Linux user administration, group membership, shared directory configuration, permissions, and setgid inheritance.
