Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8872E606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QKBDiZ97;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mEL6hWA9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 603E4821DB;
	Wed, 16 Dec 2026 11:33:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FXndwyCgLz4Q; Wed, 16 Dec 2026 11:33:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 61B38821EB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420772;
	b=VJgjfZut5gcFbYUOMlr/+Jt+heQ0zA0emyUkq6encxznCzq09HG78xQLZF0ULLp6Kxpo
	 vhn2YPPksIYvWo6hmtiSxdMjgTPVF7AOPffLVPYiCq/PGmyBaQ/BP0d+BdFDwRNZA4yWH
	 1LCPwT5L9FxwMYd74KX4/Y/Nkae56v0/4co/bCK8gB8g9sBAUKEnez6BliFnUvuRRbXlS
	 ZgcO/pbp67OgKV6j4UnHrTM1L0rLy8+UISDAysHc8w6lYAKecWAxV9V6nr4310q+QDxK/
	 k1PySTTQv3a6ZPRakXok4uVjjr2mQv122oMXG3zsMQN13MN66whGzvMuYzjbyk2dkMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BMWPxhJU07SszhgENdrVD2oVr1+bL4jhDtZONMpI6XE=;
	b=UjYNJBAeJ4ziWn+d3Gi1DDjzKgsoCYFHrWAFC220Osg+MLnt//64r09KaaUH5imNQtRD
	 0ZlEtuoM7p7YTCgtISjqCtZ1AEwV47Wyhf59GSqlwTTDKnwtrjKaoVVc7tdNqZ8j+0ylQ
	 3a1gGK001Ml9QZVvBvu5vHsbbzKmD/xjqVOj9FDArCeZXgdtDPjMEzrvMfIFpszfJiD/d
	 qLEO+e4xj99j0zZq369MM62bSfttrgFWISsKTSyOCUp8uiZnj56JM+SKLMgEu3PG5AY2U
	 STrQdmyPDnNnklKs2wPkrFyKABCmw+3ChHLwLg1l3Nvzna6ch8PT44PXTCVqcRoHpuA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mEL6hWA9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420772;
	bh=BMWPxhJU07SszhgENdrVD2oVr1+bL4jhDtZONMpI6XE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QKBDiZ973tsYMTeD02++I5ukB8jVECVXA72Roh0j+8wStXaGGyOXa5/pVinIVCLEl
	 9qK/bEQXKzXBAH+RkKsTDDYk/uivSxh9uffwj63iSBU7z5klsnCVolEvZhjkuCL+ik
	 gsQ1XoIJS3YTkAm6xxPrHveyX3yUiXPZxibQ5wZnV1RTC9XJE5v23v5yvw6bGtVOks
	 Eg9jLO7DuNBWyA1M46CfgM4bn3VZ++upztOA7YBarGux41bMabcxRDJDDRq9tc1/IK
	 /89RpRwLhz7Qc8v49q9ER9ePDEnPpf7/oCPYmynKac3ZtPeWVWHLCMIXYJX/pg+bs6
	 MjDBNeQwvAW+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61B38821EB;
	Wed, 16 Dec 2026 11:32:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 71044111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:56:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 57051820F0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:56:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RGyqLJkoCy_F for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:56:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5948882101
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=mEL6hWA9
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5948882101
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:56:11 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbbe954so206599a12.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414970; x=1798019770;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BMWPxhJU07SszhgENdrVD2oVr1+bL4jhDtZONMpI6XE=;
 b=mEL6hWA9capKbtmD6+avtdGyGCqn9ez8YDb9AEjdbdu7jReZpQbLA0bhj1jfVY1Ap2
 EHyuU6ilj0gfKc2nJVV1TnwmktNPh5u5IsISeBXaXdfcKqZNt6ZPyXSPZ1kbtauL1qTC
 4P4nMtwJQjlkXEELh/A8FzioDPJigWXwdAlB8jg9VFJw5kJIuHGBcKI4f7EEEHs+9fZH
 aLk9WIHfqiVaqDA+mflOeaRW3lU9qcko6YuJ6ZusmO0uCoK5SczsY0YE2usn63laYYvq
 mBLOwPa8QR4dIx+pA9Hn70wK0MULWkFUpyIv2OoaCyU945N6zIu71mhjOjs2pWDNOZh8
 Isog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414970; x=1798019770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BMWPxhJU07SszhgENdrVD2oVr1+bL4jhDtZONMpI6XE=;
 b=2bpAK2j0Uc1oaexr6uYKSGYJCOinvQTadaObfMfddf8lY1WEqIvSaXGuIVxBjYgejv
 nBTADe2jeBL2t2I195bEgTmB/HTGO/5VfwpP5PGlpqfyvNx83ouErTbIkvhH1EoavhM6
 4GAqsXuybGOyxEDP8Sjjm0hqRZIE9dQrW0Z7MYQVfIAPIKsy8s86UfnMvw1LSzSuLLe0
 mXH50h6aOMWRIO5H7tkcTXhTRBhI54Bw+d17qs3oIAMknNviZoVthk1s5ED3Vh+HfvtJ
 riqr+rtr6P6V51/iP1zTNNmTuhoatBVhtABStxwWa65ZH60OjziycxTSGCo4mOYVkuTO
 rxtQ==
