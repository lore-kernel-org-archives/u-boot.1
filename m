Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E5E606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WzzzSnoG;
	dkim=pass (1024-bit key, unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=LE6yDRFC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16C11606EA;
	Tue, 29 Dec 2026 14:25:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s7Fe-kcQ_glW; Tue, 29 Dec 2026 14:25:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E09C9606C1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554341;
	b=ibIUrzox9gvNQImzB6GfGrr+8dCxcVjhRjkibaBfJ5xyKua9Btv6s7B0WMEIUpyMQYgi
	 dzO4ZMEMzCLy+Sg1wjXqoWyZ99pncA8q/UXYdVoF/SMS2ltidezezryjpWzlo/dF140O5
	 Zhpn7eFO1AeMGPkHsh9ckmZsLVgqGBc16eWs8RU4PUgRwJlvPXS8xUQtWnaeCfMLoBxPn
	 SjCMx/gIFOAPrvk9zL2C9buoz4FjYYW5frmaWEd49zXoESLGMWu0c8a+GoItWQBvIQLAJ
	 bWXH/xGA1ALQHJwNzGF5kdHxv5nAJS0XKyT0Cl2RLwzUCb0juCeT3z2/miB3t0iY7Nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=D9LIkPLOBnYZ0WYc4gkpihW9TlfgM0zA8lps/J5I4Mw=;
	b=OjL6NF6GYgrxZ7EEiT+g5BpWbGsrL9lZ6ZiaFO1iouh+x9vqnxf5WUqbX8w78JmKUcdJ
	 rq3qBAA52cpAApFTZaLL/KJQdR68v3TiCmnCFW0W3IDqX7BfC5g+8nYaw11z+iMCP92WT
	 3rtc110xh51IO7NMLNnTzboPzzbXf7ZWLthtaEv5WVrBimdCou9Runc273vl8+SrnUz/7
	 h+mup/VRFwWC4pIEDd6xwAWsjDYXihQbcD/un/Dq1UcMuv6U+zOG3qVda6QQ3WYmEreaW
	 dScfAa6z5R0ZGVu4Sf6yVQCHCB9kZaIIS4gPWkM2FruL7H5tOzYbYRvjlso14sdVkow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=LE6yDRFC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554341;
	bh=D9LIkPLOBnYZ0WYc4gkpihW9TlfgM0zA8lps/J5I4Mw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WzzzSnoG9J6l0T7xtkSBFDMA81jxlNqlhIFmIYWDffbj7QHlJXHG+/5nmLm61ntjT
	 Q6FEH4WceuftinvaNl/XfvQ1x2uIkkfXKe6PSJxN2hhVvC/baDdWAEufNDUGhXf54p
	 BnCdsIEwaCzdhJgTido9QIKDsX89qkgdi3RjGNu8aFuTRsqJz5+MlfjhJm/3C+bGWp
	 WT6w1ndoMmIuva30AyYtoUIGCkplLrbJGlg2sWOXVJ1NTUAk13dLWHw12S6wEoEiY2
	 hm4NR5urpP6iCcPauW2osuPrhgGE67SzwAImJ1/qeyvcAQ9SgWubUOroGdN/LCOVEM
	 A9tKbKxhNbnpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E09C9606C1;
	Tue, 29 Dec 2026 14:25:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A2161A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 309DF606F6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qM1CEEte6J3K for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 12:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B31FA606E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=LE6yDRFC
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B31FA606E8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:55:57 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1798548956;
 bh=D9LIkPLOBnYZ0WYc4gkpihW9TlfgM0zA8lps/J5I4Mw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=LE6yDRFChG3DT3WZWooEFVZodt/2bY7Ba3zj13jcAqvw+GzrOMMIdoR8zgw59plsS
 nn9R8i7s8q9/3IJGyDPpuu1GksP49tRWclFKkdXocpx0HelvRCvSaR3GyYdcbwSAo3
 avCi6duQtqN2EAYF+HPzKOxuUXpyPxYGmAjD6M0Q=
Date: Tue, 29 Dec 2026 13:54:50 +0100
Subject: [PATCH v4 2/6] cmd: Add ffsls, ffssize and ffsload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bsd-ffs-v4-2-55aa49f29d46@netbsd.org>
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

Let boot scripts select FFS without probing other filesystems.
Reuse the argument handling of ls, size and load.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
Changes in v4:
- Use GPL-2.0+ OR BSD-2-Clause for the new files.
---
 MAINTAINERS           |  2 ++
 cmd/Kconfig           |  7 +++++++
 cmd/Makefile          |  1 +
 cmd/ffs.c             | 35 +++++++++++++++++++++++++++++++++++
 doc/usage/cmd/ffs.rst | 43 +++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 88 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6d6cb717..1a5a347d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1079,6 +1079,8 @@ F:	test/dm/fastboot_udp.c
 FFS FILESYSTEM
 M:	Behzat Erte <berte@netbsd.org>
 S:	Maintained
+F:	cmd/ffs.c
+F:	doc/usage/cmd/ffs.rst
 F:	fs/ffs/
 F:	include/ffs.h
 
diff --git a/cmd/Kconfig b/cmd/Kconfig
index 03cccf08..aeda60db 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -3036,6 +3036,13 @@ config CMD_FAT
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
index 24e25f2d..3c4af42f 100644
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
index 00000000..890621ee
--- /dev/null
+++ b/cmd/ffs.c
@@ -0,0 +1,35 @@
+// SPDX-License-Identifier: GPL-2.0+ OR BSD-2-Clause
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
index 00000000..79ee2b4e
--- /dev/null
+++ b/doc/usage/cmd/ffs.rst
@@ -0,0 +1,43 @@
+.. SPDX-License-Identifier: GPL-2.0+ OR BSD-2-Clause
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

