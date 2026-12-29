Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83215606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jmH+OZ/T;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=O5H/uWsy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5345580E61;
	Tue, 29 Dec 2026 14:25:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uAXkI304HDXd; Tue, 29 Dec 2026 14:25:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 82D5280CA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554342;
	b=MfxtwULX6fHsJtr3z+etX9e+wYdJpa0cvZtaEvvGRoPn9HuER/p0hcN3yrPhuy3j6Rrw
	 Nr+6T2b3pmJKtmrgPBfLo9SzVzAEj1avGhvRKmg7lUqBUqvTCjHCDfS36fAMtXrIS2xm1
	 yZ9ne19HRuqdQN0N6rndBgNQxgUvG6RkvU49lg+Cml8BmkjOfWtfzS/2srMYKDLyHgjCX
	 Va2by+hoi6wcBq3GElPehk9E4gT5EonucQPpgae8B5O+UvqQrWRoPIeXbDeq2K8u3H398
	 sMix9/xZHsrpeWRbMFzgmfdVUvagM/PlNbVa6XYQBSiNxyjAMWNFWa7F90+IiT6aZnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554342;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v5YOdoccS+hwbxzvjt5Cf4I8XmdIWicvw2iof7i4O/c=;
	b=nr6PwY9GMR846lM5q/06joj2glifnHvBG3lB2gfcDJQB202zXNtbBW74t9+zx7mbbwVW
	 l01zcSeZZ8Jm5VXrEucSX76i60rSV6JximD8laT41bKXEBTwenvfx5T1Ecy6Ua1OLKSZr
	 1NDqHsW3XngZx7KNoJBmarC15GSrYqEEf5bfn3agPPL/YEYZG3eM8mPHFsPMh51PPSBHt
	 uflJ8eEhEIi0T08eeXHsA2DWG/PjtcKP3q5YmpPEj7XwtNZjehuYlMvAwAWNOv6XG8lG8
	 I6sSve6UOPlcKTLyz0Jj9tDafgmjTTy0LFVZ2fHCcCk3p4oH+FFyPYgX4XShYpcVcxw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b="O5H/uWsy";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554342;
	bh=v5YOdoccS+hwbxzvjt5Cf4I8XmdIWicvw2iof7i4O/c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jmH+OZ/TFCs/G6NKXI4HwQMpnyI5M4YZNvi5wRYoNucaQMh2ycszBut09uJZdklFG
	 eP8S32xX1iTmqEtt4Xjkclnn29KtU7yK3YGAnlQme7K5z6j3PM78rpzjwJhenPsH4O
	 x50J5cBnlZ8FPKqt13OoFp38xfrSeD8dqJaLc0s/b40tx8MioOALikrDbHABflQBgK
	 ngvaingOTpMG55T83ZgYyzP7FukY3dtKQyAi+yycVu4mbbTiw53xzsUUDa6nMKm2ZZ
	 iDyy/p2FjLi3+bjmETsuDby9PaPU43Z8iaqsU1t42hi+hxaDdUDRT3/a0Aic9SUbQk
	 Tsfc0/tsjz0bA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 82D5280CA6;
	Tue, 29 Dec 2026 14:25:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C08721A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B299980C6E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wiPCmGJBBXNX for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 12:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 59BB080C55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=O5H/uWsy
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 59BB080C55
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:55:58 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1798548957;
 bh=v5YOdoccS+hwbxzvjt5Cf4I8XmdIWicvw2iof7i4O/c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=O5H/uWsyPQuXOHiM5R8A46zOnj+k2mUG0rCfFQl9XCOS7/2NR9QuMdkT7nOIN9qFJ
 bBx+GeGKmvjBmID02YzNL8QHWXfNNTncUjCT3bEIIRIi1Kzdvmeezbv73lVk9AHc74
 Ldt1Z2pObQo62oMeMjLegS9alridgNIMMJ5GcMik=
