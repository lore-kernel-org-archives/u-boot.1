Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76628606A32E
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 21:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fwVTadtr;
	dkim=pass (1024-bit key, unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=TCV5406b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12D7380D8B;
	Sun, 13 Dec 2026 21:57:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CuoL7fgcsy_o; Sun, 13 Dec 2026 21:57:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D554B80DBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199073;
	b=IZMB95o+4z37ZsE4LY8jJDODMfINxxRG2GVxjRWhhaZcjH8AZWEaCyJ+YKSrqFGdMt3H
	 8TpqKkIL1cBoxxbf1rN0F/jyp0jcUuZSKvzlenA52vR1OZ/uQPchRDWg0JZ6DEF2maA9M
	 due/T8ZoriRJEtmonu0gs0/82yPdgJan4OWwrnVoImlouGvnwBZWsEfAgKej649T78nBE
	 jr+b8inC9Rpj8TU/DNLKDg5RixTG8zz2yjUU3dqhMmoiLLTIJmtUUp6mtaWJXnsIgTlC1
	 WJtyvc6f12iUMZYoBX15y0oqwlHOSxiS3OUqPxUAfkogsRQq928vmqK8m8XT3UjwbAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 From:DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cP5ni41MRtWYOoexx3NggPYcmsTOsTkcGasTgAr2Ihg=;
	b=DHVGjNwQZC89vN4x3A97AqbipAQNootdPQFbRwgR+IOtXtXiOAfZ/3oJzcnnr8bWHEee
	 AoqI2vDm0EASwh5e8wIfBuw2eyrrvfmw5LH72RKxSKvse9GXSV3G1n8oQbZzwDD7oiS86
	 OaFrXDZxaiDXOUsVD55PhHp8q2UWwkF01Sg2L1Aygh/H9ak69NCRbIm4zTcTstZ/oytfs
	 XhH4PXEIqbvdK+wmGr9cujL7BKUCypVa4tDwq7uvkFf5xxYmlt96ZbFL59jY4ypG5wG/1
	 6sjmY0Yo5jV7qQjioPVeogUPw3p/PtiZ41JtJoaSwt/Lf3hGJIEH2FrGHSnaiCNB00A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797199073;
	bh=cP5ni41MRtWYOoexx3NggPYcmsTOsTkcGasTgAr2Ihg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fwVTadtrcFw1NEIBNDyfzVe9uUbBOyzS6arafRITdkPX72NHmugd5dk3HwUowrdgX
	 X8G5CpgMHwPLQtM4x6agIUQQnk+1RsDlwifnw3hsLioIS8W2pm28bj6R7Q+poyr4HT
	 yDz3ghY6pdBMcVafLjSy9oHbSBy9OdOyny1VyCoVpQIUNlggeFl1HfLxBd08sLQ59c
	 FaPfl3cB99wZ8CvMdyWsjcF9TIvC8YEnRVAskiC2yo2sM9PmMzmf7R43w/sPjSs4Kb
	 kU3rd+QheiDqSSGleZ6/0wIFcEIAApjNvElIPejkucJ6/piCaIsXbek/JvOFTncOi8
	 0cqoecqyQAr0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D554B80DBC;
	Sun, 13 Dec 2026 21:57:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EE44372
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 254A86068D
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ACXfxT-Tl8-y for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 21:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E266160677
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=199.233.217.200
X-Greylist: delayed 511 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 13 Dec 2026 21:35:15 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=TCV5406b
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.233.217.200;
 helo=mail.netbsd.org; envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E266160677
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:15 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797197206;
 bh=cP5ni41MRtWYOoexx3NggPYcmsTOsTkcGasTgAr2Ihg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=TCV5406bQGddmlPk9qdDnY3hGfSjuYuXaj+u1PlGoFuxo7gF2httpMpaHcoBUHbQx
 i7fD76TTfqgh5bOV0rO9ozm7Vg8Pr1/F7T/OFshSYkc/KCYI2YFgHtgOzC+ejttjQm
 qW/aQH2Vgir9fzdVzBkYWWnePyIwYx8GzLZADJK8=
Date: Sun, 13 Dec 2026 22:23:38 +0100
Subject: [PATCH RFC 3/6] test: Exercise FFS reads on sandbox
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-bsd-ffs-v1-3-13c5c8d1240c@netbsd.org>
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
In-Reply-To: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Sun, 13 Dec 2026 21:57:51 +0000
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
 MAINTAINERS               |  1 +
 configs/sandbox_defconfig |  1 +
 test/py/tests/test_ffs.py | 83 +++++++++++++++++++++++++++++++++++++++++++++++
 tools/docker/Dockerfile   |  1 +
 4 files changed, 86 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b865e78c324..1040472d14a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1064,6 +1064,7 @@ F:	cmd/ffs.c
 F:	doc/usage/cmd/ffs.rst
 F:	fs/ffs/
 F:	include/ffs.h
+F:	test/py/tests/test_ffs.py
 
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
diff --git a/test/py/tests/test_ffs.py b/test/py/tests/test_ffs.py
new file mode 100644
index 00000000000..88975c60b5f
--- /dev/null
+++ b/test/py/tests/test_ffs.py
@@ -0,0 +1,83 @@
+# SPDX-License-Identifier: GPL-2.0+
+# Copyright 2026 Behzat Erte <berte@netbsd.org>
+
+"""Read NetBSD FFS images via U-Boot's generic and FFS-specific commands."""
+
+import hashlib
+import shutil
+import struct
+import subprocess
+
+import pytest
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
+    image = tmp_path / 'ffs.img'
+    subprocess.run([
+        'makefs', '-t', 'ffs', '-s', '8m', '-B', endian,
+        '-o', f'version={version},bsize=4096,fsize=512',
+        image, source,
+    ], check=True)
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
index e666714f049..31243c0d108 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -114,6 +114,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 	lz4 \
 	lzma-alone \
 	lzop \
+	makefs \
 	mount \
 	mtd-utils \
 	mtools \

-- 
2.56.1

