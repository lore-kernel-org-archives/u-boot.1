Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAA7606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j7bJRDYO;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVk5CeKg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A33C60B1A;
	Wed, 23 Dec 2026 23:48:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DQlRNXblFE6p; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8BC18608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069704;
	b=JzSWzPDGi9zcTw7a2E7wWfsgkwJOSocRDwtGxKR1BJlgy73kEUQWe0P8WKYqQgrDcXkJ
	 4MRfVlSMcHJvJ9F5+lgj0FrKCddqKmS1gOSzplXDGAIoZDMzHwcnvBfy2MBtXTG5Hk8uD
	 HGjnixoSsHIq43mA8mov+B/HAI4njiHZiasJr4tMgo6mWSkzclh/ECYkQA9l05x0HQG6s
	 NV5DaVSXBoxyh4THzbW3ChbfDAi0bEejM/YlIfS4vKUKRuB2YbmcZYDgaUuWIAwv2vyJT
	 Mb9fLcVhEVpb6nt4AnRpogbnfpTDvD8inGXDmhbnRzO42hkheOHt2koiSSbF/EByTcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=sxJdu1rfK9XCNyxMdaeXYf4KA4BP5O0Gg6iIulf1E9k=;
	b=Wg7fjb1XmYf3loZDun3HP/BRa1Uux0ZZFoa/ugCK1tfQC00f7j387EiuWSm7Pgil4tiL
	 1bnZXWOG35CK8G5JpAQDTQOO8ik+gBMD0obz2bjZIgddqgFr8AQLPlKsCZ8gkc8GVD9Zq
	 kGyPs9mfMwxP41mISzIueolgRRNZPalcHgS3WU1BTgfwQ6mp1yxhhwpg+ru6O1FG4i0Oo
	 FDNA8wuwf8z0GyF1ACNcyX5IKA28ZpHjXg4GJh9ma2bHi+dzhog0W+T2s6ANtkFbUMQbx
	 ckBrB1Xbk1Z6/IFDmqKKnevz7brxBGVOn1x/uNbE3J1H/4X42qkfq/l0iMe7nvLtEFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069704;
	bh=sxJdu1rfK9XCNyxMdaeXYf4KA4BP5O0Gg6iIulf1E9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=j7bJRDYOR17XbiIpF4TCXwGFg2vSszwVs6R5ilFoMV5077CSneNrT99AdVGhEQ7Fd
	 qJLvn4YKLHD/d3lErKdsz36NWJTxiGu8yCsZUgzwlDO4+7+PhN5ItJYLaJuTT8mJzK
	 Yo63AF/6TbmDnqEAj56h+dlVB3YrJXwfFF5j0+X6mSXpsii50OOQsnkgL9N7gDjRmA
	 aCjZSFNDuvmHkZb9luA8u8v+xTej2Z4rSFwR2dusKw9JdPhFE4KEzZxvRe0GR9mDDw
	 F4NUX/UpWZ3urGKnLhggTLQQ+pMlutn14VZmBWf4ORJUntpM1xTyWe9ZxfVIxoIOvb
	 wsocLhwsFMOSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BC18608E0;
	Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EF601A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 901F240B0A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Si-pX0YJpIJm for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BDD9440AE3
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FVk5CeKg
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BDD9440AE3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 658CB40A65;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 97F371F000DC;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069701;
 bh=sxJdu1rfK9XCNyxMdaeXYf4KA4BP5O0Gg6iIulf1E9k=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FVk5CeKgdczpJRNVyTLGvsbf6OMJSG5yTTcjp1NdFi6xQIViv216ITAwa9bGo4MB2
 QdpDmyUJyq5BDsK6dRAjl72RSV3pZ3scm/sfLmDkJGu9Nd9xyS9mO82tkcz4jehXJ/
 buYkFclyx310Vvguk4D0P375MGh65KL2jEQ0Kn2EFygrdSqBURDJ9WDbcDRGJxOx6Z
 SmBhwVzlgMCz2dTwF2WfJvZrzqZ5vjMxRaUX4RObPVqv53E7l+STjXCvxTscw2/si3
 UpYt8pb5JjgJG1164SxUvv7BnD3eBLJfo6OjgVqBeewdodZMubMpFpYWs0OAYaq36I
 ymS8R4HDmnavQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 26D2D57215;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 23:48:06 +0000
