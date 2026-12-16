Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9F9606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Oy+UTwLk;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ckw0c9Be
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B93C40F9D;
	Wed, 16 Dec 2026 11:32:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JYr8BCWbE7Hf; Wed, 16 Dec 2026 11:32:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0F7040FD2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420770;
	b=rT/Xi2IaSFYw3r9jek9FyvqSVxazf0CVs3sEGazXHHYB9azwAKGV6AJ6oBcbyBeu8OOG
	 vqo/3MmcnV6BFrknOnuZGVeEdtBPQM58JX1qF0nig7isKYFWz+vtka30FQvdphB6L99pD
	 1H3Hi2RBtmW/Panv7BWlsewV6RiXDpYl6//7omdxClfzJazt99dyLCVcIKpG3yQ/lhgYu
	 SVQqhSPX8lm8Gk2P3E5KTfTGUaAlXmOsG6JTRWNMSrf9SZ3Khb9KQu4ISwS9Fx86cQ0To
	 fQZWuU0+rSSXk9OgbwkMzjhWRJbclwF6mUBoAWLp7qoUpV+Kxu0e3ucuXFH1QAlIxXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420770;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=n13yg3LQ2s0DO5i6rScTOqPsAcWYpifeDqKsAJOiafg=;
	b=q30OyHfC1o0Md+YrF+DKok8CNhgpVbjwLphvwZfMxu1pNLjrmBkXCs5Aovyslw1qyLWI
	 3cuwb7hpBwV/Z+a5PA5BJtdOSlwTXs2b4SQsN1OVxmwUsfqjHOuzP7h8C2Xp7zXK4WiEW
	 WuzW7vZe2p0wDFh7hdhSjWjxnNMfxV1WufsMIiN5I8glXWFkyZIaPgpoB0ix8htT3iYwH
	 CV4eRkHhwInvsXcXysqXnIE5cP15e4+1xNZ0tVy+W44Sdi1W9Kr+HyHnyWe2fxf2YgF7O
	 O9UwrZEkzB7TJb6SWHwUgBdb5rZ2Sx3fD/2S5RBmCwXmKHm6JpWC/ftTGME2+RTVDGA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420770;
	bh=n13yg3LQ2s0DO5i6rScTOqPsAcWYpifeDqKsAJOiafg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Oy+UTwLk85v2WzHEAA7IqrWQO5lbmIFCafHNXNyzDlXXCB1DU06i4BvWEpaVecbOq
	 Kb+v5WVCT+OclB9mA1W7QYfUAaEGkrd/j1o557jIoQSt/S8IW2Nf4/eE4Zfrrzv+a5
	 1xq1Lyx43LIE+AhrJlJuDe9kkH8vFmnqdWlwoB5ji1eKbUpKypj0RLgvAQSqaKvbTp
	 xPMuSGpS24TybMxR963uyW2+EeEVQWq3fkbkXtMxLdC0zAdyClweaQkAJwAARwTgET
	 CVu46BvlFih8+cDNpjaRzxRSVOlbRajnLbRtS0YhV7aPUzPNtQ3VRE2EijXCmkz+Hj
	 ZIrvFcWMjVG2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0F7040FD2;
	Wed, 16 Dec 2026 11:32:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 15075111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:56:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 128B981EC8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:56:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nrwBLcTTY293 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:56:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1DF5E820F0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=ckw0c9Be
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1DF5E820F0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:56:10 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6b88aab58fdso217025a12.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414969; x=1798019769;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n13yg3LQ2s0DO5i6rScTOqPsAcWYpifeDqKsAJOiafg=;
 b=ckw0c9BeY+TYMMz4j2lXr085+7StJ500R8x7P7S9J7K1e13UcohgN7uClmcwVxJMkH
 gQCpHjRFcATqaLhCXZLXap4jJfseRDjubI69f4w7DuZh0FFSn+aF0yVbuoXL3/aSPAw3
 6Yv08mqy5XrH/ZHNcW/HITteE6Tv8NWgdRL2+gGBqFHIPi92hJPkWcqdBhz2r3q1ybxG
 cDzTi86F/BrEDe/NV/CYH5vst5SrIKT/Kewrvn8wu8TESoIeS16mtgrl+7SmH4ktCiHo
 vF32+2yspIci6KIBe4f4dR4H6T/mTdq+JW3nKdTAgNRBwJYzrpAGE9Aco26wsXjzc+Ob
 xpbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414969; x=1798019769;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n13yg3LQ2s0DO5i6rScTOqPsAcWYpifeDqKsAJOiafg=;
 b=zvb+M4DWFHGr1MMumqilJDqWF/YuX1wBUtawi/ZyR2rK5m0sQAGmqnMrMy+RP1ENiJ
 TPu+fDkyST1oaM+FjcNQKyM2lc7wvIeuL9cjb9Ec7yvlafteOx0Ftt8CYM3ERmhra+72
 5K2MPwOubnLzhA0iBLThrVDbX5RWJJzGTeYiFe0VIvhFtvQFbKXkh3Mhc2EmVKlRvvuX
 eHXHWHWPano5dLvz0YUscjxSli4Y+/73d6/RQtBUWTqMWJygjtLWLRO0/672sjKTU5ZG
 uyMkyHG/IBx4PMOWlxZF2fZm8H1d/xjcqnXKgBpWflBvhUprB/YWf6H5wTuRyEEJq2hz
 rUIA==
