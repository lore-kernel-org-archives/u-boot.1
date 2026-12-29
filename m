Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B366606A689
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xKp6yndL;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=TrwWgBnD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 07B1860879;
	Tue, 29 Dec 2026 14:25:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S1Lw_aSBoWEA; Tue, 29 Dec 2026 14:25:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7789F60707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554350;
	b=rFcgRAG19b9GNFPsH0NnTmyVFzBR7MQNHEeuxozC6ukWqaPYzaFfB6AMdP361DaWxqG7
	 /8auc1D70bybUBcxVV/3yDQOMC2JMB6lxBSxyF026WCpLV71wxJxDAENBOmjLsIX0T06a
	 dxDw0Lil73G4DsVpaYQfKNjP7Ykz+a4IxTuoRmT/y4p1GudYJ6jVtKR1Joq76dGwg/2z8
	 zXvXwhxkHoo4LCilUXpWBABPIqvNMy1ypv+lF0NQMakpvMKj9Ym38jBceAJODdEApO0cc
	 tNe5sX+AXAXGoVblaoOoiFmhIUd0bc7iRE9FGDTqgKytsw3rS+/OTg3lxipvUAuA+HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554350;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QngUgtEQZ8sx3NsLoAhnnwfyU7gDVMXlnKcHApJ6WNk=;
	b=RsNwXFV/zU5fWo2bWraMiJPbWgNU5Szy+k2mW5zgOXKAIR4q0YnwMoz1pgWNmOIIvtT7
	 DrvkQonzw5cGz789PVGSfwnGQx8CBuoI7KjW+PPUST9idato7k57PPPXLZZypXVsSqysd
	 +O//9jEiFeBEo0rGx6oG9FLcFE5XQLmz5PH7lVzYnvo+SJctgsMzPNkzP/8Le6VoxgYME
	 9EstYIOPW3ZsfhsK6aPTR5InTn1BmXZFUFjG/myDC5GiGh4lmV8aP8pNyRcdy2JtU3pEx
	 T7XU84TrHuAsnicWWLHhM+KPGJjwHrsexElTaX4zpmDOUV6/a+DIApfYsDYNn/Uj8sA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554350;
	bh=QngUgtEQZ8sx3NsLoAhnnwfyU7gDVMXlnKcHApJ6WNk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xKp6yndL5JbeLlLbMG6Q+5gwh5Txdp/yl2RZZXejA4Q4HVCb6lhcoRmB7Spkg2stX
	 cipFJXG+g+g6rl5ubHd5RL7jzWpjyZqD6Ops/HcZMX+j3rYUoI5lxn4nMJb8qnxmB9
	 82Alsvq/Sf4nEppoVz65tHM7Ix2l7zAuF5q6mBJXaLU19JndGEvMasef/VQSyEZdiP
	 SW4G2h0UNYOXca6cuUpxLFs+kMNKWvym556XQ4x9Fw0/2yYCFVsjkUx39RMBfEL2qs
	 afLMFtSUyvwXhqVhiyR/+ZxEQysrA3B+UoIrcDZym5SFGPxsSfY/Gl/AfxJOE56Saw
	 oUySHpMr+N5nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7789F60707;
	Tue, 29 Dec 2026 14:25:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 671E72A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5904380C6E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 87I8-GO0OMdR for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 12:56:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9FD7880C55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=199.233.217.200
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.233.217.200;
 helo=mail.netbsd.org; envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=TrwWgBnD
Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9FD7880C55
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:02 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1798548961;
 bh=QngUgtEQZ8sx3NsLoAhnnwfyU7gDVMXlnKcHApJ6WNk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=TrwWgBnDpM7dSbcJ3TnDsIhL5uUM9/fpyrGrH01Hm8WJ2yVGJ/a7ZLA0/YZWi+oPN
 dTV2ZZZBwqnXIyp7ACQDaIF72AHOtf+u3DBJCkj8dTVo8HoMVdLTs0EOyaOMHoq/vI
 ZoOPU88+RYDjNZ2VXhZMMMpaQymdf+4Wr6qf0kq8=
Date: Tue, 29 Dec 2026 13:54:54 +0100
Subject: [PATCH v4 6/6] test: Check FFS allocation and writes past EOF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bsd-ffs-v4-6-55aa49f29d46@netbsd.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Readback alone can miss accounting errors. Check the allocation
maps after growing files and directories and verify that pending
SUJ cleanup prevents writes. Enable write tests in sandbox.

Run the common filesystem tests on FFS too. Use ffswrite to populate
the sparse file so the test image stays small.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
Changes in v4:
- Accept FFSv2ea images and use the UFS2 magic for the SUJ test.
- Match the driver names for on-disk fields and flags.

Changes in v3:
- Use the existing basic filesystem tests for FFS.

Changes in v2:
- Move the write tests to test_fs/ and use the shared image helper.
---
 configs/sandbox_defconfig         |   1 +
 test/py/tests/test_fs/conftest.py |  37 ++-
 test/py/tests/test_fs/test_ffs.py | 655 +++++++++++++++++++++++++++++++++++++-
 3 files changed, 685 insertions(+), 8 deletions(-)

diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index c119acd8..22e8f2c7 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -402,6 +402,7 @@ CONFIG_WDT_FTWDT010=y
 CONFIG_FS_CBFS=y
 CONFIG_FS_EXFAT=y
 CONFIG_FS_CRAMFS=y
+CONFIG_FS_FFS_WRITE=y
 CONFIG_ADDR_MAP=y
 CONFIG_PANIC_HANG=y
 CONFIG_PMBUS=y
diff --git a/test/py/tests/test_fs/conftest.py b/test/py/tests/test_fs/conftest.py
index e01b5c14..7db146c3 100644
--- a/test/py/tests/test_fs/conftest.py
+++ b/test/py/tests/test_fs/conftest.py
@@ -11,7 +11,7 @@ from fstest_defs import *
 # pylint: disable=E0611
 from tests.fs_helper import FsHelper
 
-supported_fs_basic = ['fat16', 'fat32', 'exfat', 'ext4', 'fs_generic']
+supported_fs_basic = ['fat16', 'fat32', 'exfat', 'ext4', 'ffs', 'fs_generic']
 supported_fs_ext = ['fat12', 'fat16', 'fat32', 'exfat', 'fs_generic']
 supported_fs_fat = ['fat12', 'fat16']
 supported_fs_mkdir = ['fat12', 'fat16', 'fat32', 'exfat', 'fs_generic']
@@ -185,6 +185,27 @@ def tool_is_in_path(tool):
             return True
     return False
 
+def mk_ffs_basic(fsh, big_file):
+    """Use ffswrite to preserve the holes that makefs would fill."""
+    with open(big_file, 'rb') as src:
+        os.unlink(big_file)
+        fsh.mk_fs()
+        commands = [f'host bind 0 {fsh.fs_img}']
+        regions = [(0, 1), (2047, 2), (2499, 1)]
+        for start, count in regions:
+            pos, size = start << 20, count << 20
+            src.seek(pos)
+            chunk = os.path.join(fsh.srcdir, str(start))
+            with open(chunk, 'wb') as out:
+                out.write(src.read(size))
+            commands += [
+                f'host load hostfs - {ADDR:x} {chunk}',
+                f'ffswrite host 0:0 {ADDR:x} /{BIG_FILE} {size:x} {pos:x}',
+            ]
+        output = check_output(['./u-boot', '-T', '-c', ' && '.join(commands)],
+                              cwd=fsh.config.build_dir)
+        assert output.count(b'bytes written') == len(regions), output
+
 #
 # Fixture for basic fs test
 #     derived from test/fs/fs-test.sh
@@ -208,7 +229,12 @@ def fs_obj_basic(request, u_boot_config):
     fs_ubtype = fstype_to_ubname(fs_type)
     check_ubconfig(u_boot_config, fs_ubtype)
 
-    fsh = FsHelper(u_boot_config, fs_type, 3072, '3GB')
+    if fs_type == 'ffs':
+        if not u_boot_config.buildconfig.get('config_fs_ffs_write'):
+            pytest.skip('FS_FFS_WRITE not enabled')
+        fsh = FsHelper(u_boot_config, fs_type, 32, '32MB')
+    else:
+        fsh = FsHelper(u_boot_config, fs_type, 3072, '3GB')
     try:
         fsh.setup()
 
@@ -270,9 +296,14 @@ def fs_obj_basic(request, u_boot_config):
             % big_file, shell=True).decode()
         md5val.append(out.split()[0])
 
-        fsh.mk_fs()
+        if fs_type == 'ffs':
+            mk_ffs_basic(fsh, big_file)
+        else:
+            fsh.mk_fs()
 
     except CalledProcessError as err:
+        if fs_type == 'ffs':
+            raise
         pytest.skip('Setup failed for filesystem: ' + fs_type + '. {}'.format(err))
         return
     else:
diff --git a/test/py/tests/test_fs/test_ffs.py b/test/py/tests/test_fs/test_ffs.py
index 8130dddd..0d1497cd 100644
--- a/test/py/tests/test_fs/test_ffs.py
+++ b/test/py/tests/test_fs/test_ffs.py
@@ -1,10 +1,11 @@
 # SPDX-License-Identifier: GPL-2.0+ OR BSD-2-Clause
 # Copyright 2026 Behzat Erte <berte@netbsd.org>
 
-"""Read NetBSD FFS images via U-Boot's generic and FFS-specific commands."""
+"""Exercise BSD FFS images via U-Boot's generic and FFS-specific commands."""
 
 import hashlib
 import shutil
+import stat
 import struct
 
 import pytest
@@ -18,17 +19,323 @@ pytestmark = [
     pytest.mark.requiredtool('makefs'),
 ]
 
