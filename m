Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14D5606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N8o5E6QS;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=2P0prion
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D7514053C;
	Mon, 21 Dec 2026 20:34:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mPQneN7-AF3a; Mon, 21 Dec 2026 20:34:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1286B40501
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797885273;
	b=AKKSeMW7kLxSQw8jMvCxw/aHHQ1JUm9CelpWv0yVpG4bho/8dslCsoPmSTN6CLMVrjHf
	 uz+/LjRu0xnFza1Pa1Lzm6QnL/NW6GoDaK5/ijSjwvO4wWuxvPd56Ud3VliXsDnqLZS0i
	 zOwriKBjVa8LbH1ZsftA4dr4CBJupdfE19OxUyMu23Yu0tVzBQigtbJHbDSshHWbmGkAq
	 Oojq4x4avZD3dzWTqQPIeK6FfpazHKQlqOCJxzGCQ20Z087tuBGiBBFh9zVnDD/FMqv1r
	 S6qQPJL9CmsSCsP8KKwFkvlXFJspHCLSYUD32oRIo1swnSch03IvYmSBSg9w8IwUHFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797885273;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JJwW/mIJHnuRGgLuwHzhR4IQPapwlJv93+puc2WIJQc=;
	b=RjAR/+xjeVrjsszGFLrA+es5AQAo6LSmzBKzB0N3XwJCIyF/3Jfo+N4Xcl43O/1Gf28W
	 PsuVITaKsRrtcdrfAVfbi/S1c/8EkSFAVOLWL3UWH996ED4trCzUZL1euN+yfjM164WeW
	 pZPrbbLYmJcOVDQOqh/hlIxYSZxOAZsyFTEZDSFoHVopLcZY1FPJsu/OCUR62mRxQsSbp
	 q06y9BG0f5P8bCfi0m+xMn+78JYj5nwFA73BY+xoQjneFOibLagtBF8okq0FUMeTGKRE0
	 BVIrykTUf3PjbSNWljn8jyhU3gDGnULpHVoa0qmRSMxa5lbRBx36Of5CTg3A/pR9iVQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797885273;
	bh=JJwW/mIJHnuRGgLuwHzhR4IQPapwlJv93+puc2WIJQc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N8o5E6QSj92pMauV3A9jMULq3YF0WERIUzYBiCfS8T+n2+XUucc5Ei5/NtClq1Z65
	 4JqiqZveEH71Lb6k6bRC3dDtSX9htIXqaw2ctE3pZf/XHHdybsDaQGVQxVAVCgJu5d
	 EKkNw7X5Rsa6jnQFWPxH6zjKY1fuAmBjE8HzW4AGZbdplKm6veJ3H2tjiss/Ex4ogs
	 mS5V7dCNoTU9bU2CjpFg9J2tjyeoAztZXNrnEdVkz2eg5PzQG0YG/JG6kJpXneUifu
	 AXKZ0JDGnMIrZNwxFN/ebdp2Rs1yQzfhtkzkpklK9hLafeitlcG3FCyzKRjkDJJHDg
	 LQrvgDphM7+YQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1286B40501;
	Mon, 21 Dec 2026 20:34:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CF916C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 42A704008E
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pBLJjzpYuISc for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 18:49:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0841A4016C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=2P0prion
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0841A4016C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:45 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797878985;
 bh=JJwW/mIJHnuRGgLuwHzhR4IQPapwlJv93+puc2WIJQc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=2P0prionoG0XdfXCv9wQBFFYL2XcZJp0s7KfNdwR6WgIWy9mUMjinDx4bCxFQk3yf
 7vPo+0OSI9XqRsXtwzf0irohfNq+S8LD9psPnoa+1EkiL+dVdTZVVfXFEoSNkjuduK
 Q0z7Jy7cIby3MzzsqyLUep76bZhaSO9O3VRODgx8=
Date: Mon, 21 Dec 2026 19:46:32 +0100
Subject: [PATCH v3 3/6] test: Exercise FFS reads on sandbox
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-bsd-ffs-v3-3-599863f51841@netbsd.org>
References: <20261221-bsd-ffs-v3-0-599863f51841@netbsd.org>
In-Reply-To: <20261221-bsd-ffs-v3-0-599863f51841@netbsd.org>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Mon, 21 Dec 2026 20:34:27 +0000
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
Changes in v3:
- Exercise symlink reads in the common filesystem tests.

Changes in v2:
- Build the image in fs_helper.py and move the read test to test_fs/.
---
 MAINTAINERS                           |  1 +
 configs/sandbox_defconfig             |  1 +
 test/py/tests/fs_helper.py            | 19 ++++++++-
 test/py/tests/test_fs/conftest.py     | 21 +++++++++-
 test/py/tests/test_fs/test_ffs.py     | 79 +++++++++++++++++++++++++++++++++++
 test/py/tests/test_fs/test_symlink.py | 41 +++++++++---------
 tools/docker/Dockerfile               |  1 +
 7 files changed, 138 insertions(+), 25 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5b4ee6afcab..b74f0f64772 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1077,6 +1077,7 @@ F:	cmd/ffs.c
 F:	doc/usage/cmd/ffs.rst
 F:	fs/ffs/
 F:	include/ffs.h
+F:	test/py/tests/test_fs/test_ffs.py
 
 FIRMWARE HANDOFF AND BLOBLIST
 M:	Raymond Mao <raymondmaoca@gmail.com>
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 626daa3f624..1b88c89d4b5 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -154,6 +154,7 @@ CONFIG_CMD_CBFS=y
 CONFIG_CMD_CRAMFS=y
 CONFIG_CMD_EROFS=y
 CONFIG_CMD_EXT4_WRITE=y
+CONFIG_CMD_FFS=y
 CONFIG_CMD_SQUASHFS=y
 CONFIG_CMD_MTDPARTS=y
 CONFIG_CMD_STACKPROTECTOR_TEST=y
diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
index 7bfc076f05f..94fc76cddd2 100644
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
index ba125cc7073..e01b5c14319 100644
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
index 00000000000..9eef6de46e9
--- /dev/null
+++ b/test/py/tests/test_fs/test_ffs.py
@@ -0,0 +1,79 @@
+# SPDX-License-Identifier: GPL-2.0+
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
+    # Place the filesystem at LBA 2048 in a NetBSD MBR partition.
+    disk = tmp_path / 'disk.img'
+    mbr = bytearray(512)
+    struct.pack_into('<B3xB3xII', mbr, 446, 0, 0xa9, 2048,
+                     image.stat().st_size // 512)
+    mbr[510:] = b'\x55\xaa'
+    with disk.open('wb') as out, image.open('rb') as volume:
+        out.write(mbr)
+        out.seek(2048 * 512)
+        shutil.copyfileobj(volume, out)
+
+    addr = '1000000'
+    offset = 12 * 4096 - 13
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
+        for location in (0, 8192, 65536, 262144):
+            out.seek(2048 * 512 + location + 1372)
+            out.write(bytes(4))
+    outputs = ubman.run_command_list([
+        f'host bind 0 {disk}',
+        'if ffssize host 0:1 /boot/netbsd; then echo UNEXPECTED; '
+        'else echo INVALID; fi',
+    ])
+    assert 'INVALID' in outputs[1]
+    assert 'UNEXPECTED' not in outputs[1]
diff --git a/test/py/tests/test_fs/test_symlink.py b/test/py/tests/test_fs/test_symlink.py
index 9ffd7e6e54d..591dd03cff2 100644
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
index 3411bc0b67f..22a90f8078c 100644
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

