Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1322B606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 02:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aNFq2pKx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eo1l2f83
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AF8AC81068;
	Fri, 11 Dec 2026 02:14:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9_KrphWQlnqj; Fri, 11 Dec 2026 02:14:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8CAB4810FE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796955266;
	b=A+9/z8XH/BjJHUlyhfSjikGm/xzItirTlda0sDTx6MR14KZl85Z3WMRRAub6pPvngRnv
	 Cag/qCYtg3MdmGxl7rdjCE4N73tL5jmRD2JPzRS9/6725/D0tYz0q7L1xLqZRY9buPaTP
	 2DXrE3GNh4jlNDxuCqHBMxf36sbEEOC7m2mt3DIpjo7i10Y7MbICEHF8Zvj/IenQLrmCK
	 MrKUvRxVSNJrkjD2QSFDrbc3arA5Br37RnO8X5oSHr9m9u3LxCI6NFpE5cGVQI1W5lpDt
	 R0qCrC+xUdAYY3Ui6JAHPTvzRbKizMflvGeRk61s2oGfMgTbVBB8aRRlFObkIhorvaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796955266;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=7JnQAsoA+MN7tfIYmyLkzdrulKkkYAS+vZmH6anW/dM=;
	b=bHurtN9rYAjXaHqDfgzYdxXkJKOU8Z9iW0XkGPkt5BPtY7B9QVuFfrtwVXbnrVaByDl9
	 Xr47QKub/ULPCdnGmI9Q9npnbx4D/3YEa/RWkBfsuSEpJziippDrsS/DdEH7Vteuhd6BH
	 bC4NZE0C+e9kWUZ9dnxl29DIykOZoalehU3v1IT1vFQcVq/9SrlVz4JrUbNUHTUE+FltH
	 oT3/YWhtByUwe3XQ1eimT6dIZYRgi/ZlyBHDp43jVCXBFTJLL4vjEumX81SYc2qWqLsf3
	 uH1EwgESdHVRXqXGSDs70ZjnE7S3+XvPNlzDjMIZ3/LTT/blbXZK8B8pPxiVyQ25l0g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796955266;
	bh=7JnQAsoA+MN7tfIYmyLkzdrulKkkYAS+vZmH6anW/dM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=aNFq2pKxpKOt19LsYe26M0dHHBtHKD+96tcwJs3cP4diZVD5ZXZ3Nv//SC9UrrrBM
	 SfHXdkipKkULrVEXzrSRZdiYUM3VzpEqmTUWz5EP7r8IAYyWoQZcmqV75eeICTCeZb
	 5SnTMtzJBZ76K3SZqIDQvicuapnBF+g2QMPby6uaQbxVI7ht1e6b+kZJAouDzl2K7O
	 qqCgfgkYxIRTKDRxjIiA7rYrI6Rq4qsww3eiH+JzGFXSRfuwUgoIwWmS2Hm/pMJwFR
	 ZDU/j/j2FoXYa3V9b/oWF3OKtsGSjqYEqAoTjVjB6AO/b3n2hpvJXAPL+TlPAleXVI
	 bPcWNSJVjQ6cA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CAB4810FE;
	Fri, 11 Dec 2026 02:14:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F17C1426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E33C040A97
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ldqHQXbvwmtf for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 02:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7B83640A8C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=eo1l2f83
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7B83640A8C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C6CFB45643;
 Fri, 11 Dec 2026 02:14:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 488D91F00A07;
 Fri, 11 Dec 2026 02:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955261;
 bh=7JnQAsoA+MN7tfIYmyLkzdrulKkkYAS+vZmH6anW/dM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=eo1l2f8370bBdYP0Z7daJv40aQ5MUx96nRr7KoTTCHsAk3aKqDArBlMslAozBYBAk
 gfwaseDhYwZ59iOmLfW6Gxsv6Q5kJzTwwI/VowDvq1T3GbSs9G3caErg6IG9NCYuHV
 g2rUys1w7f/EMHrydeS3Q7ZAS+92GkDq+OJIdImqfajeIGjUAlAwz33hoCJb/u9SiL
 vu8vlcJBOLCH+RQVoASatixWacfhKUBRGRQFjo2TjFATkfyYj1V4npay+KHuDUqrDS
 jVHQgctqaj2P51htZ9/zgMAPGfpPXNgU7gR7AAG0uWSt8eXyHhIJizkxAtptCJhaax
 ydJLPbnFWSHxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id CF7165244C;
 Fri, 11 Dec 2026 02:14:19 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 11 Dec 2026 02:14:17 +0000
