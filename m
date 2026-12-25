Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FD2606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 15:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JXHE9GTp;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jVAojG1G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7D8B40A38;
	Fri, 25 Dec 2026 15:32:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jK17Jbpt1I1A; Fri, 25 Dec 2026 15:32:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 71D12406CB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798212777;
	b=Hv83+kiOP2MgF0qOhkqHXvALTdNtO7PP9nqU4pEAZlS1GgwihWs8s5p25rBAbTcz42oa
	 SBaScvrOZQbnFs3zuog/y4DyR8VCP76kMzVIvnJXh1NCScyDOm5YWnWijiXWYS1KTQ54v
	 OyaOdJTtO3D8Pc3jrfIyKX1r9Ie4xXW7ZLBgdFESX0+W9/jSr39g+L6Ag5pIu0Ra7vgOZ
	 lpykkTcyPopk4OE5IewXEMFAdmBX8qg/xNGcYXlj/Aaq+NgOS11iFx1VcDmINqw1G6wI+
	 d4r/wIAlKv8HfJgAwccEwkqKpUYmq53Cv9Pe3fYza62rLkok4zPYmoyY8XA0zLtyi5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798212777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Uare5/3h2Px4Ch7dUFraWM/ZOAYOREl3FsYpWnL+6SE=;
	b=YmsZOjWrWP6czpzbQ4Me4hVFKJugCfd1goHYMOGcHYUZnkxjhXvRwO2cOiA8hcuD4y4Q
	 4GsIQqyf24q8qIfRLEtBdwC+vqFiI9erCqvwts/X3qZ2dC/kB9S8KSx4HGI6B63kcPBqs
	 LHOXA/bxD+so1XLXdxvfaJOBzrnJlQf2IUdO4fGBqZ2DG+338gv+wXpQTKNMHSTx4xdJQ
	 nrCiBYmBBZARiKQnoH0NJVkzd4m58msxcoX/oz+ojwyn6h8nW/2icX37IgUHTKim88ce/
	 9KwkL2NtecxJWefqc7asRBYba1yUsjJqrWQI2D1noACQOWEvwYOiZU9qQE6JsnM3XQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=cyyself.name;
	spf=fail smtp.mailfrom=cyyself.name;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jVAojG1G;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798212777;
	bh=Uare5/3h2Px4Ch7dUFraWM/ZOAYOREl3FsYpWnL+6SE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JXHE9GTpxBjA10a/iWeqPx9fZ9ySw7PP8qWHM6HVpF/trvybQ62bTvZME3KDrF8Gb
	 IurcVQrPPoLwEcyJkR71IpdVYa+pkDeMERyWXk2gdz5DovezdMFRbkKLU97HA0Pyge
	 vwDamDSsAb9E9LgtMh+PJdZJ6sNKswijvPlfWjcpE6twT1BA2MqowI7hZA7hpl5CUk
	 f3Z6CX0vW9LQmVD69wLo7wcvdvfJ29WlH/pt83lH25KVx5pXDxGyj5S4wN2N9tS7Ot
	 n3CexQu8g0Gr0CAOkrd5gbhdBj6d/hGr6mX6zp7QqxP5SWqtqDf65/b6aq16tfpg1p
	 g1f6jZuVPAD1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71D12406CB;
	Fri, 25 Dec 2026 15:32:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 70DCD345
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 15:09:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 56AF940689
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 15:09:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jM6uhhkRJJyf for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 15:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9B29940680
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=cyy@cyyself.name; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=cyyself.name
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=cyyself.name
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256
 header.s=s201512 header.b=jVAojG1G
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9B29940680
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 15:09:36 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 5A63882FC7; Fri, 25 Dec 2026 16:09:33 +0100 (CET)
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com
 [203.205.221.233])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id DFBD38056B
 for <u-boot@lists.denx.de>; Fri, 25 Dec 2026 16:09:23 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=none (p=none dis=none) header.from=cyyself.name
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=cyy@cyyself.name
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798211358; bh=Uare5/3h2Px4Ch7dUFraWM/ZOAYOREl3FsYpWnL+6SE=;
 h=From:To:Cc:Subject:Date;
 b=jVAojG1GHyVXs/i0FDY9rxoGE7wO+KkBlbg6bSFoKv5hKA7lvhILI1mRF5CfxBv86
 2nCjSlos4Oe5+ZnNhhaqRAb8eD+fDSu55S5FQjM3nxiYXe/UUXYKrvMh8RTE+MEzp9
 /SCz/Y7TCNKUeLaWvtWeOzadyzfY+AgEC35Av9dc=
