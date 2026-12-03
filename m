Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4860A606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 05:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Bn28J9Hu;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UAm2yb55
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B72585BB5;
	Thu,  3 Dec 2026 05:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7dLA8tWYtcW6; Thu,  3 Dec 2026 05:04:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D9A785F63
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796274244;
	b=B/ULQKXal7dMUU3+HwFdAJxg98XDGfwY/CzrOwbs6RLMVZ6BPzF6mlEWnJxW1CQP5jV9
	 5WjPQgzNVV8zADwDtBbRSSyWBPSpq3BCMdiHG+Y13pUqzgetxjnHxKXvzxKkxgh5N311X
	 bkMb5RbKpyi2ozPuZFZMNK+VoiJOxNbian0hEZ+HJo9vXmbQUWNdPWagfJGU5FyZJkDZG
	 sva0K2HZjdj8M/fWUYRyGgVwQD2HW+fk6OVPlqocBbo9GjvadFiazuscuZW0jsJ+kHU+u
	 WmR0rDzN9RDFyieTGPgDI3OkRlQwltHmqA7rJ6UvyCW5/QMjgVpIFzQS1ZsbPLAKNDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796274244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:To:
	 Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WCzF/zLv6lI5WP4ruPLn/Q/N8wrFktketByEG4T6H4s=;
	b=jYvCs0yv6e9fkUZlKraO0ypCKgNOPim3OZtJie1fRwILHsVC40f6m4icG44EmTlH4zKS
	 XSFhWz4jiRP1n73TybroEVGadAHT7yQR57pgLQz3L57rq3LOFQE3ocggeqQaJzTAxbroq
	 pBlfG2qmh4DCtCVA9fExwSEPUXnIeWgFUzHtZEShWWcS5xoR1+a/HZlmMJxVo463I+dwP
	 jszWS1phUYGU5iz9/7F4RxIHUiXpU56WaWoOUrADa0rXs2hW/Afc437PN5Ooaly4K/cqv
	 lXscAvLEz+jb890XYQS8hEhRCZxfF6HKzVQ4F3LKNQObhGMPlGUHu4uMm9uY8rfjvrQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796274244;
	bh=WCzF/zLv6lI5WP4ruPLn/Q/N8wrFktketByEG4T6H4s=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bn28J9HuIOZtWvAbvXwvayIaDaec9rQGTe1gB46vTcal6/JwOur3l75jdKd6XshCi
	 JD+wKitEGLmJz85n/aOiJ+K7iezft/vmC4NFOAUgjaqs1JE4tuItcUP2fcu74bsecx
	 DesbA/c7cIZb7LuwHh8kiq3xX+MGAmh3RfkN6VG6+soRAleNI3kYlKqvLnlVQ4i83e
	 w6uO823F31PAFEvL2+hz/9UsH4BjKVvwPShwd7Ctse5U5Lk0M1zeLJN6nuEByVAvfr
	 s0S2657TaWOAeWcOmVNiP1f9ZmfK40GDo5I+W6UKjgi1lOPpTAyZaRinbWremq4Yq8
	 iHyGSJRl8AqfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D9A785F63;
	Thu,  3 Dec 2026 05:04:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BFEC52B1
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B1B9250480
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m0wzqgKjDTfF for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 02:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DFF0950479
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::346"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::346; helo=mail-ot1-x346.google.com;
 envelope-from=3x9iqawgkbqyjnurskysmuumrk.iusa-huuzroyzy.a-huuz-vxupkiz.uxm@flex--dholmesm.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=UAm2yb55
Received: from mail-ot1-x346.google.com (mail-ot1-x346.google.com
 [IPv6:2607:f8b0:4864:20::346])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DFF0950479
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:24 +0000 (UTC)
Received: by mail-ot1-x346.google.com with SMTP id
 46e09a7af769-862b952fb06so9562580a34.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 18:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796264543; x=1796869343;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WCzF/zLv6lI5WP4ruPLn/Q/N8wrFktketByEG4T6H4s=;
 b=UAm2yb55Ec5H81nC7/EbmHeMpsuzzaJz+uPa869FE9BZo5uRfFsXf3+48yL98oPbnL
 2ONb0inxfCQgl1Hi/ctFVYfEtQbJHF4j/CkcviAUsumSiYi+sIALzfNGPK4UuYGpB3MC
 5z0RAnfsR8xTm4rbtxVs1O3jyCSQfe7YmUahfk7AbsSHNHGz+nR/DUiOPMQ11Q+uA+gb
 ZJwnDxZIJltUFxI51k2xLYWPZs6o29tX2IJWqtI83gYXHmXn+/WJaWXzYxXf9rkJE21F
 e3cXZqfo8Q8O1O80oyx+rF5kcXzhDF8kc4xHEsIBEZ/ViN1JjDADScrUoNEjCZCF7GM0
 mEuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796264543; x=1796869343;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WCzF/zLv6lI5WP4ruPLn/Q/N8wrFktketByEG4T6H4s=;
 b=sratDC5z9EJZ+pWm6D+jC3dNwiSmfC3M/da0O95b+QkbvlZK+PfQcz3LJHgXRc6pSp
 KUWJOxU7DWRkyGTC4J6nhAvBp+XpuzR1JyBxCtVqlO0466SUkFpJjrBtrbhceyJFFNC8
 4w7vV/c31IXprfI3aToDDN9VRnifGijlgvM4PIAT1gYHDErhehJNhZa5JtVaqPlQ+L9E
 O+ISJWaQq8n4te5MLdeJPSl1gL1D0CI1+wUj6H7leGORTnsCy9yvq3KQDritQNeDK0o5
 3pLfDgXucynuTVq3YhNXKOfZpJYYc+t7Q1e8/O+Z/e9lL1oL27aqQ7eWuWgZ/A+e9jaQ
 EkhQ==
