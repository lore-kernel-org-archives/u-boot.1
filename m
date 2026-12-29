Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5DA606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PXHC6Xkd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMdIiFKm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E36F44054E;
	Tue, 29 Dec 2026 21:38:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yHW918VGtPyl; Tue, 29 Dec 2026 21:38:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F34F24051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798580316;
	b=PzlNMdyY5oZCDyUPu3hkJYDbazBWyFtjlVnKHN5f8rCYZiXs+8U5vv4dYzGCqE9tLglj
	 M7MMz96mB7M8LItBG2xS6984M0YidtLAvorfDXYu5QSTDOyAqAfcKxJEyFYAtgOlnysj3
	 UGkFFdz76AwnKsqd8UA/wX7PYgzfScywQZXsXPqMeb9G6vM0bWYlhIkIku1xghl8y8I3P
	 USuv+qytI6zVtlBArw969oQpeEn0Ea0W3eLTrOlGXY/d6+ZABtoSVqhNHonKudi4pa1ii
	 2VcDq15Z3P1AuCsqy0xpNCHu+EwNdt8kK1/xb6sP+OaxNTlRONO4zExTb1pRdYm/OAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798580316;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TGIfAaX/dhy5lSTgsAaPlKdnEo/grW1XK2UOVcLsAoE=;
	b=cjm4alswG3robMgt8k+sbwhz+ZzzYxB19WJw0/Bsdcm7O5Q0FWtJXxSeDLUw+RDHK7AD
	 DM1O5poc3NJp1Vg+ZDhKdSXxx43A3+j+dzwWh1hcCi92FcX43Xajlz85EfW/ZU5kyuNzc
	 vVA6gx0QWGOBjyePYimgxzz7NkO2/zBsICvIYb48hHIwJ2MwIyoT906oczXzR2CNlKHho
	 BG9rmxlVM7PaAfpfmmoo1KQQk6rIuL9aipYFhiQi6ZyM3T0BvEnmXizNQ+spa550R5BAy
	 2/LmJRJbiBwNwVz6++rUsnMWbLsDWQG+Heii4DqYSFeS+/bPqtrOeIVJkc8jDGBnYTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMdIiFKm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798580316;
	bh=TGIfAaX/dhy5lSTgsAaPlKdnEo/grW1XK2UOVcLsAoE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PXHC6XkdL8kMNeWTWB/KrNrb1nEE2z2RpJH9/LC9ZiaF6XlWqv+kZU0glFqesKYeO
	 018G8AxrtBIe5xOXoVpkUhvQ9/O7NeifESgv5gQ6kaxMpUsCf3bJ28C7IT8d7upjRe
	 mkkh4Bl5eWZDojWS8ZrKYYYf2ZmdoXJxnMIeZ6B/ZjO09ZZPgmGaeirxbhx/CHxRn3
	 CmiyOycZiDAiSIcOA/hRvS6+k/h/pdHmQ6q7+7jiMs+IoAsRaHC02c0n8HR6AI+TtO
	 DXP1rUG2hm8tRnDDh2a3sN7MQrVaQOCxtsn37sMQw4WsuHjkWkuTJSkN2XBaysXJUS
	 96aPc83rMwzNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F34F24051A;
	Tue, 29 Dec 2026 21:38:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A94B13F3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:38:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8EFD54051A
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:38:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dq2BAxvdqPLI for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:38:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 80F54403A7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::831"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NMdIiFKm
Received: from mail-qt1-x831.google.com (mail-qt1-x831.google.com
 [IPv6:2607:f8b0:4864:20::831])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 80F54403A7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:38:33 +0000 (UTC)
