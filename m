Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C48A606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 02:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u1IBbdz2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifmktPdx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 402076085E;
	Fri, 11 Dec 2026 02:14:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8RI6ewFAu-y8; Fri, 11 Dec 2026 02:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A3EFC60A9F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796955279;
	b=MLZ0eVxGYyboYC66W/GtHoQuAHLbIZ1nIymR9hWRrxpqUGcwkKzDU45MPvZabrZD07Z6
	 6I6nXqv5yVgcFIfNSvwBd+BiZYNRy4tPbfbKayfP2nzxGPzwm3ZGHJCRV2SwmNpp6zXkX
	 wAjV4BGT5/kmJP98AMd0uF49RtwqWgvUHS5NdWiAf/dndP75dKkX7y49XfQXy/uXeXmwP
	 PN+LfbiU7xzAMq/SPbPIt/YAy2ttMDuJqp2hDWhQOPyn2FnnnBnqtTk4/bAnVEak1zSPZ
	 XYwnAosEE8S71nvfDZ1idGCeQi0vacKbNQxpgesMF1MzEZ8IWzcxJo1Grh//TQJvZTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796955279;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ASM66Lc4lMa2dhiWJLnCa6pYG0hFqMBlgRT6rRwuU+Y=;
	b=O0wLK0S/xUsi8WzcIxfzEXN+5VvxVDjrONTwh6Bva0xN5Mn9uM9oJKEhQvzGeax0y5zy
	 hUo6q3VWMMIyS/zWKFZ3FJIllcl5G5ap+Pili8XquUTUtTo/m50z6uddGk6Xxt657FyiC
	 GP6bbzaASDlZEGlOmazVaHiStiLhPRkNU7DaxPAqEEZ4ttWdvYSVRCzrAxl93RoU1y8Sx
	 pDRZfrYGMW/SCRU/U4wiRZ6J3WofR3WVOTdtV4VtA+Cebm0taExRevDoGqaBaA+6/nQhC
	 iEpDqcdR0qkcD3jAIzeRS08cGx87sqUHTsYFtiYJ6Jzb2X5xWAL1s8RuRpXDSMXSp8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796955279;
	bh=ASM66Lc4lMa2dhiWJLnCa6pYG0hFqMBlgRT6rRwuU+Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=u1IBbdz28qjcfSlo3/WFCjbW84B6CrdHmpk2sNqHZJVboQtOubpqAOcT+GYxxSwrz
	 Gto7kzI5cI+ufO8C2xMGpFCQwQMDPiJFaKocsBg90aAD2IAiJl9kiP7eNefNwK310c
	 LglPRNK0J7SPT9+V+9UzccN7f/hV7tTLDthdmx24BVtXCCiWl4uo+p+NCkpg1UaqDA
	 7wntcr/gWlr98XLafhOZbqoWPD7u4DM9LGURWzHE7wth/eu4PXpphTdOZOKFo7FANE
	 qIugfQ6Sghdnz+uiQwqtT/MOWq1pzxbJvPgKEf+ZJsNYDoH162iSAOiw5n7e4sn32M
	 RmU5LG6jeSojA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3EFC60A9F;
	Fri, 11 Dec 2026 02:14:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E2181426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D44C94074A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iGj_cTG-voAa for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 02:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 55ABD409CE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ifmktPdx
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 55ABD409CE
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 71200437B6;
 Fri, 11 Dec 2026 02:14:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DEFDF1F00A04;
 Fri, 11 Dec 2026 02:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955261;
 bh=ASM66Lc4lMa2dhiWJLnCa6pYG0hFqMBlgRT6rRwuU+Y=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ifmktPdxkNpmc4xWqIIdF3Xk8O2bVmrWFvNun5iIIfIm7j1RKKyTvfDXQB6w3390C
 Nc1T3RRA+8xlfFMI/86ySz9bZRvTaJZEvgeG9DBCpRQgs3DZvkBWiMa0SrIrk1MZTF
 48gnWMGC1h8v18mM0cyagV/nGkJVql0zWfcao7GQozTdh7+Ov9zTNzfDiu1m8c/8P7
 PwIuM8NMU1Qghci98jjt5Kxj6HMQMv5S5SwRlGN9zxhKL8D/DLCtOGlWHamEIQUmWE
 UpAz6sVTXEWhkwkldEhE4NUcE6FD3bvpCJupDEagBSTHbU0diDzjmnwYfkzuuirOZF
 QLH0Q7Q7AyYcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 73B4E52444;
 Fri, 11 Dec 2026 02:14:19 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 11 Dec 2026 02:14:15 +0000
