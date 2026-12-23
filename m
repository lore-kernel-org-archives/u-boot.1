Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DDC606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g2QRFFXp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9Vvexb1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59D6F60BBC;
	Wed, 23 Dec 2026 23:48:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rTRek1xjT1EH; Wed, 23 Dec 2026 23:48:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 725DD60BAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069710;
	b=TL7vKmsz095Qi+mqtWaf9BZDOZMC9fREpXwCdvDwm3H3LXgbHiscb2pNoqR5+eQVhhrh
	 B3c8Hxs11BoYEtlR2kRNL8LTHlrfcrRW6EQGhE1mylb1Yuyvp5qtpcBoim4QLMJb2yOh9
	 71VX97Q9jsuzoy9sHbJmzJUDtEGdLivkMcok2F9T91rgibufbbFcyef8aCYQpwXcmuFB/
	 An/NmsFD4idKhiIEjD44wQDMSgzszf7cH67wsRXSp5vVBzFaiaLpqdPwSJThGLa+T6b0N
	 ZrAYeJ2kgzI+7YpKaYmPkIj/6kDF5oQX9Y560E6KHph3Atj9soJnaC+xVmPF8aWTrJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=jtXBvEcTTWaJVVs/HLGIa2JyTvgDRgPnmhjZkXzwZKo=;
	b=mjje7388K/Jbsc51+X6g8CNnUPPXFACkk3dUw49HZ0n1QJKZ1JKukl3zkbYKDC5aGm3E
	 GJ3tlqjnd1hfuyeIMxGlMTt2bg9ZAWLgmx4z6ANLqxoq5B03CyE7xpSvJdnqpHOIX349d
	 /kyfpYrr6RY7KOq9O3xDhArkjCzv3jRfdYlW+x+rR3WZ8eNVbFnPIpbDwuDE+Mg5ocSiA
	 BCl7UCS68/NwdfZbtpCAH2w+5kcEsgYUg98lvHFsJkBBqz1aiHz7KUCW14eMMXhYVQQMN
	 8ysOTq/vQ9wsHdm+l8tn0eZiNMor/vWYmnbefYdYR8MiSCiN8STQTrLzoo7js/LX8IA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069710;
	bh=jtXBvEcTTWaJVVs/HLGIa2JyTvgDRgPnmhjZkXzwZKo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=g2QRFFXpd+aDguuDEQO44Tl+5ryZjlqyPITcLbFs4ik1SJQLL7QGsEIEtPphLauwk
	 08D0bXyi3GYN9d7S9GUDgvW2MsQLSnRAKKpEKvttgpVF3zN2dIrPdxJvAkLxDuPywK
	 ukAbjVdEZP8KZst2WrEx6c4MjtzB/ekG47fDqE+HEbnVtD8R2PE2BG9pK9LCsY9aAz
	 UZYAW++wO46lZIC2TiKO2tYGTOZmSpibh2rQdrOHvvJF1YsaLk5Ku500h+MOXzWbdU
	 UNuaqZ2V8bRxDmwHvWXESttcqa6X8dRdRJXs4/CtLNeakPW1lDh4mlxoNS/sV9Z2Uw
	 kAx5FxeeNHJBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 725DD60BAD;
	Wed, 23 Dec 2026 23:48:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F9E33F9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 442BD80F33
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jbl_98ggM2mW for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7180480FA3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=d9Vvexb1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7180480FA3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D6EE760D60;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DDC4D1F000DD;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069701;
 bh=jtXBvEcTTWaJVVs/HLGIa2JyTvgDRgPnmhjZkXzwZKo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=d9Vvexb1DaEt6xA9UZESNlDJg46kPV/X8vX5cHEC+SJoMOeEnnC5tDTXvC+NuLd4v
 LptIcPRqmmuX+9542IWajah1DbB7k2XsX8tgsJjRNOnqphZ5JyUtfMiYWhFX9n3UFA
 vMB5x/csvuHHRql9FWga/x0Vghp9IbIJt9y3eR7vt/KIFKbsm26ShnAB5ihadE99qO
 ywZVSgU7vEWlwB8SFmlGi8PnUAM74/Ko8ZQ4eI2yld4w+HDbN6fS7VrdWDYzCImJiH
 /n7f6c/FpaNI7WoPHk27StGKcmjZZJTipcM/4mzzIfV/eM2CdmDv9F6A2MIU10xOL0
 82B0TsLTxX32Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6B87657219;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 23:48:07 +0000
