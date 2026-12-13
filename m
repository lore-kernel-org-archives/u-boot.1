Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AABE606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 21:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EPYQnM0f;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=xRQzW5Gf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E1E3606A0;
	Sun, 13 Dec 2026 21:57:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XLqHewIxawDx; Sun, 13 Dec 2026 21:57:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4AF2B60683
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199075;
	b=bZCRSket0r1r57dUBEMAplsxx5zW6v2mMaU0SgHDl6Amm/2yYoUildGzispQdlQMICbU
	 DN9hO1/3JMx0F9SjQo1e7i1uluSZ5L2WRaT/VGQHdGmdSARsg69EMA8sRgcbUJifxbke8
	 oI/G2ktbIgRva7qRVq92lB5MQjUDECtkP5ck7ac9XfUsGzzr0hbrn0odAV+bbzE+MvVZx
	 +TpKFeSPaybeW/WdKGJg7uNqKH1WwJCkMaGhCLEqvLwjuoeVlnHkKqLpzlzICadTCfKZ/
	 Hj8ue/O0xzJQn8bVrENEmDZHqUlOCrado8CQ/7hGbRKNseEJWG7i2aSoEWpTeKb3T1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gelq0yHDobNaOxykt4KyOjVX6sZlPLf4jHEO3SQTlP4=;
	b=YhyKDC0YuU7ig2exS5nKHMY4XDf/HnrPdJFbfPVy0DneOWkuYmZc/5qeSBYc/wblDE40
	 PvTGsn+NCx+wCUUefa3HCnz8Y8l/+nkHdQNWLj+fPakc3HMDoYeTR4CgiYMT/uwGKiEUG
	 Cw9Rf/g2B9aciLtIEottzbs9zyYtJf7FxNBXj/XBH/P0MIYRiCn8/T0aQRr0HawfzagU8
	 vQ+f0POXFaQKRy+tbvsEJH45pWovcJbB0IY3hGazMx/ADJdMpAWo5ec7/fqGt/p6a3Vu5
	 PWj1SyLMxICpfja3Ec4lOI3UA/oL54xhgIkiGUL56rLA83Up9WVjBh0Q3P5On/LO1/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797199075;
	bh=gelq0yHDobNaOxykt4KyOjVX6sZlPLf4jHEO3SQTlP4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EPYQnM0fGEoOf28Jf52F1Grl1dXcsbjL+/rcut4u+Gcjy1HaouFqKWbNMMI9Dk6xO
	 vvl6pRHR1UOrEgKefbawI1odze+HZeNeUN+EISF4WanTLe1QvFcS2kT2RMpxu7Q+hS
	 01WTaHOtchw3EOAkwch+L9VfOG7oiBO9TWlWistmFTTA37mHTZ6k1oYTo88Eu33wkA
	 +aCgzp8+9UEIZZQoFWvPlypBHhEjHqZaUOogTbkEy0+RpOh8cK4V3xz+cl21nsZNV1
	 HSmMUTj6lUJVYOR1HcD292jU4dNHXTSf1mksTLOXiXlDDTOpuaXD1WhMvlLA+r2+4k
	 Q3FCqHFtg+1EA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4AF2B60683;
	Sun, 13 Dec 2026 21:57:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C99EF3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8E57B80E2F
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id meZhxul0yMQ5 for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D12C880E2B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=xRQzW5Gf
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D12C880E2B
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:16 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797197205;
 bh=gelq0yHDobNaOxykt4KyOjVX6sZlPLf4jHEO3SQTlP4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=xRQzW5GfpOTXrY4g5DKRCK8lbTmry8bahXJoM7Oq9XrYQ80AhVuDfzpBeSn0lE1YL
 AJmeb9na+XW8uopXCwkw7cXP+KtxXYDvR1hwO0uzMgYzJgyWwlaSpVmmizYAGJPTV1
 iALfeuTv4QU2q3wKxNGJ0zSGjswYNObN5eLcIuIY=
Date: Sun, 13 Dec 2026 22:23:37 +0100
Subject: [PATCH RFC 2/6] cmd: Add ffsls, ffssize and ffsload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-bsd-ffs-v1-2-13c5c8d1240c@netbsd.org>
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

Let boot scripts select FFS without probing other filesystems.
Reuse the argument handling of ls, size and load.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
 MAINTAINERS           |  2 ++
 cmd/Kconfig           |  7 +++++++
 cmd/Makefile          |  1 +
 cmd/ffs.c             | 35 +++++++++++++++++++++++++++++++++++
 doc/usage/cmd/ffs.rst | 43 +++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 88 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ca11657d6a1..b865e78c324 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1060,6 +1060,8 @@ F:	test/dm/fastboot.c
 FFS FILESYSTEM
 M:	Behzat Erte <berte@netbsd.org>
 S:	Maintained