Subject: [PATCH 2/6] lib: stream_sink: write to memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-wget-unpack-v1-2-f1224fdfb171@iav.lv>
References: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
In-Reply-To: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Adriano Cordova <adrianox@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12622; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=Mr95XLZyskxTLVKjBUWsVIjD/3MJX7AblqJj3GyZgus=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNnSMeVHHENffvL4K5y3unzeZf1pK4tVg/nUttY9WrFp/
 2yW8NyqjlIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjAR2QcM/9QWbXa9YuUfMjFX
 7NUaTq35cytyv0RLBazoUN65sce2+Cgjw/O7LHfapO3FRbLMFz56P89ckvOyrEczV/zLylLxnf8
 qeAA=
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

Add sink_to_mem(), so that a stream which is decoded while it arrives
can also land in memory. The output goes where LMB lets a download go:
it may take memory that a previous download left reserved, but stops
with an error at any other reservation, such as U-Boot itself, and at
the end of RAM. It is reserved in steps of up to 1 MiB, each taken only
once the output reaches it; near reserved memory the step shrinks, down
to a single byte, so that output which fits is written.

Writes now go through a reserve/commit pair, which a decoder needs to
put its output straight into the write buffer or memory. Where a memory
target has no more room, at its end or at reserved memory, the room
handed out is a small spill buffer, so that a decoder can still tell
whether it has more output; any byte put there fails the stream.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 include/stream_sink.h  |  22 +++++--
 lib/Kconfig            |   7 ++-
 lib/stream_sink.c      | 157 +++++++++++++++++++++++++++++++++++++++++++++----
 test/lib/stream_sink.c |  75 ++++++++++++++++++++++-
 4 files changed, 243 insertions(+), 18 deletions(-)

diff --git a/include/stream_sink.h b/include/stream_sink.h
index 0f80e72bf9c..42372119e30 100644
--- a/include/stream_sink.h
+++ b/include/stream_sink.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0+ */
 /*
- * Write a stream to a block device
+ * Write a stream to a block device or to memory
  */
 
 #ifndef __STREAM_SINK_H
@@ -23,6 +23,20 @@ struct stream_sink;
 struct stream_sink *sink_to_blk(struct blk_desc *dev, lbaint_t start,
 				lbaint_t count, size_t wbuf);
 
+/**
+ * sink_to_mem() - start writing a stream to memory
+ *
+ * The output goes where LMB lets a download go: it may take memory that a
+ * previous download left reserved, but output that reaches any other
+ * reservation, such as U-Boot itself, or the end of RAM fails the stream.
+ * LMB keeps the output reserved, in steps of up to 1 MiB. Needs LMB.
+ *
+ * @addr:	where the output goes
+ * @size:	room at @addr; more output fails the stream
+ * Return:	the sink, or NULL with the reason printed
+ */
+struct stream_sink *sink_to_mem(ulong addr, ulong size);
+
 /**
  * sink_blk_area() - find the blocks that a command line names
  *
@@ -61,8 +75,8 @@ int sink_write(struct stream_sink *s, const void *buf, size_t len);
  * This writes out what is still buffered, the last partial block padded with
  * zeroes, and frees @s. After a failed sink_write() it only frees @s and
  * returns that error.
- * Either way it reads the partition table again: the stream may have
- * replaced it.
+ * Either way, for a block device it reads the partition table again: the
+ * stream may have replaced it.
  *
  * @s:		the sink
  * @outlen:	if not NULL, receives the number of bytes that sink_write()
@@ -75,7 +89,7 @@ int sink_finish(struct stream_sink *s, u64 *outlen);
  * sink_abort() - release the sink of a stream that did not complete
  *
  * Output already written stays where it is; this drops the buffered tail
- * and reads the partition table again.
+ * and, for a block device, reads the partition table again.
  *
  * @s:		the sink
  */