Date: Tue, 29 Dec 2026 13:54:51 +0100
Subject: [PATCH v4 3/6] test: Exercise FFS reads on sandbox
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bsd-ffs-v4-3-55aa49f29d46@netbsd.org>
References: <20261229-bsd-ffs-v4-0-55aa49f29d46@netbsd.org>
In-Reply-To: <20261229-bsd-ffs-v4-0-55aa49f29d46@netbsd.org>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use a non-zero partition offset to catch disk-relative reads.
Check both byte orders and a read crossing the direct block boundary.

Run the common symlink read tests on FFS. Create the links before
building the image since U-Boot cannot create them on FFS.

Enable CMD_FFS in sandbox and install makefs in the CI image so
pytest can build the test volumes instead of skipping the tests.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
Changes in v4:
- Use GPL-2.0+ OR BSD-2-Clause for the new files.
- Name the partition and superblock offsets.

Changes in v3:
- Exercise symlink reads in the common filesystem tests.

Changes in v2:
- Build the image in fs_helper.py and move the read test to test_fs/.
---
 MAINTAINERS                           |  1 +
 configs/sandbox_defconfig             |  1 +
 test/py/tests/fs_helper.py            | 19 +++++++-
 test/py/tests/test_fs/conftest.py     | 21 +++++++-
 test/py/tests/test_fs/test_ffs.py     | 90 +++++++++++++++++++++++++++++++++++
 test/py/tests/test_fs/test_symlink.py | 41 ++++++++--------
 tools/docker/Dockerfile               |  1 +
 7 files changed, 149 insertions(+), 25 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1a5a347d..42df05cc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1083,6 +1083,7 @@ F:	cmd/ffs.c
 F:	doc/usage/cmd/ffs.rst
 F:	fs/ffs/
 F:	include/ffs.h
+F:	test/py/tests/test_fs/test_ffs.py
 
 FIRMWARE HANDOFF AND BLOBLIST
 M:	Raymond Mao <raymondmaoca@gmail.com>
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index e96af72b..c119acd8 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -155,6 +155,7 @@ CONFIG_CMD_CBFS=y
 CONFIG_CMD_CRAMFS=y
 CONFIG_CMD_EROFS=y
 CONFIG_CMD_EXT4_WRITE=y
+CONFIG_CMD_FFS=y
 CONFIG_CMD_SQUASHFS=y
 CONFIG_CMD_MTDPARTS=y
 CONFIG_CMD_STACKPROTECTOR_TEST=y
diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
index 7bfc076f..94fc76cd 100644
--- a/test/py/tests/fs_helper.py
+++ b/test/py/tests/fs_helper.py
@@ -42,13 +42,13 @@ class FsHelper:
 
         Args:
             config (u_boot_config): U-Boot configuration
-            fs_type (str): File system type: one of ext2, ext3, ext4, vfat,
+            fs_type (str): File system type: one of ext2, ext3, ext4, ffs, vfat,
                 fat12, fat16, fat32, exfat, fs_generic (which means vfat)
             size_mb (int): Size of file system in MB
             prefix (str): Prefix string of volume's file name
         """
         if fs_type not in ['fat12', 'fat16', 'fat32', 'vfat',
-                          'ext2', 'ext3', 'ext4',
+                          'ext2', 'ext3', 'ext4', 'ffs',
                           'exfat', 'fs_generic']:
             raise ValueError(f"Unsupported filesystem type '{fs_type}'")
 
@@ -208,6 +208,16 @@ class DiskHelper:
         self.cleanup()
 
 
+def mk_ffs(image, src_dir, version, endian, free_files=None, size_mb=8):
+    """Build a BSD FFS image with makefs and return its path."""
+    cmd = ['makefs', '-t', 'ffs', '-s', f'{size_mb}m', '-B', endian]
+    if free_files is not None:
+        cmd += ['-f', str(free_files)]
+    check_call(cmd + ['-o', f'version={version},bsize=4096,fsize=512',
+                      image, src_dir])
+    return image
+
+
 def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False):
     """Create a file system volume
 