Received: by mail-qt1-x831.google.com with SMTP id
 d75a77b69052e-5607be82928so107437721cf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798580312; x=1799185112;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TGIfAaX/dhy5lSTgsAaPlKdnEo/grW1XK2UOVcLsAoE=;
 b=NMdIiFKmHVuogPmn7CNCiMsy3WVdVAynNVVLgUkxEwiJOD3q5ubulE5dWM54K8xYge
 ld24myv1uWicC6rWQrOKUXLbIj25oy59B/UdxK576DeVPpffcEIKuxZOkVmm6lkkF6d1
 MQrmgFO7Fme++UcbCsmi/voy1ZcM6A30Vx9yS9E727wQNxW/7+J4GK+kCUWaL32BX3l/
 VWuhQY1iZdo17AhUjRh09QGTXQuTZh7S5Vc1y6+1C8qwQ2MC3ycPNSHXNOjtdAwuWeN0
 aqRQLruGEDMp+4aQVj3QUVRpxZOLIFFpha7H/2OiGY0BT6oOCY/OcII/w7rPxN8tGSic
 TyzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798580312; x=1799185112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TGIfAaX/dhy5lSTgsAaPlKdnEo/grW1XK2UOVcLsAoE=;
 b=SXHXGXZ7LzR6VHvXZ2GU7rfp2qhDsjC4K0cwKc265oCSU7tgreCXA49om87vqOfbTz
 Xr9OLFN44vMgwDFOpguUbqQJpHDpcXThx2ocXybVuZyviWcNlYMkPOmCWjJC+4gswkOt
 D/vHrmPM7lXA+VMiRRZF3cpgGd8H2TMxKL0fW6HoHT1UjQHbF3EEh++O0xmyZEfapWbT
 walzvuZTXskOaGy6udrElsS6USK8VTqD8Mls9hEo+IJkJhTsMgv/GhLBEbOg23BktmuV
 V3jn2PZqPH00+ZMigI9nvrQk4qrdv3gHIcxTQU+xzCF/nNUZapzJbDol9rXZ8CMfhY7z
 lDDA==
X-Gm-Message-State: AB4q+uFzV5Pwa3btF7PuXhQHZ6OL82FvSwTkj6bTlZ5TT7zIizlHm0o2
 Lplyca+WZcc2z9jBYDSGkZxBarhNmZhBuvzWCPVsUolWLs5xIkhNVj5TZR8+0uPFnso=
X-Gm-Gg: AZFdTZeTmPAOt1Ql2/sHaPYcYGvEKw4Zbne7wdibxfZf/+l9b9BRC/Lr+1ZJ4lAny96
 1f3Bfj33UdPCUf1voOjTtkzOeC8EgTEJFis7op+0SI9GoggAMz2kH+j9gGyaicT5mqK3aq4MqqI
 MZoQWuoN/Fi3nAyP+vPJjEMyUnb8cWKi/ws4x7HIDnHN6tm2fTSxwQtdIjgGnI0IqeCieAA9wtM
 U/CjcqsRfqijNV6kEO8b+5Jyd4WR3Yzo160t0loPUzT/3HBUf1kG6NbHXZ19C1Ir1MGbpdobitH
 NGDn0rPgSeXkN8+7fFwOG9/eb+ZVGwauzVMsqCFHIhxDFzuwE2s0coiNKjWh/+2V6t4As4vqcDw
 pMbyksLC1sOpcBc9jImcgc+l+SsnxtsAgOxrX0YWVza9vvbA1ImrvtQ1DCreOqHSIz74RkET5mT
 WZxb9jClKGrSkXmcXLG82mA+wxIhgJAtqc8QfYYDOPwg6T7J/6k1aOU4ZPvHKSbQLgcVlf4N5ii
 TPfLg0XWQ0U3ShVAiAyWu6iZo575YAHmqUUikOgBRXXyZsd4zZMvXJPe94KQt0TdVF7PU0/K+j5
 ePUxrqDX8/h/jvyYfmVfGmUCAs4NKORkkFOmqJyGPUZX7TrzdnZ87Y7TveSCD/5NqWKz5tv30Z7
 fjsLTkDFFpbIY20EEQ3FaXbv4XGEPC0pymjYHYMUYFFhWFz5BWCQILDkqmnej2ql95arXXUmaxb
 zV/JT5Mj+uW/k8jf8iyTMYcQBdw9i3ru3Rh1wuM3wfl2eGHYngGvzQQxQuZw==
X-Received: by 2002:ac8:5e11:0:b0:560:28d7:fef9 with SMTP id
 d75a77b69052e-5608f4eace3mr408572051cf.46.1798580312106; 
 Tue, 29 Dec 2026 13:38:32 -0800 (PST)
Received: from MacBookPro14-2 (ool-944bab15.dyn.optonline.net. [148.75.171.21])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-56088dd424fsm199153081cf.3.2026.12.29.13.38.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:38:31 -0800 (PST)
From: Shi Liang <dolphine1209@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut+usb@mailbox.org,
	trini@konsulko.com