diff --git a/lib/Kconfig b/lib/Kconfig
index 6cf72b0aaa0..f5c8e82ee7d 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -1097,12 +1097,13 @@ config SPL_ZSTD
 endmenu
 
 config STREAM_SINK
-	bool "Write a stream to a block device"
+	bool "Write a stream to a block device or to memory"
 	depends on BLK && PARTITIONS
 	help
 	  Write data piece by piece as it arrives, for example from wget,
-	  to a block device. Memory use does not grow with the data: the
-	  sink needs only its write buffer.
+	  to a block device, or with LMB to memory. Memory use does not
+	  grow with the data: the sink needs its write buffer, and a
+	  decoder its own state and window.
 
 config ERRNO_STR
 	bool "Enable function for getting errno-related string message"
diff --git a/lib/stream_sink.c b/lib/stream_sink.c
index e05e9ff7152..dbfadac63f6 100644
--- a/lib/stream_sink.c
+++ b/lib/stream_sink.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0+
 /*
- * Write a stream to a block device
+ * Write a stream to a block device or to memory
  *
  * The input arrives in pieces of any size, and memory use does not depend
  * on the size of the data.
@@ -8,8 +8,10 @@
 
 #include <blk.h>
 #include <limits.h>
+#include <lmb.h>
 #include <log.h>
 #include <malloc.h>
+#include <mapmem.h>
 #include <memalign.h>
 #include <mmc.h>
 #include <part.h>
@@ -20,13 +22,18 @@
 #include <linux/errno.h>
 #include <linux/kernel.h>
 #include <linux/math64.h>
+#include <linux/sizes.h>
 #include <linux/string.h>
 
+/* largest piece of memory output reserved and mapped at a time */
+#define MEM_STEP	SZ_1M
+
 struct stream_sink {
 	u64 outlen;
 	/* first error of sink_write(), returned by every later call */
 	int err;
 
+	/* block device output; NULL for memory output */
 	struct blk_desc *dev;
 	lbaint_t blk;
 	/* first block past the target area */
@@ -34,6 +41,16 @@ struct stream_sink {
 	u8 *wbuf;
 	size_t wbuf_size;
 	size_t fill;
+
+	/* memory output */
+	ulong addr;
+	ulong size;
+	/* output from @addr up to this offset is reserved in LMB */
+	u64 reserved;
+	/* output that has no room lands here and fails the stream */
+	u8 spill[64];
+	/* while the spill buffer is handed out: the error that output gets */
+	int spill_err;
 };
 
 static int sink_blk_flush(struct stream_sink *s)
@@ -60,21 +77,116 @@ static int sink_blk_flush(struct stream_sink *s)
 	return 0;
 }
 
