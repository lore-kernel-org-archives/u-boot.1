Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7CF606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 02:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qF5xNigf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cH8kY7IL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD84D6086D;
	Fri, 11 Dec 2026 02:14:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pKEXP2zUYFOd; Fri, 11 Dec 2026 02:14:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 26DEA60671
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796955268;
	b=mBaaGSz/S+68sfyb4zFyYW0/lzki9srVPd+sKbd9y00ReLCwtDU+DJ6Ijahx8tw+/M9c
	 SBS9VP29WDZGEeUIfdVd6sDg5cVDGDX1YFX99rABVRKZu+t0jrODJ2O7V9jc7DGDGy0WQ
	 jrPA+HbDTbgD6xohOg/JKIJVvFi6EwW/Rw07IXHyWAbUqGgqCR8rQNhAEUMnbNHh+Znkf
	 in5Nvu187bguJ7/DffC28/0UbVOFm/A0EY5zSrCMNn25kaoX2YwcFyp5VBTW/yrkwxnIg
	 f6lG1vZ4RJtMG4dgYHmram/kcTsjIVengAVvHdr+8Xz7C9Xo7DsLEWWdAF+1H0zbliA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796955268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=E6o4iiw3Acsn06e7mTO669MmNqRVqbY3hAWuFztJjSU=;
	b=CSxjFsccT6LmW46h/YV3LESl6L/qG7VfX4IZD4RWTSq1rCAIKklJRU7fHYNC4dm4mYoN
	 s2cudk9EyJBENla8PdInrY8LOdSkJyeBBHIrqhqkOtj/Ql65qk54KCTO2U6mX+pCvOkmj
	 ytgIGEqgTQ5XuGpO+8QlO4LR+T3LLFVJbastwY63OxC3N5+zQ2mJZ507KZsGlNeUcmWCX
	 BdZhVR+s2nNbxW+r1NTzX/hOY2DgBDWsnATjN0az43l9VUv8+MipdC8f9f+RFM9s807lt
	 HWTEBUaPUq4eSOmWaHi6m3Oein6O9TxQJmjCNBAqY+qB/g1sZvJqbJT99nkc0I1jtxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796955268;
	bh=E6o4iiw3Acsn06e7mTO669MmNqRVqbY3hAWuFztJjSU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=qF5xNigfkMgjvjiQzmTwcJNFQNcn9omKRYmOD/vFuN14bHd9IZ75gTm54Ok1IJ4QW
	 WtPvEDZb7BGhJ3tmWaJ5ykYnSqtoXbM9gs9AE76bKq7WHjW3EsADc2nGRYtUKr94HB
	 sy8i/ocuiZoU0Bj9vGiPl4GSLQrsfyb4OrDeluy4kECgt9fsAY1uZBB/5C4uSmDLKo
	 4urCDiNQ7qy/a16f/P+AiF4nxM/tEPjFlGeQ4V/D+T9MHy79fkdqV8XMU02UYOVBJe
	 B3ddLGC0Ha75fKvW0cFNCbJgmmFeIzUfEU5nfHBA97QWnTenPCqH48IUuBno4pK4rr
	 bJPC+8tI17ZSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 26DEA60671;
	Fri, 11 Dec 2026 02:14:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DAD0B372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CCA3940680
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mVtDIhSM9Na5 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 02:14:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6322340149
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=cH8kY7IL
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6322340149
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8EC6845890;
 Fri, 11 Dec 2026 02:14:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A6A211F0093B;
 Fri, 11 Dec 2026 02:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955262;
 bh=E6o4iiw3Acsn06e7mTO669MmNqRVqbY3hAWuFztJjSU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=cH8kY7ILXiFfjP6cOfK4uPmIMidnt37c18+sZ94UHGtLmbZYdxVJHVt/rZoSqmgpf
 t60ztNIp/BSU4RXcHYQEzalzwarLD4Yqhw/gq+wqgVipwB/MyqtTv4BXiMJExj48JM
 +Py83KiMqGrNCPCJSuTjKRQHFKgoSVRXSFODp/bmIYL3mOb8aG3doAWG1sFtAnPaFf
 7tw03Dd/ByeeFxXzLThAsPjxOmfhMWlRrthqTizfdClOuhVczoA3o6AvwaC6Mq2HNo
 MRUHkBRWSI4jC5gIXQbLe8eHVlnt7vS+ye/2t64Bc+N6yvE/RhPCkeAG/YYGmIg1DF
 ZVxW2mqFMLaeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3A46C52454;
 Fri, 11 Dec 2026 02:14:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 11 Dec 2026 02:14:19 +0000