X-Gm-Message-State: AB4q+uHxm/u4lePKSaXiQrllmrWhCYsxUg7rYXETncEpBwdraDZUT3qm
 mps9tRdTScpxrZ9sslU4zhjBQNbUpaepWFLE4qtUgwNmQWsvW8qrCm/76cobtMNvSfnvA7SvHC9
 zvzR4
X-Gm-Gg: AZFdTZdJA0+wLpQw1INBnvxxVWNokj8/G3Q4AB6OFwKegrW3c99zQIK6i1DoaiCqL6k
 Gtd+HJy48PsxovlA54kzTFi/kxRUh+hVe4Ia9Jcp99FOohho0MLIVWbzEd3EkqfRjd1eCGJmRUX
 vbmbGiG49ZEr+fX52hCeQ71cV9PDerTyX9wLrudeZfM9+xW8HwoMtibO4t1hkB1QXOimTxZ93VL
 LCYyq80qJXQ8qcR0nKs46AYaprZsByj8EvOZUCK78JUmtjY1URRTMZnvUsTbzncbim5TnNX7hWe
 nBu9XwrQyirHgsC6HnhS/FSbuRy4XsAofgDspE2s91hllt5PrUcBdJd92pAsix3cn62km4RP7/R
 CXfaoP82nr/HMjgl0U9Fg1ziZ0tf5gMRSr5BLoM9/l6h6Lxwy0dy7lkeJe3BQBVJnMC7VN+eWj/
 Kl5EoMDQecYrX2I4yV/hDhpFQnbRPbAInSdkpkpwAqcK4q0OK6DoQof3dn1Y2sXXXvEmmAQGXjd
 6GYbR1hFMriM2giyQXkLOKOAxwGtRGMgGxQ8do3SkwJVtx2w3xAonbnV/mY/plnzpxwIu/0gQ5p
 5RhH3Jpr72iKn6Igw7QdEveSbiCd17kP6agwE8s+RbGyj9OVFh8ZkSGKQF5gZPbpySJdE2kVHJa
 rsxsLtSKeCqR/QV4TZ4BRvssGOVwHzSHGoR4lGVPFwenkjFFppi++
X-Received: by 2002:a05:6402:20d4:20b0:6bb:a807:c913 with SMTP id
 4fb4d7f45d1cf-6c92be98ab3mr1699151a12.0.1797414969939; 
 Wed, 16 Dec 2026 01:56:09 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b2868esm1623235a12.16.2026.12.16.01.56.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:56:09 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 48/63] usb: dwc3: import from kernel v6.3
Date: Wed, 16 Dec 2026 10:50:00 +0100
Message-ID: <20261216095016.1971946-49-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095016.1971946-1-anders.roxell@linaro.org>
References: <20261216095016.1971946-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jens Wiklander <jens.wiklander@linaro.org>

Sync Linux kernel dwc3 changes from v6.2 to v6.3.

The following files are preserved across the import:
Makefile Kconfig dwc3-meson-g12a.c dwc3-meson-gxl.c dwc3-omap.c
dwc3-uniphier.c dwc3-generic.h dwc3-generic.c dwc3-generic-sti.c
dwc3-layerscape.c ti_usb_phy.c

Skipping unused files:
debugfs.c drd.c dwc3-exynos.c dwc3-haps.c dwc3-imx8mp.c dwc3-keystone.c
dwc3-octeon.c dwc3-of-simple.c dwc3-pci.c dwc3-qcom.c dwc3-qcom-legacy.c
dwc3-rtk.c dwc3-st.c dwc3-xilinx.c host.c trace.c trace.h ulpi.c

Note that this is a raw import and doesn't build.
A fixup commit at the end of the series fixes that.

