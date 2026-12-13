Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CF3606A32F
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 21:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JWlcJZqh;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=MCvIZYcI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 84F98606AA;
	Sun, 13 Dec 2026 21:58:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4_tFjRmW8JjY; Sun, 13 Dec 2026 21:58:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C495D60683
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199082;
	b=MtRwVnZzsmfkb3PoLKO+9vsB3UjsMUiXZcU7jewATj+C9IwyzmIq8hzeEAWiT5ImhgJE
	 r+D9RxolwjDylPtTFkL77pQBlof22Asc/CoqNuwIx5yEi/vGoWbYUB4SPqjD5HxvDJ3wq
	 oqTI5jNcwidjxWoxxPQcSvYlpnpfhDLAvT8UeRb0nmuH3sZWD4ZXcgmoWHENI5KBzjCi6
	 OV1h4ulUf7FlJJxpXH2OUr/Qnx8mSzIUTut4bVQLqZdgdqIjPLOLLl7fkS9n8rQ55hiuZ
	 8eHEriV90MlZL43WUNSHmeoPhJG8q8q0izYVs5u+5DgX/WR8SEbcxxtvR4tXSZ10MDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XEWP5qPVh/dY2xX7USgMaf1W62LBBSq6JbDguk49imA=;
	b=LawjGnsgXBJYlSY7p3lse7lHCzN5Z2z8SvqYoDErZMKPVXrbAdfTV9hDwwIIR/bAabLI
	 2deS+/9bNJNYTFm/OQmQJ4dS0vThBGP1lEp6jIjSubu+8a2IXReBMtFkwmUNfsMcq0Dbw
	 E/mXgSWS3sh8AsBn4Xto+1Z5/zxPdPfizK3W90ZN83tYSGOQZB/ysJXwTU/0VMdJG/cvU
	 12bE94ghgsc/mGH6qCAxGV3kgdhVqt/cRs1ElRmI8CSaJhSEk/MbKUxKRi6prXUiX58VP
	 PpkwL0+ZpolrsBfOcDqLpsaQRQyxbPkn6cJBF8SBIHDUjUDfcCEhuV8+JImpvxBWkrg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=MCvIZYcI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797199082;
	bh=XEWP5qPVh/dY2xX7USgMaf1W62LBBSq6JbDguk49imA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JWlcJZqh33tkqVMR/HKEjpvGojj25gwlHrD8McuUfSeSSlEV3cK2I7RqVRrrcIwuL
	 +cZV6I7wPsEEn1KLeeWhHP++Uw4n5oW7OzwJHXeikiMU4nrvCe02bV8okgtNKQEShr
	 outNqBFMAqYWqqZxkUs0Rn4z1g+1tGsjEuC6aFhaZRg8h5UWBt5jOgzuu9wS7vfqK2
	 hnOWBLp4gSvt4qnWzuMTUdXvEu0twKZpgg1lYzL5XECDdvDqjUjpYFBY6Mag+v+UyS
	 XgL+H/0DbX5FzTW1fLG0lqRAjSl4pjUbRohsG+B1ib8mce6V4kSFnpvVVHSN+McbL4
	 4Aq5XsAAfK2oQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C495D60683;
	Sun, 13 Dec 2026 21:58:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 14850D3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EF00060645
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0r-zm1Kw5XbA for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 21:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4E0416067D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=199.233.217.200
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.233.217.200;
 helo=mail.netbsd.org; envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=MCvIZYcI
Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4E0416067D
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:15 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797197209;
 bh=XEWP5qPVh/dY2xX7USgMaf1W62LBBSq6JbDguk49imA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=MCvIZYcIuIcvEyUzkYpA7X76/ZNKFwE0YU0Y1bafKyJTOZh6fWh2gNwbm4AIIT2o9
 foP7Z6TTDkAUK66f68ci4N9OCvMut50d91NY8uDOlSo85YWprsh3x+Dpl1Oelxe3B6
 fYYhylfGZi6WFxDXekotdhqg1U3IT6t8F1wecq9s=
Date: Sun, 13 Dec 2026 22:23:40 +0100
Subject: [PATCH RFC 5/6] cmd: Add ffswrite for writable FFS volumes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-bsd-ffs-v1-5-13c5c8d1240c@netbsd.org>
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

Let scripts restrict writes to FFS. Use do_save() to keep the same
offset and length conventions as save.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
 MAINTAINERS                |  1 +
 cmd/ffs.c                  | 12 ++++++++++++
 doc/usage/cmd/ffswrite.rst | 44 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1040472d14a..0455a1746f7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1062,6 +1062,7 @@ M:	Behzat Erte <berte@netbsd.org>
 S:	Maintained
 F:	cmd/ffs.c
 F:	doc/usage/cmd/ffs.rst
+F:	doc/usage/cmd/ffswrite.rst
 F:	fs/ffs/
 F:	include/ffs.h
 F:	test/py/tests/test_ffs.py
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