Subject: [PATCH 4/6] lib: stream_sink: decompress zstd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-wget-unpack-v1-4-f1224fdfb171@iav.lv>
References: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
In-Reply-To: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Adriano Cordova <adrianox@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13352; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=0E8xzbZOFdPt0caV3Rb7ZU25J3tQYCW3/PPGpzwaZdk=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNnSMRXpl4M/1KUvEFmjeiPhjalg/aOdlYfzvm9+9TdY0
 z81k5Wxo5SFQYyLQVZMkWXCIY1bGUuu/vX3MH8AM4eVCWQIAxenAEyEfwHD/6o797Mb1/7XnFV5
 5Sj7Wy7ZbTvr+NnEUlZXvlutNKnZqoqR4f+5jWwvzRtvzrasNtohJBTPFZdoaF7P11gk8Ozc1y+
 lzAA=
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

Add zstd as a sink format. The input is held back until the first
frame header is complete, and the decoder window is then sized for that
frame: up to 1 GiB, or 128 MiB when the stream starts with a skippable
frame. A window that malloc() cannot hold, such as the 128 MiB of
"zstd --long=27", comes from LMB, reserved with LMB_NOOVERWRITE so that
the output cannot run into it. zstd_init_dstream() ignores the window
size it is given, and the decoder takes no window above 128 MiB by
default, so the limit is raised for a larger one. More frames are
decoded in turn; a later frame that needs a larger window than the
first may fail. sink_finish() fails when the input stops inside a frame.

The decoder comes with STREAM_SINK_ZSTD, which selects ZSTD and is off
by default.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 configs/sandbox_defconfig |   1 +
 include/stream_sink.h     |   5 +-
 lib/Kconfig               |  10 +++
 lib/stream_sink.c         | 152 ++++++++++++++++++++++++++++++++++++++++++++++
 test/lib/stream_sink.c    |  84 +++++++++++++++++++++++++
 5 files changed, 251 insertions(+), 1 deletion(-)

diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 0e7ac3a948e..6e92e22c96f 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -413,6 +413,7 @@ CONFIG_TPM=y
 CONFIG_TPM_AUTOSTART=y
 CONFIG_STREAM_SINK=y
 CONFIG_STREAM_SINK_GZIP=y
+CONFIG_STREAM_SINK_ZSTD=y
 CONFIG_ERRNO_STR=y
 CONFIG_GETOPT=y
 CONFIG_TEST_FDTDEC=y
diff --git a/include/stream_sink.h b/include/stream_sink.h
index 8a86bc0d6ec..501923c0e7e 100644
--- a/include/stream_sink.h
+++ b/include/stream_sink.h
@@ -15,16 +15,19 @@ struct stream_sink;
  * enum sink_format - format of the input of a sink
  * @SINK_RAW:	the output is the input as is
  * @SINK_GZIP:	gzip, one or more members
+ * @SINK_ZSTD:	zstd, one or more frames; the decoder window is sized for the
+ *		first frame, from malloc() or else from LMB
  */
 enum sink_format {
 	SINK_RAW,
 	SINK_GZIP,
+	SINK_ZSTD,
 };
 
 /**
  * sink_format_parse() - get an input format from its name
  *
- * @name:	"none" or "gz"
+ * @name:	"none", "gz" or "zstd"
  * Return:	the format, or -EINVAL for an unknown name or one that this
  *		build cannot decode
  */
diff --git a/lib/Kconfig b/lib/Kconfig
index b20d3b41531..806a1ad9f5e 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -1113,6 +1113,16 @@ config STREAM_SINK_GZIP
 	  Let a stream sink take gzip input and write it out
 	  decompressed, as "wget -d gz" does.
 