List of commits: git log --oneline v6.2..v6.3
Commits imported:
d8a2bb4eb758 usb: dwc3: gadget: Add 1ms delay after end transfer command without IOC
02c1820345e7 usb: dwc3: Fix a typo in field name
be308d68785b USB: dwc3: fix memory leak with using debugfs_lookup()

Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 drivers/usb/dwc3/core.h   |  4 +++-
 drivers/usb/dwc3/debug.h  |  3 +++
 drivers/usb/dwc3/gadget.c | 18 ++++++++++++------
 3 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 8f9959ba9fd4..4743e918dcaf 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1098,7 +1098,7 @@ struct dwc3_scratchpad_array {
  *			change quirk.
  * @dis_tx_ipgap_linecheck_quirk: set if we disable u2mac linestate
  *			check during HS transmit.
- * @resume-hs-terminations: Set if we enable quirk for fixing improper crc
+ * @resume_hs_terminations: Set if we enable quirk for fixing improper crc
  *			generation after resume from suspend.
  * @parkmode_disable_ss_quirk: set if we need to disable all SuperSpeed
  *			instances in park mode.
@@ -1117,6 +1117,7 @@ struct dwc3_scratchpad_array {
  *		     address.
  * @num_ep_resized: carries the current number endpoints which have had its tx
  *		    fifo resized.
+ * @debug_root: root debugfs directory for this device to put its files in.
  */
 struct dwc3 {
 	struct work_struct	drd_work;
@@ -1332,6 +1333,7 @@ struct dwc3 {
 	int			max_cfg_eps;
 	int			last_fifo_depth;
 	int			num_ep_resized;
+	struct dentry		*debug_root;
 };
 
 #define INCRX_BURST_MODE 0
diff --git a/drivers/usb/dwc3/debug.h b/drivers/usb/dwc3/debug.h
index 48b44b88dc25..8bb2c9e3b9ac 100644
--- a/drivers/usb/dwc3/debug.h
+++ b/drivers/usb/dwc3/debug.h
@@ -414,11 +414,14 @@ static inline const char *dwc3_gadget_generic_cmd_status_string(int status)
 
 #ifdef CONFIG_DEBUG_FS
 extern void dwc3_debugfs_create_endpoint_dir(struct dwc3_ep *dep);
+extern void dwc3_debugfs_remove_endpoint_dir(struct dwc3_ep *dep);
 extern void dwc3_debugfs_init(struct dwc3 *d);
 extern void dwc3_debugfs_exit(struct dwc3 *d);
 #else
 static inline void dwc3_debugfs_create_endpoint_dir(struct dwc3_ep *dep)
 {  }
+static inline void dwc3_debugfs_remove_endpoint_dir(struct dwc3_ep *dep)
+{  }
 static inline void dwc3_debugfs_init(struct dwc3 *d)
 {  }
 static inline void dwc3_debugfs_exit(struct dwc3 *d)
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 89dcfac01235..cf5b4f49c3ed 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -1699,6 +1699,7 @@ static int __dwc3_gadget_get_frame(struct dwc3 *dwc)
  */
 static int __dwc3_stop_active_transfer(struct dwc3_ep *dep, bool force, bool interrupt)
 {
+	struct dwc3 *dwc = dep->dwc;
 	struct dwc3_gadget_ep_cmd_params params;
 	u32 cmd;
 	int ret;
@@ -1722,10 +1723,13 @@ static int __dwc3_stop_active_transfer(struct dwc3_ep *dep, bool force, bool int
 	WARN_ON_ONCE(ret);
 	dep->resource_index = 0;
 
-	if (!interrupt)
+	if (!interrupt) {
+		if (!DWC3_IP_IS(DWC3) || DWC3_VER_IS_PRIOR(DWC3, 310A))
+			mdelay(1);
 		dep->flags &= ~DWC3_EP_TRANSFER_STARTED;
-	else if (!ret)
+	} else if (!ret) {
 		dep->flags |= DWC3_EP_END_TRANSFER_PENDING;
+	}
 
 	dep->flags &= ~DWC3_EP_DELAY_STOP;
 	return ret;
@@ -3194,9 +3198,7 @@ static void dwc3_gadget_free_endpoints(struct dwc3 *dwc)
 			list_del(&dep->endpoint.ep_list);
 		}
 
-		debugfs_remove_recursive(debugfs_lookup(dep->name,
-				debugfs_lookup(dev_name(dep->dwc->dev),
-					       usb_debug_root)));
+		dwc3_debugfs_remove_endpoint_dir(dep);
 		kfree(dep);
 	}
 }
@@ -3776,7 +3778,11 @@ void dwc3_stop_active_transfer(struct dwc3_ep *dep, bool force,
 	 * enabled, the EndTransfer command will have completed upon
 	 * returning from this function.
 	 *
-	 * This mode is NOT available on the DWC_usb31 IP.
+	 * This mode is NOT available on the DWC_usb31 IP.  In this
+	 * case, if the IOC bit is not set, then delay by 1ms
+	 * after issuing the EndTransfer command.  This allows for the
+	 * controller to handle the command completely before DWC3
+	 * remove requests attempts to unmap USB request buffers.
 	 */
 
 	__dwc3_stop_active_transfer(dep, force, interrupt);
-- 
2.53.0