X-Gm-Message-State: APuU4Z9LHpcYCASPGU4/72PWDQcBpJ8jBu92xVuYzfMuhQ3q0K1KNvxE
 uh9oTCz+Wk1v+aNJhzcKNVlB0gxX+xQA/yvPDKKhwUEfH3pmbHRARpgn+2XxWBDs2M/9ivTFwne
 UApTeRGPnnk+A4m7SYL17AtpbzJ/aD17YnVvPUsTRIqxbwViKCLypeg+2sDIAkq01kjI6tEaHfz
 82Jk3GIrEyydPJ8iQMNicAhDI9f2i/HBmAZES8qw4ozBJF3D2jREjhB5Fihgs=
X-Received: from otgc21-n2.prod.google.com
 ([2002:a05:6830:7095:20b0:863:176:f38])
 (user=dholmesm job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6830:b16:b0:862:b1fa:93d7 with SMTP id
 46e09a7af769-863159bdc14mr45586063a34.30.1796264543155; 
 Wed, 02 Dec 2026 18:22:23 -0800 (PST)
Date: Thu, 03 Dec 2026 02:21:20 GMT
In-Reply-To: <20261203022028.05-00-dholmesm@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203022028.05-00-dholmesm@google.com>
Message-ID: <20261203022028.05-02-dholmesm@google.com>
Subject: [PATCH 2/2] efi_loader: Emit ACPI/PCI device path nodes for PCI DM
 devices
From: Dan Holmes-Mitra <dholmesm@google.com>
To: u-boot@lists.u-boot-project.org
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, 
 "=?utf-8?q?Vincent_Stehl=C3=A9?=" <vincent.stehle@arm.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Thu, 03 Dec 2026 05:03:38 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Construct standard Acpi(PNP0A03,uid)/Pci(dev,func) UEFI device paths in
dp_size() and dp_fill() for PCI root bridges and devices on PCI buses
instead of falling back to U-Boot-specific VenHw() nodes.

Prefer the devicetree linux,pci-domain property for the root bridge
ACPI UID (falling back to dev_seq(dev)) so multi-domain platforms whose
FDT declares PCI hosts out of numeric order keep matching segment IDs.

Signed-off-by: Dan Holmes-Mitra <dholmesm@google.com>
---
 lib/efi_loader/efi_device_path.c | 62 ++++++++++++++++++++++++++++++--
 1 file changed, 59 insertions(+), 3 deletions(-)

diff --git a/lib/efi_loader/efi_device_path.c b/lib/efi_loader/efi_device_path.c
index 0389af2390..38ffdfe207 100644
--- a/lib/efi_loader/efi_device_path.c
+++ b/lib/efi_loader/efi_device_path.c
@@ -17,6 +17,7 @@
 #include <usb.h>
 #include <mmc.h>
 #include <nvme.h>
+#include <pci.h>
 #include <efi_loader.h>
 #include <part.h>
 #include <u-boot/uuid.h>
@@ -379,8 +380,19 @@ __maybe_unused static unsigned int dp_size(struct udevice *dev)
 	case UCLASS_ROOT:
 		/* stop traversing parents at this point: */
 		return sizeof(struct efi_device_path_udevice);
+	case UCLASS_PCI:
+		if (IS_ENABLED(CONFIG_PCI)) {
+			if (!device_is_on_pci_bus(dev))
+				return sizeof(struct efi_device_path_acpi_path);
+			return dp_size(dev->parent) +
+				sizeof(struct efi_device_path_pci);
+		}
+		return dp_size(dev->parent) +
+			sizeof(struct efi_device_path_udevice);
 	case UCLASS_ETH:
 		return dp_size(dev->parent) +
+			(IS_ENABLED(CONFIG_PCI) && device_is_on_pci_bus(dev) ?
+			 sizeof(struct efi_device_path_pci) : 0) +
 			sizeof(struct efi_device_path_mac_addr);
 	case UCLASS_BLK:
 		switch (dev->parent->uclass->uc_drv->id) {
@@ -422,6 +434,8 @@ __maybe_unused static unsigned int dp_size(struct udevice *dev)
 #if defined(CONFIG_MMC)
 	case UCLASS_MMC:
 		return dp_size(dev->parent) +
+			(IS_ENABLED(CONFIG_PCI) && device_is_on_pci_bus(dev) ?
+			 sizeof(struct efi_device_path_pci) : 0) +
 			sizeof(struct efi_device_path_sd_mmc_path);
 #endif
 	case UCLASS_MASS_STORAGE:
@@ -429,11 +443,27 @@ __maybe_unused static unsigned int dp_size(struct udevice *dev)
 		return dp_size(dev->parent) +
 			sizeof(struct efi_device_path_usb);
 	default:
+		if (IS_ENABLED(CONFIG_PCI) && device_is_on_pci_bus(dev))
+			return dp_size(dev->parent) +
+				sizeof(struct efi_device_path_pci);
 		return dp_size(dev->parent) +
 			sizeof(struct efi_device_path_udevice);
 	}
 }
 