X-Gm-Message-State: AB4q+uH0o929NvKkNNp6BE9VVnsC4pMiRmnhOtkmSdImnWzmZPzbUAMx
 c4i1whATbBj6JmH7eCKqU7sZDS56OFhyT32sBF0mm32dzBRVQSyOCbaJEI1kN3AP0Rst6Wkp5lr
 BKm+s
X-Gm-Gg: AZFdTZcI+q6uuzkd4X35Pcu1JKitoWu849+4kuwis2YrV7LeEDnrbVxHUMDA+9HO2Sf
 t/bvot6+vtP1BqzGfrGm6IK7uCsYURmM/VW8PeF+Zq7BQi0LBT8Y4sws3ocp24aljGmuLiwthw/
 lywe9jZ0CjZJecm33jJLlRBN/P9kbFtYY86vGFHr0b5dNAb4ch9y89js2PWWmlDAam+Dq5c3NSn
 zXr1DFEb1bZUebJw3DnE5ATDOrfH5UzAvMWndCexzBgepSlrp2X9faN4/HqiSyq2deTAVO8jQp5
 d86d3j7iAqxtERl25PHdchYHtJNe79rj2FYTy5RALhMvs3RhElFAhIiVE0K7ZfGhEdGbXN8OyJ+
 Wn4tQtjwTM4ZQmh018KMaIg3BCF3RL1sawT8gi22iuxGRha7vS2j1xLu0l+CNEQva40SxSE0yMf
 xAIv5X4tQ5mj/rh60PGjtmujtZPzfDe0Al0D8oX/0JeS8FG6hL5u7NSLpIxQnD4MQcizDjh7gW+
 HOlsHJl9iIrQRhfEsEuaJqLHJrw4kWb1S21MTFPqETCYfxTT8HZRdaJyRfXTXbqyolrzu1B0NFp
 MyaQhoZkoRuio8JiisIKxT9RAl960+ARrbQT5r//vKUUBzNwDDwyUuHusSpeQz9hvnpk8se+VMR
 m/bYvK+z3N94FJC3oAmdiVEzKG/fy6VvGIXTo6Le891N8Zpd2Zbe1
X-Received: by 2002:a05:6402:325c:b0:6b4:602d:f1f2 with SMTP id
 4fb4d7f45d1cf-6c931ea39c6mr1453112a12.3.1797414968845; 
 Wed, 16 Dec 2026 01:56:08 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b2868esm1623235a12.16.2026.12.16.01.56.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:56:08 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 47/63] usb: dwc3: import from kernel v6.2
Date: Wed, 16 Dec 2026 10:49:59 +0100
Message-ID: <20261216095016.1971946-48-anders.roxell@linaro.org>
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

Sync Linux kernel dwc3 changes from v6.1 to v6.2.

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

List of commits: git log --oneline v6.1..v6.2
Commits imported:
c4e3ef568539 usb: dwc3: gadget: Ignore End Transfer delay on teardown
63130462c919 usb: dwc3: core: defer probe on ulpi_read_id timeout
62c73bfea048 usb: dwc3: Fix race between dwc3_set_mode and __dwc3_set_mode
049142335613 usb: dwc3: gadget: Reduce TRB IOC settings

Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 drivers/usb/dwc3/core.c   | 23 ++++++++++++++++-------
 drivers/usb/dwc3/gadget.c | 19 ++++++++++++++++---
 2 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 1f348bc867c2..476b63618511 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -122,21 +122,25 @@ static void __dwc3_set_mode(struct work_struct *work)
 	unsigned long flags;
 	int ret;
 	u32 reg;
