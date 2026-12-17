Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58076606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yF/3WS6A;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=oN1dFmhn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E8D04115E;
	Thu, 17 Dec 2026 14:55:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bUsXRovczn8e; Thu, 17 Dec 2026 14:55:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B7F441159
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797519318;
	b=iV/MBperw6STJboB+j5Q4lltyML33p/Rpu3IONI3hUbdTIFmVWiHzcRLIzeLO9RnDZNS
	 5WL/dXBIja5lfqFmdwPtVJS2vHkS8RPc0DNlqNO0LQPfsKbaw2tjvMA4uQ8ctNZ8B8KNt
	 SeVdFHQUkm1sczxsXpK4tTTLLFU820rFLaBJ616Qn8Kiluw0EWHP+Ecm71yrS6f3xovlt
	 alIL5GuRaMXdt2sW6uQ3JfQIZoHgX3PoM6wjpvR1Q5JHm+54RWeyj6IJiuY3vtrN6Z+No
	 MtDDfhcSFL/ja2l64VIdD4RRNCjLhFba//jgwdMHy/AQYL1izBfOjnTY3VnbaM4lm8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797519318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=e/sy++J1SlCJaHLvK/vrmji463xfBMFoZ5Q21CMq7co=;
	b=GgurbWtsoLzMIrQTmsPU/w78fsyldzdPgJuPDK21ZXDDWQvjXpJ2IBorH1LB/xpQP/Y3
	 47ote4Hwp4YDlF/PZaZRNPKBLzo98tnF5y91TL/VQr6uCESHxDLuwKiG+nUyVLBR+bz5M
	 3mXbknveiQ+LMEfLCivV2liMPjevabpWN7tWvSfGojruTQX74eEkkE467uVZEYHYLzVYe
	 J1gybJczX3AY+2y2skUed7vZ7nTXMbcO0m8nCsQbhSWhY/70zEDvZ8MATaHo9KOl4MiHI
	 2aosuoryg2f05gyGj53GNLYQ93uGu5QFDjseACAirzvKmN2gK4fLKjcSfnvwpZKlt2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797519318;
	bh=e/sy++J1SlCJaHLvK/vrmji463xfBMFoZ5Q21CMq7co=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yF/3WS6AKlx0QBnL/oX46YOq1QIE64nA/pM7ImyqerTVTQkfPgumz/bqd/Q0lju6v
	 EV9LDR98mr6pxZj1Wu+Y7gxT/XDgzLIAn8KRQiD6GIDKniznC1WJgjOgHQiLb51ZkV
	 az/w+NHdtFDCqbSUgwQWS82BvqXHT1oZ4XG8DqleVfciSUXU6cxIc5StkGkBCUOwDN
	 WxeJ21xC/Lbv1iY2ja2gMDn69Fziz/vqQztuX+yiM52o044NS4ZR7lyRTWYmwOHNcb
	 NSUqxu5bMVG7QBS4HDd4VYxDXex79VdUQkCT08rGjoi2GD3C0B5SaJeDCdb+lbYG5w
	 6b1h7Qbck0haA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B7F441159;
	Thu, 17 Dec 2026 14:55:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B408D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2237360F33
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1U3wsPtEurTd for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:39:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 748A360F2D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=oN1dFmhn
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 748A360F2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:43 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797518382;
 bh=e/sy++J1SlCJaHLvK/vrmji463xfBMFoZ5Q21CMq7co=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=oN1dFmhnoUyRut40+7ZjbdO5pPncQEP3bkrF8X2umb4Xq09JR7e4CGt2dQZBWL5g5
 /X3+eyTKWSgB66CdwwQ5TtWPkwkaGgaGk7XOQhT0sZjI/bc9WmBhdN9ugAGZkRYElJ
 QE1MkgQ2y+8Vup9zJz/4KSAxH5U3+q4ApJEOGcp0=
Date: Thu, 17 Dec 2026 15:05:47 +0100
Subject: [PATCH v2 5/6] cmd: Add ffswrite for writable FFS volumes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bsd-ffs-v2-5-f215daf35391@netbsd.org>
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
index 0ebf8d847ec..750180ef48b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1065,6 +1065,7 @@ M:	Behzat Erte <berte@netbsd.org>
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