@@ -229,6 +239,11 @@ def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False)
         fs_img = f'{prefix}.{fs_type}.img'
     fs_img = os.path.join(config.persistent_data_dir, fs_img)
 
+    if fs_type == 'ffs':
+        with tempfile.TemporaryDirectory() as empty:
+            return mk_ffs(fs_img, src_dir or empty, 2, 'little',
+                          free_files=16, size_mb=size // SIZE_GRAN)
+
     if fs_type == 'fat12':
         mkfs_opt = '-F 12'
     elif fs_type == 'fat16':
diff --git a/test/py/tests/test_fs/conftest.py b/test/py/tests/test_fs/conftest.py
index ba125cc7..e01b5c14 100644
--- a/test/py/tests/test_fs/conftest.py
+++ b/test/py/tests/test_fs/conftest.py
@@ -16,7 +16,7 @@ supported_fs_ext = ['fat12', 'fat16', 'fat32', 'exfat', 'fs_generic']
 supported_fs_fat = ['fat12', 'fat16']
 supported_fs_mkdir = ['fat12', 'fat16', 'fat32', 'exfat', 'fs_generic']
 supported_fs_unlink = ['fat12', 'fat16', 'fat32', 'exfat', 'fs_generic']
-supported_fs_symlink = ['ext4']
+supported_fs_symlink = ['ext4', 'ffs']
 supported_fs_rename = ['fat12', 'fat16', 'fat32', 'exfat', 'fs_generic']
 
 #
@@ -161,6 +161,10 @@ def check_ubconfig(config, fs_type):
         pytest.skip('.config feature "CMD_%s" not enabled' % fs_type.upper())
     if fs_type == 'fs_generic' or fs_type == 'exfat':
         return
+    if fs_type == 'ffs':
+        if not tool_is_in_path('makefs'):
+            pytest.skip('makefs not found')
+        return
     if not config.buildconfig.get('config_%s_write' % fs_type, None):
         pytest.skip('.config feature "%s_WRITE" not enabled'
         % fs_type.upper())
@@ -462,7 +466,10 @@ def fs_obj_symlink(request, u_boot_config):
     fs_ubtype = fstype_to_ubname(fs_type)
     check_ubconfig(u_boot_config, fs_ubtype)
 
-    fsh = FsHelper(u_boot_config, fs_type, 1024, '1GB')
+    if fs_type == 'ffs':
+        fsh = FsHelper(u_boot_config, fs_type, 32, '32MB')
+    else:
+        fsh = FsHelper(u_boot_config, fs_type, 1024, '1GB')
     try:
         fsh.setup()
 
@@ -490,9 +497,19 @@ def fs_obj_symlink(request, u_boot_config):
             % medium_file, shell=True).decode()
         md5val.extend([out.split()[0]])
 
+        if fs_type == 'ffs':
+            # FFS can follow links but cannot create them in U-Boot.
+            os.symlink(SMALL_FILE, small_file + '.link')
+            os.symlink(SMALL_FILE, small_file + '.link1')
+            os.symlink(f'/{SMALL_FILE}.link1',
+                       f'{fsh.srcdir}/SUBDIR/{SMALL_FILE}.link2')
+            os.symlink(f'SUBDIR/{SMALL_FILE}.link2', small_file + '.link3')
+            os.symlink('nowhere', f'{fsh.srcdir}/link')
         fsh.mk_fs()
 
     except CalledProcessError:
+        if fs_type == 'ffs':
+            raise
         pytest.skip('Setup failed for filesystem: ' + fs_type)
         return
     else:
