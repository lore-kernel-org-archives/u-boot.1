Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F00F606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mywtN9h1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GI9AEwId
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1A34D40BFB;
	Wed, 23 Dec 2026 23:48:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jAhcxCEvq7ap; Wed, 23 Dec 2026 23:48:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5195D40BE3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069715;
	b=k674UfEG35jMdaHuDGDbYcKOFMaIGFtt3aC3W0+zj+BKGJDaaXfZmdONp1qrqZCWmGRs
	 CGQB1B/vLJ3AofvfO1QfswbN+1qqxLA1rQ+gWmg+vB/LdqW2Km6u5IEFOpSkJxtNusFET
	 ug60bOFhLpPJzALSQ0ZEKPclOUB6QxqL/1fm7qMIWBLmqDghlQWqw9TxLAFn3xBSeu7EH
	 KedELAtRAK5ttM9wSg/5tyS8pxME+u+S9zSoIVNXgbjC9qyl/Wjdx8qUx97NKOQWucy+L
	 LBvRvheknqz/DCMoWmr17zevFESADiuTbS+41cgarRJWUgeEtguSfAWPkFOjPLGb8/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069715;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=GJOfmyXMsbXPgnvB0D/2komRqW+P7ku4xGmuc4czd9U=;
	b=HT+TX9P62SVFLtjhpWS3dEnFBTaLDniNm18ttWaeCtEyKpF644BzBmUZxWniTZXicCRK
	 DLcO74iEGF7mFK/3olNn30t27JR4QSZX79efSz9Nq/kt7T3g9UtDqVYx5dQsa7w+8ppL6
	 CQID4la6dJfgO2bV+Fdunhzy68j+eLJxl3gPwakBSkVwl7hpKqlXDfSXQwxLZW/iFNF2u
	 DIKBECi1tIrVV2VJupvflj9t9E32woAnnfrOB/rouzFzRInn2K5pHHINStNSKnNsC8aDn
	 RVkTBNL4ICZW2SOejeqcwbuA2BoIf68g9/5HtpJS8xI+JF5p53PSmIcr34pxRX48q8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069715;
	bh=GJOfmyXMsbXPgnvB0D/2komRqW+P7ku4xGmuc4czd9U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=mywtN9h1//8AjNfNxqcqv9Y76vvfVs1oazxWa1XbLlKyGKOCswYudyK9S7nEyb1EB
	 rioa8Z2qrmZHvBn16pxnfBOJ49u3JvKrZRIxmmdVa6i3G6TqLdlKTljWVVszFIO/mc
	 5wq3c8xEKt584elPOIq75C6W4XnMHVtLxfDJPLnfGCBfMe0KJZ/XJ4+3oszrGaoEAQ
	 +deNr4HEGpYVbuTwxz1H1tJfQwP04Y/fkj5BMkTAsvY3OmcPBiSQbiiR2s0Idy+m4p
	 7Lrkx+Vr67/d93zCVwm3gYO7TVW6yEOBSwea+BhpD43fPfIjLZNFbwFKaO59zwCRS6
	 KVw8R8ZtqPztQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5195D40BE3;
	Wed, 23 Dec 2026 23:48:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 91BD13C4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 843C960B08
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KNQ2s2A4iDR3 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9ABD4608E0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GI9AEwId
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9ABD4608E0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5191460A6B;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5331B1F000DB;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069701;
 bh=GJOfmyXMsbXPgnvB0D/2komRqW+P7ku4xGmuc4czd9U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=GI9AEwIdPt3ECjWjxl+pEV4gQsmPPBehmiY5gOuJO/SIIcaTZCVb6kuOZV0lksmCG
 8s5jS+0Q7fFuAH2YlTj+ByGsa48+9wQAGIQTQL6DVK6aj+vjZkCEkfsGlJjpT2Vnbn
 epXM2dA31YpIBqwBpC9DfLDIq75TIErsJVqLkvb3wnGDn97kjyWhYVXeGOtYr6OIx/
 xwiIl7Rp0PYd3GycY7aW6c+dLWjjrXOlWkFlwb9CUdYSVoLrx7W69owttP4BL+NXNc
 pWpti89kvijG4JQ9U5yo6QCy+/QXNRJqdKqMqlb8FDzoAP4SlzFBUED1kKadeFr2HV
 23baz3cl0Dc+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D7B3057205;
 Wed, 23 Dec 2026 23:48:19 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 23:48:05 +0000
Subject: [PATCH 1/8] scsi: fix the READ(16) command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-scsi-above-2tib-v1-1-9d4eb81deb03@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3206; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=Hu2aONL2jn62cPywxGYVou2ACfAIncV/2YZXsRG8Zv8=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sftW7zsSvr4t9+ymNwmG1cV/ZukW8MqInOAp/rZjw
 fWV3fN+dJSyMIhxMciKKbJMOKRxK2PJ1b/+HuYPYOawMoEMYeDiFICJdC9k+Cv2+HR702+v3+c6
 qp31WSUuqdbdYO76fcjVPspbaO92hiRGhg+NE+5Hti4vNVCdnVx8KOSCRdWqJ4yL3rB5lU+rUtR
 XYQIA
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

