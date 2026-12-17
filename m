Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834AF606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qygKY6kc;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=1xDcylUc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC6618227F;
	Thu, 17 Dec 2026 14:55:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vCjGqW3RMCec; Thu, 17 Dec 2026 14:55:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DEFE3822A1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797519313;
	b=pwXjtcjrgC8Q70+Pr3/IBVuzfD689DShiLIsoqEZdFT/d+jEwIoyhwK69350XXrHEJ8g
	 1h/bwQVAdRa4yHU2h6NftO90flI+WCo03/iwEZC9r84JRp3QcWJlQ2HnPVUfjL1qYLC+J
	 Sc4WWxwdBZ+DHOs7Wz7qmpiQgL9wH8Jq4fb6+IJToartxcp9q+fyzgdHRv6UslhGyb32+
	 uFpWsfaCraGyTExCxTIE/y9D9k6Yka8KO2iDObYZJ4IIyCSYZX9QsYu9vQFRrKIEH7Bst
	 QA/5tnfVMgpHpYYjhPyc7inxOxDqnIUFMKHQYEmCIatrEu9jX98Psj1enVmWvbGwCyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797519313;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Nu/dihxsWB3cKDNNFLvO89HpS/oDX58yQIcfQvG1MGk=;
	b=GeeOqbA8nLqFHlD337ofwedzUfKLa60NPVUMQKydJIXzN8jEGV6KfYMMRsqfXkDzbmZr
	 dy4Q0uFxFP9b+AXER3MG6eGF26DXGrhqhN666PwEO4pn5aGy2bfa/nsmFIHPftuDEDpju
	 6VuO4+sQRbN0IDMrWfGTKuJ3Z3MlK0v7bM6L/xFi3YIsKL1ZqcALZLc/RYHWRicj0exbZ
	 ZuM2Lr7wtHtqGSGIwv3kTwekIEbBIM4T1VrdGz9xAgxO8NI0eAvxFh6+CYRzfeGBoCZPl
	 n0tPPqztk+6XqwYeETe2Og7CoR41FkN0gwq7RvJaab1CdLq5xgT11JDxO74hiSi7fXw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=1xDcylUc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797519313;
	bh=Nu/dihxsWB3cKDNNFLvO89HpS/oDX58yQIcfQvG1MGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qygKY6kcloMpWeagIWKG8tkSeHz1ZUwHOTew+FqC3SGZzSYGuRVZY0iJujAiuZQGx
	 zkKGypQDI0je2xKwPdOxhfjSFUiweGQ1efZLLb4Bx+6eUT9Uonsbm6BLh4fMeums5S
	 1aC8UbJhLllJs75oINZHIlLoWzIA14eP9aHfAFrQMubjRr2qA5TOf7jnk7Y0PvLCbG
	 Zed1MDLZdcrpCUi2b1GKY12XNNcuNKJFaKnB1UPWVrn+5D4cYgqvq0kJhnXO9su1zx
	 DlzSuyEIrAKPUwafR3ybNz6E50vfW93073zsNnlRk1EeSqBA82KDBw7WReX14EM3H6
	 7CZ95BeHGETaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DEFE3822A1;
	Thu, 17 Dec 2026 14:55:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 80A26111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7E7238213C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 60yNHar1l_DX for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:39:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE8AE82133
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=199.233.217.200
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.233.217.200;
 helo=mail.netbsd.org; envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=1xDcylUc
Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DE8AE82133
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:39 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797518378;
 bh=Nu/dihxsWB3cKDNNFLvO89HpS/oDX58yQIcfQvG1MGk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=1xDcylUc2W+x5JjWrO8QstMQSLtksLtt4m+wCT9R3gHu83WB12/Ose+eF8k5f28ll
 2N6jlItKJtTXpGbFWOWwKbj9Ss0A/zoWpWtO//PeQAgM+ovv+NlKiECJnTwBreM3Vw
 Bk7+fUZcVKYuW1SZ0H/mTG1dUHPBcy+n/w/S67l8=
Date: Thu, 17 Dec 2026 15:05:44 +0100
Subject: [PATCH v2 2/6] cmd: Add ffsls, ffssize and ffsload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bsd-ffs-v2-2-f215daf35391@netbsd.org>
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
index 963c0b1ee70..86526c18457 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1063,6 +1063,8 @@ F:	test/dm/fastboot.c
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

