Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCDF606A31F
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=itW2Axee;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZO5HUuA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE3B440B59;
	Wed, 23 Dec 2026 23:48:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1WTyYUgqcK0g; Wed, 23 Dec 2026 23:48:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C77DF40B07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069708;
	b=fnDgI50UrlX5wu/xUBsfVXy7t3qezv2z3XBczugOFM1JXrvHhXAEHddls5yLmsv6dxyV
	 Zc1zbEeJ8lmtUJQy643gUAxh3ChbKMHDnuiHnlvwZBAi5dpff624fudMxtKfAKJn2ebzY
	 71W5eRISNL6+KxbjN7D08hI7TE1AYuDq0GNf8hMrav0SiP2a4Ea31coySF6Ti3Y0dUsrz
	 7iY/Nalo+AT8+/j89BQcRuSZQWecxl+gIDdQ8hjfHfqNDeT+SwpsXMcWY9wKKHdXFsZfL
	 cNL9tPoqLp2riJP7kx/eCXD1JBwz8TGIn6GYaobuLgvHLp7ikfrLjakGUNGmyXjhJjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=dOizZmchsicYnVMNysMrHNUIDMBPK7aVCMmLicjF6h4=;
	b=TYZ0uBYSPNfBNOjz3ZoEtpRr753ITMZkTmoR68RAa9WM2rFJ0mbHW8pk3t6VOI/aOkQ/
	 Nru6/2RlKcyNav0sSMA9q3fmHbMLJ9kKnip6MSXhPdKtlhehtKVOMgvp/ZmuYWOLdqrLo
	 8UyIQO14kXxT+4k87aoSOA73Bg37sXwUG+Nvv4IGXBwBV22WctAulq+Epfi5z6bkWazm5
	 GCdneh34Mxlla+k8ilkG3cDY1vGyf87T0/Qi2IgBpKhgH2Aajy4ny1ey/aUQNY7R/Ylys
	 tFdYvjHhYzLqK1IPmpOJy36FF+iVKTekjd4kPSsywj+IviEmlCqYY/oGKTFVus8Dewg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069708;
	bh=dOizZmchsicYnVMNysMrHNUIDMBPK7aVCMmLicjF6h4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=itW2AxeegGXixHYLtBhMXuUaLBEcNAYZsi9D5cDTzGIpO+63OoMwZiUtBl1dDZzof
	 Epg8Hvm6rhcbywC4cYcHMSbDTODorNPjn6Zss2I5XuIL+BeQ8Mjgvnb6iVVW9pFUuV
	 mkooMnyczDphQoDCEe/1DOj04uE6qGLesZuuEX1UQXyizqadTLnacrvvfqfOealhCq
	 K3xfkfOEw+Y+cNZbmIxlzAOk73N9ufltDaCC4XSfkO4rRwprXxJMW1+YJAW7Q0xFW1
	 VRMi06rntAqir1sZ3BVYxTl4DHGUdkCjpzwVl4E6ix6lNTNSfg2AV4eNLPhbv97+Y/
	 Vb2lmcFpfvboA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C77DF40B07;
	Wed, 23 Dec 2026 23:48:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 52F713C4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CA37380FAB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mFNt51x_wOr7 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E206880FA2
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nZO5HUuA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E206880FA2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 30FAA44533;
 Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2F7811F000DA;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069702;
 bh=dOizZmchsicYnVMNysMrHNUIDMBPK7aVCMmLicjF6h4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=nZO5HUuAKa80hNg9/koFByqdiOUauqKJmGtdzCbc+n4nnBLvz28RSeC+yFMqO/Frv
 zuagI7Wa0UnPqyor7Z0L50AAL9wE7xBPbfE484gSQmlFdJL6h/X6UaPFFT7XoLLSey
 C2It4Bn4oFqs7PMXDPIx7USkEsf9A+RsTo7oD9Bln9G8/2xY1lcYP/DPNPzaX1AY/f
 3jXEeqKdzWX+zNQiXgs+Sd0vo1YwlPu2SMXYsw8USq3lU0yxbjUoHbtLvcQJsM5HSK
 vrfOudAG+Dd/+SoKdbv9ucd9PPrdCIUFDcI8GkAndcwiC79ZVTQJZ4G/mzdj8nUxWM
 aJfAGnVn2OpQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B12535721D;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 23:48:08 +0000
