Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E0F606A320
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0b8cMtdW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pn+YkpGO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4186880835;
	Wed,  9 Dec 2026 02:17:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CcyHNb6EqTWG; Wed,  9 Dec 2026 02:17:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6CF158110B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782667;
	b=GEzU49Z1Eh4o6qqInh5KLXwssy3lDjrqUYXYuTqvLK9IddEYcrHnOF4AJQTJTl4pQ9Ye
	 KPm0m0PvWqi8XF78y1Art1E5weFzhUEwaL2LSrUike70uiaHO4CBzh5fC4wKm1MVKPNaN
	 mbRsOIUttYd4ftUMzyeA4ystKRSbVe1pg58wzeVml7fqeUHERpPhtP3sdqqTaFvF5w7o3
	 cSHlLwZE/mhKXmnlaMXroj/pOk1atnVIdvv3Q1V0AKYp+Ldo3yXqv/VozBhSrycb56Eok
	 7i3hNMrCGqcUMdDiEckx4DPJ7tL7uDMEJAxZEHCTzG6d4cR9y+o96nFS/pojyOWe8RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782667;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2DZgzaS9hLpSWha54m6R9gSZ+NxZhryNqUUlFBzh9qc=;
	b=GjTzFoTfvEZnluQRsk6j6DEDl4gt/TE7VX4zHkaW9kAKez5v7pyN7swfDA3tKFdzD50N
	 Er8SDsa089RLb97dCgbk6xRv/FkRHYQIDkIPKOYRg0I60vBbVP39Ebtz6CgtbNKEVFBmn
	 DwTZ8IPR51/ARANhWYqUOKnCo+uXqnyAHBZgFylYM/kGT7mT03IwJ/I+dnarzNXOfEzl4
	 FLxZH8BA1lwd/E20/IcY6C+hx24qX+YrwZKMiuXTh6RgCc0KNPLWIk9F3sG/QV1G1YtPV
	 eN0rYsWdYajc2XAyPQL02rQ7Fed6XPS72lPYMkZT1tUb8aMZwR39aiG1OcqkKJIQSIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782667;
	bh=2DZgzaS9hLpSWha54m6R9gSZ+NxZhryNqUUlFBzh9qc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0b8cMtdWeCNvlUITmJqPjSunH/TiZkLpGuQaW7bPCBfXuO2Fm6lS2m3gHVRyOCLNY
	 7u871mJDbbjXRy6uqLjeTJzZVpKqklfUuFjxlxnGU5tqDhZWDkdQtnqt9Rdyn1oSRF
	 oPAtXUzhOUjBp5w+vVHAj1gw691RN3GnOgjDk+z/CB1WW5k5UXe/9Ox54StOOd62Aw
	 uuCl6SMIVoJY4Gm3R2/4TR8uumAmtnDF+HGHNYLIKC4q/mwmBSQjMZ2cOnhxLOKKCq
	 jzUlPvDyAWGpXKBWy1oxZEzn05u6BxEG2yp0CSVQFGYGSj8pkpX373K1FOI/aGa5Bg
	 xbZEJvEUFdqKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CF158110B;
	Wed,  9 Dec 2026 02:17:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F3AB91C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E4A4E606D4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q0LrJdkk7lxh for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:03:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D22D660698
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::83"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::83; helo=mta1.migadu.com;
 envelope-from=peng.fan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=Pn+YkpGO
Received: from mta1.migadu.com (out-131.mta1.migadu.com
 [IPv6:2001:41d0:203:375::83])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D22D660698
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:34 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=jwuE67DqokWt8/4WurAI/JzQUD1IVktDhp8Rz7tGiaY=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796742212; v=1; x=1797347012;
 b=Pn+YkpGOCwO0mSR8d7AROZMmiT+Twj7+X8ziEiq26jM2F0Fi+RGcSNFl5GZsWCzcz8yXwuOh
 q3LyIuygguDnUxp+hsd+m3O4j2k9YG2NrWjA2mi24aL+ROt+bCigwq5QJOnrIehQPLfpcvG23dP
 Ap8N3ZPHlEAcYGrju6vLjcVI=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 97c756b0d88dcf7a;
 Tue, 08 Dec 2026 15:02:29 +0000