+	u32 desired_dr_role;
 
 	mutex_lock(&dwc->mutex);
+	spin_lock_irqsave(&dwc->lock, flags);
+	desired_dr_role = dwc->desired_dr_role;
+	spin_unlock_irqrestore(&dwc->lock, flags);
 
 	pm_runtime_get_sync(dwc->dev);
 
 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_OTG)
 		dwc3_otg_update(dwc, 0);
 
-	if (!dwc->desired_dr_role)
+	if (!desired_dr_role)
 		goto out;
 
-	if (dwc->desired_dr_role == dwc->current_dr_role)
+	if (desired_dr_role == dwc->current_dr_role)
 		goto out;
 
-	if (dwc->desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
+	if (desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
 		goto out;
 
 	switch (dwc->current_dr_role) {
@@ -164,7 +168,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 	 */
 	if (dwc->current_dr_role && ((DWC3_IP_IS(DWC3) ||
 			DWC3_VER_IS_PRIOR(DWC31, 190A)) &&
-			dwc->desired_dr_role != DWC3_GCTL_PRTCAP_OTG)) {
+			desired_dr_role != DWC3_GCTL_PRTCAP_OTG)) {
 		reg = dwc3_readl(dwc->regs, DWC3_GCTL);
 		reg |= DWC3_GCTL_CORESOFTRESET;
 		dwc3_writel(dwc->regs, DWC3_GCTL, reg);
@@ -184,11 +188,11 @@ static void __dwc3_set_mode(struct work_struct *work)
 
 	spin_lock_irqsave(&dwc->lock, flags);
 
-	dwc3_set_prtcap(dwc, dwc->desired_dr_role);
+	dwc3_set_prtcap(dwc, desired_dr_role);
 
 	spin_unlock_irqrestore(&dwc->lock, flags);
 
-	switch (dwc->desired_dr_role) {
+	switch (desired_dr_role) {
 	case DWC3_GCTL_PRTCAP_HOST:
 		ret = dwc3_host_init(dwc);
 		if (ret) {
@@ -1096,8 +1100,13 @@ static int dwc3_core_init(struct dwc3 *dwc)
 
 	if (!dwc->ulpi_ready) {
 		ret = dwc3_core_ulpi_init(dwc);
-		if (ret)
+		if (ret) {
+			if (ret == -ETIMEDOUT) {
+				dwc3_core_soft_reset(dwc);
+				ret = -EPROBE_DEFER;
+			}
 			goto err0;
+		}
 		dwc->ulpi_ready = true;
 	}
 
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 6d524fa76443..89dcfac01235 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -1464,8 +1464,18 @@ static int dwc3_prepare_trbs_sg(struct dwc3_ep *dep,
 			 */
 			if (num_trbs_left == 1 || (needs_extra_trb &&
 					num_trbs_left <= 2 &&
-					sg_dma_len(sg_next(s)) >= length))
-				must_interrupt = true;
+					sg_dma_len(sg_next(s)) >= length)) {
+				struct dwc3_request *r;
+
+				/* Check if previous requests already set IOC */
+				list_for_each_entry(r, &dep->started_list, list) {
+					if (r != req && !r->request.no_interrupt)
+						break;
+
+					if (r == req)
+						must_interrupt = true;
+				}
+			}
 
 			dwc3_prepare_one_trb(dep, req, trb_length, 1, i, false,
 					must_interrupt);
@@ -1717,6 +1727,7 @@ static int __dwc3_stop_active_transfer(struct dwc3_ep *dep, bool force, bool int
 	else if (!ret)
 		dep->flags |= DWC3_EP_END_TRANSFER_PENDING;
 
+	dep->flags &= ~DWC3_EP_DELAY_STOP;
 	return ret;
 }
 
@@ -3722,8 +3733,10 @@ void dwc3_stop_active_transfer(struct dwc3_ep *dep, bool force,
 	if (dep->number <= 1 && dwc->ep0state != EP0_DATA_PHASE)
 		return;
 
+	if (interrupt && (dep->flags & DWC3_EP_DELAY_STOP))
+		return;
+
 	if (!(dep->flags & DWC3_EP_TRANSFER_STARTED) ||
-	    (dep->flags & DWC3_EP_DELAY_STOP) ||
 	    (dep->flags & DWC3_EP_END_TRANSFER_PENDING))
 		return;
 
-- 
2.53.0