diff --git a/test/py/tests/test_fs/test_ffs.py b/test/py/tests/test_fs/test_ffs.py
new file mode 100644
index 00000000..8130dddd
--- /dev/null
+++ b/test/py/tests/test_fs/test_ffs.py
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: GPL-2.0+ OR BSD-2-Clause
+# Copyright 2026 Behzat Erte <berte@netbsd.org>
+
+"""Read NetBSD FFS images via U-Boot's generic and FFS-specific commands."""
+
+import hashlib
+import shutil
+import struct
+
+import pytest
+
+from tests.fs_helper import mk_ffs
+
+pytestmark = [
+    pytest.mark.boardspec('sandbox'),
+    pytest.mark.buildconfigspec('cmd_ffs'),
+    pytest.mark.buildconfigspec('cmd_hash'),
+    pytest.mark.requiredtool('makefs'),
+]
+
+UFS_NDIRECT = 12
+UFS_SBLOCK_UFS1 = 8192
+UFS_SBLOCK_UFS2 = 65536
+UFS_SBLOCK_PIGGY = 262144
+UFS_SBLOCKS = (UFS_SBLOCK_UFS2, UFS_SBLOCK_UFS1, 0, UFS_SBLOCK_PIGGY)
+SB_MAGIC = 1372
+
+SECTOR_SIZE = 512
+PART_START = 2048
+MBR_PART_OFFSET = 446
+MBR_NETBSD = 0xa9
+
+
+@pytest.mark.parametrize('version', [1, 2])
+@pytest.mark.parametrize('endian', ['little', 'big'])
+def test_ffs_read(ubman, tmp_path, version, endian):
+    source = tmp_path / 'source'
+    boot = source / 'boot'
+    boot.mkdir(parents=True)
+    data = hashlib.shake_256(b'NetBSD FFS test').digest(4 * 1024 * 1024 + 128 * 1024 + 17)
+    (boot / 'netbsd').write_bytes(data)
+    (source / 'kernel').symlink_to('boot/netbsd')
+    image = mk_ffs(tmp_path / 'ffs.img', source, version, endian)
+
+    disk = tmp_path / 'disk.img'
+    mbr = bytearray(SECTOR_SIZE)
+    struct.pack_into('<B3xB3xII', mbr, MBR_PART_OFFSET, 0, MBR_NETBSD,
+                     PART_START, image.stat().st_size // SECTOR_SIZE)
+    mbr[-2:] = b'\x55\xaa'
+    with disk.open('wb') as out, image.open('rb') as volume:
+        out.write(mbr)
+        out.seek(PART_START * SECTOR_SIZE)
+        shutil.copyfileobj(volume, out)
+
+    addr = '1000000'
+    offset = UFS_NDIRECT * 4096 - 13
+    count = 2 * 4096 + 31
+    commands = [
+        f'host bind 0 {disk}',
+        'fstype host 0:1',
+        'ffsls host 0:1 /boot',
+        'ffssize host 0:1 /boot/netbsd',
+        'printenv filesize',
+        f'load host 0:1 {addr} /kernel',
+        f'hash sha256 {addr} {len(data):x}',
+        f'ffsload host 0:1 {addr} /boot/netbsd {count:x} {offset:x}',
+        f'hash sha256 {addr} {count:x}',
+        'if ffsload host 0:1 1000000 /missing; then echo UNEXPECTED; '
+        'else echo MISSING; fi',
+    ]
+    outputs = ubman.run_command_list(commands)
+    assert 'ffs' in outputs[1]
+    assert 'netbsd' in outputs[2]
+    assert f'filesize={len(data):x}' in outputs[4]
+    assert hashlib.sha256(data).hexdigest() in outputs[6]
+    assert hashlib.sha256(data[offset:offset + count]).hexdigest() in outputs[8]
+    assert 'MISSING' in outputs[9]
+    assert 'UNEXPECTED' not in outputs[9]
+
+    with disk.open('r+b') as out:
+        for location in UFS_SBLOCKS:
+            out.seek(PART_START * SECTOR_SIZE + location + SB_MAGIC)
+            out.write(bytes(4))
+    outputs = ubman.run_command_list([
+        f'host bind 0 {disk}',
+        'if ffssize host 0:1 /boot/netbsd; then echo UNEXPECTED; '
+        'else echo INVALID; fi',
+    ])
+    assert 'INVALID' in outputs[1]
+    assert 'UNEXPECTED' not in outputs[1]
diff --git a/test/py/tests/test_fs/test_symlink.py b/test/py/tests/test_fs/test_symlink.py
index 9ffd7e6e..591dd03c 100644
--- a/test/py/tests/test_fs/test_symlink.py
+++ b/test/py/tests/test_fs/test_symlink.py
@@ -24,12 +24,10 @@ class TestSymlink(object):
         """
         fs_type, fs_img, md5val = fs_obj_symlink
         with ubman.log.section('Test Case 1 - create link and read'):
-            output = ubman.run_command_list([
-                'host bind 0 %s' % fs_img,
-                'setenv filesize',
-                'ln host 0:0 %s /%s.link ' % (SMALL_FILE, SMALL_FILE),
-            ])
-            assert('' in ''.join(output))
+            ubman.run_command('host bind 0 %s' % fs_img)
+            ubman.run_command('setenv filesize')
+            if fs_type != 'ffs':
+                ubman.run_command(f'ln host 0:0 {SMALL_FILE} /{SMALL_FILE}.link')
 
             output = ubman.run_command_list([
                 '%sload host 0:0 %x /%s.link' % (fs_type, ADDR, SMALL_FILE),
@@ -49,16 +47,16 @@ class TestSymlink(object):
         """
         fs_type, fs_img, md5val = fs_obj_symlink
         with ubman.log.section('Test Case 2 - create chained links'):
-            output = ubman.run_command_list([
-                'host bind 0 %s' % fs_img,
-                'setenv filesize',
-                'ln host 0:0 %s /%s.link1 ' % (SMALL_FILE, SMALL_FILE),
-                'ln host 0:0 /%s.link1 /SUBDIR/%s.link2' % (
-                    SMALL_FILE, SMALL_FILE),
-                'ln host 0:0 SUBDIR/%s.link2 /%s.link3' % (
-                    SMALL_FILE, SMALL_FILE),
-            ])
-            assert('' in ''.join(output))
+            ubman.run_command('host bind 0 %s' % fs_img)
+            ubman.run_command('setenv filesize')
+            if fs_type != 'ffs':
+                ubman.run_command_list([
+                    'ln host 0:0 %s /%s.link1 ' % (SMALL_FILE, SMALL_FILE),
+                    'ln host 0:0 /%s.link1 /SUBDIR/%s.link2' % (
+                        SMALL_FILE, SMALL_FILE),
+                    'ln host 0:0 SUBDIR/%s.link2 /%s.link3' % (
+                        SMALL_FILE, SMALL_FILE),
+                ])
 
             output = ubman.run_command_list([
                 '%sload host 0:0 %x /%s.link3' % (fs_type, ADDR, SMALL_FILE),
@@ -77,6 +75,8 @@ class TestSymlink(object):
         Test Case 3 - replace file/link with link
         """
         fs_type, fs_img, md5val = fs_obj_symlink
+        if fs_type == 'ffs':
+            pytest.skip('FFS cannot replace links')
         with ubman.log.section('Test Case 1 - create link and read'):
             output = ubman.run_command_list([
                 'host bind 0 %s' % fs_img,
@@ -115,11 +115,10 @@ class TestSymlink(object):
         fs_type, fs_img, md5val = fs_obj_symlink
         with ubman.log.section('Test Case 1 - create link and read'):
 
-            output = ubman.run_command_list([
-                'setenv filesize',
-                'ln host 0:0 nowhere /link ',
-            ])
-            assert('' in ''.join(output))
+            ubman.run_command('host bind 0 %s' % fs_img)
+            ubman.run_command('setenv filesize')
+            if fs_type != 'ffs':
+                ubman.run_command('ln host 0:0 nowhere /link')
 
             output = ubman.run_command(
                 '%sload host 0:0 %x /link' %
diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index 3411bc0b..22a90f80 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -118,6 +118,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 	lz4 \
 	lzma-alone \
 	lzop \
+	makefs \
 	mount \
 	mtd-utils \
 	mtools \

-- 
2.56.1