X-Mizu-Trace-ID: 97c756b0d88dcf7a
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Tue, 08 Dec 2026 23:01:54 +0800
Subject: [PATCH 5/5] nvme: simplify nvme_init() error paths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-cleanup-api-v1-5-564d6afd34d8@nxp.com>
References: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
In-Reply-To: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Bin Meng <bmeng.cn@gmail.com>, 
 Torsten Duwe <duwe@suse.de>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:35 +0000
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Fan <peng.fan@nxp.com>

Manage the controller resources with a scope-based cleanup helper
instead of the free_id, free_queue and free_nvme labels. The helper
frees all queues, the PRP pool and the queue array, and clears the
device fields so that a failed probe leaves no dangling state.

This also fixes leaks on the error paths: the queues allocated by
nvme_configure_admin_queue() and nvme_setup_io_queues(), as well as
the PRP pool, were not freed. The prp_pool allocation failure path
also left dev->queues allocated.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/nvme/nvme.c | 99 ++++++++++++++++++++++++++---------------------------
 1 file changed, 49 insertions(+), 50 deletions(-)

diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
index 18a417649f6..c217bac7ad7 100644
--- a/drivers/nvme/nvme.c
+++ b/drivers/nvme/nvme.c
@@ -817,75 +817,83 @@ U_BOOT_DRIVER(nvme_blk) = {
 	.priv_auto	= sizeof(struct nvme_ns),
 };
 
