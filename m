Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A7D606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bd+ABlHU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPyiYHmN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E04FD80FA4;
	Tue,  1 Dec 2026 13:15:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1pK5Bm9avsDO; Tue,  1 Dec 2026 13:15:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA2A180F34
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130916;
	b=BWAq6r2pgjrwNFwUFObk3CDeNsmIx0zMJMwt5nNpGsh/LCn+FplFFl6rDuJOszcZHg2m
	 LtjgGVwlYh7vE3wSnMH+P7bIRaPX1HbnePlMTMDfvhWfNFS5qvAs5ACVAu72ssgwX2K6i
	 mlyfu2oL4WxeWxJXdqVABfWiwkJbVdyRX1QoWS1Ijd+5OUjflI4uVQwaBS1KvybT7aHP7
	 a91fsBsx33B4Xeb0vGCvpLWzp4owN9r3CUWrLW3/Z5IOIoMIhjUqPMtF1Mtasy0WuAjww
	 e3vZnp5JCiBnBO7L9993FMwzawgORSz9ebiKKSKZ5PIYqd3g+Tr2xYtl2aDm5aFpNww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=J3AClzPEVPG8oSEh37WnMbssvm0HhghwcnnfQsPeEb0=;
	b=kjOMn9EyLS2IYHyb3bwnegHvkJBYNz8XcxycUMnfMO8n0XWCwEFePwsx+ClI6A3U8YF0
	 YU1XRSXXxewISo3kRIcdVBDuBhMyu/Mv5LH3znoTVwbeABPWJMPuiorMVA0lhq5zAGtwb
	 f+90lcqdaDGwuGbLUBSqxfUQb6drayELEG6/jIj/KqpFxCUQDWGIAddsPTChbiMP/rw2f
	 MBJxMme8I77IoJGy0TEmgm8gjNDkmHfX7RB+gv2vzHzK+UZBR3kIpzMUvL7dCoV17b8iX
	 YJk4mlYw7qGXmkWSuEdTtNxmj4ExvaSCIAbNkW1hiSOTP3Z2Vkadfv2b1EsKeIi3hQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796130916;
	bh=J3AClzPEVPG8oSEh37WnMbssvm0HhghwcnnfQsPeEb0=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=bd+ABlHUdFwbolKiMG8Xq28hJ0S6gyn47KNyRKxlEUZ6q5+yKsvEkJ/1Uhsu4Fh6H
	 mp47uxM8n7DeywgCQtz5t26W5AjT4UtJUbLvaAoxQZQaIK5MFHimtDzmLcdR0TnKBJ
	 6G2wxhJvaUAP4VOOF+XftE1h6ApH1/EWz7tZvq0NKsjDYQ7cbEJeESLG5it1s/meyc
	 K0aiXzeqohQOwZdjSOQbQiVzwW074kjroELzkeyFLHHUybL3PxN6EXYS3+oI1vqpvq
	 GdjcGRAgv2WHzYVgrhmGnHC7bRcKklqH2NfGPowPDUwV4H485s3b+Dk9+8RuJ+7lX+
	 pztRezuU6rJWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA2A180F34;
	Tue,  1 Dec 2026 13:15:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 22C0A49E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:37:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 10C94406A3
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:37:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kVztVM5bj_mR for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 10:37:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 275EB40697
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+ben.lang.hexdev.de@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GPyiYHmN
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 275EB40697
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:37:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 34A9C40411;
 Tue,  1 Dec 2026 10:37:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AAA311F00893;
 Tue,  1 Dec 2026 10:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796121475;
 bh=J3AClzPEVPG8oSEh37WnMbssvm0HhghwcnnfQsPeEb0=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=GPyiYHmNcSRKoHpsCr4jzzgV+3OMQM1MnrYIvkxWdDz/t64Toa8DuxqD1c4YDBcgU
 mURLk9IHI7Z5sB5LXyyMoujI+662qbXbA2aP6mPVgVERALBg0WoX4sqNePsQBrEEZr
 IYhxV9BU5TNyzvCXndnTMwYXEbLiS3rpeiOlkwkMDE/mFg7vWW4uQJPpHAByl7repz
 Vdv/sSWqA2IYvX1zWid/D+EEikMT1aHWzCJOeCDCxv01UK1fAvyYZu4lNfqYMZIckB
 LfbIMP9HC3UI068iB0A3yfJVOI6mI4nMQjZLYnpQLiv6ybEQRIqCFYkejLAUjsqaWj
 CcLMwYkbMzEgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0C9FD4ED02;
 Tue,  1 Dec 2026 10:37:52 +0000 (UTC)