+config STREAM_SINK_ZSTD
+	bool "Decompress zstd in a stream sink"
+	depends on STREAM_SINK
+	select ZSTD
+	help
+	  Let a stream sink take zstd input and write it out
+	  decompressed, as "wget -d zstd" does. The decoder window comes
+	  from malloc() or else from LMB: up to 1 GiB, as large as the
+	  stream asks for.
+
 config ERRNO_STR
 	bool "Enable function for getting errno-related string message"
 	help
diff --git a/lib/stream_sink.c b/lib/stream_sink.c
index 1a48c59bdd5..52ada19dbee 100644
--- a/lib/stream_sink.c
+++ b/lib/stream_sink.c
@@ -22,12 +22,18 @@
 #include <linux/ctype.h>
 #include <linux/errno.h>
 #include <linux/kernel.h>
+#include <linux/log2.h>
 #include <linux/math64.h>
 #include <linux/sizes.h>
 #include <linux/string.h>
+#include <linux/zstd.h>
 
 /* largest piece of memory output reserved and mapped at a time */
 #define MEM_STEP	SZ_1M
+/* zstd window for a stream that starts with a skippable frame */
+#define ZSTD_WINDOW_DEFAULT	SZ_128M
+/* largest zstd window that a stream may ask for */
+#define ZSTD_WINDOW_MAX		SZ_1G
 
 struct stream_sink {
 	u64 outlen;
@@ -61,6 +67,17 @@ struct stream_sink {
 	z_stream zs;
 	bool zs_ready;
 	bool member_done;
+
+	/* zstd */
+	zstd_dstream *zd;
+	void *ws;
+	size_t ws_size;
+	/* where LMB holds the window, when it is not from malloc() */
+	phys_addr_t ws_lmb;
+	u8 hdr[ZSTD_FRAMEHEADERSIZE_MAX];
+	size_t hdr_len;
+	/* last return of zstd_decompress_stream(): 0 at the end of a frame */
+	size_t zret;
 };
 
 static int sink_blk_flush(struct stream_sink *s)
@@ -259,10 +276,128 @@ static int sink_gzip_write(struct stream_sink *s, const u8 *buf, size_t len)
 	return 0;
 }
 