Subject: [PATCH 4/8] scsi: use READ(16) and WRITE(16) above 2^32 blocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-scsi-above-2tib-v1-4-9d4eb81deb03@iav.lv>
References: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
In-Reply-To: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
To: Tom Rini <trini@konsulko.com>, 
 Mark Langsdorf <mark.langsdorf@gmail.com>, Andre Przywara <osp@andrep.de>, 
 u-boot@lists.u-boot-project.org, Gabe Black <gabeblack@chromium.org>, 
 Hung-Te Lin <hungte@chromium.org>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Piotr Wilczek <p.wilczek@samsung.com>
Cc: Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 =?utf-8?q?=C5=81ukasz_Majewski?= <l.majewski@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Denis Mukhin <dmukhin@ford.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Ricardo Pardini <ricardo@pardini.net>, Shi Liang <dolphine1209@gmail.com>, 
 Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5200; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=1XNkmDwNPrmpqO8igQjL2hYPno5OkhvFs7T5keAtytk=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sQcyAi3uMLJOqErZear0fxHXP4f4hYITbd79WWy8+
 ZWc3JyAjlIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjCRMnmG/8E9kl5ufUy/duxk
 bIgLf2hhXSW3d9HuNAudqMscp1QkbjIyzD8lZn64aWHUoj9cs+/yZl4xKLv2Y5Hy+biFLbJ7ZHL
 l2QE=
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

scsi_write() always sends WRITE(10), which has a 32-bit block number. A
write above 2 TiB on a disk with 512-byte sectors lands 2 TiB, or a
multiple of it, too low and is reported as OK. "gpt write" on such a disk
puts the backup partition table in the wrong place.

scsi_read() has the same problem without CONFIG_SYS_64BIT_LBA.

Use the 16-byte command whenever a request goes past block 2^32. This no
longer depends on CONFIG_SYS_64BIT_LBA, but a 32-bit board still needs it
for a 64-bit lbaint_t. READ(16) is not used between 2^28 and 2^32
anymore, READ(10) is enough there.

Tested on ODROID-HC4 with a 6 TB SATA disk, and in QEMU with a 3 TiB AHCI
disk on arm and arm64 and a 17 TiB UFS disk on arm64.

Fixes: 758c9e69545b ("scsi: Add scsi_write to SCSI driver")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/scsi/scsi.c | 57 ++++++++++++++++++++++-------------------------------
 1 file changed, 24 insertions(+), 33 deletions(-)

diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
index fe453ae42a1..0bdee0999fa 100644
--- a/drivers/scsi/scsi.c
+++ b/drivers/scsi/scsi.c
@@ -17,6 +17,7 @@
 #include <part.h>
 #include <pci.h>
 #include <scsi.h>
+#include <asm/unaligned.h>
 #include <dm/device-internal.h>
 #include <dm/uclass-internal.h>
 
@@ -26,7 +27,8 @@ DEFINE_CACHE_ALIGN_BUFFER(u8, tempbuff, 512);	/* temporary data buffer */
 
 /* almost the maximum amount of the scsi_ext command.. */
 #define SCSI_MAX_BLK 0xFFFF
-#define SCSI_LBA48_READ	0xFFFFFFF
+/* READ(10) and WRITE(10) have a 32-bit block number */
+#define SCSI_RW10_BLOCKS	(1ULL << 32)
 
 #define SCSI_UNMAP_PARAM_RESERVED 0
 #define SCSI_UNMAP_PARAM_LEN 22
@@ -37,35 +39,20 @@ static void scsi_print_error(struct scsi_cmd *pccb)
 	/* Dummy function that could print an error for debugging */
 }
 