Subject: [PATCH v3] usb: storage: support USB drives above 2 TiB
Date: Tue, 29 Dec 2026 16:37:59 -0500
Message-ID: <20261229213759.1293377-1-dolphine1209@gmail.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USB_DRIVES,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

READ CAPACITY(10), READ(10) and WRITE(10) use 32-bit LBAs. With
512-byte logical blocks, these commands cannot address the part of
a USB disk beyond 2 TiB.

When READ CAPACITY(10) returns 0xffffffff, use READ CAPACITY(16)
if CONFIG_SYS_64BIT_LBA is enabled. Otherwise reject the disk. Reject
invalid capacities instead of assuming a floppy geometry on failure.

Use READ(16) and WRITE(16) for transfers that start above or cross
the 32-bit LBA boundary. Keep the 10-byte commands for transfers
that fit, including those on large disks. Restrict 16-byte commands
to bulk-only devices that can accept them.

Use IS_ENABLED() so the compiler checks the 16-byte command helpers
in both configurations and can discard them on builds without
64-bit LBA support.

On ARM32 QEMU with USB storage enabled (GCC 15.2.0, -Os), u-boot.bin
grows by 184 bytes with CONFIG_SYS_64BIT_LBA disabled and 688 bytes
with it enabled, compared with the unpatched build.

Signed-off-by: Shi Liang <dolphine1209@gmail.com>
---
Changes in v3:
- Gate 16-byte commands with IS_ENABLED(CONFIG_SYS_64BIT_LBA).
- Share the range check between reads and writes and avoid overflow.
- Reduce u-boot.bin size compared with v2 by 440 bytes with
  CONFIG_SYS_64BIT_LBA disabled and 64 bytes with it enabled on ARM32 QEMU.

Changes in v2:
- Replace preprocessor guards with a capacity check against lbaint_t.
- Remove redundant range checks in usb_read_10() and usb_write_10().
- Drop the floppy geometry fallback on READ CAPACITY(10) failure.

 common/usb_storage.c | 143 +++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 121 insertions(+), 22 deletions(-)

diff --git a/common/usb_storage.c b/common/usb_storage.c
index ac331f1c1b0..59fc44e1c65 100644
--- a/common/usb_storage.c
+++ b/common/usb_storage.c
@@ -59,7 +59,7 @@
 static const unsigned char us_direction[256/8] = {
 	0x28, 0x81, 0x14, 0x14, 0x20, 0x01, 0x90, 0x77,
 	0x0C, 0x20, 0x00, 0x04, 0x00, 0x00, 0x00, 0x00,
-	0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x01,
+	0x00, 0x01, 0x00, 0x40, 0x00, 0x01, 0x00, 0x01,
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
 };
 #define US_DIRECTION(x) ((us_direction[x>>3] >> (x & 7)) & 1)
