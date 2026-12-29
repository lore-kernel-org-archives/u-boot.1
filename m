Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4836606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MJIdZwx4;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=DnxvXu1L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA7B780CCE;
	Tue, 29 Dec 2026 14:25:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xwyNl7AKKN9D; Tue, 29 Dec 2026 14:25:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9691680D4F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554347;
	b=KcRqiQOHCtQ6CVvJ27xrIV62t0sVgFBOQqeXVEVYRj9hU1XgR6uxxdLh4cn2jRNaIHk7
	 jwYmb8iTc6ycfSfo9uFMXK5dUJ8v7kMfmLb8M0SYiVB/YLK90wyRhhdrCXHywv+9FFy7O
	 1yrnSVUyvlaghQfxGnatwex8auwZmo99vjGgqnwsqGWZeRtq9u+MQmpmZLmqKCyzVYj4S
	 S2f11fnTqx8ceW51bEh3Qf5vNP8J4NREu4GpcaRHkDWecdj5bRLq1cV1XEEi83pIvtJUY
	 N0EnDrIBH3T3pHY2oHSOjetr8Ny3Q4hSOjPiGUKK4FbXiQlz5Et7QvUT1bmvH7mOMTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=aidgNX9KMH2VfwTaoIes+5HRUFs06ePpkfUDN92Zj+o=;
	b=oOFi09+JRqlVAwycR9C+WZTGXF+qEnJsr84EbJ1xbXjulfFrNL4GtdQoe6XWgP7F5Yi+
	 dEVtd6LvaICG2dIPpIh0DgQmUQFo3AxN53Wzttr1Vxzd6Q06PwUll7LJ/emypiFjj1QZg
	 y+tWhNjnofIZgr5T4MOyfsHUeyURxas8TJlFsI8WHCtel8rtSalfpfsD/sHkpK/9qsMVp
	 N6SjvmCYHJ9LLqOvcCBP+FqgcEbOes9YbT+tMEoc7irwNKKKTmV6QlLsOnXFvFt0eX//q
	 7+PYGOqT/zA6wdfrHCGyrqPAg7QwCns94XNXsqd8b+lX78OzZTJmDAUmvUGcTT870GA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=DnxvXu1L;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554347;
	bh=aidgNX9KMH2VfwTaoIes+5HRUFs06ePpkfUDN92Zj+o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MJIdZwx4V4HEjLpbIYSIMDS9n6HwG6yE/7L10Cza76Rlq0JWDTkac4769fGpxN7UE
	 x4h87S0LtHs3M7/t2YO68wqVNuMOKPvRhcp6ffHMk+UH0CAhGKt2yqhhecmwgGnzS3
	 GgScqtM3da/4tphBXC4zqWvy0t7HcxzqcIhgQgm1uktMxjTdM+UHPVXA/MtB9GVAQo
	 VS5fDXq8wOwCDXQkQTSxHP9B/lr3BxyxUL9RpgNqlcM9LnKYqh/ZH3ccexLoWMqcZK
	 wuamERb1JUm2a/pLVFL6azYjysxasalzvWuQb90Jqo+h53HciobzJB1otAVm0nLYDx
	 UrroLgKJeoiyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9691680D4F;
	Tue, 29 Dec 2026 14:25:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 932F8A0F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 912D180C6E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QbCr5By6e2Ff for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 12:56:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CAA6C80C55
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=DnxvXu1L
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CAA6C80C55
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:00 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1798548960;
 bh=aidgNX9KMH2VfwTaoIes+5HRUFs06ePpkfUDN92Zj+o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=DnxvXu1Lyvvyo0cwheHdF+Hw5CSYGjBrstixqlEWphRIQfQSq49z2kD4Mjbb/Bzom
 /XIHcwh7HQRR3/5fQCCr5nZGOm7dtxcGHQcJDnP7kN5QD4mQJjBpaU/7lnyzYfnbNQ
 5UkdWRcJXl5X2DvyYFei3o3QPrdJLl2AlvHGl2cs=
Date: Tue, 29 Dec 2026 13:54:53 +0100
Subject: [PATCH v4 5/6] cmd: Add ffswrite for writable FFS volumes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bsd-ffs-v4-5-55aa49f29d46@netbsd.org>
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

Let scripts restrict writes to FFS. Use do_save() to keep the same
offset and length conventions as save.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
Changes in v4:
- Use GPL-2.0+ OR BSD-2-Clause for the new files.
---
 MAINTAINERS                |  1 +
 cmd/ffs.c                  | 12 ++++++++++++
 doc/usage/cmd/ffswrite.rst | 44 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 42df05cc..84208d98 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1081,6 +1081,7 @@ M:	Behzat Erte <berte@netbsd.org>
 S:	Maintained
 F:	cmd/ffs.c
 F:	doc/usage/cmd/ffs.rst
+F:	doc/usage/cmd/ffswrite.rst
 F:	fs/ffs/
 F:	include/ffs.h
 F:	test/py/tests/test_fs/test_ffs.py
diff --git a/cmd/ffs.c b/cmd/ffs.c
index 890621ee..c603e42a 100644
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
index 00000000..3e42662e
--- /dev/null
+++ b/doc/usage/cmd/ffswrite.rst
@@ -0,0 +1,44 @@
+.. SPDX-License-Identifier: GPL-2.0+ OR BSD-2-Clause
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