Subject: [PATCH 6/6] cmd: add zstdwrite
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-wget-unpack-v1-6-f1224fdfb171@iav.lv>
References: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
In-Reply-To: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Adriano Cordova <adrianox@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14211; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=PSxRQltwssvXdt1MUfmMreSn7R87QR5pjmSc/qGnJrY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNnSMZXCeZGStnLLkrg+vojg7/xg/Xxe41vO//s8TE3nL
 D0RoOvTUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACYy35jhf3TL1Ty+7rbUVe9d
 Z0lftVoQIXJn1eHwP59DvXS32zYWeTL8T/fy/7zQaHpcd8iWKLEc+9SMBxkLtmY5ScTNeWVxRCm
 RCwA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NUMERIC_HTTP_ADDR,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

Add zstdwrite, which decompresses a zstd image in memory and writes it
to a block device or a partition of it, as gzwrite does for gzip. Only
the compressed image has to be in memory, and the target is named as for
wget -o, so that a partition can be given by number or by name.

The image is reserved in LMB first, so that a zstd window which has to
come from LMB does not land on it. LMB reserves all of it or nothing: an
image in RAM that it refuses is refused too, and one outside RAM, such
as in flash, is decoded as it is. Ctrl-C stops the command between two
pieces of 64 KiB of input. The test writes an image
1 KiB into mmc2 and checks the data, the block before it and the padding
after it, and refuses numbers that are not hex or do not fit 64 bits.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 cmd/Kconfig                 |  10 ++++
 cmd/Makefile                |   1 +
 cmd/zstdwrite.c             | 115 ++++++++++++++++++++++++++++++++++++++++++++
 configs/sandbox_defconfig   |   3 +-
 doc/usage/cmd/zstdwrite.rst |  77 +++++++++++++++++++++++++++++
 test/cmd/Makefile           |   1 +
 test/cmd/zstdwrite.c        | 104 +++++++++++++++++++++++++++++++++++++++
 7 files changed, 309 insertions(+), 2 deletions(-)

diff --git a/cmd/Kconfig b/cmd/Kconfig
index 492b50bb45a..209dcc12acd 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -1118,6 +1118,16 @@ config CMD_UNZIP
 	help
 	  Uncompress a zip-compressed memory region.
 
+config CMD_ZSTDWRITE
+	bool "zstdwrite"
+	depends on BLK && PARTITIONS && LMB
+	select STREAM_SINK
+	select STREAM_SINK_ZSTD
+	help
+	  Decompress a zstd image from memory and write it to a block
+	  device or a partition of it, as gzwrite does for gzip. The image
+	  may be larger than RAM once decompressed.
+
 config CMD_ZIP
 	bool "zip"
 	select GZIP_COMPRESSED
diff --git a/cmd/Makefile b/cmd/Makefile
index 7c3db81e524..24e25f2db78 100644
--- a/cmd/Makefile
+++ b/cmd/Makefile
@@ -203,6 +203,7 @@ obj-$(CONFIG_CMD_UPL) += upl.o
 obj-$(CONFIG_CMD_VIRTIO) += virtio.o
 obj-$(CONFIG_CMD_WDT) += wdt.o
 obj-$(CONFIG_CMD_LZMADEC) += lzmadec.o
+obj-$(CONFIG_CMD_ZSTDWRITE) += zstdwrite.o
 obj-$(CONFIG_CMD_UFS) += ufs.o
 obj-$(CONFIG_CMD_USB) += usb.o disk.o
 obj-$(CONFIG_CMD_VIDCONSOLE) += video.o