SCSI_READ16 is 0x48, but the READ(16) operation code is 0x88. The
transfer length is stored in bytes 11 to 14 of the CDB instead of 10 to
13.

AHCI disks are not affected, because the SCSI emulation in ahci.c decodes
the same layout. On a UFS disk, with CONFIG_SYS_64BIT_LBA, reads that
start above block 0xfffffff fail.

Tested in QEMU with a 2 TiB UFS disk and a 3 TiB AHCI disk.

Fixes: 2b42c9317db7 ("ahci: support LBA48 data reads for 2+TB drives")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/ata/ahci.c  |  2 +-
 drivers/scsi/scsi.c | 12 ++++++------
 include/scsi.h      |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/ata/ahci.c b/drivers/ata/ahci.c
index 4de13fd7a47..fd32b04db6c 100644
--- a/drivers/ata/ahci.c
+++ b/drivers/ata/ahci.c
@@ -683,7 +683,7 @@ static int ata_scsiop_read_write(struct ahci_uc_priv *uc_priv,
 	 * WARNING: one or two older ATA drives treat 0 as 0...
 	 */
 	if (pccb->cmd[0] == SCSI_READ16)
-		blocks = (((u16)pccb->cmd[13]) << 8) | ((u16) pccb->cmd[14]);
+		blocks = (((u16)pccb->cmd[12]) << 8) | ((u16) pccb->cmd[13]);
 	else
 		blocks = (((u16)pccb->cmd[7]) << 8) | ((u16) pccb->cmd[8]);
 
diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
index 736dccfcbff..9b22eb6968e 100644
--- a/drivers/scsi/scsi.c
+++ b/drivers/scsi/scsi.c
@@ -51,11 +51,11 @@ void scsi_setup_read16(struct scsi_cmd *pccb, lbaint_t start,
 	pccb->cmd[7] = (unsigned char)(start >> 16) & 0xff;
 	pccb->cmd[8] = (unsigned char)(start >> 8) & 0xff;
 	pccb->cmd[9] = (unsigned char)start & 0xff;
-	pccb->cmd[10] = 0;
-	pccb->cmd[11] = (unsigned char)(blocks >> 24) & 0xff;
-	pccb->cmd[12] = (unsigned char)(blocks >> 16) & 0xff;
-	pccb->cmd[13] = (unsigned char)(blocks >> 8) & 0xff;
-	pccb->cmd[14] = (unsigned char)blocks & 0xff;
+	pccb->cmd[10] = (unsigned char)(blocks >> 24) & 0xff;
+	pccb->cmd[11] = (unsigned char)(blocks >> 16) & 0xff;
+	pccb->cmd[12] = (unsigned char)(blocks >> 8) & 0xff;
+	pccb->cmd[13] = (unsigned char)blocks & 0xff;
+	pccb->cmd[14] = 0;
 	pccb->cmd[15] = 0;
 	pccb->cmdlen = 16;
 	pccb->msgout[0] = SCSI_IDENTIFY; /* NOT USED */
@@ -63,7 +63,7 @@ void scsi_setup_read16(struct scsi_cmd *pccb, lbaint_t start,
 	      pccb->cmd[0], pccb->cmd[1],
 	      pccb->cmd[2], pccb->cmd[3], pccb->cmd[4], pccb->cmd[5],
 	      pccb->cmd[6], pccb->cmd[7], pccb->cmd[8], pccb->cmd[9],
-	      pccb->cmd[11], pccb->cmd[12], pccb->cmd[13], pccb->cmd[14]);
+	      pccb->cmd[10], pccb->cmd[11], pccb->cmd[12], pccb->cmd[13]);
 }
 #endif
 
diff --git a/include/scsi.h b/include/scsi.h
index 17db9707f4a..b88720ce3c9 100644
--- a/include/scsi.h
+++ b/include/scsi.h
@@ -156,7 +156,7 @@ struct scsi_cmd {
 #define SCSI_MED_REMOVL	0x1E		/* Prevent/Allow medium Removal (O) */
 #define SCSI_READ6		0x08		/* Read 6-byte (MANDATORY) */
 #define SCSI_READ10		0x28		/* Read 10-byte (MANDATORY) */
-#define SCSI_READ16	0x48
+#define SCSI_READ16		0x88		/* Read 16-byte (O) */
 #define SCSI_RD_CAPAC	0x25		/* Read Capacity (MANDATORY) */
 #define SCSI_RD_CAPAC10	SCSI_RD_CAPAC	/* Read Capacity (10) */
 #define SCSI_RD_CAPAC16	0x9e		/* Read Capacity (16) */

-- 
2.53.0