+SECTOR_SIZE = 512
+PART_START = 2048
+MBR_PART_OFFSET = 446
+MBR_NETBSD = 0xa9
+
+UFS1_MAGIC = 0x011954
+UFS2_MAGIC = 0x19540119
+UFS2EA_MAGIC = 0x19012038
+UFS2_MAGICS = (UFS2_MAGIC, UFS2EA_MAGIC)
+UFS_ROOT_INO = 2
 UFS_NDIRECT = 12
+UFS_NINDIRECT = 3
+UFS_MAXFRAG = 8
+UFS_CG_MAGIC = 0x090255
+UFS_CSUM_SIZE = 16
+UFS_CSUM_NBFREE = 4
+
+FREEBSD_FS_SOFTDEP = 0x0002
+FREEBSD_FS_SUJ = 0x0008
+FREEBSD_FS_METACKHASH = 0x0200
+
 UFS_SBLOCK_UFS1 = 8192
 UFS_SBLOCK_UFS2 = 65536
 UFS_SBLOCK_PIGGY = 262144
 UFS_SBLOCKS = (UFS_SBLOCK_UFS2, UFS_SBLOCK_UFS1, 0, UFS_SBLOCK_PIGGY)
+
+UFS1_INODE_SIZE = 128
+UFS1_SIZE = 8
+UFS1_DB = 40
+UFS1_BLOCKS = 104
+UFS2_INODE_SIZE = 256
+UFS2_SIZE = 16
+UFS2_BLOCKS = 24
+UFS2_DB = 112
+
+SB_SBLKNO = 8
+SB_CBLKNO = 12
+SB_IBLKNO = 16
+SB_DBLKNO = 20
+SB_NCG = 44
+SB_BSIZE = 48
+SB_FSIZE = 52
+SB_FRAG = 56
+SB_CSSIZE = 156
+SB_IPG = 184
+SB_FPG = 188
+SB_OLD_CSUM = 192
+SB_CLEAN = 209
+SB_UNREFS = 864
+SB_TOTAL_NBFREE = 1016
+SB_CSADDR = 1096
+SB_MTIME = 1208
+SB_SUJFREE = 1216
+SB_FLAGS = 1312
+SB_CONTIGSUMSIZE = 1316
+SB_MAXSYMLINKLEN = 1320
 SB_MAGIC = 1372
 