+static void nvme_dev_cleanup(struct nvme_dev *dev)
+{
+	if (!dev)
+		return;
+
+	nvme_free_queues(dev, 0);
+	free(dev->prp_pool);
+	dev->prp_pool = NULL;
+	free(dev->queues);
+	dev->queues = NULL;
+	dev->online_queues = 0;
+}
+
+DEFINE_FREE(nvme_dev_cleanup, struct nvme_dev *, nvme_dev_cleanup(_T))
+
 int nvme_init(struct udevice *udev)
 {
-	struct nvme_dev *ndev = dev_get_priv(udev);
-	struct nvme_id_ns *id;
+	struct nvme_dev *dev __free(nvme_dev_cleanup) = dev_get_priv(udev);
 	int ret;
 
-	ndev->udev = udev;
-	INIT_LIST_HEAD(&ndev->namespaces);
-	if (readl(&ndev->bar->csts) == -1) {
-		ret = -EBUSY;
+	dev->udev = udev;
+	INIT_LIST_HEAD(&dev->namespaces);
+	if (readl(&dev->bar->csts) == -1) {
 		printf("Error: %s: Controller not ready!\n", udev->name);
-		goto free_nvme;
+		return -EBUSY;
 	}
 
-	ndev->queues = malloc(NVME_Q_NUM * sizeof(struct nvme_queue *));
-	if (!ndev->queues) {
-		ret = -ENOMEM;
+	dev->queues = malloc(NVME_Q_NUM * sizeof(struct nvme_queue *));
+	if (!dev->queues) {
 		printf("Error: %s: Out of memory!\n", udev->name);
-		goto free_nvme;
+		return -ENOMEM;
 	}
-	memset(ndev->queues, 0, NVME_Q_NUM * sizeof(struct nvme_queue *));
+	memset(dev->queues, 0, NVME_Q_NUM * sizeof(struct nvme_queue *));
 
-	ndev->cap = nvme_readq(&ndev->bar->cap);
-	ndev->q_depth = min_t(int, NVME_CAP_MQES(ndev->cap) + 1, NVME_Q_DEPTH);
-	ndev->db_stride = 1 << NVME_CAP_STRIDE(ndev->cap);
-	ndev->dbs = ((void __iomem *)ndev->bar) + 4096;
+	dev->cap = nvme_readq(&dev->bar->cap);
+	dev->q_depth = min_t(int, NVME_CAP_MQES(dev->cap) + 1, NVME_Q_DEPTH);
+	dev->db_stride = 1 << NVME_CAP_STRIDE(dev->cap);
+	dev->dbs = ((void __iomem *)dev->bar) + 4096;
 
-	ret = nvme_configure_admin_queue(ndev);
+	ret = nvme_configure_admin_queue(dev);
 	if (ret) {
 		log_debug("Unable to configure admin queue (err=%dE)\n", ret);
-		goto free_queue;
+		return ret;
 	}
 
 	/* Allocate after the page size is known */
-	ndev->prp_pool = memalign(ndev->page_size, MAX_PRP_POOL);
-	if (!ndev->prp_pool) {
-		ret = -ENOMEM;
+	dev->prp_pool = memalign(dev->page_size, MAX_PRP_POOL);
+	if (!dev->prp_pool) {
 		printf("Error: %s: Out of memory!\n", udev->name);
-		goto free_queue;
+		return -ENOMEM;
 	}
 
-	ndev->prp_pool_dma = dev_phys_to_bus(udev, (uintptr_t)ndev->prp_pool);
-	ndev->prp_entry_num = MAX_PRP_POOL >> 3;
+	dev->prp_pool_dma = dev_phys_to_bus(udev, (uintptr_t)dev->prp_pool);
+	dev->prp_entry_num = MAX_PRP_POOL >> 3;
 
-	ret = nvme_setup_io_queues(ndev);
+	ret = nvme_setup_io_queues(dev);
 	if (ret) {
 		log_debug("Unable to setup I/O queues(err=%dE)\n", ret);
-		goto free_prp_pool;
+		return ret;
 	}
 
-	nvme_get_info_from_identify(ndev);
+	nvme_get_info_from_identify(dev);
 
 	/* Create a blk device for each namespace */
+	struct nvme_id_ns *id __free(free) =
+		memalign(dev->page_size, sizeof(struct nvme_id_ns));
 
-	id = memalign(ndev->page_size, sizeof(struct nvme_id_ns));
-	if (!id) {
-		ret = -ENOMEM;
-		goto free_prp_pool;
-	}
+	if (!id)
+		return -ENOMEM;
 
-	for (int i = 1; i <= ndev->nn; i++) {
+	for (int i = 1; i <= dev->nn; i++) {
 		struct udevice *ns_udev;
 		char name[20];
 
 		memset(id, 0, sizeof(*id));
-		if (nvme_identify(ndev, i, 0, (dma_addr_t)(long)id)) {
-			ret = -EIO;
-			goto free_id;
-		}
+		if (nvme_identify(dev, i, 0, (dma_addr_t)(long)id))
+			return -EIO;
 
 		/* skip inactive namespace */
 		if (!id->nsze)
@@ -901,30 +909,21 @@ int nvme_init(struct udevice *udev)
 		ret = blk_create_devicef(udev, "nvme-blk", name, UCLASS_NVME,
 					 -1, DEFAULT_BLKSZ, 0, &ns_udev);
 		if (ret)
-			goto free_id;
+			return ret;
 
 		ret = bootdev_setup_for_sibling_blk(ns_udev, "nvme_bootdev");
 		if (ret) {
 			log_err("bootdev: returning err=%d\n", ret);
-			goto free_id;
+			return ret;
 		}
 
 		ret = blk_probe_or_unbind(ns_udev);
 		if (ret)
-			goto free_id;
+			return ret;
 	}
 
-	free(id);
+	no_free_ptr(dev);
 	return 0;
-
-free_id:
-	free(id);
-free_prp_pool:
-	free((void *)ndev->prp_pool);
-free_queue:
-	free((void *)ndev->queues);
-free_nvme:
-	return ret;
 }
 
 int nvme_shutdown(struct udevice *udev)

-- 
2.56.0