diff --git a/cmd/zstdwrite.c b/cmd/zstdwrite.c
new file mode 100644
index 00000000000..085a1849f05
--- /dev/null
+++ b/cmd/zstdwrite.c
@@ -0,0 +1,115 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Decompress a zstd image from memory onto a block device
+ */
+
+#include <command.h>
+#include <console.h>
+#include <limits.h>
+#include <lmb.h>
+#include <mapmem.h>
+#include <stream_sink.h>
+#include <vsprintf.h>
+#include <asm/global_data.h>
+#include <linux/ctype.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/sizes.h>
+
+/* input fed to the decoder between two checks for Ctrl-C */
+#define PIECE	SZ_64K
+
+DECLARE_GLOBAL_DATA_PTR;
+
+/*
+ * Parse a hex number of 1 to 16 digits, with or without 0x; 0 on success.
+ * simple_strtoull() alone takes "0x" for 0 and wraps a longer number.
+ */
+static int zstdwrite_hex(const char *str, u64 *val)
+{
+	const char *digits = str;
+	char *end;
+
+	if (digits[0] == '0' && tolower(digits[1]) == 'x')
+		digits += 2;
+	*val = simple_strtoull(str, &end, 16);
+	if (end == digits || end - digits > 16 || *end)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int do_zstdwrite(struct cmd_tbl *cmdtp, int flag, int argc,
+			char *const argv[])
+{
+	u64 addr, len, wbuf = SZ_1M, offs = 0, done, n, outlen;
+	struct stream_sink *s;
+	lbaint_t start, count;
+	struct blk_desc *dev;
+	const u8 *src;
+	int ret = 0;
+
+	if (argc < 5 || zstdwrite_hex(argv[3], &addr) ||
+	    zstdwrite_hex(argv[4], &len) ||
+	    (argc > 5 && zstdwrite_hex(argv[5], &wbuf)) ||
+	    (argc > 6 && zstdwrite_hex(argv[6], &offs)) ||
+	    addr > ULONG_MAX || len > ULONG_MAX - addr || wbuf > ULONG_MAX)
+		return CMD_RET_USAGE;
+	if (sink_blk_area(argv[1], argv[2], offs, &dev, &start, &count))
+		return CMD_RET_FAILURE;
+
+	/*
+	 * Keep the zstd window, which may come from LMB, off the input. LMB
+	 * reserves all of it or nothing, and gives out no memory outside
+	 * ram_base..ram_top: an input it refuses is used only if none of it
+	 * lies there, such as one in flash.
+	 */
+	if (lmb_read_check(addr, len) && addr < gd->ram_top &&
+	    addr + len > gd->ram_base) {
+		printf("zstdwrite: cannot reserve the input at %#llx in LMB\n",
+		       addr);
+		return CMD_RET_FAILURE;
+	}
+
+	s = sink_to_blk(dev, start, count, wbuf);
+	if (!s)
+		return CMD_RET_FAILURE;
+	if (sink_set_format(s, SINK_ZSTD)) {
+		sink_abort(s);
+		return CMD_RET_FAILURE;
+	}
+
+	src = map_sysmem(addr, len);
+	for (done = 0; done < len && !ret; done += n) {
+		n = min(len - done, (u64)PIECE);
+		ret = sink_write(s, src + done, n);
+		/* after the last piece only the finish is left: no stop there */
+		if (!ret && done + n < len && ctrlc()) {
+			puts("abort\n");
+			ret = -EINTR;
+		}
+	}
+	unmap_sysmem(src);
+
+	if (ret) {
+		sink_abort(s);
+		return CMD_RET_FAILURE;
+	}
+	if (sink_finish(s, &outlen))
+		return CMD_RET_FAILURE;
+	printf("%llu bytes written\n", outlen);
+
+	return CMD_RET_SUCCESS;
+}
+
+U_BOOT_CMD(
+	zstdwrite, 7, 0, do_zstdwrite,
+	"decompress zstd from memory and write it to a block device",
+	"<interface> <dev>[.<hwpart>][:<part>|#<name>] <addr> <length>\n"
+	"    [wbuf=100000 [offs=0]]\n"
+	"\twithout a partition, zstdwrite writes to the whole device\n"
+	"\twbuf is the size in bytes (hex) of the write buffer,\n"
+	"\t\ta multiple of the block size\n"
+	"\toffs is the output start offset in bytes (hex) into the\n"
+	"\t\tdevice or partition, a multiple of the block size"
+);
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 6e92e22c96f..5330de09733 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -81,6 +81,7 @@ CONFIG_CMD_MD5SUM=y
 CONFIG_CMD_MEM_SEARCH=y
 CONFIG_CMD_MX_CYCLIC=y
 CONFIG_CMD_MEMTEST=y
+CONFIG_CMD_ZSTDWRITE=y
 CONFIG_CMD_ZIP=y
 CONFIG_CMD_CLK=y
 CONFIG_CMD_DEMO=y
@@ -411,9 +412,7 @@ CONFIG_ECDSA_VERIFY=y
 CONFIG_RSASSA_PSS=y
 CONFIG_TPM=y
 CONFIG_TPM_AUTOSTART=y
-CONFIG_STREAM_SINK=y
 CONFIG_STREAM_SINK_GZIP=y
-CONFIG_STREAM_SINK_ZSTD=y
 CONFIG_ERRNO_STR=y
 CONFIG_GETOPT=y
 CONFIG_TEST_FDTDEC=y
diff --git a/doc/usage/cmd/zstdwrite.rst b/doc/usage/cmd/zstdwrite.rst
new file mode 100644
index 00000000000..7728447eb8b
--- /dev/null
+++ b/doc/usage/cmd/zstdwrite.rst
@@ -0,0 +1,77 @@
+.. SPDX-License-Identifier: GPL-2.0+:
+
+.. index::
+   single: zstdwrite (command)
+
+zstdwrite command
+=================
+
+Synopsis
+--------
+
+::
+
+    zstdwrite <interface> <dev>[.<hwpart>][:<part>|#<name>] <addr> <length>
+              [wbuf [offs]]
+
+Description
+-----------
+
+The zstdwrite command decompresses a zstd image in memory and writes it to a
+block device, or a partition of it, as gzwrite does for gzip. Only the
+compressed image has to be in memory: the output goes to the device through
+the write buffer, so it may be larger than RAM.
+
+The image may hold more than one zstd frame; they are decoded one after the
+other. The decoder window is sized for the first frame, up to 1 GiB, so a
+later frame that needs a larger one may fail; a window that malloc() cannot
+hold comes from memory that is free in LMB. zstdwrite reserves the image in
+LMB first, so that the window does not land on it, and refuses an image in
+RAM that it cannot reserve; one outside RAM, such as in flash, is used as it
+is. zstdwrite pads the last partial block with zeroes. It fails when the
+image stops before the end of its last frame, when a checksum that the image
+carries does not match, and when the output does not fit in the target; what
+was written before the error stays. Ctrl-C stops it between two pieces of
+64 KiB of input, which may decompress to much more.
+
+interface, dev, hwpart, part, name
+    the target, given as for wget -o (see :doc:`wget`): without a partition
+    the whole device (or hardware partition), also when the device has a
+    partition table; with a partition number (hex) or name, that partition.
+
+addr
+    address (hex) of the image in memory
+
+length
+    size (hex) of the image in bytes
+
+wbuf
+    size (hex) of the write buffer, a multiple of the block size; 100000
+    (1 MiB) by default
+
+offs
+    byte offset (hex) into the target where the output starts, a multiple
+    of the block size; 0 by default
+
+Example
+-------
+
+::
+
+    => wget ${loadaddr} http://192.168.1.65/disk.img.zst
+    => zstdwrite mmc 0 ${loadaddr} ${filesize}
+    => zstdwrite mmc 0#rootfs ${loadaddr} ${filesize} 400000
+    => zstdwrite mmc 0 ${loadaddr} ${filesize} 100000 8000
+
+The second form writes into the partition named "rootfs" with a 4 MiB write
+buffer; the third writes 32 KiB into the device.
+
+Configuration
+-------------
+
+The command is available if CONFIG_CMD_ZSTDWRITE=y.
+
+Return value
+------------
+
+The return value $? is 0 (true) on success and 1 (false) on failure.
diff --git a/test/cmd/Makefile b/test/cmd/Makefile
index 9ecc665262a..de50ceeff8f 100644
--- a/test/cmd/Makefile
+++ b/test/cmd/Makefile
@@ -43,6 +43,7 @@ obj-$(CONFIG_CMD_PWM) += pwm.o
 obj-$(CONFIG_CMD_READ) += rw.o
 obj-$(CONFIG_CMD_SETEXPR) += setexpr.o
 obj-$(CONFIG_CMD_TEMPERATURE) += temperature.o
+obj-$(CONFIG_CMD_ZSTDWRITE) += zstdwrite.o
 ifeq ($(CONFIG_CMD_WDT)$(CONFIG_WDT_GPIO)$(CONFIG_WDT_SANDBOX),yyy)
 obj-y += wdt.o
 endif
diff --git a/test/cmd/zstdwrite.c b/test/cmd/zstdwrite.c
new file mode 100644
index 00000000000..21f59eb20ac
--- /dev/null
+++ b/test/cmd/zstdwrite.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Test for the zstdwrite command
+ */
+
+#include <blk.h>
+#include <command.h>
+#include <env.h>
+#include <mapmem.h>
+#include <part.h>
+#include <test/cmd.h>
+#include <test/test.h>
+#include <test/ut.h>
+#include <linux/string.h>
+
+/* 256 bytes from the generator below with seed 4, then zeroes, 4000 in all */
+#define VEC_LEN		4000
+#define VEC_FILLED	256
+
+/* zstd -19, with a checksum */
+static const u8 vec_zst[] = {
+	0x28, 0xb5, 0x2f, 0xfd, 0x64, 0xa0, 0x0e, 0x55, 0x08, 0x00, 0x14, 0x10,
+	0x00, 0x19, 0x66, 0xfb, 0x7f, 0x2f, 0x90, 0x82, 0x95, 0x42, 0x4b, 0x45,
+	0x79, 0x9d, 0x17, 0x67, 0xe5, 0xb5, 0x93, 0x80, 0x81, 0x29, 0xca, 0xf3,
+	0x10, 0x7a, 0x43, 0x0f, 0x5d, 0x8a, 0xc7, 0xe8, 0xe3, 0xd6, 0xf0, 0xf3,
+	0x3f, 0x73, 0x76, 0x64, 0x56, 0xca, 0x39, 0x48, 0x46, 0x13, 0x0e, 0x61,
+	0x0e, 0x92, 0x4a, 0xc5, 0xfc, 0x94, 0x0f, 0x35, 0xda, 0x28, 0x59, 0x3e,
+	0xd7, 0x9e, 0xc7, 0x12, 0x37, 0xc1, 0x2a, 0x24, 0xba, 0xd3, 0xcf, 0x85,
+	0xcd, 0x4d, 0x8c, 0x01, 0x73, 0x53, 0x8d, 0xf8, 0xf2, 0xf9, 0xdc, 0xfe,
+	0x3d, 0x38, 0xb1, 0x32, 0x25, 0xae, 0x7f, 0x5f, 0x3e, 0x19, 0xbb, 0xd4,
+	0x92, 0x92, 0x6a, 0x03, 0x08, 0x89, 0x71, 0xdc, 0x92, 0x84, 0x9c, 0xe7,
+	0x1a, 0x97, 0x6c, 0x24, 0x2a, 0xa2, 0xa1, 0xa3, 0x5d, 0x4d, 0x8a, 0xe2,
+	0x89, 0xc4, 0x0f, 0xe9, 0xaa, 0x33, 0x7b, 0x27, 0x8d, 0x00, 0x0a, 0x0b,
+	0x41, 0xcb, 0x36, 0x62, 0x3d, 0x27, 0xc2, 0x73, 0x51, 0x15, 0x83, 0xdc,
+	0x4e, 0x45, 0xf1, 0x2a, 0x74, 0x0b, 0x71, 0x3b, 0xa0, 0x22, 0x60, 0x54,
+	0x32, 0x24, 0xdf, 0x02, 0xbf, 0xc5, 0x61, 0xb1, 0x7c, 0xd3, 0xf5, 0x0e,
+	0x65, 0xee, 0x54, 0x1c, 0x30, 0x07, 0xaa, 0x18, 0xf5, 0x99, 0x25, 0x0e,
+	0x9a, 0xaa, 0x3e, 0x37, 0x00, 0x80, 0xca, 0x19, 0xef, 0x24, 0xbf, 0x5d,
+	0xc2, 0x98, 0xc7, 0x6f, 0xd2, 0xd7, 0x87, 0xd8, 0xa3, 0x91, 0xac, 0x5b,
+	0xd1, 0xa3, 0xba, 0xd1, 0xb8, 0x58, 0x93, 0xc4, 0xe6, 0x62, 0xca, 0xce,
+	0x42, 0x96, 0xa5, 0xb0, 0xf9, 0x6b, 0xf4, 0x31, 0x2c, 0x30, 0x94, 0xbd,
+	0x5a, 0x10, 0xc2, 0xb9, 0x8f, 0xc8, 0x21, 0xa7, 0x4a, 0x22, 0x89, 0xfe,
+	0x2f, 0x38, 0x95, 0xc7, 0x71, 0x6a, 0xeb, 0xf7, 0xfd, 0x1c, 0x4a, 0x8f,
+	0x67, 0x30, 0x55, 0x76, 0x00, 0x01, 0x00, 0x01, 0x9c, 0xf6, 0xc1, 0x14,
+	0x5c, 0x1b, 0x4e, 0x70,
+};
+
+static void fill(u8 *buf, size_t len, unsigned int seed)
+{
+	while (len--) {
+		*buf++ = seed >> 16;
+		seed = seed * 1103515245 + 12345;
+	}
+}
+
+static int cmd_test_zstdwrite(struct unit_test_state *uts)
+{
+	ulong addr = env_get_ulong("loadaddr", 16, 0);
+	u8 back[4608], head[VEC_FILLED];
+	struct blk_desc *desc;
+	u8 *in;
+
+	ut_asserteq(2, blk_get_device_by_str("mmc", "2", &desc));
+	in = map_sysmem(addr, sizeof(vec_zst));
+	memcpy(in, vec_zst, sizeof(vec_zst));
+
+	/* 1 KiB into the device, through a 1 KiB write buffer */
+	memset(back, 0xff, sizeof(back));
+	ut_asserteq(sizeof(back) / 512, blk_dwrite(desc, 1, 9, back));
+	ut_assertok(run_commandf("zstdwrite mmc 2 %lx %zx 400 400", addr,
+				 sizeof(vec_zst)));
+	ut_assert_nextline("%u bytes written", VEC_LEN);
+	ut_assert_console_end();
+	ut_asserteq(sizeof(back) / 512, blk_dread(desc, 1, 9, back));
+	fill(head, sizeof(head), 4);
+	/* block 1 lies before the offset and keeps what it held */
+	ut_assert(!memchr_inv(back, 0xff, 512));
+	ut_asserteq_mem(head, back + 512, VEC_FILLED);
+	/* the output, then the padding of its last block */
+	ut_assert(!memchr_inv(back + 512 + VEC_FILLED, 0, 4096 - VEC_FILLED));
+
+	/* arguments that are not hex numbers, or one too long to read */
+	ut_asserteq(1, run_commandf("zstdwrite mmc 2 %lx 12x", addr));
+	ut_assert_skip_to_line("Usage:");
+	console_record_reset();
+	ut_asserteq(1, run_commandf("zstdwrite mmc 2 %lx 0x", addr));
+	ut_assert_skip_to_line("Usage:");
+	console_record_reset();
+	ut_asserteq(1, run_commandf("zstdwrite mmc 2 %lx %zx 400 10000000000000000",
+				    addr, sizeof(vec_zst)));
+	ut_assert_skip_to_line("Usage:");
+	console_record_reset();
+
+	/* input that is not zstd */
+	in[0] ^= 1;
+	ut_asserteq(1, run_commandf("zstdwrite mmc 2 %lx %zx", addr,
+				    sizeof(vec_zst)));
+	console_record_reset();
+
+	unmap_sysmem(in);
+
+	return 0;
+}
+CMD_TEST(cmd_test_zstdwrite, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);

-- 
2.43.0