-SECTOR_SIZE = 512
-PART_START = 2048
-MBR_PART_OFFSET = 446
-MBR_NETBSD = 0xa9
+CG_MAGIC = 4
+CG_NUMBER = 12
+CG_NDBLK = 20
+CG_CSUM = 24
+CG_FRAGSUM = 52
+CG_IUSEDOFF = 92
+CG_FREEOFF = 96
+CG_CLUSTERSUMOFF = 104
+CG_CLUSTERMAPOFF = 108
+CG_NCLUSTERBLKS = 112
+CG_INITEDIBLK = 120
+
+
+def _superblock(disk, version, endian='little'):
+    magics = UFS2_MAGICS if version == 2 else (UFS1_MAGIC,)
+    locations = (UFS_SBLOCK_UFS1,)
+    if version == 2:
+        locations = (UFS_SBLOCK_UFS2, UFS_SBLOCK_UFS1)
+    for at in locations:
+        start = at + SB_MAGIC
+        if int.from_bytes(disk[start:start + 4], endian) in magics:
+            return at
+    pytest.fail('Unable to find the test image superblock')
+
+
+def check_ffs(path, offset=0):
+    """Return a list of inconsistencies of the FFS volume at offset in path."""
+    with open(path, 'rb') as stream:
+        stream.seek(offset)
+        disk = stream.read()
+    for location in UFS_SBLOCKS:
+        for order in '<>':
+            magic = struct.unpack_from(order + 'I', disk, location + SB_MAGIC)[0]
+            if magic in UFS2_MAGICS or \
+                    magic == UFS1_MAGIC and location != UFS_SBLOCK_UFS2:
+                break
+        else:
+            continue
+        break
+    else:
+        return ['no superblock']
+    v2 = magic != UFS1_MAGIC
+
+    def u16(at):
+        return struct.unpack_from(order + 'H', disk, at)[0]
+
+    def u32(at):
+        return struct.unpack_from(order + 'I', disk, at)[0]
+
+    def i32(at):
+        return struct.unpack_from(order + 'i', disk, at)[0]
+
+    def u64(at):
+        return struct.unpack_from(order + 'Q', disk, at)[0]
+
+    sb = location
+    sblkno, cblkno = u32(sb + SB_SBLKNO), u32(sb + SB_CBLKNO)
+    iblkno, dblkno = u32(sb + SB_IBLKNO), u32(sb + SB_DBLKNO)
+    ncg, bsize = u32(sb + SB_NCG), u32(sb + SB_BSIZE)
+    fsize, frag = u32(sb + SB_FSIZE), u32(sb + SB_FRAG)
+    cssize = u32(sb + SB_CSSIZE)
+    ipg, fpg = u32(sb + SB_IPG), u32(sb + SB_FPG)
+    contig = i32(sb + SB_CONTIGSUMSIZE)
+    maxsymlink = i32(sb + SB_MAXSYMLINKLEN)
+    csaddr = u64(sb + SB_CSADDR)
+    isize = UFS2_INODE_SIZE if v2 else UFS1_INODE_SIZE
+    psize = 8 if v2 else 4
+    size_off = UFS2_SIZE if v2 else UFS1_SIZE
+    blocks_off = UFS2_BLOCKS if v2 else UFS1_BLOCKS
+    db = UFS2_DB if v2 else UFS1_DB
+    nindir = bsize // psize
+    errors = []
+    if disk[sb + SB_CLEAN] != 1:
+        errors.append('superblock not clean')
+    used = bytearray(ncg * fpg)
+
+    def mark(start, count, owner):
+        for f in range(start, start + count):
+            if f >= len(used):
+                errors.append(f'{owner}: fragment {f} out of range')
+                return
+            if used[f]:
+                errors.append(f'{owner}: fragment {f} allocated twice')
+            used[f] = 1
+
+    for c in range(ncg):
+        # Space before the backup superblock holds data in all but cg 0.
+        low = sblkno if c else 0
+        mark(c * fpg + low, dblkno - low, f'cg {c} metadata')
+    mark(csaddr, -(-cssize // fsize), 'summary')
+
+    def ptr(raw, i):
+        return struct.unpack_from(order + ('Q' if v2 else 'I'), raw, i * psize)[0]
+
+    inode_used = [0] * ncg
+    for c in range(ncg):
+        for n in range(ipg):
+            number = c * ipg + n
+            at = (c * fpg + iblkno + (n // (bsize // isize)) * frag) * fsize + \
+                (n % (bsize // isize)) * isize
+            raw = disk[at:at + isize]
+            mode = struct.unpack_from(order + 'H', raw, 0)[0]
+            if not mode:
+                continue
+            inode_used[c] += 1
+            size = struct.unpack_from(order + 'Q', raw, size_off)[0]
+            blocks = struct.unpack_from(order + ('Q' if v2 else 'I'), raw, blocks_off)[0]
+            pointers = raw[db:db + (UFS_NDIRECT + UFS_NINDIRECT) * psize]
+            if stat.S_ISLNK(mode) and size < maxsymlink and not blocks:
+                continue
+            owner = f'inode {number}'
+            count = 0
+            last = (size - 1) // bsize if size else -1
+            for lbn in range(min(UFS_NDIRECT, last + 1)):
+                p = ptr(pointers, lbn)
+                if not p:
+                    continue
+                n = frag if lbn < last else -(-(size - lbn * bsize) // fsize)
+                if p % frag + n > frag:
+                    errors.append(f'{owner}: block {lbn} crosses a block')
+                mark(p, n, owner)
+                count += n
+            for p in range(UFS_NDIRECT, UFS_NDIRECT + UFS_NINDIRECT):
+                count += _walk(ptr(pointers, p), p - UFS_NDIRECT, owner, mark, ptr,
+                                  disk, fsize, bsize, frag, nindir, errors)
+            for lbn in range(last + 1, UFS_NDIRECT):
+                if ptr(pointers, lbn):
+                    errors.append(f'{owner}: block {lbn} past end of file')
+            sectors = count * (fsize // SECTOR_SIZE)
+            if blocks != sectors:
+                errors.append(f'{owner}: di_blocks {blocks} != {sectors}')
+
+    totals = [0, 0, 0]
+    for c in range(ncg):
+        cg = (c * fpg + cblkno) * fsize
+        if u32(cg + CG_MAGIC) != UFS_CG_MAGIC or u32(cg + CG_NUMBER) != c:
+            errors.append(f'cg {c}: bad header')
+            continue
+        ndblk = u32(cg + CG_NDBLK)
+        freeoff, iusedoff = u32(cg + CG_FREEOFF), u32(cg + CG_IUSEDOFF)
+        nbfree = nffree = 0
+        frsum = [0] * UFS_MAXFRAG
+        free_blocks = []
+        for base in range(0, ndblk, frag):
+            bits = [not used[c * fpg + base + i] if base + i < ndblk else False
+                    for i in range(frag)]
+            for i, bit in enumerate(bits):
+                if base + i < ndblk and bool(disk[cg + freeoff + (base + i) // 8] &
+                                             (1 << ((base + i) % 8))) != bit:
+                    errors.append(f'cg {c}: free map bit {base + i} is {not bit}, '
+                                  f'expected {bit}')
+            if all(bits):
+                nbfree += 1
+                free_blocks.append(True)
+                continue
+            if base + frag <= ndblk:
+                free_blocks.append(False)
+            run = 0
+            for bit in bits + [False]:
+                if bit:
+                    run += 1
+                    continue
+                if run:
+                    frsum[run] += 1
+                    nffree += run
+                run = 0
+        for i in range(1, min(frag, UFS_MAXFRAG)):
+            stored = i32(cg + CG_FRAGSUM + i * 4)
+            if stored != frsum[i]:
+                errors.append(f'cg {c}: frsum[{i}] {stored} != {frsum[i]}')
+        ninodes = ipg - sum(bin(b).count('1') for b in disk[cg + iusedoff:cg + iusedoff + ipg // 8])
+        cs = struct.unpack_from(order + '3I', disk, cg + CG_CSUM + UFS_CSUM_NBFREE)
+        if cs != (nbfree, ninodes, nffree):
+            errors.append(f'cg {c}: csum (nbfree, nifree, nffree) {cs} != '
+                          f'{(nbfree, ninodes, nffree)}')
+        summary = csaddr * fsize + c * UFS_CSUM_SIZE
+        if struct.unpack_from(order + '3I', disk, summary + UFS_CSUM_NBFREE) != cs:
+            errors.append(f'cg {c}: summary area differs from cylinder group')
+        for n in range(ipg if not v2 else u32(cg + CG_INITEDIBLK)):
+            bit = bool(disk[cg + iusedoff + n // 8] & (1 << (n % 8)))
+            at = (c * fpg + iblkno + (n // (bsize // isize)) * frag) * fsize + \
+                (n % (bsize // isize)) * isize
+            mode = u16(at)
+            if bit != bool(mode) and c * ipg + n > UFS_ROOT_INO:
+                errors.append(f'cg {c}: inode map bit {n} is {bit}')
+        if contig > 0:
+            sumoff, mapoff = u32(cg + CG_CLUSTERSUMOFF), u32(cg + CG_CLUSTERMAPOFF)
+            nclusters = u32(cg + CG_NCLUSTERBLKS)
+            sums = [0] * (contig + 1)
+            run = 0
+            for b in range(nclusters):
+                bit = bool(disk[cg + mapoff + b // 8] & (1 << (b % 8)))
+                if bit != free_blocks[b]:
+                    errors.append(f'cg {c}: cluster bit {b} is {bit}')
+                if free_blocks[b]:
+                    run += 1
+                    continue
+                if run:
+                    sums[min(run, contig)] += 1
+                run = 0
+            if run:
+                sums[min(run, contig)] += 1
+            for i in range(1, contig + 1):
+                if i32(cg + sumoff + i * 4) != sums[i]:
+                    errors.append(f'cg {c}: cluster sum[{i}] {i32(cg + sumoff + i * 4)} '
+                                  f'!= {sums[i]}')
+        totals[0] += nbfree
+        totals[1] += ninodes
+        totals[2] += nffree
+    stored = struct.unpack_from(order + '3Q', disk, sb + SB_TOTAL_NBFREE)
+    if stored != tuple(totals):
+        errors.append(f'superblock totals {stored} != {tuple(totals)}')
+    if not v2 and struct.unpack_from(order + '3I', disk,
+                                     sb + SB_OLD_CSUM + UFS_CSUM_NBFREE) != tuple(totals):
+        errors.append('UFS1 old summary totals differ')
+    return errors
+
+
+def _walk(p, level, owner, mark, ptr, disk, fsize, bsize, frag, nindir, errors):
+    """Mark an indirect tree; return the number of fragments it holds."""
+    if not p:
+        return 0
+    if p % frag:
+        errors.append(f'{owner}: unaligned indirect block {p}')
+    mark(p, frag, owner)
+    count = frag
+    raw = disk[p * fsize:p * fsize + bsize]
+    for i in range(nindir):
+        child = ptr(raw, i)
+        if not child:
+            continue
+        if level:
+            count += _walk(child, level - 1, owner, mark, ptr, disk, fsize,
+                          bsize, frag, nindir, errors)
+        else:
+            mark(child, frag, owner)
+            count += frag
+    return count
+
+
+def _error_keys(image):
+    """check_ffs() results without the values, to compare two states."""
+    return {error.split(' != ')[0].rsplit(' ', 1)[0] if ' != ' in error else error
+            for error in check_ffs(image)}
+
+
+_BASELINE = {}
+
+
+def make_ffs(tmp_path, source, version, endian='little', free_files=16):
+    image = mk_ffs(tmp_path / 'ffs.img', source, version, endian, free_files)
+    # Some makefs ports write fields in the wrong byte order; writes must not
+    # add to what was inconsistent before.
+    _BASELINE[image] = _error_keys(image)
+    return image
+
+
+def assert_consistent(image):
+    assert _error_keys(image) <= _BASELINE[image], check_ffs(image)
 
 
 @pytest.mark.parametrize('version', [1, 2])
@@ -88,3 +395,341 @@ def test_ffs_read(ubman, tmp_path, version, endian):
     ])
     assert 'INVALID' in outputs[1]
     assert 'UNEXPECTED' not in outputs[1]
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+@pytest.mark.parametrize('endian', ['little', 'big'])
+def test_ffs_overwrite(ubman, tmp_path, version, endian):
+    source = tmp_path / 'source'
+    source.mkdir()
+    data = hashlib.shake_256(b'FFS overwrite test').digest(64 * 1024 + 17)
+    (source / 'data').write_bytes(data)
+    image = make_ffs(tmp_path, source, version, endian)
+
+    addr = '1000000'
+    offset = UFS_NDIRECT * 4096 - 13
+    count = 1025
+    output = ubman.run_command_list([
+        f'host bind 0 {image}',
+        f'mw.b {addr} 5a {count:x}',
+        f'ffswrite host 0:0 {addr} /data {count:x} {offset:x}',
+        f'if ffswrite host 0:0 {addr} /data 1 7fffffffffffff00; then echo BAD; '
+        'else echo RANGE_REJECTED; fi',
+        f'if ffswrite host 0:0 {addr} /no-directory/missing 1; then echo BAD; '
+        'else echo MISSING_REJECTED; fi',
+        f'ffsload host 0:0 {addr} /data',
+        f'hash sha256 {addr} {len(data):x}',
+    ])
+    expected = data[:offset] + b'Z' * count + data[offset + count:]
+    assert f'{count} bytes written' in output[2]
+    assert 'RANGE_REJECTED' in output[3]
+    assert 'MISSING_REJECTED' in output[4]
+    assert hashlib.sha256(expected).hexdigest() in output[6]
+
+    gap = 600
+    output = ubman.run_command_list([
+        f'mw.b {addr} 61 12',
+        f'ffswrite host 0:0 {addr} /data 12 {len(data) + gap:x}',
+        f'ffsload host 0:0 {addr} /data',
+        f'hash sha256 {addr} {len(data) + gap + 0x12:x}',
+    ])
+    assert '18 bytes written' in output[1]
+    extended = expected + bytes(gap) + b'a' * 0x12
+    assert hashlib.sha256(extended).hexdigest() in output[3]
+    assert_consistent(image)
+
+    sb = _superblock(image.read_bytes(), version, endian)
+    with image.open('r+b') as out:
+        out.seek(sb + SB_CLEAN)
+        out.write(bytes(1))
+    output = ubman.run_command_list([
+        f'host bind 0 {image}',
+        f'if ffswrite host 0:0 {addr} /data 1; then echo BAD; '
+        'else echo DIRTY_REJECTED; fi',
+        f'ffsload host 0:0 {addr} /data',
+        f'hash sha256 {addr} {len(extended):x}',
+    ])
+    assert 'DIRTY_REJECTED' in output[1]
+    assert hashlib.sha256(extended).hexdigest() in output[3]
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('endian', ['little', 'big'])
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_allocate(ubman, tmp_path, endian, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    (source / 'full').write_bytes(bytes(4096))
+    image = make_ffs(tmp_path, source, version, endian)
+
+    addr = '1000000'
+    outputs = ubman.run_command_list([
+        f'host bind 0 {image}',
+        f'mw.b {addr} 5a e201',
+        f'ffswrite host 0:0 {addr} /full 1000 1000',
+        f'ffswrite host 0:0 {addr} /created e201',
+        f'ffsload host 0:0 {addr} /full',
+        f'hash sha256 {addr} 2000',
+        f'ffsload host 0:0 {addr} /created',
+        f'hash sha256 {addr} e201',
+        f'ffswrite host 0:0 {addr} /empty 0',
+        'ffssize host 0:0 /empty',
+        'printenv filesize',
+    ])
+    assert '4096 bytes written' in outputs[2]
+    assert '57857 bytes written' in outputs[3]
+    assert hashlib.sha256(bytes(4096) + b'Z' * 4096).hexdigest() in outputs[5]
+    assert hashlib.sha256(b'Z' * 57857).hexdigest() in outputs[7]
+    assert '0 bytes written' in outputs[8]
+    assert 'filesize=0' in outputs[10]
+    assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_allocate_double_indirect(ubman, tmp_path, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    block_size = 4096
+    fanout = block_size // (4 if version == 1 else 8)
+    size = (UFS_NDIRECT + fanout) * block_size
+    (source / 'tail').write_bytes(bytes(size))
+    image = make_ffs(tmp_path, source, version)
+
+    addr = '1000000'
+    outputs = ubman.run_command_list([
+        f'host bind 0 {image}',
+        f'mw.b {addr} 5a 1201',
+        f'ffswrite host 0:0 {addr} /tail 1201 {size:x}',
+        f'ffsload host 0:0 {addr} /tail 1201 {size:x}',
+        f'hash sha256 {addr} 1201',
+    ])
+    assert '4609 bytes written' in outputs[2]
+    assert hashlib.sha256(b'Z' * 4609).hexdigest() in outputs[4]
+    assert_consistent(image)
+
+
+def _run(ubman, commands):
+    outputs = ubman.run_command_list(commands)
+    for command, output in zip(commands, outputs):
+        assert 'Unable to write' not in output, (command, output)
+        assert 'Error' not in output, (command, output)
+    return outputs
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('endian', ['little', 'big'])
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_grow_tail(ubman, tmp_path, endian, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    small = hashlib.shake_256(b'small').digest(1000)
+    five = hashlib.shake_256(b'five').digest(5000)
+    (source / 'a-small').write_bytes(small)
+    (source / 'b-neighbour').write_bytes(bytes(1000))
+    (source / 'c-five').write_bytes(five)
+    image = make_ffs(tmp_path, source, version, endian)
+
+    addr = '1000000'
+    hole = 20000
+    _run(ubman, [
+        f'host bind 0 {image}',
+        f'mw.b {addr} 61 1000',
+        f'ffswrite host 0:0 {addr} /a-small 1 {len(small):x}',
+        f'ffswrite host 0:0 {addr} /a-small 258 {len(small) + 1:x}',
+        # The final 904-byte fragment run becomes a whole block.
+        f'ffswrite host 0:0 {addr} /c-five f00 {len(five):x}',
+        # Blocks 1 to 3 stay holes; block 0 must become whole.
+        f'mw.b {addr} 62 100',
+        f'ffswrite host 0:0 {addr} /a-small 100 {hole:x}',
+        f'mw.b {addr} 63 10',
+        f'ffswrite host 0:0 {addr} /a-small 10 {2 * 4096 + 7:x}',
+    ])
+    grown = small + b'a' * (1 + 0x258)
+    expected = bytearray(grown + bytes(hole - len(grown)) + b'b' * 0x100)
+    expected[2 * 4096 + 7:2 * 4096 + 7 + 0x10] = b'c' * 0x10
+    five_grown = five + b'a' * 0xf00
+    outputs = _run(ubman, [
+        'ffssize host 0:0 /a-small',
+        'printenv filesize',
+        f'ffsload host 0:0 {addr} /a-small',
+        f'hash sha256 {addr} {len(expected):x}',
+        f'ffsload host 0:0 {addr} /c-five',
+        f'hash sha256 {addr} {len(five_grown):x}',
+        f'ffsload host 0:0 {addr} /b-neighbour',
+        f'hash sha256 {addr} {1000:x}',
+    ])
+    assert f'filesize={len(expected):x}' in outputs[1]
+    assert hashlib.sha256(expected).hexdigest() in outputs[3]
+    assert hashlib.sha256(five_grown).hexdigest() in outputs[5]
+    assert hashlib.sha256(bytes(1000)).hexdigest() in outputs[7]
+    assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_grow_directory(ubman, tmp_path, version):
+    source = tmp_path / 'source'
+    (source / 'sub').mkdir(parents=True)
+    image = make_ffs(tmp_path, source, version, free_files=300)
+
+    names = [f'/file-{n:03}' for n in range(220)]
+    names += [f'/sub/entry-{n:02}' for n in range(30)]
+    addr = '1000000'
+    commands = [f'host bind 0 {image}', f'mw.b {addr} 5a 1']
+    for start in range(0, len(names), 25):
+        group = ' '.join(names[start:start + 25])
+        commands.append(f'for f in {group}; do '
+                        f'ffswrite host 0:0 {addr} $f 1 || echo FAILED $f; done')
+    commands += ['ffsls host 0:0 /', 'ffsls host 0:0 /sub',
+                 f'ffsload host 0:0 {addr} /file-219', 'ffssize host 0:0 /sub/entry-29',
+                 'printenv filesize']
+    outputs = _run(ubman, commands)
+    assert not any('FAILED' in output for output in outputs)
+    assert '220 file(s)' in outputs[-5] or 'file-219' in outputs[-5]
+    for name in names:
+        listing = outputs[-5] if name.count('/') == 1 else outputs[-4]
+        assert name.rsplit('/', 1)[1] in listing
+    assert '1 bytes read' in outputs[-3]
+    assert 'filesize=1' in outputs[-1]
+    assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_triple_indirect(ubman, tmp_path, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    (source / 'sparse').write_bytes(b'head')
+    image = make_ffs(tmp_path, source, version)
+
+    fanout = 4096 // (4 if version == 1 else 8)
+    start = (UFS_NDIRECT + fanout + fanout * fanout) * 4096 + 4000
+    data = hashlib.shake_256(b'triple').digest(4096 + 200)
+    data_file = tmp_path / 'data'
+    data_file.write_bytes(data)
+    addr = '1000000'
+    outputs = _run(ubman, [
+        f'host bind 0 {image}',
+        f'host load hostfs - {addr} {data_file}',
+        f'ffswrite host 0:0 {addr} /sparse {len(data):x} {start:x}',
+        'ffssize host 0:0 /sparse',
+        'printenv filesize',
+        f'ffsload host 0:0 {addr} /sparse {len(data):x} {start:x}',
+        f'hash sha256 {addr} {len(data):x}',
+        f'ffsload host 0:0 {addr} /sparse 2000 {start - 0x1000:x}',
+        f'hash sha256 {addr} 2000',
+        f'ffsload host 0:0 {addr} /sparse 4 0',
+        f'hash sha256 {addr} 4',
+    ])
+    assert f'{len(data)} bytes written' in outputs[2]
+    assert f'filesize={start + len(data):x}' in outputs[4]
+    assert hashlib.sha256(data).hexdigest() in outputs[6]
+    expected = bytes(0x1000) + data[:0x1000]
+    assert hashlib.sha256(expected).hexdigest() in outputs[8]
+    assert hashlib.sha256(b'head').hexdigest() in outputs[10]
+    assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+def test_ffs_journaled_flags(ubman, tmp_path):
+    source = tmp_path / 'source'
+    source.mkdir()
+    (source / 'file').write_bytes(b'x' * 100)
+    image = make_ffs(tmp_path, source, 2)
+    sb = _superblock(image.read_bytes(), 2)
+    with image.open('r+b') as out:
+        out.seek(sb + SB_MAGIC)
+        out.write(UFS2_MAGIC.to_bytes(4, 'little'))
+        flags = FREEBSD_FS_SOFTDEP | FREEBSD_FS_SUJ | FREEBSD_FS_METACKHASH
+        out.seek(sb + SB_FLAGS)
+        out.write(flags.to_bytes(4, 'little'))
+        out.seek(sb + SB_MTIME)
+        out.write((1000).to_bytes(8, 'little'))
+    clean = image.read_bytes()
+
+    addr = '1000000'
+    _run(ubman, [
+        f'host bind 0 {image}',
+        f'mw.b {addr} 5a 2000',
+        f'ffswrite host 0:0 {addr} /file 2000 64',
+        f'ffswrite host 0:0 {addr} /new 2000',
+    ])
+    raw = image.read_bytes()
+    assert struct.unpack_from('<I', raw, sb + SB_FLAGS)[0] == flags
+    assert raw[sb + SB_CLEAN] == 1
+    mtime = struct.unpack_from('<Q', raw, sb + SB_MTIME)[0]
+    assert mtime > 1000
+    assert_consistent(image)
+
+    for field, size in ((SB_SUJFREE, 4), (SB_UNREFS, 8)):
+        damaged = bytearray(clean)
+        damaged[sb + field:sb + field + size] = (1).to_bytes(size, 'little')
+        image.write_bytes(damaged)
+        outputs = ubman.run_command_list([
+            f'host bind 0 {image}',
+            f'if ffswrite host 0:0 {addr} /file 1 64; then echo BAD; '
+            'else echo PENDING_REJECTED; fi',
+        ])
+        assert 'PENDING_REJECTED' in outputs[1]
+        assert image.read_bytes() == damaged
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_unallocated_tail(ubman, tmp_path, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    (source / 'hole').touch()
+    image = make_ffs(tmp_path, source, version)
+    raw = bytearray(image.read_bytes())
+    sb = _superblock(raw, version)
+    fsize = struct.unpack_from('<I', raw, sb + SB_FSIZE)[0]
+    first = struct.unpack_from('<I', raw, sb + SB_IBLKNO)[0] * fsize
+    stride = UFS1_INODE_SIZE if version == 1 else UFS2_INODE_SIZE
+    size_off = UFS1_SIZE if version == 1 else UFS2_SIZE
+    ipg = struct.unpack_from('<I', raw, sb + SB_IPG)[0]
+    inode, = [at for at in range(first, first + ipg * stride, stride)
+              if stat.S_ISREG(struct.unpack_from('<H', raw, at)[0])]
+    struct.pack_into('<Q', raw, inode + size_off, 1000)
+    for offset in (0, 1000, 4096):
+        image.write_bytes(raw)
+        expected = bytearray(max(1000, offset + 1))
+        expected[offset] = 0x5a
+        outputs = _run(ubman, [
+            f'host bind 0 {image}',
+            'mw.b 1000000 5a 1',
+            f'ffswrite host 0:0 1000000 /hole 1 {offset:x}',
+            'ffsload host 0:0 1000000 /hole',
+            f'hash sha256 1000000 {len(expected):x}',
+        ])
+        assert hashlib.sha256(expected).hexdigest() in outputs[-1]
+        assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+def test_ffs_reject_before_create(ubman, tmp_path):
+    """Invalid zero-length writes and ambiguous quota2 must leave no changes."""
+    source = tmp_path / 'source'
+    source.mkdir()
+    image = make_ffs(tmp_path, source, 2)
+    raw = bytearray(image.read_bytes())
+    sb = _superblock(raw, 2)
+    for flags, args in ((0, '0 1'), (FREEBSD_FS_METACKHASH, '1 0')):
+        struct.pack_into('<I', raw, sb + SB_FLAGS, flags)
+        image.write_bytes(raw)
+        outputs = ubman.run_command_list([
+            f'host bind 0 {image}',
+            f'if ffswrite host 0:0 1000000 /new {args}; then echo BAD; '
+            'else echo REJECTED; fi',
+        ])
+        assert 'REJECTED' in outputs[-1]
+        assert image.read_bytes() == raw

-- 
2.56.1

