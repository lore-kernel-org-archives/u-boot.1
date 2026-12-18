Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724C8606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TmiG3Xq8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBF9TJyn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 408D5826AA;
	Fri, 18 Dec 2026 21:37:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bBqRsCC3o-lM; Fri, 18 Dec 2026 21:37:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3DFF982684
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629848;
	b=soi/rPPrX2C4slm5Ff6mCj5Xiz7yhLa9rkwh5sVFFGvhVmgS7YUYZlS4iLYoJ/Q4cQV1
	 qefnNF3lG7nF5v8ldutRoWaxAhSTQWVPkJzeAuptAWA1h8Q3TCHxETnjGSrPWcWL0D77B
	 IxFuZK69L9NAG+7v57QZ+zvGBS9iXpa0Ytnu79uFwhsVPTdEqUJ3JEt+3Nav7QhZKoq/S
	 c3xXWZvN4Moua0d1NuYMODXdhw5cmEMuy6XAWnA/nfiDdOVUJW9KIQRfyC2y4sqL9w5fY
	 fA0yOPUxvUsBu6oQgI4Dv7EPjqifTYdhiVuyCSV4itSTAXZepurQjlQHyK5KTLHrx2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629848;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Bk9GIe2IngtveMy4uViXkDzvccDqA8ayCHxUOQUGK48=;
	b=R6R0WE1op0VkGjpv6teI47rKii8IBDX/O12yrwKkgaourdBdYoLNMNAHUn2Oqv1STNJm
	 UZJJISuSY6CuOB6tIeXKuz8VVgeKHVcASUl7IUWED2jmiRegGuQ66HN0EWcPjYlTebc0p
	 wzcy/c639jpAXg0fhE4ZmDI1SQ13PwQIttqeHh+ldbYS+F5/NP4KOaG3IRZ6LYDoRy7La
	 RH70DTwuedFgPhIfCyDyau96NYPdFD0GiblTFOeB70yZLV8Vwl50b/9NlelMCBJsQYeUt
	 pZzBQO6/QkXr7DKkR/5N3Mz6KGhAS5tJfChFFvnGc0W0tUYWvDEYiNjczUCmUbCOktw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629848;
	bh=Bk9GIe2IngtveMy4uViXkDzvccDqA8ayCHxUOQUGK48=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TmiG3Xq8khEvpG2ETmjV/nekY6noPie2UhyH/voWYYGh8Ly4Xx/gZmSh35P6vGE1g
	 nk/jz32js/faR9xbu+uJRQZcsPMfby3soIBTlE8lRKOtN/tBa4d4x/cutI0gDjBMVz
	 SIwv4KHvvGErlPTaG1QUZgOozOwhoHrTMiV8JVBQ2Wbp8cytFfQc3R2KCtH5yExNWw
	 TjeSO8fXsSdgvB6JPi42B4TE7OxIWeHR2txe3E06eu1F17uIhpTrDymlAQ0GVieDd6
	 pVcilv4H20wmMTEB0JmMYODSwl74+ipFWcp8dVgt2v+Wjna71y6gVt3yXobx6xXoZs
	 W4++0V+gyXIQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DFF982684;
	Fri, 18 Dec 2026 21:37:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6473F364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:37:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5689261039
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:37:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eZki8rLqUNyy for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:37:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 53A0B61010
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f36; helo=mail-qv1-xf36.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=MBF9TJyn
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com
 [IPv6:2607:f8b0:4864:20::f36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 53A0B61010
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:37:22 +0000 (UTC)
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-923e8083cc7so18708836d6.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797629842; x=1798234642;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Bk9GIe2IngtveMy4uViXkDzvccDqA8ayCHxUOQUGK48=;
 b=MBF9TJynF+hTnkH2774AYcEhEo5BwSQdLryHEopSEPsRNhMPd8CjXBezQVnzt3H8Ey
 PPaRRB1uCLkALdZMvBhMTrrRSeXB6a8OmD0W30ItUUyy+ZUv2gX/FrOCopmN8os4kSfB
 dAYIrC5J7ICTCe0xmc5ld+xHyehF3bTQED6sTscGMNEc/k89H5WpTMwxrKZI7GT2c6E2
 8LiKXz+jpRColmKcXMTeUrLcUZnFZrijqGPoWngqsr15KftzUDoYksSyXjQ0t9Vm3+wy
 lp8DRo3BUitXxBMkVF0shK3AeebJQmRulnOnFs8zdhkZETHCRD9SgrTIB6nigo8owaxm
 BVxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629842; x=1798234642;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bk9GIe2IngtveMy4uViXkDzvccDqA8ayCHxUOQUGK48=;
 b=fyjiUhC6uYzibzNN5811rWWzN198MHme95eyBDZ7lW/B0ZrmNIH29fJ3AVWOkvcjNq
 ybY+NVQMjOogQItZDICQfQeU082EqZn26c3iA84cwNu1l9kPNnawNwqqGMj6bQs13om4
 Mmf8v8FoN2RpB1ZGSTOPOuwruzgHPHHv1cGESYOgmw0y1UEGx+SszWAnW7ASIguvxkpX
 /CKguKp0B+nYEAC28hROLRv/tCRksOlGrLBUjge9T4sDq10I0AY43SYRo5o1vn8pAMsz
 DWcjV+F5xx27t/4lNoYz1/wSejCwLNXPZgzPOib2BgqwaacB/sqNTMKpjEorWinspKkI
 s4Qg==
X-Gm-Message-State: AB4q+uGlhlTj5eX5PtHgE/2VZCiYTJoK0G0FvZ/haZRbVpYVj1taY+Zc
 1EZdceLM4KLoa04ElFVg2zUj6AgkICKFabjrb7qsfDRbt3Ck23vPiZQCubFGGXeeNgw=
X-Gm-Gg: AZFdTZd+aaTwmoeRde7AW6dLdeLr0U2ZoYjbsC/VwZREPJfEHZ5WdClXu8AylONzDAe
 lQ7AEIhiY7aaDrE1l+602CFOklrED/mwhM8VeEC6AM8jOgUfO7t5MMrm7PsQPxUgK42vhsps3Wj
 DY5dNQGNXN499XUa6vI6DGUxwRUeIJ9o8+zpz1DIG9EMSNlcAU5t8IMXihBFOrHhthL70/wNQYI
 yFd0SzGgH8BUTacxzAW03IQ16IdYFVnXcPJpd49vEyPc4ZFbgoMI3uknX1NvLiLAtQ9mhM+ThdE
 oxRogJkb82WZvWJNBc1SjJCxIJTCkVF6vwts8AEU6K618uUH4bjaN4Zk00MvqQR23zXYRmLLXQt
 NphOL2peQwpa1ypd8jaoPK1t/LkZxO0o6xekD15xmmiJvRPBuqg7+/4aXTaTaYxZsTp8lLdnj3A
 mVSr5gnllM877n6BEsosnIcY0b880hT1zNN5OB2dIZ3lhjrDSVYs2kXAP/Ti4SptSsmpHAwsU/q
 aWsFPNWtEIvM3kHvSEKjpejYSmF0Qm2uS0gDL6q9p7UE3TXXbSoCJttZjggI24ctKwhLkI+bJTS
 sdCfPu7a5d49witzIXey+znAH3zc3ssAD6vjszs9S3vUeIZnSx+F3r5YAttkdJVLrHFg8+nE0OK
 5KleIU9hr0q80/R5W/pylFA8WKPvVON1sD9duwLCxBET+QdT4i9vrBRj8/g/I3oodKOC4iUKdtn
 zILiMORVLm0gzBKCkyJK9fadfvSKu/ijYnQmbrlB4xGzKMg2tGZtoavG6INg==
X-Received: by 2002:a05:622a:9011:b0:560:4613:dfdf with SMTP id
 d75a77b69052e-5605d085dbcmr51130901cf.60.1797629841523; 
 Fri, 18 Dec 2026 13:37:21 -0800 (PST)
Received: from MacBookPro14-2 (ool-944bab15.dyn.optonline.net. [148.75.171.21])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm81050311cf.14.2026.12.18.13.37.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:37:21 -0800 (PST)
From: Shi Liang <dolphine1209@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut+usb@mailbox.org,
	trini@konsulko.com
Subject: [PATCH] usb: storage: support USB drives above 2 TiB
Date: Fri, 18 Dec 2026 16:37:13 -0500
Message-ID: <20261218213713.3818680-1-dolphine1209@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USB_DRIVES,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

READ CAPACITY(10), READ(10) and WRITE(10) use a 32-bit LBA. With
512-byte logical blocks, these commands cannot address beyond the 2 TiB
boundary, leaving the upper part of larger USB disks inaccessible.

When CONFIG_SYS_64BIT_LBA is enabled, use READ CAPACITY(16) and
READ/WRITE(16) to report and access large disks. Keep the 10-byte
commands for other builds and preserve the existing capacity-read
fallback.

Tested:
- Built with and without CONFIG_SYS_64BIT_LBA.
- On QEMU ARM64 with a sparse 2200-GiB USB disk, read LBA
  0x100000010 and write LBA 0x100000020; verified both by host readback.
- On QEMU 32-bit ARM without CONFIG_SYS_64BIT_LBA, low-LBA read/write
  and host readback passed.
- On QEMU 32-bit ARM with CONFIG_SYS_64BIT_LBA, applied the separate
  command-parser fix; high-LBA read/write and host readback passed.
- On a GoFlex Home (ARM/armel) with CONFIG_SYS_64BIT_LBA enabled and the
  separate parser fix, a read at LBA 0x100000000 reported block 4294967296.

The capacity-read failure fallback is preserved but was not exercised
by the QEMU tests.

Signed-off-by: Shi Liang <dolphine1209@gmail.com>
---
 common/usb_storage.c | 172 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 159 insertions(+), 13 deletions(-)

diff --git a/common/usb_storage.c b/common/usb_storage.c
index ac331f1c1b0..e98cca2606c 100644
--- a/common/usb_storage.c
+++ b/common/usb_storage.c
@@ -59,7 +59,11 @@
 static const unsigned char us_direction[256/8] = {
 	0x28, 0x81, 0x14, 0x14, 0x20, 0x01, 0x90, 0x77,
 	0x0C, 0x20, 0x00, 0x04, 0x00, 0x00, 0x00, 0x00,
+#ifdef CONFIG_SYS_64BIT_LBA
+	0x00, 0x01, 0x00, 0x40, 0x00, 0x01, 0x00, 0x01,
+#else
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x01,
+#endif
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
 };
 #define US_DIRECTION(x) ((us_direction[x>>3] >> (x & 7)) & 1)
@@ -1079,9 +1083,41 @@ static int usb_read_capacity(struct scsi_cmd *srb, struct us_data *ss)
 	return -1;
 }
 