+__maybe_unused static void *dp_fill_pci(void *buf, struct udevice *dev)
+{
+	struct efi_device_path_pci *pdp = buf;
+	struct pci_child_plat *pplat = dev_get_parent_plat(dev);
+
+	pdp->dp.type = DEVICE_PATH_TYPE_HARDWARE_DEVICE;
+	pdp->dp.sub_type = DEVICE_PATH_SUB_TYPE_PCI;
+	pdp->dp.length = sizeof(*pdp);
+	pdp->function = PCI_FUNC(pplat->devfn);
+	pdp->device = PCI_DEV(pplat->devfn);
+	return &pdp[1];
+}
+
 /*
  * Recursively build a device path.
  *
@@ -449,15 +479,33 @@ __maybe_unused static void *dp_fill(void *buf, struct udevice *dev)
 		return buf;
 
 	uclass_id = device_get_uclass_id(dev);
+	if (IS_ENABLED(CONFIG_PCI) && uclass_id == UCLASS_PCI &&
+	    !device_is_on_pci_bus(dev)) {
+		struct efi_device_path_acpi_path *adp = buf;
+		u32 uid = dev_seq(dev) >= 0 ? dev_seq(dev) : 0;
+
+		dev_read_u32(dev, "linux,pci-domain", &uid);
+		adp->dp.type = DEVICE_PATH_TYPE_ACPI_DEVICE;
+		adp->dp.sub_type = DEVICE_PATH_SUB_TYPE_ACPI_DEVICE;
+		adp->dp.length = sizeof(*adp);
+		adp->hid = EISA_PNP_ID(0x0a03);
+		adp->uid = uid;
+		return &adp[1];
+	}
+
 	if (uclass_id != UCLASS_ROOT)
 		buf = dp_fill(buf, dev->parent);
 
 	switch (uclass_id) {
 #ifdef CONFIG_NETDEVICES
 	case UCLASS_ETH: {
-		struct efi_device_path_mac_addr *dp = buf;
+		struct efi_device_path_mac_addr *dp;
 		struct eth_pdata *pdata = dev_get_plat(dev);
 
+		if (IS_ENABLED(CONFIG_PCI) && device_is_on_pci_bus(dev))
+			buf = dp_fill_pci(buf, dev);
+
+		dp = buf;
 		dp->dp.type = DEVICE_PATH_TYPE_MESSAGING_DEVICE;
 		dp->dp.sub_type = DEVICE_PATH_SUB_TYPE_MSG_MAC_ADDR;
 		dp->dp.length = sizeof(*dp);
@@ -573,10 +621,14 @@ __maybe_unused static void *dp_fill(void *buf, struct udevice *dev)
 	}
 #if defined(CONFIG_MMC)
 	case UCLASS_MMC: {
-		struct efi_device_path_sd_mmc_path *sddp = buf;
+		struct efi_device_path_sd_mmc_path *sddp;
 		struct mmc *mmc = mmc_get_mmc_dev(dev);
 		struct blk_desc *desc = mmc_get_blk_desc(mmc);
 
+		if (IS_ENABLED(CONFIG_PCI) && device_is_on_pci_bus(dev))
+			buf = dp_fill_pci(buf, dev);
+
+		sddp = buf;
 		sddp->dp.type     = DEVICE_PATH_TYPE_MESSAGING_DEVICE;
 		sddp->dp.sub_type = is_sd(desc) ?
 			DEVICE_PATH_SUB_TYPE_MSG_SD :
@@ -609,8 +661,12 @@ __maybe_unused static void *dp_fill(void *buf, struct udevice *dev)
 		return &udp[1];
 	}
 	default: {
-		struct efi_device_path_udevice *vdp = buf;
+		struct efi_device_path_udevice *vdp;
+
+		if (IS_ENABLED(CONFIG_PCI) && device_is_on_pci_bus(dev))
+			return dp_fill_pci(buf, dev);
 
+		vdp = buf;
 		vdp->dp.type = DEVICE_PATH_TYPE_HARDWARE_DEVICE;
 		vdp->dp.sub_type = DEVICE_PATH_SUB_TYPE_VENDOR;
 		vdp->dp.length = sizeof(*vdp);
-- 
2.56.1.911.g883d8bcb20-goog