@@ -1079,8 +1079,33 @@ static int usb_read_capacity(struct scsi_cmd *srb, struct us_data *ss)
 	return -1;
 }
 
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
+
 static int usb_read_10(struct scsi_cmd *srb, struct us_data *ss,
-		       unsigned long start, unsigned short blocks)
+		       lbaint_t start, unsigned short blocks)
 {
 	memset(&srb->cmd[0], 0, 12);
 	srb->cmd[0] = SCSI_READ10;
@@ -1092,12 +1117,12 @@ static int usb_read_10(struct scsi_cmd *srb, struct us_data *ss,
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
 	memset(&srb->cmd[0], 0, 12);
 	srb->cmd[0] = SCSI_WRITE10;
@@ -1109,10 +1134,62 @@ static int usb_write_10(struct scsi_cmd *srb, struct us_data *ss,
 	srb->cmd[7] = ((unsigned char) (blocks >> 8)) & 0xff;
 	srb->cmd[8] = (unsigned char) blocks & 0xff;
 	srb->cmdlen = ss->cmd12 ? 12 : 10;
-	debug("write10: start %lx blocks %x\n", start, blocks);
+	debug("write10: start " LBAF " blocks %x\n", start, blocks);
 	return ss->transport(srb, ss);
 }
 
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
+static int usb_rw_blocks(struct scsi_cmd *srb, struct us_data *ss,
+			 lbaint_t start, unsigned short blocks, bool write)
+{
+	if (!blocks)
+		return USB_STOR_TRANSPORT_FAILED;
+
+	/* Check the last LBA without overflowing start + blocks - 1. */
+	if (start > 0xffffffffU - (blocks - 1)) {
+		if (!IS_ENABLED(CONFIG_SYS_64BIT_LBA))
+			return USB_STOR_TRANSPORT_FAILED;
+
+		return usb_rw_16(srb, ss, start, blocks, write);
+	}
+
+	if (write)
+		return usb_write_10(srb, ss, start, blocks);
+
+	return usb_read_10(srb, ss, start, blocks);
+}
+
 #ifdef CONFIG_USB_BIN_FIXUP
 /*
  * Some USB storage devices queried for SCSI identification data respond with
@@ -1195,7 +1272,7 @@ retry_it:
 			usb_show_progress();
 		srb->datalen = block_dev->blksz * smallblks;
 		srb->pdata = (unsigned char *)buf_addr;
-		if (usb_read_10(srb, ss, start, smallblks)) {
+		if (usb_rw_blocks(srb, ss, start, smallblks, false)) {
 			debug("Read ERROR\n");
 			ss->flags &= ~USB_READY;
 			usb_request_sense(srb, ss);
@@ -1282,7 +1359,7 @@ retry_it:
 			usb_show_progress();
 		srb->datalen = block_dev->blksz * smallblks;
 		srb->pdata = (unsigned char *)buf_addr;
-		if (usb_write_10(srb, ss, start, smallblks)) {
+		if (usb_rw_blocks(srb, ss, start, smallblks, true)) {
 			debug("Write ERROR\n");
 			ss->flags &= ~USB_READY;
 			usb_request_sense(srb, ss);
@@ -1439,9 +1516,10 @@ int usb_stor_get_info(struct usb_device *dev, struct us_data *ss,
 		      struct blk_desc *dev_desc)
 {
 	unsigned char perq, modi;
-	ALLOC_CACHE_ALIGN_BUFFER(u32, cap, 2);
+	ALLOC_CACHE_ALIGN_BUFFER(u32, cap, 8);
 	ALLOC_CACHE_ALIGN_BUFFER(u8, usb_stor_buf, 36);
-	u32 capacity, blksz;
+	u64 capacity;
+	u32 blksz;
 	struct scsi_cmd *pccb = &usb_ccb;
 
 	pccb->pdata = usb_stor_buf;
@@ -1492,26 +1570,47 @@ int usb_stor_get_info(struct usb_device *dev, struct us_data *ss,
 		return 0;
 	}
 	pccb->pdata = (unsigned char *)cap;
-	memset(pccb->pdata, 0, 8);
+	memset(pccb->pdata, 0, 32);
+
 	if (usb_read_capacity(pccb, ss) != 0) {
 		printf("READ_CAP ERROR\n");
 		ss->flags &= ~USB_READY;
-		cap[0] = 2880;
-		cap[1] = 0x200;
+		return 0;
 	}
-	debug("Read Capacity returns: 0x%08x, 0x%08x\n", cap[0], cap[1]);
-#if 0
-	if (cap[0] > (0x200000 * 10)) /* greater than 10 GByte */
-		cap[0] >>= 16;
 
-	cap[0] = cpu_to_be32(cap[0]);
-	cap[1] = cpu_to_be32(cap[1]);
-#endif
+	if (be32_to_cpu(cap[0]) == 0xffffffffU) {
+		if (!IS_ENABLED(CONFIG_SYS_64BIT_LBA)) {
+			printf("USB disk requires 64-bit LBA support\n");
+			return 0;
+		}
+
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
 
-	capacity = be32_to_cpu(cap[0]) + 1;
-	blksz = be32_to_cpu(cap[1]);
+	debug("USB capacity: %llu blocks, block size: %u bytes\n",
+	      (unsigned long long)capacity, blksz);
 
-	debug("Capacity = 0x%08x, blocksz = 0x%08x\n", capacity, blksz);
 	dev_desc->lba = capacity;
 	dev_desc->blksz = blksz;
 	dev_desc->log2blksz = LOG2(dev_desc->blksz);
-- 
2.53.0