+static int sink_zstd_feed(struct stream_sink *s, const u8 *buf, size_t len)
+{
+	zstd_in_buffer in = { .src = buf, .size = len };
+	zstd_out_buffer out;
+	size_t avail, r;
+	void *p;
+	int ret;
+
+	/* a call without input would overwrite @zret, which may mark a frame end */
+	if (!len)
+		return 0;
+	do {
+		ret = sink_reserve(s, SIZE_MAX, &p, &avail);
+		if (ret)
+			return ret;
+		out.dst = p;
+		out.size = avail;
+		out.pos = 0;
+		r = zstd_decompress_stream(s->zd, &out, &in);
+		ret = sink_commit(s, p, out.pos);
+		if (zstd_is_error(r)) {
+			log_err("sink: zstd: %s\n", zstd_get_error_name(r));
+			return -EINVAL;
+		}
+		if (ret)
+			return ret;
+		s->zret = r;
+		schedule();
+		/* a full output buffer may hide more output, unless the frame ended */
+	} while (in.pos < in.size || (out.pos == out.size && r));
+
+	return 0;
+}
+
+/* Size the decoder for the window that the first frame asks for. */
+static int sink_zstd_start(struct stream_sink *s, const zstd_frame_header *fh)
+{
+	u64 window = ZSTD_WINDOW_DEFAULT;
+
+	if (fh->frameType == ZSTD_frame)
+		window = fh->windowSize;
+	if (window > ZSTD_WINDOW_MAX) {
+		log_err("sink: zstd window of %llu bytes is too large\n",
+			window);
+		return -EINVAL;
+	}
+
+	s->ws_size = zstd_dstream_workspace_bound(window);
+	s->ws = malloc(s->ws_size);
+	if (!s->ws && CONFIG_IS_ENABLED(LMB) &&
+	    !lmb_alloc_mem(LMB_MEM_ALLOC_ANY, SZ_4K, &s->ws_lmb, s->ws_size,
+			   LMB_NOOVERWRITE))
+		s->ws = map_sysmem(s->ws_lmb, s->ws_size);
+	if (!s->ws) {
+		log_err("sink: no memory for a zstd window of %llu bytes\n",
+			window);
+		s->ws_lmb = 0;
+		return -ENOMEM;
+	}
+
+	s->zd = zstd_init_dstream(window, s->ws, s->ws_size);
+	if (!s->zd) {
+		log_err("sink: zstd_init_dstream() failed\n");
+		return -EINVAL;
+	}
+	/* zstd_init_dstream() leaves the decoder at its default window limit */
+	if (window > 1ULL << ZSTD_WINDOWLOG_LIMIT_DEFAULT &&
+	    zstd_is_error(ZSTD_DCtx_setParameter(s->zd, ZSTD_d_windowLogMax,
+						 order_base_2(window)))) {
+		log_err("sink: zstd window of %llu bytes not accepted\n",
+			window);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int sink_zstd_write(struct stream_sink *s, const u8 *buf, size_t len)
+{
+	zstd_frame_header fh;
+	size_t take, r;
+	int ret;
+
+	if (s->zd)
+		return sink_zstd_feed(s, buf, len);
+
+	/* hold the input back until the frame header is complete */
+	take = min(len, sizeof(s->hdr) - s->hdr_len);
+	memcpy(s->hdr + s->hdr_len, buf, take);
+	s->hdr_len += take;
+	r = zstd_get_frame_header(&fh, s->hdr, s->hdr_len);
+	if (zstd_is_error(r)) {
+		log_err("sink: not a zstd stream: %s\n", zstd_get_error_name(r));
+		return -EINVAL;
+	}
+	/* r is the size that the header needs: more input is to come */
+	if (r) {
+		if (s->hdr_len < sizeof(s->hdr))
+			return 0;
+		log_err("sink: zstd frame header is too long\n");
+		return -EINVAL;
+	}
+
+	ret = sink_zstd_start(s, &fh);
+	if (!ret)
+		ret = sink_zstd_feed(s, s->hdr, s->hdr_len);
+	if (!ret)
+		ret = sink_zstd_feed(s, buf + take, len - take);
+
+	return ret;
+}
+
 static void sink_free(struct stream_sink *s)
 {
 	if (CONFIG_IS_ENABLED(STREAM_SINK_GZIP) && s->zs_ready)
 		inflateEnd(&s->zs);
+	if (CONFIG_IS_ENABLED(LMB) && s->ws_lmb) {
+		unmap_sysmem(s->ws);
+		lmb_free(s->ws_lmb, s->ws_size, LMB_NOOVERWRITE);
+	} else {
+		free(s->ws);
+	}
 	free(s->wbuf);
 	free(s);
 }
@@ -451,6 +586,8 @@ int sink_format_parse(const char *name)
 		return SINK_RAW;
 	if (CONFIG_IS_ENABLED(STREAM_SINK_GZIP) && !strcmp(name, "gz"))
 		return SINK_GZIP;
+	if (CONFIG_IS_ENABLED(STREAM_SINK_ZSTD) && !strcmp(name, "zstd"))
+		return SINK_ZSTD;
 
 	return -EINVAL;
 }
@@ -470,6 +607,13 @@ int sink_set_format(struct stream_sink *s, enum sink_format format)
 			break;
 		s->format = format;
 		return sink_gzip_start(s);
+	case SINK_ZSTD:
+		if (!CONFIG_IS_ENABLED(STREAM_SINK_ZSTD))
+			break;
+		/* the decoder starts once the first frame header is in */
+		s->format = format;
+		s->zret = 1;
+		return 0;
 	}
 	log_err("sink: format %d is not supported\n", format);
 
@@ -485,6 +629,10 @@ static int sink_decode(struct stream_sink *s, const u8 *buf, size_t len)
 		if (CONFIG_IS_ENABLED(STREAM_SINK_GZIP))
 			return sink_gzip_write(s, buf, len);
 		break;