-static int sink_blk_write(struct stream_sink *s, const u8 *buf, size_t len)
+/*
+ * Find up to @want bytes at the output that LMB lets a download take,
+ * fewer where another reservation or the end of RAM begins.
+ */
+static int sink_mem_reserve(struct stream_sink *s, size_t want, void **p,
+			    size_t *avail)
+{
+	ulong at = s->addr + s->outlen;
+
+	if (s->outlen < s->reserved) {
+		/* room that an earlier step reserved */
+		want = min_t(u64, want, s->reserved - s->outlen);
+	} else {
+		if (!CONFIG_IS_ENABLED(LMB))
+			return -ENOSYS;
+		while (lmb_read_check(at, want)) {
+			if (want == 1)
+				return -EFAULT;
+			want /= 2;
+		}
+		s->reserved = s->outlen + want;
+	}
+	*p = map_sysmem(at, want);
+	*avail = want;
+
+	return 0;
+}
+
+/* Hand out the spill buffer; any output put there fails with @err. */
+static int sink_spill(struct stream_sink *s, int err, size_t want, void **p,
+		      size_t *avail)
+{
+	s->spill_err = err;
+	*p = s->spill;
+	*avail = min(want, sizeof(s->spill));
+
+	return 0;
+}
+
+/*
+ * Find room for at most @want bytes of the next output; sink_commit() takes
+ * what was put there. Where there is no room the room is a spill buffer, so
+ * a decoder can tell whether it has more output.
+ */
+static int sink_reserve(struct stream_sink *s, size_t want, void **p,
+			size_t *avail)
 {
-	size_t n;
 	int ret;
 
-	while (len) {
+	if (s->dev) {
 		if (s->fill == s->wbuf_size) {
 			ret = sink_blk_flush(s);
 			if (ret)
 				return ret;
 		}
-		n = min(len, s->wbuf_size - s->fill);
-		memcpy(s->wbuf + s->fill, buf, n);
+		*p = s->wbuf + s->fill;
+		*avail = min(want, s->wbuf_size - s->fill);
+		return 0;
+	}
+
+	if (s->outlen >= s->size)
+		return sink_spill(s, -ENOSPC, want, p, avail);
+	if (sink_mem_reserve(s, min_t(u64, want,
+				      min_t(u64, s->size - s->outlen, MEM_STEP)),
+			     p, avail))
+		return sink_spill(s, -EFAULT, want, p, avail);
+
+	return 0;
+}
+
+static int sink_commit(struct stream_sink *s, void *p, size_t n)
+{
+	int err = s->spill_err;
+
+	if (err) {
+		s->spill_err = 0;
+		if (!n)
+			return 0;
+		if (err == -ENOSPC)
+			log_err("sink: output exceeds %#lx bytes\n", s->size);
+		else
+			log_err("sink: no free memory for output at %#llx\n",
+				s->addr + s->outlen);
+		return err;
+	}
+
+	if (s->dev)
 		s->fill += n;
-		s->outlen += n;
+	else
+		unmap_sysmem(p);
+	s->outlen += n;
+
+	return 0;
+}
+
+static int sink_raw_write(struct stream_sink *s, const u8 *buf, size_t len)
+{
+	size_t avail, n;
+	void *p;
+	int ret;
+
+	while (len) {
+		ret = sink_reserve(s, len, &p, &avail);
+		if (ret)
+			return ret;
+		n = min(len, avail);
+		memcpy(p, buf, n);
+		ret = sink_commit(s, p, n);
+		if (ret)
+			return ret;
 		buf += n;
 		len -= n;
 	}
@@ -91,7 +203,8 @@ static void sink_free(struct stream_sink *s)
 /* The stream may have replaced the partition table: read it again. */
 static void sink_close(struct stream_sink *s)
 {
-	part_init(s->dev);
+	if (s->dev)
+		part_init(s->dev);
 	sink_free(s);
 }
 
@@ -241,10 +354,34 @@ struct stream_sink *sink_to_blk(struct blk_desc *dev, lbaint_t start,
 	return s;
 }
 
+struct stream_sink *sink_to_mem(ulong addr, ulong size)
+{
+	struct stream_sink *s;
+
+	if (!CONFIG_IS_ENABLED(LMB)) {
+		log_err("sink: memory output needs LMB\n");
+		return NULL;
+	}
+	if (addr + size < addr) {
+		log_err("sink: %#lx bytes at %#lx wrap around\n", size, addr);
+		return NULL;
+	}
+
+	s = calloc(1, sizeof(*s));
+	if (!s) {
+		log_err("sink: out of memory\n");
+		return NULL;
+	}
+	s->addr = addr;
+	s->size = size;
+
+	return s;
+}
+
 int sink_write(struct stream_sink *s, const void *buf, size_t len)
 {
 	if (!s->err)
-		s->err = sink_blk_write(s, buf, len);
+		s->err = sink_raw_write(s, buf, len);
 
 	return s->err;
 }
@@ -253,7 +390,7 @@ int sink_finish(struct stream_sink *s, u64 *outlen)
 {
 	int ret = s->err;
 
-	if (!ret)
+	if (!ret && s->dev)
 		ret = sink_blk_flush(s);
 	if (outlen)
 		*outlen = s->outlen;
diff --git a/test/lib/stream_sink.c b/test/lib/stream_sink.c
index 42396041dbf..7364c7ff3e2 100644
--- a/test/lib/stream_sink.c
+++ b/test/lib/stream_sink.c
@@ -1,15 +1,21 @@
 // SPDX-License-Identifier: GPL-2.0+
 /*
- * Tests for writing a stream to a block device
+ * Tests for writing a stream to a block device or to memory
  */
 
 #include <blk.h>
+#include <lmb.h>
+#include <mapmem.h>
 #include <part.h>
 #include <stream_sink.h>
+#include <asm/global_data.h>
 #include <u-boot/uuid.h>
 #include <test/lib.h>
 #include <test/test.h>
 #include <test/ut.h>
+#include <linux/sizes.h>
+
+DECLARE_GLOBAL_DATA_PTR;
 
 #define DATA_LEN	3000
 
@@ -202,3 +208,70 @@ static int lib_test_sink_blk(struct unit_test_state *uts)
 	return 0;
 }
 LIB_TEST(lib_test_sink_blk, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
+
+static int sink_mem_run(struct unit_test_state *uts, ulong addr)
+{
+	phys_addr_t noov = addr + SZ_2M;
+	u8 src[DATA_LEN], *out;
+	struct stream_sink *s;
+	u64 outlen;
+
+	fill(src, sizeof(src), 3);
+	out = map_sysmem(addr, SZ_2M);
+
+	/* exactly the room there is, in pieces of 7 bytes */
+	memset(out, 0xff, DATA_LEN + 1);
+	s = sink_to_mem(addr, DATA_LEN);
+	ut_assertnonnull(s);
+	ut_assertok(feed(s, src, sizeof(src), 7));
+	ut_assertok(sink_finish(s, &outlen));
+	ut_asserteq(DATA_LEN, outlen);
+	ut_asserteq_mem(src, out, DATA_LEN);
+	ut_asserteq(0xff, out[DATA_LEN]);
+
+	/* the same place again: the first stream's memory is free to take */
+	s = sink_to_mem(addr, DATA_LEN);
+	ut_assertnonnull(s);
+	ut_assertok(feed(s, src, sizeof(src), sizeof(src)));
+	ut_assertok(sink_finish(s, NULL));
+
+	/* one byte too many */
+	s = sink_to_mem(addr, DATA_LEN - 1);
+	ut_assertnonnull(s);
+	ut_asserteq(-ENOSPC, feed(s, src, sizeof(src), sizeof(src)));
+	ut_asserteq(-ENOSPC, sink_finish(s, &outlen));
+	ut_asserteq(DATA_LEN - 1, outlen);
+
+	/* memory reserved with LMB_NOOVERWRITE stops the output */
+	ut_assertok(lmb_alloc_mem(LMB_MEM_ALLOC_ADDR, 0, &noov, SZ_4K,
+				  LMB_NOOVERWRITE));
+	s = sink_to_mem(noov - 1000, SZ_1M);
+	ut_assertnonnull(s);
+	ut_assertok(feed(s, src, 1000, 1000));
+	ut_asserteq(-EFAULT, feed(s, src, 1, 1));
+	ut_asserteq(-EFAULT, sink_finish(s, &outlen));
+	ut_asserteq(1000, outlen);
+
+	/* an area that wraps around the address space */
+	ut_assertnull(sink_to_mem(~0UL - 10, 100));
+
+	unmap_sysmem(out);
+
+	return 0;
+}
+
+static int lib_test_sink_mem(struct unit_test_state *uts)
+{
+	ulong addr = gd->ram_base + SZ_4M;
+	struct lmb store;
+	int ret;
+
+	ut_assertok(lmb_push(&store));
+	ret = lmb_add(gd->ram_base, gd->ram_size);
+	if (!ret)
+		ret = sink_mem_run(uts, addr);
+	lmb_pop(&store);
+
+	return ret;
+}
+LIB_TEST(lib_test_sink_mem, UTF_CONSOLE);

-- 
2.43.0


