# Day 13 – Linux Volume Management (LVM) and AWS EBS

## 1. Introduction to Storage

When we store data on a server, we need storage devices such as disks or volumes.

These terms are closely related:

- **Disk:** Physical or virtual storage device.
- **Block device:** A device that stores and retrieves data in fixed-size blocks.
- **Volume:** A usable storage unit presented to the operating system.
- **AWS EBS (Elastic Block Store):** AWS service that provides persistent block storage volumes for EC2 instances.

Think of an EC2 instance as a computer and an EBS volume as an additional hard disk that can be attached to it.

### Why do we need additional volumes?

An EC2 instance comes with a root volume. In the tutorial, the root volume is configured with 8 GB of storage.

If the available storage becomes insufficient, additional EBS volumes can be created and attached to the instance.

---

## 2. AWS EBS – Creating and Attaching Volumes

The tutorial creates three additional EBS volumes:

| Volume | Size |
|---|---:|
| Volume 1 | 10 GB |
| Volume 2 | 12 GB |
| Volume 3 | 14 GB |

The first two volumes are used for LVM, while the third volume is mounted directly without LVM.

### Steps in AWS Console

1. Open AWS EC2 Console.
2. Navigate to **Elastic Block Store → Volumes**.
3. Select **Create Volume**.
4. Choose General Purpose SSD.
5. Enter the required volume size.
6. Select the same Availability Zone as the EC2 instance.
7. Create the volume.
8. Attach the volume to the EC2 instance.

Repeat these steps to create all three volumes.

**Important:** An EBS volume must be in the same Availability Zone as the EC2 instance to be attached to it.

### Attach vs Mount

These are two different operations:

- **Attach:** Connects an EBS volume to an EC2 instance so that the operating system can detect it.
- **Mount:** Makes a filesystem accessible through a directory in Linux.

Attaching a volume does not automatically make it usable for storing files. It generally needs to be partitioned or prepared, formatted with a filesystem, and mounted.

---

## 3. Important Linux Storage Commands

### `lsblk`

Lists block devices attached to the Linux system.

```bash
lsblk
```

It displays:
- Disk names
- Disk sizes
- Partitions
- Device types
- Mount points

### `df -h`

Displays filesystem storage usage in a human-readable format.

```bash
df -h
```

It displays:
- Total filesystem size
- Used space
- Available space
- Usage percentage
- Mount point

**Difference:**

| Command | Purpose |
|---|---|
| `lsblk` | Shows disks, partitions and their relationships |
| `df -h` | Shows storage usage of mounted filesystems |

---

## 4. Understanding LVM

**LVM stands for Logical Volume Manager.**

It provides flexible storage management in Linux. Instead of managing storage only through fixed disk partitions, LVM allows us to combine storage devices into a pool and allocate logical volumes from that pool.

LVM has three main components:

### A. Physical Volume (PV)

A Physical Volume is a disk or partition initialized for use by LVM.

Example:

```bash
sudo pvcreate /dev/xvdf
sudo pvcreate /dev/xvdg
```

These commands initialize the two disks as Physical Volumes.

To verify:

```bash
sudo pvs
sudo pvdisplay
```

### B. Volume Group (VG)

A Volume Group combines one or more Physical Volumes into a shared storage pool.

In the tutorial, the two PVs (10 GB and 12 GB) are combined into one VG.

```bash
sudo vgcreate tws-vg /dev/xvdf /dev/xvdg
```

To verify:

```bash
sudo vgs
sudo vgdisplay
```

The resulting Volume Group has approximately 22 GB of total capacity.

### C. Logical Volume (LV)

A Logical Volume is created by allocating storage from a Volume Group.

The tutorial creates a 10 GB Logical Volume:

```bash
sudo lvcreate -L 10G -n tws-lv tws-vg
```

Here:
- `-L 10G` specifies the logical volume size.
- `-n tws-lv` specifies its name.
- `tws-vg` specifies the Volume Group.

To verify:

```bash
sudo lvs
sudo lvdisplay
```

### LVM Architecture

```text
Physical Volume 1 (10 GB)
             \
              \
               Volume Group (22 GB)
              /         |
             /          |
Physical Volume 2       |
(12 GB)                 |
                        |
                 Logical Volume
                    (10 GB)
```

**Remember the sequence:**

Physical Volume → Volume Group → Logical Volume

---

## 5. Formatting and Mounting a Logical Volume

After creating a Logical Volume, we need to create a filesystem on it and mount it.

### Step 1: Create a mount directory

```bash
sudo mkdir -p /mnt/tws-lv-mount
```

### Step 2: Format the Logical Volume

The tutorial uses the XFS filesystem:

```bash
sudo mkfs.xfs /dev/tws-vg/tws-lv
```

### Step 3: Mount the Logical Volume

```bash
sudo mount /dev/tws-vg/tws-lv /mnt/tws-lv-mount
```

### Step 4: Verify the mount

```bash
df -h
lsblk
```

The Logical Volume should now be visible at:

```text
/mnt/tws-lv-mount
```

You can create directories and files inside this mount point.

---