Subject: [PATCH 2/8] scsi: fix READ CAPACITY(16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-scsi-above-2tib-v1-2-9d4eb81deb03@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2853; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=LGUb4hquwyq7X5XGNkhc5u/RWhKQgtPOycMlGGroBPE=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sft5jkr8M36gqP5We9ERubjnKX1Xs+2LfR0tgyKYe
 Wb/t5ToKGVhEONikBVTZJlwSONWxpKrf/09zB/AzGFlAhnCwMUpABPpOczwhzNAXPBRKscfjiU7
 2c7GXlpnq9YuPlUvZ1nV9ms9/2u3sDEyTJszpWf6/aZJIhuVYn0E38xc2JbwrIBjwmbTqR3xuzw
 WcAMA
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

The command is sent with a zero allocation length, so a device returns no
data. The block length is then read as 8 bytes, but it is a 4-byte field
at offset 8. "scsi scan" hangs on a 17 TiB UFS disk in QEMU.

AHCI disks are not affected, because the SCSI emulation in ahci.c ignores
the allocation length and returns an 8-byte block length. Fix both sides.

Tested in QEMU with a 17 TiB UFS disk and a 3 TiB AHCI disk.

Fixes: b4c5bbce49a0 ("ahci: Support 64-bit LBA option when reading capacity")
Fixes: 19d1d41e844e ("ahci: Make the AHCI code find the capacity of disks > 128 GB properly")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/ata/ahci.c  |  8 +++++---
 drivers/scsi/scsi.c | 13 +++++--------
 2 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/ata/ahci.c b/drivers/ata/ahci.c
index fd32b04db6c..6bc3d883c30 100644
--- a/drivers/ata/ahci.c
+++ b/drivers/ata/ahci.c
@@ -786,7 +786,7 @@ static int ata_scsiop_read_capacity16(struct ahci_uc_priv *uc_priv,
 				      struct scsi_cmd *pccb)
 {
 	u64 cap;
-	u64 block_size;
+	u32 block_size;
 
 	if (!uc_priv->ataid[pccb->target]) {
 		printf("scsi_ahci: SCSI READ CAPACITY16 command failure. "
@@ -795,12 +795,14 @@ static int ata_scsiop_read_capacity16(struct ahci_uc_priv *uc_priv,
 		return -EPERM;
 	}
 
+	memset(pccb->pdata, 0, 16);
+
 	cap = ata_id_n_sectors(uc_priv->ataid[pccb->target]);
 	cap = cpu_to_be64(cap);
 	memcpy(pccb->pdata, &cap, sizeof(cap));
 
-	block_size = cpu_to_be64((u64)512);
-	memcpy(&pccb->pdata[8], &block_size, 8);
+	block_size = cpu_to_be32((u32)512);
+	memcpy(&pccb->pdata[8], &block_size, 4);
 
 	return 0;
 }
diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
index 9b22eb6968e..fe453ae42a1 100644
--- a/drivers/scsi/scsi.c
+++ b/drivers/scsi/scsi.c
@@ -404,6 +404,7 @@ static int scsi_read_capacity(struct udevice *dev, struct scsi_cmd *pccb,
 	memset(pccb->cmd, '\0', sizeof(pccb->cmd));
 	pccb->cmd[0] = SCSI_RD_CAPAC16;
 	pccb->cmd[1] = 0x10;
+	pccb->cmd[13] = 16;	/* allocation length */
 	pccb->cmdlen = 16;
 	pccb->msgout[0] = SCSI_IDENTIFY; /* NOT USED */
 
@@ -422,14 +423,10 @@ static int scsi_read_capacity(struct udevice *dev, struct scsi_cmd *pccb,
 		    ((uint64_t)pccb->pdata[7]);
 	*capacity += 1;
 
-	*blksz = ((uint64_t)pccb->pdata[8]  << 56) |
-		 ((uint64_t)pccb->pdata[9]  << 48) |
-		 ((uint64_t)pccb->pdata[10] << 40) |
-		 ((uint64_t)pccb->pdata[11] << 32) |
-		 ((uint64_t)pccb->pdata[12] << 24) |
-		 ((uint64_t)pccb->pdata[13] << 16) |
-		 ((uint64_t)pccb->pdata[14] << 8)  |
-		 ((uint64_t)pccb->pdata[15]);
+	*blksz = ((unsigned long)pccb->pdata[8]  << 24) |
+		 ((unsigned long)pccb->pdata[9]  << 16) |
+		 ((unsigned long)pccb->pdata[10] << 8)  |
+		 ((unsigned long)pccb->pdata[11]);
 
 	return 0;
 }

-- 
2.53.0


