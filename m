Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7474E606A682
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iTRuk6NY;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ffQuwoA4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7FC05810D1;
	Wed,  9 Dec 2026 02:17:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eS4ez1EkSnoA; Wed,  9 Dec 2026 02:17:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 162A6810B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782663;
	b=LgdDbOt2aUeO2kXTAc0aGWROhavw1aw3dqqEUBoWLtpeXqF5Cq9EPypgMnNHJ/0Ig5I6
	 cAlshIDupp0dmrIRR/kOI90Qj2wBZjHSmEbl1utNMWmoU+h6mZLgthaQtKl9mrvOSVhkD
	 gzn9s0M6n29vkPwCAJ1JOXVVvaTHETPSrOrcL2w3vVbrLkdlc9EiCftbO7gTIs19tAxM9
	 0j9orx0iRqeh4QOJznG7doQDZ3DUmu99MNBo8mi/qtqQfV1phdnnGB9tAw9TluVvDHiGH
	 C16MjqreXXd9s/N0xYVZBuAab1pfUeglOo5k3DG5r/773FwyENVYVIG4cXYJcHjsPIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=iMJ6BfcxdK2J1EAG0xsDpBLyE+HfjJZDXyHsOGkJG5s=;
	b=c6cUx28tcEJFL2poS7bkfevwX2AQT/1XjUdVH1d3gBLFK17yOifs3dxbILphCQSwUSpD
	 JrMZTSsmxcOrETT8dZjedBWT0TTFqO+LKf1hNPzdqjrTd4a0KGMINgq8W3z5kGbVe7zGb
	 Hh5mb2GtJTTDUkOwHBkv3Es0KpLuAjKwtp3ekrH1/239uj+2c6A/E/yr8sqE1vsuXZVK/
	 1d+Da512/f1bIcLMzMIYew5fdIQauF46AXW++QM/yZNg+gfbnkTl/f5afdyO98YXVRtPo
	 8yx6HaSXboOVdyomrg6s2EMFreITINu7S53maNAay5/B1ZoQ9oj2zNxwcZxwOwTrvdw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782663;
	bh=iMJ6BfcxdK2J1EAG0xsDpBLyE+HfjJZDXyHsOGkJG5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iTRuk6NYEq3rUO6ukVj2Ydp4Hw64Tn7e6YrQBDyqzywMuXjPTNuh2aWBW9XYgXaeY
	 7zaJXg3v0KaR2TNfm3NTkhPbuIudSjGFxlc+G8tnIl916e99qfh0vz952kOQmw3SNx
	 Y7BNE+EeneSrfxywkQEe9MELRjbyyLXXn4e7avO431+AngUDqFoDeiEguUAZYG1gts
	 xA4LCMvBWWtNJW8PLrTvH68rMHG2CX3yo7Ngv/033xxJ9aNSJ70RRpnz4kDBnmiZQm
	 d1vKHuknoB3isNacxMVGAMWe2JU3x+8gqhXn1xVho/NWPdw3Xqpx2wnl5c4n09L9lM
	 V47uecBaaVBtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 162A6810B5;
	Wed,  9 Dec 2026 02:17:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E7270317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CC993606CA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nays6yNdwBub for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:03:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CFF5B60698
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::7d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::7d; helo=mta1.migadu.com;
 envelope-from=peng.fan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=ffQuwoA4