Subject: [PATCH 3/8] ata: ahci: support WRITE(16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-scsi-above-2tib-v1-3-9d4eb81deb03@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3902; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=vO5Y+dYosDvFB7v5u8zJMocJmCSp+ciohQIcAcV+4No=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sfun7JgybYPg3gW/ngnZ1lx8fTbzV0rsbYO/G07Vn
 Jrh7cau3lHKwiDGxSArpsgy4ZDGrYwlV//6e5g/gJnDygQyhIGLUwAmYpvD8M/iX/ahSdtnJbsL
 lraq9IR7qYZ/+Gu/ZOJlkwW6Ujuy+DIZGaZxi/JEHCuc8myFx6/pjqvm7Lgl+23DIener+pGc0y
 3arMAAA==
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

The SCSI emulation has no 16-byte write command, so a sector above 2 TiB
cannot be written. Add WRITE(16).

Always pass all 48 bits of the LBA to the disk, not only for READ(16) with
CONFIG_SYS_64BIT_LBA.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/ata/ahci.c | 28 +++++++++++++---------------
 include/scsi.h     |  1 +
 2 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/drivers/ata/ahci.c b/drivers/ata/ahci.c
index 6bc3d883c30..b01b9a42acd 100644
--- a/drivers/ata/ahci.c
+++ b/drivers/ata/ahci.c
@@ -650,19 +650,21 @@ static int ata_scsiop_inquiry(struct ahci_uc_priv *uc_priv,
 }
 
 /*
- * SCSI READ10/WRITE10 command operation.
+ * SCSI READ/WRITE (10) and (16) command operation.
  */
 static int ata_scsiop_read_write(struct ahci_uc_priv *uc_priv,
 				 struct scsi_cmd *pccb, u8 is_write)
 {
-	lbaint_t lba = 0;
+	bool is_16 = pccb->cmd[0] == SCSI_READ16 ||
+		     pccb->cmd[0] == SCSI_WRITE16;
+	u64 lba = 0;
 	u16 blocks = 0;
 	u8 fis[20];
 	u8 *user_buffer = pccb->pdata;
 	u32 user_buffer_size = pccb->datalen;
 
 	/* Retrieve the base LBA number from the ccb structure. */
-	if (pccb->cmd[0] == SCSI_READ16) {
+	if (is_16) {
 		memcpy(&lba, pccb->cmd + 2, 8);
 		lba = be64_to_cpu(lba);
 	} else {
@@ -682,12 +684,12 @@ static int ata_scsiop_read_write(struct ahci_uc_priv *uc_priv,
 	 *
 	 * WARNING: one or two older ATA drives treat 0 as 0...
 	 */
-	if (pccb->cmd[0] == SCSI_READ16)
+	if (is_16)
 		blocks = (((u16)pccb->cmd[12]) << 8) | ((u16) pccb->cmd[13]);
 	else
 		blocks = (((u16)pccb->cmd[7]) << 8) | ((u16) pccb->cmd[8]);
 
-	debug("scsi_ahci: %s %u blocks starting from lba 0x" LBAFU "\n",
+	debug("scsi_ahci: %s %u blocks starting from lba 0x%llx\n",
 	      is_write ?  "write" : "read", blocks, lba);
 
 	/* Preset the FIS */
@@ -710,21 +712,16 @@ static int ata_scsiop_read_write(struct ahci_uc_priv *uc_priv,
 		}
 
 		/*
-		 * LBA48 SATA command but only use 32bit address range within
-		 * that (unless we've enabled 64bit LBA support). The next
-		 * smaller command range (28bit) is too small.
+		 * LBA48 SATA command. The next smaller command range (28bit)
+		 * is too small.
 		 */
 		fis[4] = (lba >> 0) & 0xff;
 		fis[5] = (lba >> 8) & 0xff;
 		fis[6] = (lba >> 16) & 0xff;
 		fis[7] = 1 << 6; /* device reg: set LBA mode */
 		fis[8] = ((lba >> 24) & 0xff);
-#ifdef CONFIG_SYS_64BIT_LBA
-		if (pccb->cmd[0] == SCSI_READ16) {
-			fis[9] = ((lba >> 32) & 0xff);
-			fis[10] = ((lba >> 40) & 0xff);
-		}
-#endif
+		fis[9] = ((lba >> 32) & 0xff);
+		fis[10] = ((lba >> 40) & 0xff);
 
 		fis[3] = 0xe0; /* features */
 
@@ -736,7 +733,7 @@ static int ata_scsiop_read_write(struct ahci_uc_priv *uc_priv,
 		if (ahci_device_data_io(uc_priv, pccb->target, (u8 *)&fis,
 					sizeof(fis), user_buffer, transfer_size,
 					is_write)) {
-			debug("scsi_ahci: SCSI %s10 command failure.\n",
+			debug("scsi_ahci: SCSI %s command failure.\n",
 			      is_write ? "WRITE" : "READ");
 			return -EIO;
 		}
@@ -826,6 +823,7 @@ static int ahci_scsi_exec(struct udevice *dev, struct scsi_cmd *pccb)
 	case SCSI_READ10:
 		ret = ata_scsiop_read_write(uc_priv, pccb, 0);
 		break;
+	case SCSI_WRITE16:
 	case SCSI_WRITE10:
 		ret = ata_scsiop_read_write(uc_priv, pccb, 1);
 		break;
diff --git a/include/scsi.h b/include/scsi.h
index b88720ce3c9..42903ca519b 100644
--- a/include/scsi.h
+++ b/include/scsi.h
@@ -177,6 +177,7 @@ struct scsi_cmd {
 #define SCSI_VERIFY		0x2F		/* Verify (O) */
 #define SCSI_WRITE6		0x0A		/* Write 6-Byte (MANDATORY) */
 #define SCSI_WRITE10	0x2A		/* Write 10-Byte (MANDATORY) */
+#define SCSI_WRITE16	0x8A		/* Write 16-Byte (O) */
 #define SCSI_WRT_VERIFY	0x2E		/* Write and Verify (O) */
 #define SCSI_WRITE_LONG	0x3F		/* Write Long (O) */
 #define SCSI_WRITE_SAME	0x41		/* Write Same (O) */

-- 
2.53.0


