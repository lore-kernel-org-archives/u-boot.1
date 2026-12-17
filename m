Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BE4606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ep6dGm2w;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=W22XnjDG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9AB7E821D9;
	Thu, 17 Dec 2026 14:55:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dIevIEIXpFnH; Thu, 17 Dec 2026 14:55:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D0062822A6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797519315;
	b=E1ddH7mP5de+4C6CitEzvPo7rbloyraDCPTZA4yLIaWHf988ATjnFQzz81Ur5qUDU4ze
	 MWFbZZI/1HTCiS2+S/DFs68rxkR5DG+7uMdZcZpkir9omQKbEuoJtM02QBZTkWmu5BhHc
	 LFLMTE7FTSwNfSlJK3Fdxb/gbamJSb1bvRPXJWpHnKuN8yiKAYXzAg84rGGuZhjUqGkt0
	 xQ6I2Looo5aE8hCiGk2ZylzRqW9ooDk1VtioXZzqpZgHsRCo7g1WJR0572jowmrmU25IV
	 vGtILHyvwZgko7nPuTSZAsuhqqrvKi0WBRqxmvt4N74ilBQcPQuBoQ+JPmP7fZEg0aQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797519315;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lMn3gDcQcS49TemPYEXkbJJo0Xn3B5LgiVJT0jDVBRM=;
	b=krX59XcxJ068DxsOMNdoTRmTJhiQ+8XRxpm1VBWZHB/lPlKqIBekLrqEv7zD4IC03pJp
	 HsHi6jmmyfOoCkhrzSsbjccGFXIH9KruSaCmCnglSziBmjIcM2BIWLg3j3wNP0dvTJDlv
	 dz7BYX5pUMaFQTaC70nvXNcinjbdQnQv3h1LmQED8vShWvGTTVsauOyVkMPOM52kK0V6q
	 5UncUJsVxhkSTsQ4teh1W4AdDnA/XjR894+F1lPHcbbKLTk5yPn+y/e+d2qYenm1UkCmR
	 dPTUzH65nBqva+C4igPxcjx9DOIg5Lqvr8lywbSCWCM30ywTj30rVj/p2UESzTfMJug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797519315;
	bh=lMn3gDcQcS49TemPYEXkbJJo0Xn3B5LgiVJT0jDVBRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ep6dGm2whHPjC6zBoqcuVAMrUSQHHL6d+33lTCdjo9DxQoy788vY1HDvJr+5/+97Q
	 OJ9EtokV64YyVtd5wdJQULWboY6tx9UyM8jBzcYzfuagDWBEHXxPDjgJioue7qLXOX
	 MqfVMFmS9um6KQ/jPu9WAsY7G5BDAA3R26E+ru5ttq4wqX1z2DKoTduMu1yuVI/LSt
	 rKJwWIvfhTvc9h/XQ0NXnsEjWbYg9ASSoFKO7THY4douXmbL8+YV0w5wnrM7lClYJd
	 In/JyQK6P3Y5T1Y7oQ4GBD4INFcSCzb1HWSClJaDpdUkHcwYVpghl9pKUSQQ23arCh
	 g9Gj8oIXjSGIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0062822A6;
	Thu, 17 Dec 2026 14:55:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AC6175E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0D7C760F2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OSiWdM6W0_DI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:39:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB11260F2C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=199.233.217.200
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.233.217.200;
 helo=mail.netbsd.org; envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=W22XnjDG
Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EB11260F2C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:40 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797518380;
 bh=lMn3gDcQcS49TemPYEXkbJJo0Xn3B5LgiVJT0jDVBRM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=W22XnjDGsWeb+GOX7pnPoUyk7gcOfidnnVxWRBxKTBEuCzsdl3VK08ddHB5Pyei3r
 Vxx1mpgKpeTWF15dDQLqe86TXbAuxtAnpqZjRFS8LUaHM6M0VKgDoNm/nSVjpaDmky
 3jGPZhBAopOa77xf7Kw9guPEkDzrdoY9juNINylY=
Date: Thu, 17 Dec 2026 15:05:45 +0100
Subject: [PATCH v2 3/6] test: Exercise FFS reads on sandbox
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bsd-ffs-v2-3-f215daf35391@netbsd.org>
References: <20261217-bsd-ffs-v2-0-f215daf35391@netbsd.org>
In-Reply-To: <20261217-bsd-ffs-v2-0-f215daf35391@netbsd.org>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Thu, 17 Dec 2026 14:55:08 +0000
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

Use a non-zero partition offset to catch disk-relative reads.
Check both byte orders and a read crossing the direct block boundary.

Enable CMD_FFS in sandbox and install makefs in the CI image so
pytest can build the test volumes instead of skipping the tests.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
Changes in v2:
- Build the image in fs_helper.py and move the read test to test_fs/.
---
 MAINTAINERS                       |  1 +
 configs/sandbox_defconfig         |  1 +
 test/py/tests/fs_helper.py        | 11 ++++++
 test/py/tests/test_fs/test_ffs.py | 79 +++++++++++++++++++++++++++++++++++++++
 tools/docker/Dockerfile           |  1 +
 5 files changed, 93 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 86526c18457..0ebf8d847ec 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1067,6 +1067,7 @@ F:	cmd/ffs.c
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
index 7bfc076f05f..2844af98a23 100644
--- a/test/py/tests/fs_helper.py
+++ b/test/py/tests/fs_helper.py
@@ -208,6 +208,17 @@ class DiskHelper:
         self.cleanup()
 
 
+def mk_ffs(tmp_path, src_dir, version, endian, free_files=None, size_mb=8):
+    """Build a BSD FFS image with makefs and return its path."""
+    image = tmp_path / 'ffs.img'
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
 
diff --git a/test/py/tests/test_fs/test_ffs.py b/test/py/tests/test_fs/test_ffs.py
new file mode 100644
index 00000000000..04e01a48115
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
+    image = mk_ffs(tmp_path, source, version, endian)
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