+	case SINK_ZSTD:
+		if (CONFIG_IS_ENABLED(STREAM_SINK_ZSTD))
+			return sink_zstd_write(s, buf, len);
+		break;
 	}
 
 	return -EINVAL;
@@ -514,6 +662,10 @@ static int sink_check_end(struct stream_sink *s)
 		log_err("sink: gzip stream is truncated\n");
 		return -EINVAL;
 	}
+	if (s->format == SINK_ZSTD && s->zret) {
+		log_err("sink: zstd stream is truncated\n");
+		return -EINVAL;
+	}
 
 	return 0;
 }
diff --git a/test/lib/stream_sink.c b/test/lib/stream_sink.c
index 0d674bc7b8f..677886197d6 100644
--- a/test/lib/stream_sink.c
+++ b/test/lib/stream_sink.c
@@ -53,6 +53,40 @@ static const u8 vec_gz[] = {
 	0x0f, 0x00, 0x00,
 };
 
+/* zstd of no data at all */
+static const u8 empty_zst[] = {
+	0x28, 0xb5, 0x2f, 0xfd, 0x24, 0x00, 0x01, 0x00, 0x00, 0x99, 0xe9, 0xd8,
+	0x51,
+};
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
 /* No two blocks of the data are alike, so that a misplaced one shows. */
 static void fill(u8 *buf, size_t len, unsigned int seed)
 {
@@ -457,3 +491,53 @@ static int lib_test_sink_gzip(struct unit_test_state *uts)
 	return with_lmb(uts, sink_gzip_run);
 }
 LIB_TEST(lib_test_sink_gzip, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
+
+static int sink_zstd_run(struct unit_test_state *uts, ulong addr)
+{
+	struct blk_desc *desc;
+	struct stream_sink *s;
+	u8 back[ALIGN(VEC_LEN, 512)];
+	u64 outlen;
+
+	ut_asserteq(SINK_ZSTD, sink_format_parse("zstd"));
+	ut_assertok(sink_decode_run(uts, addr, SINK_ZSTD, vec_zst,
+				    sizeof(vec_zst)));
+
+	/* a whole frame shorter than the largest frame header, in one piece */
+	s = sink_to_mem(addr, VEC_LEN);
+	ut_assertnonnull(s);
+	ut_assertok(sink_set_format(s, SINK_ZSTD));
+	ut_assertok(feed(s, empty_zst, sizeof(empty_zst), sizeof(empty_zst)));
+	ut_assertok(sink_finish(s, &outlen));
+	ut_asserteq(0, outlen);
+
+	/* not zstd at all */
+	s = sink_to_mem(addr, VEC_LEN);
+	ut_assertnonnull(s);
+	ut_assertok(sink_set_format(s, SINK_ZSTD));
+	ut_asserteq(-EINVAL, feed(s, vec_gz, sizeof(vec_gz), sizeof(vec_gz)));
+	ut_asserteq(-EINVAL, sink_finish(s, NULL));
+
+	/* through a 1 KiB write buffer onto "log", the header byte by byte */
+	ut_assertok(setup_partitions(uts, &desc));
+	s = sink_to_blk(desc, 56, 16, 1024);
+	ut_assertnonnull(s);
+	ut_assertok(sink_set_format(s, SINK_ZSTD));
+	ut_assertok(feed(s, vec_zst, sizeof(vec_zst), 1));
+	ut_assertok(sink_finish(s, &outlen));
+	ut_asserteq(VEC_LEN, outlen);
+	ut_asserteq(DIV_ROUND_UP(VEC_LEN, 512),
+		    blk_dread(desc, 56, DIV_ROUND_UP(VEC_LEN, 512), back));
+	ut_assertok(check_vec(uts, back, 1));
+
+	return 0;
+}
+
+static int lib_test_sink_zstd(struct unit_test_state *uts)
+{
+	if (!CONFIG_IS_ENABLED(STREAM_SINK_ZSTD))
+		return -EAGAIN;
+
+	return with_lmb(uts, sink_zstd_run);
+}
+LIB_TEST(lib_test_sink_zstd, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.43.0


