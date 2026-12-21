Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A85606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FcXoKaGj;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=eNA0kqcA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A2436072B;
	Mon, 21 Dec 2026 20:34:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eQPph2ZUu_oU; Mon, 21 Dec 2026 20:34:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 193FF606D0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797885279;
	b=T+pPkZd0ayu80+ch/BaMw/QEnNLPFMeDcrA2PGLvMY4yCnpzJ7wSw6tck1tjkxcpckKk
	 gPpXng4rMOpkPCxuPC1RL7xhIax8j+yGzgz/uwGmteODx5oNJ8ZjrNxXgpOEwpbw3AEbP
	 2dLDjCWdBBNPRg6GBjkJtR20++xb9d0dJkkKcETjW+WehPDmr95CyvyN2EEl3NZFWjS7z
	 F2DnefwpOfQNQqZ4THO1YkN7DOqN7DEFpHXjQgYJYwCqzClqXPC6OQ3sL/erYO6sZrWdN
	 VMCM3ijpoQIOdy1KY67xggxNEBudij876Fhw0Yrzu5q7EVnSO4Bb1pxEvmCMI6eYreQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797885279;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uH/tDI5mDN0iADtLydJ0SoUndQiTLOQqpF7Vzj68z2s=;
	b=S5BBwKFJip7zR3y1IFCD3mIMo8kcYBvYVgAHTpy3AW6DCYUQfnLvTXKU5a8bTM0qG8PA
	 sJ0tgVmEmygFaftr4bilyGjPuysqon/r/inxJKQeXA8r9FdoE6F/T/oL373N5nI3BZoMh
	 Zwu7rwugT821PxKtVr9znSYbjRhSwHQ8H3vNt9gLb3eMIe7JktZjG0ohlkbhTwPVV6UOY
	 Fe9amIvRlspJMOx59b86o2LSzdHG+qaGUGJwKXQhnVXEgIY2t6a5QcPcuzv0k2USF7+I0
	 OU+byptNTwfXM4B8pKtM4MO2spWE4Vq1EdJBYhyS6QSCGraTjSGwfIAszu6p9oJqDZg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797885279;
	bh=uH/tDI5mDN0iADtLydJ0SoUndQiTLOQqpF7Vzj68z2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FcXoKaGjnrm0wgPzEra/rpUaX05OZBxVQfQbSmoksKi7p1sM7hCoMzEMtChoKCfAB
	 mIGaRN4XO3T20dimcIo64lv6b/hOQHx9VYzbm/XYIjJwieMhFVADdc9wTCEitf8MD9
	 f2pyqN3Dr6h2/A2N/6JN7CfZ8MF29jUoDWVse3EGN5gTPwc/gvA8qoeKeK05YCFoE9
	 ZamnxFEHes2WvVYNmKOv18b1za8awTB+2d7zXbolxTvEiD9hGWPWOnllhGsNV8c9/u
	 bdJLgcVR3zHZftI1FusorvF/57LwmbtcDwuqowYGmgnmXFzeWdCoSbsvxCtkB0D1oF
	 MYyP7EolZso7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 193FF606D0;
	Mon, 21 Dec 2026 20:34:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 386772F5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 29C3180D7A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wmMQGJlZ8yrl for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 18:49:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F163E80D5E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=eNA0kqcA
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F163E80D5E
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:48 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797878988;
 bh=uH/tDI5mDN0iADtLydJ0SoUndQiTLOQqpF7Vzj68z2s=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=eNA0kqcApMw8oDzsRSSam8RfA+0uYATyC4/hRE6OqN1P5FRlHmITgGzPi5q43LdQB
 2o0eUk3Gjy2qo9LMDl451prGGcpp04RVdR9eLkz4djyKsHd349tqHOPoNDZSbNGp2l
 SyQ68pB31+D1wWxvbKkdsHuoROi4wzVyQE7NG2xs=
Date: Mon, 21 Dec 2026 19:46:34 +0100
Subject: [PATCH v3 5/6] cmd: Add ffswrite for writable FFS volumes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-bsd-ffs-v3-5-599863f51841@netbsd.org>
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

Let scripts restrict writes to FFS. Use do_save() to keep the same
offset and length conventions as save.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
 MAINTAINERS                |  1 +
 cmd/ffs.c                  | 12 ++++++++++++
 doc/usage/cmd/ffswrite.rst | 44 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b74f0f64772..8c27696e784 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1075,6 +1075,7 @@ M:	Behzat Erte <berte@netbsd.org>
 S:	Maintained
 F:	cmd/ffs.c
 F:	doc/usage/cmd/ffs.rst
+F:	doc/usage/cmd/ffswrite.rst
 F:	fs/ffs/
 F:	include/ffs.h
 F:	test/py/tests/test_fs/test_ffs.py
diff --git a/cmd/ffs.c b/cmd/ffs.c
index 1743be12e49..2c764d5e6c9 100644
--- a/cmd/ffs.c
+++ b/cmd/ffs.c
@@ -33,3 +33,15 @@ static int do_ffs_size(struct cmd_tbl *cmdtp, int flag, int argc,
 U_BOOT_CMD(ffssize, 4, 0, do_ffs_size,
 	   "get the size of an FFS file",
 	   "<interface> <dev[:part]> <filename>");
+
+#if CONFIG_IS_ENABLED(FS_FFS_WRITE)
+static int do_ffs_write(struct cmd_tbl *cmdtp, int flag, int argc,
+			char *const argv[])
+{
+	return do_save(cmdtp, flag, argc, argv, FS_TYPE_FFS);
+}
+
+U_BOOT_CMD(ffswrite, 7, 0, do_ffs_write,
+	   "write file to an FFS filesystem",
+	   "<interface> <dev[:part]> <addr> <filename> <bytes> [pos]");
+#endif
diff --git a/doc/usage/cmd/ffswrite.rst b/doc/usage/cmd/ffswrite.rst
new file mode 100644
index 00000000000..775b60356aa
--- /dev/null
+++ b/doc/usage/cmd/ffswrite.rst
@@ -0,0 +1,44 @@
+.. SPDX-License-Identifier: GPL-2.0+
+.. Copyright 2026 Behzat Erte <berte@netbsd.org>
+
+ffswrite command
+================
+
+Synopsis
+--------
+
+::
+
+    ffswrite <interface> <dev[:part]> <addr> <filename> <bytes> [pos]
+
+Description
+-----------
+
+Write *bytes* bytes from memory at *addr* to a regular file on a clean
+BSD FFS volume. The default file offset is zero. Use hexadecimal values
+for *addr*, *bytes* and *pos*. A missing file is created in an existing
+directory. Writing inside a file preserves the rest of the file. Writing
+past the end leaves a zero-filled gap.
+
+Example
+-------
+
+::
+
+    => mw.b ${loadaddr} 5a 200
+    => ffswrite mmc 0:3 ${loadaddr} /test.bin 200 1000
+
+The example writes 512 bytes at offset 4096. Use a disposable test
+partition. A failed operation may leave a partially written file.
+Run the native filesystem checker after an interrupted allocation.
+U-Boot does not replay a FreeBSD soft updates journal.
+
+Configuration
+-------------
+
+Enable CONFIG_CMD_FFS and CONFIG_FS_FFS_WRITE.
+
+Return value
+------------
+
+The command returns 0 on success and 1 on failure.

-- 
2.56.1