-#ifdef CONFIG_SYS_64BIT_LBA
-void scsi_setup_read16(struct scsi_cmd *pccb, lbaint_t start,
-		       lbaint_t blocks)
+static void scsi_setup_rw16(struct scsi_cmd *pccb, u8 opcode, u8 flags,
+			    u64 start, u32 blocks)
 {
-	pccb->cmd[0] = SCSI_READ16;
-	pccb->cmd[1] = 0;
-	pccb->cmd[2] = (unsigned char)(start >> 56) & 0xff;
-	pccb->cmd[3] = (unsigned char)(start >> 48) & 0xff;
-	pccb->cmd[4] = (unsigned char)(start >> 40) & 0xff;
-	pccb->cmd[5] = (unsigned char)(start >> 32) & 0xff;
-	pccb->cmd[6] = (unsigned char)(start >> 24) & 0xff;
-	pccb->cmd[7] = (unsigned char)(start >> 16) & 0xff;
-	pccb->cmd[8] = (unsigned char)(start >> 8) & 0xff;
-	pccb->cmd[9] = (unsigned char)start & 0xff;
-	pccb->cmd[10] = (unsigned char)(blocks >> 24) & 0xff;
-	pccb->cmd[11] = (unsigned char)(blocks >> 16) & 0xff;
-	pccb->cmd[12] = (unsigned char)(blocks >> 8) & 0xff;
-	pccb->cmd[13] = (unsigned char)blocks & 0xff;
+	pccb->cmd[0] = opcode;
+	pccb->cmd[1] = flags;
+	put_unaligned_be64(start, &pccb->cmd[2]);
+	put_unaligned_be32(blocks, &pccb->cmd[10]);
 	pccb->cmd[14] = 0;
 	pccb->cmd[15] = 0;
 	pccb->cmdlen = 16;
 	pccb->msgout[0] = SCSI_IDENTIFY; /* NOT USED */
-	debug("scsi_setup_read16: cmd: %02X %02X startblk %02X%02X%02X%02X%02X%02X%02X%02X blccnt %02X%02X%02X%02X\n",
-	      pccb->cmd[0], pccb->cmd[1],
-	      pccb->cmd[2], pccb->cmd[3], pccb->cmd[4], pccb->cmd[5],
-	      pccb->cmd[6], pccb->cmd[7], pccb->cmd[8], pccb->cmd[9],
-	      pccb->cmd[10], pccb->cmd[11], pccb->cmd[12], pccb->cmd[13]);
+	debug("%s: cmd: %02X %02X startblk %llX blccnt %X\n",
+	      __func__, opcode, flags, start, blocks);
 }
-#endif
 
 static void scsi_setup_inquiry(struct scsi_cmd *pccb)
 {
@@ -85,6 +72,11 @@ static void scsi_setup_inquiry(struct scsi_cmd *pccb)
 static void scsi_setup_read_ext(struct scsi_cmd *pccb, lbaint_t start,
 				lbaint_t blocks)
 {
+	if ((u64)start + blocks > SCSI_RW10_BLOCKS) {
+		scsi_setup_rw16(pccb, SCSI_READ16, 0, start, blocks);
+		return;
+	}
+
 	pccb->cmd[0] = SCSI_READ10;
 	pccb->cmd[1] = 0;
 	pccb->cmd[2] = (unsigned char)(start >> 24) & 0xff;
@@ -106,8 +98,15 @@ static void scsi_setup_read_ext(struct scsi_cmd *pccb, lbaint_t start,
 static void scsi_setup_write_ext(struct scsi_cmd *pccb, lbaint_t start,
 				 lbaint_t blocks)
 {
+	const u8 flags = 0x08; /* Set FUA bit to bypass write cache */
+
+	if ((u64)start + blocks > SCSI_RW10_BLOCKS) {
+		scsi_setup_rw16(pccb, SCSI_WRITE16, flags, start, blocks);
+		return;
+	}
+
 	pccb->cmd[0] = SCSI_WRITE10;
-	pccb->cmd[1] = 0x08; /* Set FUA bit to bypass write cache */
+	pccb->cmd[1] = flags;
 	pccb->cmd[2] = (unsigned char)(start >> 24) & 0xff;
 	pccb->cmd[3] = (unsigned char)(start >> 16) & 0xff;
 	pccb->cmd[4] = (unsigned char)(start >> 8) & 0xff;
@@ -197,14 +196,6 @@ static ulong scsi_read(struct udevice *dev, lbaint_t blknr, lbaint_t blkcnt,
 	do {
 		pccb->pdata = (unsigned char *)buf_addr;
 		pccb->dma_dir = DMA_FROM_DEVICE;
-#ifdef CONFIG_SYS_64BIT_LBA
-		if (start > SCSI_LBA48_READ) {
-			blocks = min_t(lbaint_t, blks, max_blks);
-			pccb->datalen = block_dev->blksz * blocks;
-			scsi_setup_read16(pccb, start, blocks);
-			start += blocks;
-		} else
-#endif
 		if (blks > max_blks) {
 			pccb->datalen = block_dev->blksz * max_blks;
 			blocks = max_blks;

-- 
2.53.0