+F:	cmd/ffs.c
+F:	doc/usage/cmd/ffs.rst
 F:	fs/ffs/
 F:	include/ffs.h
 
diff --git a/cmd/Kconfig b/cmd/Kconfig
index 894fb776eeb..27ffd6bdbb7 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -3025,6 +3025,13 @@ config CMD_FAT
 	help
 	  Support for the FAT fs
 
+config CMD_FFS
+	bool "BSD FFS command support"
+	select FS_FFS
+	help
+	  Enable ffsls, ffssize and ffsload to list directories, query
+	  file sizes and load files from BSD FFS partitions.
+
 config CMD_SQUASHFS
 	bool "SquashFS command support"
 	select FS_SQUASHFS
diff --git a/cmd/Makefile b/cmd/Makefile
index 7c3db81e524..a5abb677a7d 100644
--- a/cmd/Makefile
+++ b/cmd/Makefile
@@ -84,6 +84,7 @@ obj-$(CONFIG_CMD_EXT4) += ext4.o
 obj-$(CONFIG_CMD_EXT2) += ext2.o
 obj-$(CONFIG_CMD_FAT) += fat.o
 obj-$(CONFIG_CMD_FDT) += fdt.o
+obj-$(CONFIG_CMD_FFS) += ffs.o
 obj-$(CONFIG_CMD_SQUASHFS) += sqfs.o
 obj-$(CONFIG_CMD_SELECT_FONT) += font.o
 obj-$(CONFIG_CMD_FLASH) += flash.o
diff --git a/cmd/ffs.c b/cmd/ffs.c
new file mode 100644
index 00000000000..1743be12e49
--- /dev/null
+++ b/cmd/ffs.c
@@ -0,0 +1,35 @@
+// SPDX-License-Identifier: GPL-2.0+
+/* Copyright 2026 Behzat Erte <berte@netbsd.org> */
+
+#include <command.h>
+#include <fs.h>
+
+static int do_ffs_ls(struct cmd_tbl *cmdtp, int flag, int argc,
+		     char *const argv[])
+{
+	return do_ls(cmdtp, flag, argc, argv, FS_TYPE_FFS);
+}
+
+U_BOOT_CMD(ffsls, 4, 1, do_ffs_ls,
+	   "list files in a directory",
+	   "<interface> <dev[:part]> [directory]");
+
+static int do_ffs_load(struct cmd_tbl *cmdtp, int flag, int argc,
+		       char *const argv[])
+{
+	return do_load(cmdtp, flag, argc, argv, FS_TYPE_FFS);
+}
+
+U_BOOT_CMD(ffsload, 7, 0, do_ffs_load,
+	   "load binary file from an FFS filesystem",
+	   "<interface> [<dev[:part]> [addr [filename [bytes [pos]]]]]");
+
+static int do_ffs_size(struct cmd_tbl *cmdtp, int flag, int argc,
+		       char *const argv[])
+{
+	return do_size(cmdtp, flag, argc, argv, FS_TYPE_FFS);
+}
+
+U_BOOT_CMD(ffssize, 4, 0, do_ffs_size,
+	   "get the size of an FFS file",
+	   "<interface> <dev[:part]> <filename>");
diff --git a/doc/usage/cmd/ffs.rst b/doc/usage/cmd/ffs.rst
new file mode 100644
index 00000000000..c6948b8a1eb
--- /dev/null
+++ b/doc/usage/cmd/ffs.rst
@@ -0,0 +1,43 @@
+.. SPDX-License-Identifier: GPL-2.0+
+.. Copyright 2026 Behzat Erte <berte@netbsd.org>
+
+ffsls, ffssize and ffsload commands
+===================================
+
+Synopsis
+--------
+
+::
+
+    ffsls <interface> <dev[:part]> [directory]
+    ffssize <interface> <dev[:part]> <filename>
+    ffsload <interface> [<dev[:part]> [addr [filename [bytes [pos]]]]]
+
+Description
+-----------
+
+Use *ffsls* to list a directory on a BSD Fast File System. The default
+directory is the root. *ffssize* sets *filesize* to the hexadecimal file
+size. *ffsload* reads up to *bytes* bytes starting at file offset *pos*
+into memory at *addr*. Omitting the count reads to the end of the file.
+Addresses, byte counts and offsets are hexadecimal.
+
+Example
+-------
+
+::
+
+    => ffsls mmc 0:1 /EFI/BOOT
+    => ffssize mmc 0:1 /EFI/BOOT/BOOTARM.EFI
+    => ffsload mmc 0:1 ${kernel_addr_r} /EFI/BOOT/BOOTARM.EFI
+
+Configuration
+-------------
+
+CONFIG_CMD_FFS selects CONFIG_FS_FFS. The generic filesystem commands
+can also use the driver with CONFIG_FS_FFS alone.
+
+Return value
+------------
+
+The commands return 0 on success and 1 on failure.

-- 
2.56.1