+#ifdef CONFIG_SYS_64BIT_LBA
+static int usb_read_capacity_16(struct scsi_cmd *srb, struct us_data *ss)
+{
+	int retry = 3;
+
+	if (ss->cmd12 || ss->protocol != US_PR_BULK)
+		return -1;
+
+	do {
+		memset(srb->cmd, 0, sizeof(srb->cmd));
+		memset(srb->pdata, 0, 32);
+
+		srb->cmd[0] = 0x9e;
+		srb->cmd[1] = 0x10;
+		srb->cmd[13] = 32;
+
+		srb->datalen = 32;
+		srb->cmdlen = 16;
+
+		if (ss->transport(srb, ss) == USB_STOR_TRANSPORT_GOOD)
+			return 0;
+	} while (retry--);
+
+	return -1;
+}
+#endif
+
 static int usb_read_10(struct scsi_cmd *srb, struct us_data *ss,
-		       unsigned long start, unsigned short blocks)
+		       lbaint_t start, unsigned short blocks)
 {
+#ifdef CONFIG_SYS_64BIT_LBA
+	if ((u64)start + blocks - 1 > 0xffffffffULL)
+		return USB_STOR_TRANSPORT_FAILED;
+#endif
+
 	memset(&srb->cmd[0], 0, 12);
 	srb->cmd[0] = SCSI_READ10;
 	srb->cmd[1] = srb->lun << 5;
@@ -1092,13 +1128,18 @@ static int usb_read_10(struct scsi_cmd *srb, struct us_data *ss,
 	srb->cmd[7] = ((unsigned char) (blocks >> 8)) & 0xff;
 	srb->cmd[8] = (unsigned char) blocks & 0xff;
 	srb->cmdlen = ss->cmd12 ? 12 : 10;
-	debug("read10: start %lx blocks %x\n", start, blocks);
+	debug("read10: start " LBAF " blocks %x\n", start, blocks);
 	return ss->transport(srb, ss);
 }
 
 static int usb_write_10(struct scsi_cmd *srb, struct us_data *ss,
-			unsigned long start, unsigned short blocks)
+			lbaint_t start, unsigned short blocks)
 {
+#ifdef CONFIG_SYS_64BIT_LBA
+	if ((u64)start + blocks - 1 > 0xffffffffULL)
+		return USB_STOR_TRANSPORT_FAILED;
+#endif
+
 	memset(&srb->cmd[0], 0, 12);
 	srb->cmd[0] = SCSI_WRITE10;
 	srb->cmd[1] = srb->lun << 5;
@@ -1109,10 +1150,70 @@ static int usb_write_10(struct scsi_cmd *srb, struct us_data *ss,
 	srb->cmd[7] = ((unsigned char) (blocks >> 8)) & 0xff;
 	srb->cmd[8] = (unsigned char) blocks & 0xff;
 	srb->cmdlen = ss->cmd12 ? 12 : 10;
-	debug("write10: start %lx blocks %x\n", start, blocks);
+	debug("write10: start " LBAF " blocks %x\n", start, blocks);
 	return ss->transport(srb, ss);
 }
 
+#ifdef CONFIG_SYS_64BIT_LBA
+static int usb_rw_16(struct scsi_cmd *srb, struct us_data *ss,
+		     lbaint_t start, unsigned short blocks, bool write)
+{
+	u64 lba = (u64)start;
+	int i;
+
+	if (ss->cmd12 || ss->protocol != US_PR_BULK)
+		return USB_STOR_TRANSPORT_FAILED;
+
+	memset(srb->cmd, 0, sizeof(srb->cmd));
+
+	/* READ(16) = 0x88, WRITE(16) = 0x8a */
+	srb->cmd[0] = write ? 0x8a : 0x88;
+
+	/* 64-bit logical block address */
+	for (i = 0; i < 8; i++)
+		srb->cmd[2 + i] = (u8)(lba >> (56 - 8 * i));
+
+	/* 32-bit transfer length (currently limited to 16 bits by blocks) */
+	srb->cmd[10] = 0;
+	srb->cmd[11] = 0;
+	srb->cmd[12] = (u8)(blocks >> 8);
+	srb->cmd[13] = (u8)blocks;
+
+	srb->cmdlen = 16;
+
+	debug("rw16: start " LBAF " blocks %x write %d\n",
+	      start, blocks, write);
+
+	return ss->transport(srb, ss);
+}
+
+static int usb_read_blocks(struct scsi_cmd *srb, struct us_data *ss,
+			   lbaint_t start, unsigned short blocks)
+{
+	if (!blocks)
+		return USB_STOR_TRANSPORT_FAILED;
+
+	if ((u64)start > 0xffffffffULL ||
+	    (u64)(blocks - 1) > 0xffffffffULL - (u64)start)
+		return usb_rw_16(srb, ss, start, blocks, false);
+
+	return usb_read_10(srb, ss, start, blocks);
+}
+
+static int usb_write_blocks(struct scsi_cmd *srb, struct us_data *ss,
+			    lbaint_t start, unsigned short blocks)
+{
+	if (!blocks)
+		return USB_STOR_TRANSPORT_FAILED;
+
+	if ((u64)start > 0xffffffffULL ||
+	    (u64)(blocks - 1) > 0xffffffffULL - (u64)start)
+		return usb_rw_16(srb, ss, start, blocks, true);
+
+	return usb_write_10(srb, ss, start, blocks);
+}
+#endif
+
 #ifdef CONFIG_USB_BIN_FIXUP
 /*
  * Some USB storage devices queried for SCSI identification data respond with
@@ -1195,7 +1296,11 @@ retry_it:
 			usb_show_progress();
 		srb->datalen = block_dev->blksz * smallblks;
 		srb->pdata = (unsigned char *)buf_addr;
+#ifdef CONFIG_SYS_64BIT_LBA
+		if (usb_read_blocks(srb, ss, start, smallblks)) {
+#else
 		if (usb_read_10(srb, ss, start, smallblks)) {
+#endif
 			debug("Read ERROR\n");
 			ss->flags &= ~USB_READY;
 			usb_request_sense(srb, ss);
@@ -1282,7 +1387,11 @@ retry_it:
 			usb_show_progress();
 		srb->datalen = block_dev->blksz * smallblks;
 		srb->pdata = (unsigned char *)buf_addr;
+#ifdef CONFIG_SYS_64BIT_LBA
+		if (usb_write_blocks(srb, ss, start, smallblks)) {
+#else
 		if (usb_write_10(srb, ss, start, smallblks)) {
+#endif
 			debug("Write ERROR\n");
 			ss->flags &= ~USB_READY;
 			usb_request_sense(srb, ss);
@@ -1439,9 +1548,18 @@ int usb_stor_get_info(struct usb_device *dev, struct us_data *ss,
 		      struct blk_desc *dev_desc)
 {
 	unsigned char perq, modi;
+#ifdef CONFIG_SYS_64BIT_LBA
+	ALLOC_CACHE_ALIGN_BUFFER(u32, cap, 8);
+#else
 	ALLOC_CACHE_ALIGN_BUFFER(u32, cap, 2);
+#endif
 	ALLOC_CACHE_ALIGN_BUFFER(u8, usb_stor_buf, 36);
-	u32 capacity, blksz;
+#ifdef CONFIG_SYS_64BIT_LBA
+	u64 capacity;
+#else
+	u32 capacity;
+#endif
+	u32 blksz;
 	struct scsi_cmd *pccb = &usb_ccb;
 
 	pccb->pdata = usb_stor_buf;
@@ -1492,26 +1610,54 @@ int usb_stor_get_info(struct usb_device *dev, struct us_data *ss,
 		return 0;
 	}
 	pccb->pdata = (unsigned char *)cap;
+#ifdef CONFIG_SYS_64BIT_LBA
+	memset(pccb->pdata, 0, 32);
+#else
 	memset(pccb->pdata, 0, 8);
+#endif
+
 	if (usb_read_capacity(pccb, ss) != 0) {
 		printf("READ_CAP ERROR\n");
 		ss->flags &= ~USB_READY;
 		cap[0] = 2880;
 		cap[1] = 0x200;
 	}
-	debug("Read Capacity returns: 0x%08x, 0x%08x\n", cap[0], cap[1]);
-#if 0
-	if (cap[0] > (0x200000 * 10)) /* greater than 10 GByte */
-		cap[0] >>= 16;
 
-	cap[0] = cpu_to_be32(cap[0]);
-	cap[1] = cpu_to_be32(cap[1]);
-#endif
+#ifdef CONFIG_SYS_64BIT_LBA
+	if (be32_to_cpu(cap[0]) == 0xffffffffU) {
+		debug("Large USB disk detected, trying READ CAPACITY(16)\n");
+
+		if (usb_read_capacity_16(pccb, ss) != 0) {
+			printf("READ_CAP16 ERROR\n");
+			ss->flags &= ~USB_READY;
+			return 0;
+		}
+
+		capacity = ((u64)be32_to_cpu(cap[0]) << 32) |
+					(u64)be32_to_cpu(cap[1]);
+
+		capacity += 1;
+		blksz = be32_to_cpu(cap[2]);
 
+	} else {
+		capacity = (u64)be32_to_cpu(cap[0]) + 1;
+		blksz = be32_to_cpu(cap[1]);
+	}
+
+	if (!capacity || !blksz ||
+	    (u64)(lbaint_t)capacity != capacity) {
+		printf("Invalid or unsupported USB capacity\n");
+		return 0;
+	}
+
+	debug("USB capacity: %llu blocks, block size: %u bytes\n",
+	      (unsigned long long)capacity, blksz);
+#else
 	capacity = be32_to_cpu(cap[0]) + 1;
 	blksz = be32_to_cpu(cap[1]);
-
 	debug("Capacity = 0x%08x, blocksz = 0x%08x\n", capacity, blksz);
+#endif
+
 	dev_desc->lba = capacity;
 	dev_desc->blksz = blksz;
 	dev_desc->log2blksz = LOG2(dev_desc->blksz);

base-commit: 2b2a68fd2c84d9a75fa39025cb9168cf7f3def86
-- 
2.53.0