Received: from macmini-10G.lan ([240e:379:22f0:e000:265e:beff:fe6a:4da1])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 24DA3645; Fri, 25 Dec 2026 23:09:13 +0800
X-QQ-mid: xmsmtpt1798211353tb0f4z10n
Message-ID: <tencent_4C460863A3375FAC208336ADE33C6E63CC06@qq.com>
X-QQ-XMAILINFO: MzNwb/pqyJTkKbxK5l5GQ6sNziV+hllurWWS2fT8miqfLxK/ztm3yCFU76GvvV
 qfuS2dmICpzBDQkNBJsUOxRABOK2PZhmOqS5VNtssnJNXQvo6uKChJ7kGGfi/24xC7T8Oq9YQKB0
 vQYHtDVVvewhhnGRTsl+glDNe/xBSLXGAyfTCV6SdH0nHBCgf386tRf90k69VygsTvZQlE87HbR9
 3mwM0Bb5E3w1ISGqy9TE+F5CwlvwyH4vpHHU5cz8HV+8pYB4Y7hdmYBQ0yzcDR9fVpCIUoUsRQs4
 fATJBnYuj5SWIbwd4bybull+3zhiUA4bqwFiErmI+Rn110DWDSjqQN/4x9dMjuUgPYz5ZdZdIauT
 UyrFWv66NPrtpqAVdWk5/WEkWRHcU+heo5ncAv62okluvu6QOhyh/JpPZFKrS3x0L2bkQnrXAz09
 AEP8dY2x5MJaKMmJ8QUNFbhdUcaGdyIpMpCRJ19Lpj2Umv62SxoVDQqiSjMgG449eigh8fdM9vkX
 ouLDIBQkg6YMdnCjexzpOtnJkkhvavm4Qr6TyDEQSJ9MBmgqLeoIYefMasRVhxBro5rmcv4qHjlh
 vcgQuQUgeCSD/ySbl6x1jckxXdzLmWqbGRrE3XcXR2rY0g74JPVvYjxO7GxGLLrlyOld6EMZoHMk
 aVCsPDFWb9H3WzgaZVuku69l8AfhuToYDBgXf4lIp8T+lmlHlpDOVvpMjRAfCoPoj4zqsqYGk2Vy
 H/YH6lcmlbc1oT1T5G3Um00WCnfAxUWz2r6qguW+O7KhF8QZG5scFJ5ZWpB966S3vZI0zqCr21ig
 j2h/Q1ggB8rN5Ey3eJgonMwWMyABWyy+k9OcLAQqVkxJhqMJUNjpHefFFfDICTqghAJFpHA6gKjn
 2q5PwQV7XId8/oThqBONH/x0t5EIRfXFv83fvVgB+WZsnVB/1615PC1O83NA3+/nJH+veqkcKyeT
 2LdC3yexSjkMpXEdaT/nnqWWZSQKF70Qq5O3s2MOI8eqVEBnAuXq0btgALbV5cgmWcSNOXzU733h
 gdLzsbYEUf/OVLgc4bWG32fHH/y5VjP2r563rsHR7sruMoe/z7Id9zJBmdm1k=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yangyu Chen <cyy@cyyself.name>
To: Tom Rini <trini@konsulko.com>,
	Mark Kettenis <kettenis@openbsd.org>
Cc: Peng Fan <peng.fan@nxp.com>, Simon Glass <sjg@chromium.org>,
 Janne Grunau <j@jannau.net>, u-boot@lists.denx.de,
 Yangyu Chen <cyy@cyyself.name>
Subject: [PATCH] iommu: Handle PCI devices without a device tree node
Date: Fri, 25 Dec 2026 10:09:08 -0500
X-OQ-MSGID: <20261225150908.4610-1-cyy@cyyself.name>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Fri, 25 Dec 2026 15:32:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI devices discovered through bus enumeration do not necessarily have a
device tree node. Their IOMMU configuration may instead be provided by
the iommu-map property of an ancestor PCI host bridge.

dev_iommu_enable() currently returns early when !dev_has_ofnode(dev),
preventing the existing PCI IOMMU fallback from running. Treat the
absence of a device tree node like the absence of an iommus property so
the existing PCI fallback handles both cases uniformly.

Also guard dev_read_size() in dev_pci_iommu_enable() with
dev_has_ofnode(parent) and initialize len to -ENOENT: when walking up
through PCI bridges that lack device tree nodes, calling dev_read_size()
without checking dev_has_ofnode(parent) would re-introduce the
fdt_check_node_offset_() panic fixed by efc9be77d851 in SPL
(SPL_OF_LIBFDT_ASSUME_MASK=0xFF).

This fixes initialization of the Fresco Logic FL1100 USB-A xHCI
controller (0000:02:00.0) on the Apple Mac mini (M1, j274), where the
corresponding DART (pcie0_dart_1) is otherwise not enabled and xHCI
commands time out with "XHCI timeout on event type 33".

Fixes: efc9be77d851 ("iommu: Validate device tree node in dev_iommu_enable")
Signed-off-by: Yangyu Chen <cyy@cyyself.name>
---
 drivers/iommu/iommu-uclass.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/iommu-uclass.c b/drivers/iommu/iommu-uclass.c
index 31b40e57..6294d4f3 100644
--- a/drivers/iommu/iommu-uclass.c
+++ b/drivers/iommu/iommu-uclass.c
@@ -20,12 +20,14 @@ static int dev_pci_iommu_enable(struct udevice *dev)
 	struct udevice *dev_iommu;
 	u32 *iommu_map;
 	u32 iommu_map_mask, length, phandle, rid, rid_base;
-	int i, count, len, ret;
+	int i, count, len = -ENOENT, ret;
 
 	while (parent) {
-		len = dev_read_size(parent, "iommu-map");
-		if (len > 0)
-			break;
+		if (dev_has_ofnode(parent)) {
+			len = dev_read_size(parent, "iommu-map");
+			if (len > 0)
+				break;
+		}
 		parent = parent->parent;
 	}
 
@@ -77,13 +79,11 @@ int dev_iommu_enable(struct udevice *dev)
 	struct ofnode_phandle_args args;
 	struct udevice *dev_iommu;
 	const struct iommu_ops *ops;
-	int i, count, ret = 0;
-
-	if (!dev_has_ofnode(dev))
-		return 0;
+	int i, count = -ENOENT, ret = 0;
 
-	count = dev_count_phandle_with_args(dev, "iommus",
-					    "#iommu-cells", 0);
+	if (dev_has_ofnode(dev))
+		count = dev_count_phandle_with_args(dev, "iommus",
+						    "#iommu-cells", 0);
 	for (i = 0; i < count; i++) {
 		ret = dev_read_phandle_with_args(dev, "iommus",
 						 "#iommu-cells", 0, i, &args);
-- 
2.98.0