From: Benedikt Lang via B4 Relay <devnull+ben.lang.hexdev.de@kernel.org>
Date: Tue, 01 Dec 2026 11:36:50 +0100
Subject: [PATCH] ahci: handle non-contiguous implemented ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-ahci-sparse-ports-v1-1-7d0a17412b57@hexdev.de>
X-B4-Tracking: v=1; b=H4sIAEGjDmsC/x3MQQqEMAxG4atI1gZaK4N6FXHR0d8xGy2JiFC8u
 2WW3+K9TAYVGA1VJsUlJsde4OuK5i3uP7AsxdS45uO96zlus7ClqAZOh57GLiB0Ad8VLah0SbH
 K/X+O0/O8VzUVPmMAAAA=
X-Change-ID: 20261109-ahci-sparse-ports-03e383ebfe4e
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Benedikt Lang <ben.lang@hexdev.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796121471; l=2475;
 i=ben.lang@hexdev.de; s=20261109; h=from:subject:message-id;
 bh=fDFwkER0glge4ZV2QCIvDPbI/595zwY3FFWwHX2Z2BY=;
 b=McrI9CR07NeXIumed9KcZXZd36rABkJaGNJZsLHb1PckxzjesGkFTRYjRlmL4YRb+6KFl9HkP
 Qp50DAw1wdOAWKVSF9fXTst6DwibXi8ilDM9bI68LcSQni2dD2reNEa
X-Developer-Key: i=ben.lang@hexdev.de; a=ed25519;
 pk=sAI976wufcXuKRxDqEBSDhIgiAKwJ4x5Pf2lD8gOoQg=
X-Endpoint-Received: by B4 Relay for ben.lang@hexdev.de/20261109 with
 auth_id=1459
X-Original-From: Benedikt Lang <ben.lang@hexdev.de>
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 01 Dec 2026 13:15:07 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: ben.lang@hexdev.de
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Benedikt Lang <ben.lang@hexdev.de>

An implemented port can be skipped during SCSI scanning if its
physical port index is outside the range derived from CAP.NP.

This issue was found on a device where only SATA port 1 is
implemented, with an SSD containing the operating system
connected to it. CAP.NP reports 0, which means one supported
port. The existing loop only checks port 0 and misses port 1.

This patch uses fls(port_map) to include the highest implemented
port index in the initialization and scan range. The range is
determined using the larger value of CAP.NP + 1 and fls(port_map).

Tested on hardware with non-contiguous SATA ports, where ports
0 and 2 are not implemented and only port 1 is implemented.
With this change, U-Boot successfully detects the SSD on port 1
during SCSI scanning.

Build-tested with mainline U-Boot using qemu_arm64_defconfig.

The Linux kernel AHCI platform driver uses a similar approach
to determine the port range. See ahci_platform_init_host() in
drivers/ata/libahci_platform.c.

Signed-off-by: Benedikt Lang <ben.lang@hexdev.de>
---
 drivers/ata/ahci.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/ahci.c b/drivers/ata/ahci.c
index 38e953ee79cef8773de82bd88199d297a3a133a5..4de13fd7a47bf3726278a68fb7aac3ca852489fc 100644
--- a/drivers/ata/ahci.c
+++ b/drivers/ata/ahci.c
@@ -188,7 +188,14 @@ static int ahci_host_init(struct ahci_uc_priv *uc_priv)
 	uc_priv->cap = readl(mmio + HOST_CAP);
 	uc_priv->port_map = readl(mmio + HOST_PORTS_IMPL);
 	port_map = uc_priv->port_map;
-	uc_priv->n_ports = (uc_priv->cap & 0x1f) + 1;
+
+	/*
+	 * CAP.NP reports the number of supported ports, while PI may contain
+	 * non-contiguous physical port numbers. Account for the highest
+	 * implemented port when determining the initialization and scan range.
+	 */
+	uc_priv->n_ports = max_t(unsigned int, (uc_priv->cap & 0x1f) + 1,
+				 fls(port_map));
 
 	debug("cap 0x%x  port_map 0x%x  n_ports %d\n",
 	      uc_priv->cap, uc_priv->port_map, uc_priv->n_ports);

---
base-commit: ece349ade2973e220f524ce59e59711cc919263f
change-id: 20261109-ahci-sparse-ports-03e383ebfe4e

Best regards,
-- 
Benedikt Lang
﻿hexDEV GmbH

ben.lang@hexdev.de
https://hexdev.de

Sitz der Gesellschaft:  Stuttgart
Registergericht: Amtsgericht Stuttgart, HRB 777539
Anschrift: Sautterweg 20, 70565 Stuttgart
Geschäftsführer: Christoph Fritz, Konstantin Hristozov
USt-IdNr.: DE340452004