Received: from mta1.migadu.com (out-125.mta1.migadu.com
 [IPv6:2001:41d0:203:375::7d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CFF5B60698
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:26 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=A+CeWmyjD+vgPzDXlADg4eds8A8NQN7sPvTrdSDVHFw=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796742204; v=1; x=1797347004;
 b=ffQuwoA4N6ku5iuT8WZ0sY0vMsGsJ7+TPYp+sGb9h4Kdoj0OQ0rv+cYr6YdVJD5dmDEpwN1e
 VBKKmFtrTCn9EpBk2gjEm6OzWnSri9PECtuVmXHm+YNRldzaBpkUKuZJcubz76t21zt74ijkOVS
 icFkIw02oh+wgLK+ZSUMKfLA=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 1131c8e67f62fb53;
 Tue, 08 Dec 2026 15:02:21 +0000
X-Mizu-Trace-ID: 1131c8e67f62fb53
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Tue, 08 Dec 2026 23:01:52 +0800
Subject: [PATCH 3/5] nvme: free identify buffers with cleanup helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-cleanup-api-v1-3-564d6afd34d8@nxp.com>
References: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
In-Reply-To: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Bin Meng <bmeng.cn@gmail.com>, 
 Torsten Duwe <duwe@suse.de>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:34 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Fan <peng.fan@nxp.com>

Use the scope-based cleanup helpers to release the identify buffers in
nvme_get_info_from_identify(), nvme_blk_probe() and nvme_print_info().
This removes the free() calls duplicated on the success and error paths
and gets rid of the remaining gotos in nvme_print_info().

The buffers are allocated with memalign() and released with free(), so
use the newly added __free(free) guard.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/nvme/nvme.c      | 20 ++++++--------------
 drivers/nvme/nvme.h      |  1 +
 drivers/nvme/nvme_show.c | 34 ++++++++++++----------------------
 3 files changed, 19 insertions(+), 36 deletions(-)

diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
index c815a967137..bd359aab509 100644
--- a/drivers/nvme/nvme.c
+++ b/drivers/nvme/nvme.c
@@ -618,19 +618,15 @@ static int nvme_setup_io_queues(struct nvme_dev *dev)
 
 static int nvme_get_info_from_identify(struct nvme_dev *dev)
 {
-	struct nvme_id_ctrl *ctrl;
-	int ret;
+	struct nvme_id_ctrl *ctrl __free(free) =
+		memalign(dev->page_size, sizeof(struct nvme_id_ctrl));
 	int shift = NVME_CAP_MPSMIN(dev->cap) + 12;
 
-	ctrl = memalign(dev->page_size, sizeof(struct nvme_id_ctrl));
 	if (!ctrl)
 		return -ENOMEM;
 
-	ret = nvme_identify(dev, 0, 1, (dma_addr_t)(long)ctrl);
-	if (ret) {
-		free(ctrl);
+	if (nvme_identify(dev, 0, 1, (dma_addr_t)(long)ctrl))
 		return -EIO;
-	}
 
 	dev->nn = le32_to_cpu(ctrl->nn);
 	dev->vwc = ctrl->vwc;
@@ -661,7 +657,6 @@ static int nvme_get_info_from_identify(struct nvme_dev *dev)
 		dev->max_transfer_shift = 20;
 	}
 
-	free(ctrl);
 	return 0;
 }
 
@@ -706,20 +701,18 @@ static int nvme_blk_probe(struct udevice *udev)
 	struct nvme_dev *ndev = dev_get_priv(udev->parent);
 	struct blk_desc *desc = dev_get_uclass_plat(udev);
 	struct nvme_ns *ns = dev_get_priv(udev);
+	struct nvme_id_ns *id __free(free) =
+		memalign(ndev->page_size, sizeof(struct nvme_id_ns));
 	u8 flbas;
-	struct nvme_id_ns *id;
 
-	id = memalign(ndev->page_size, sizeof(struct nvme_id_ns));
 	if (!id)
 		return -ENOMEM;
 
 	ns->dev = ndev;
 	/* extract the namespace id from the block device name */
 	ns->ns_id = trailing_strtol(udev->name);
-	if (nvme_identify(ndev, ns->ns_id, 0, (dma_addr_t)(long)id)) {
-		free(id);
+	if (nvme_identify(ndev, ns->ns_id, 0, (dma_addr_t)(long)id))
 		return -EIO;
-	}
 
 	memcpy(&ns->eui64, &id->eui64, sizeof(id->eui64));
 	flbas = id->flbas & NVME_NS_FLBAS_LBA_MASK;
@@ -735,7 +728,6 @@ static int nvme_blk_probe(struct udevice *udev)
 	memcpy(desc->product, ndev->serial, sizeof(ndev->serial));
 	memcpy(desc->revision, ndev->firmware_rev, sizeof(ndev->firmware_rev));
 
-	free(id);
 	return 0;
 }
 
diff --git a/drivers/nvme/nvme.h b/drivers/nvme/nvme.h
index 7c6ed4d9b55..50bcdd5d796 100644
--- a/drivers/nvme/nvme.h
+++ b/drivers/nvme/nvme.h
@@ -8,6 +8,7 @@
 #define __DRIVER_NVME_H__
 
 #include <asm/io.h>
+#include <linux/cleanup_mem.h>
 
 struct nvme_id_power_state {
 	__le16			max_power;	/* centiwatts */
diff --git a/drivers/nvme/nvme_show.c b/drivers/nvme/nvme_show.c
index b06cb5c6d51..f9af41697a6 100644
--- a/drivers/nvme/nvme_show.c
+++ b/drivers/nvme/nvme_show.c
@@ -105,41 +105,31 @@ int nvme_print_info(struct udevice *udev)
 {
 	struct nvme_ns *ns = dev_get_priv(udev);
 	struct nvme_dev *dev = ns->dev;
-	struct nvme_id_ctrl *ctrl;
-	struct nvme_id_ns *id;
-	int ret = 0;
+	struct nvme_id_ctrl *ctrl __free(free) =
+		memalign(dev->page_size, sizeof(struct nvme_id_ctrl));
 
-	ctrl = memalign(dev->page_size, sizeof(struct nvme_id_ctrl));
 	if (!ctrl)
 		return -ENOMEM;
 
-	if (nvme_identify(dev, 0, 1, (dma_addr_t)(long)ctrl)) {
-		ret = -EIO;
-		goto free_ctrl;
-	}
+	if (nvme_identify(dev, 0, 1, (dma_addr_t)(long)ctrl))
+		return -EIO;
 
 	print_optional_admin_cmd(le16_to_cpu(ctrl->oacs), ns->devnum);
 	print_optional_nvm_cmd(le16_to_cpu(ctrl->oncs), ns->devnum);
 	print_format_nvme_attributes(ctrl->fna, ns->devnum);
 
-	id = memalign(dev->page_size, sizeof(struct nvme_id_ns));
-	if (!id) {
-		ret = -ENOMEM;
-		goto free_ctrl;
-	}
+	struct nvme_id_ns *id __free(free) =
+		memalign(dev->page_size, sizeof(struct nvme_id_ns));
 
-	if (nvme_identify(dev, ns->ns_id, 0, (dma_addr_t)(long)id)) {
-		ret = -EIO;
-		goto free_id;
-	}
+	if (!id)
+		return -ENOMEM;
+
+	if (nvme_identify(dev, ns->ns_id, 0, (dma_addr_t)(long)id))
+		return -EIO;
 
 	print_formats(id, ns);
 	print_data_protect_cap(id->dpc, ns->devnum);
 	print_metadata_cap(id->mc, ns->devnum);
 
-free_id:
-	free(id);
-free_ctrl:
-	free(ctrl);
-	return ret;
+	return 0;
 }

-- 
2.56.0