## 6. Unmounting and Remounting a Volume

Unmounting disconnects the filesystem from its mount point. It does not normally delete the data stored on the volume.

### Unmount

```bash
sudo umount /mnt/tws-lv-mount
```

After unmounting, the files will no longer be accessible through that mount point.

### Mount again

```bash
sudo mount /dev/tws-vg/tws-lv /mnt/tws-lv-mount
```

The previously stored data remains available after remounting.

**Key takeaway:** Unmounting a filesystem is different from deleting or formatting a volume.

---

## 7. Directly Mounting an EBS Volume Without LVM

The tutorial uses the third 14 GB EBS volume to demonstrate direct mounting.

Unlike the first two volumes, this disk is not converted into a Physical Volume or included in a Volume Group.

### Step 1: Create a mount directory

```bash
sudo mkdir -p /mnt/disk-mount
```

### Step 2: Format the disk with ext4

```bash
sudo mkfs.ext4 /dev/xvdh
```

### Step 3: Mount the disk

```bash
sudo mount /dev/xvdh /mnt/disk-mount
```

### Step 4: Verify

```bash
df -h
lsblk
```

The disk is now accessible through:

```text
/mnt/disk-mount
```

### XFS vs ext4 in the tutorial

| Filesystem | Used for |
|---|---|
| XFS | Logical Volume |
| ext4 | Directly mounted EBS disk |

Both are Linux filesystems. The tutorial demonstrates two different ways to prepare and mount storage.

---

## 8. Extending a Logical Volume

One of the biggest advantages of LVM is that storage can be expanded without having to create an entirely new filesystem and migrate all the data.

In the tutorial:

- Total Volume Group capacity: approximately 22 GB
- Initial Logical Volume size: 10 GB
- Additional storage allocated: 5 GB
- Final Logical Volume size: 15 GB

### Extend the Logical Volume

```bash
sudo lvextend -L +5G /dev/tws-vg/tws-lv
```

Explanation:

- `lvextend` extends an existing Logical Volume.
- `-L +5G` adds 5 GB to its current size.
- `/dev/tws-vg/tws-lv` is the Logical Volume path.

The extra capacity is allocated from the free space in the Volume Group.

### Verify the change

```bash
sudo lvs
lsblk
df -h
```

**Important filesystem note:**

Extending the Logical Volume increases the underlying block device size. The filesystem may also need to be expanded before the additional space becomes available to applications.

For an XFS filesystem mounted at `/mnt/tws-lv-mount`, the usual filesystem expansion command is:

```bash
sudo xfs_growfs /mnt/tws-lv-mount
```

The transcript demonstrates `lvextend` and checks the storage afterward, but does not clearly show this XFS filesystem-growth command. It is an additional practical detail to understand.

---

## 9. Important LVM Commands – Quick Revision

| Command | Purpose |
|---|---|
| `lsblk` | List block devices |
| `df -h` | Display mounted filesystem usage |
| `pvcreate` | Create a Physical Volume |
| `pvs` | Display Physical Volumes |
| `pvdisplay` | Detailed PV information |
| `vgcreate` | Create a Volume Group |
| `vgs` | Display Volume Groups |
| `vgdisplay` | Detailed VG information |
| `lvcreate` | Create a Logical Volume |
| `lvs` | Display Logical Volumes |
| `lvdisplay` | Detailed LV information |
| `mkfs.xfs` | Create an XFS filesystem |
| `mkfs.ext4` | Create an ext4 filesystem |
| `mount` | Mount a filesystem |
| `umount` | Unmount a filesystem |
| `lvextend` | Extend a Logical Volume |
| `xfs_growfs` | Expand a mounted XFS filesystem |

---

## 10. Important Concepts to Remember

1. **EBS:** AWS block storage service used with EC2 instances.
2. **Attach:** Connects an EBS volume to an EC2 instance.
3. **Mount:** Makes a filesystem accessible at a Linux directory.
4. **PV:** Physical storage initialized for LVM.
5. **VG:** Storage pool created by combining Physical Volumes.
6. **LV:** Usable logical storage allocated from a Volume Group.
7. **Filesystem:** Defines how files and directories are organized on storage.
8. **LVM:** Makes storage allocation and expansion more flexible.

### Direct Mounting vs LVM

| Direct Mounting | LVM |
|---|---|
| Disk is formatted and mounted directly | Disk is initialized as a PV |
| No Volume Group required | PVs are combined into a VG |
| No Logical Volume required | LVs are created from the VG |
| Storage expansion can require additional steps | Flexible allocation and expansion from available VG space |

---

## 11. Final Learning Summary

In this lesson, I learned how AWS EBS volumes provide additional storage to EC2 instances and how Linux identifies and manages those storage devices.

I explored the three main components of LVM: Physical Volumes, Volume Groups and Logical Volumes. I also learned how to format and mount storage using XFS and ext4, how to unmount and remount a volume, and how LVM can extend an existing Logical Volume.

**Most important takeaway:**

LVM provides flexible storage management by allowing multiple physical storage devices to be combined into a shared pool and allocated as Logical Volumes that can be expanded when required.
