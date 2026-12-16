Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A44606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oOxLSS3D;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CJcLt8iE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F13B98219A;
	Wed, 16 Dec 2026 11:32:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T_b-r-5cgF4I; Wed, 16 Dec 2026 11:32:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EAD6882159
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420735;
	b=o4Tu93kV2NLsnr3bMLrqqc/B1OwbtOURj2DI7VdNJi2oav8cl2MBxZBYkZt5VhRkoy5T
	 gzRma3CV/tBw83Kashu9Fm/SDlPzo8r5nJ4XgNfayIfDLQhI0iMoRLoVQZoVZHgdXrvF0
	 7UD+5oMcudBADvMrOT04517h81K+30DkD7siOvggAAtIDo1PFJ+rWUyLEaJ0ClTLEHNE9
	 e2MYfRw/nPnOJIgg0lWBV2/bBcLK3+hrqAyBUv/zwhhl5m3M9XjQkjYwjaccnHWdvBYOD
	 V89Ez3ALZdNRuvwEpobiMhUbhwWkQot/LgjZcx3Gbmbxt4KbKG50zdngHz29Mw4fpKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/KFNr8DKTP66lbcycGlalqZwtlVGRomEuOkj6qwfZXU=;
	b=Yb0xEkC5z4RDEgVFJ350F2GrWILse/iE6l4xbdfnhcCngozaHTJmUfRY5GiSQBOyAym/
	 bkDyGH3MkZSg4hhkR/nveZgzqxZlS3lhNDqrEwPE/2YnELW8HIc9GqcZyhjjrkkd+drTh
	 5Nvm9QSoOj+AtFLL8pvQKv15V4RkKFxwahUbRzsZ7peckjjUmVGi3WBXuRhg32uVjfYUP
	 eSE5Kq01ta8PiE7SkSS8kMOoQAu0jts4hnCPvfSoRE3Ca4rr+vxVpa7bvm67Lv+Togx27
	 zw7bc5PErcoGr5HSk56M8lq4OFGuTAbs81X1Q6Ee/bajq0A7Rn97HMJwl1mUEV0T8qg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420735;
	bh=/KFNr8DKTP66lbcycGlalqZwtlVGRomEuOkj6qwfZXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oOxLSS3DkV6+aURkndzlG83AHg7lqw+lU4aSl8O6L9oQkBaRzFjdXHUeSbanzPK9H
	 32QZH4KZ5fFL+6NgamGKdbtljRLFSd5NBthxR6WmPZWdf23jeIhtNatFqkYJt+By/p
	 hX7nEJjDE2xfgZ/KYa/SsP65pKsUr7+rwbPkS4IJbQiNPO7df6cSFhVNkRFJ+AdsUH
	 DhMTWXD6TkICkt3MZcEEKVXsmUjBGwKbs5CaFUdK6HMvzmmRtqJXbFRWC/6XdTORV2
	 ZUT2QckmIj2dOCEILQj7PmCxHE4tILlzcY6qtgyCbIjuPjnDGc9uyY1Zz6HTZ4dnuN
	 m4HePUtck94pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EAD6882159;
	Wed, 16 Dec 2026 11:32:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D2B45762
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:53:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B91CA40EE6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:53:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h2FJIG0wJFO0 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:53:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 98B5E40954
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=CJcLt8iE
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 98B5E40954
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:53:39 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6b89399d92cso246017a12.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414817; x=1798019617;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/KFNr8DKTP66lbcycGlalqZwtlVGRomEuOkj6qwfZXU=;
 b=CJcLt8iEWKdG8qDjl/RJtfN9+nULyx1MVOGKiQqm2Os2/YxLi0BdmoVlevRfEFcvGN
 rQbqJ1uDkG5Ivsjp0h3nbSeYgMcVTvHrafZpshqsWjnUxQpV8CN8Fc7gmpioETN1rvWv
 x2+I2gvJfUXeFMW+BljyaTbozBxvoEWgnDbR1g48pnII7Wz/8XyG3hZ0ujtsbCcQTKBA
 /QKc2/GxQnOjNTMcZ6cqwrK/gH//Yzf6BZ2WPb+ehvSFInw4oT7xU364DeKBYoeU9tVx
 7eIQQMoEMJ8DEqrMkTQzQUpdR4CuTMOgMHIHozreEjoFWdGURqP4YcZRIEvl/c+ElYy0
 wsTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414817; x=1798019617;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/KFNr8DKTP66lbcycGlalqZwtlVGRomEuOkj6qwfZXU=;
 b=F2YoT6rOK1OZg+IBss4ts5e+t9l2E+ghJqzurq+7oRM7T8FmYW212BjpXsjzU6DyaH
 yJh8DM/bNVZIrVqS6sPgXd5mS5AsVm19qGKfQzuhYc8VECfRwF2zApLyP2Z9Mqm7MXC9
 d+8jaXiR2qJORVqXGwu0F/LI+7bHDSJ+JYEKNKiPsVI2+I4JmliWjyE1fb5NApGWAyJW
 MhL2FRrU8NUevfXcML887q2VpdJt7G8yD6VXGIzub9zB3ggirkAStZO9Rwi01AsdqFaJ
 8WVKLWi5V5jhTbL7EM7jT/8hw2yqoAHrsdfDfe/pNn4oG2bCzgMOBMJGXbNFMnLzR8h0
 mmbA==
X-Gm-Message-State: AB4q+uHq1JqsOs7rsm3BpoJ/hPoqpQb1e7+NjqUEFNRkFjFNiPSF+QCs
 xTRXh0c733mnrBy23ufY9XNpMa3Vob0Ud5ymagL1dHdpRrIAGbdpoHyY4R8laVKu2DRkWcWiHlC
 ETu3S
X-Gm-Gg: AZFdTZdVrAkGEbkr7O9nwL04bbKEG/7LL1b41v628+YC5osPAJ5hqqFldZYa3P4oXZW
 v1nB4ifvx7JxpJUFvHmbpeWZzoVH131A/r2x4rrRCDpaKOHNKnI4m/KXfJlm99GaGc/+sSPJ+eX
 rFdsrxHKUBmN2ILBBpkGinsX05DwosqGUJqFlXMQnNrjq7H12ZgEmuITh/GdQb/vtq49pA0tC7S
 idcGokbOS23wpSd5fUNCCy4dgMkKn3FWpIgGqjOt8WTLjZ1bQWLr2GNJJlj5HcIkMQcQH9FF4r7
 gvI/cLeJ/LfQfVmBrnN0Gxpc3N3IRaRmSlQu1g6x2Czp3BkRkls0nVSkOBwwYQ9n1ci1Vdw6ZLs
 CCX3MY067h8QpzmOdnbbaflHIu30zqBLAKI1lpABJrPivYwo/au4YD7ctGwIhaNkykBhLklxPMc
 X1e2l6nJWDR3c3BXpRovLB2xW5aqhrxTxk9vwdL7UJHchIaod7SwJySCwyMt9EdZdEKMXgmuiSB
 5QFPzq9W4pO9DHQRvomNCIXdThlxPJk0WlqGpteD8k+seay8vS6YKGrnypyAt7/MNSNJ7kxk0qM
 juwTJGCaXyu2AnIugJBovaXjhgyuqkQgrO/VgS9rBXXQGUW2mn1I49mFIUzV05CBTBms4ImO8H6
 0eCBNA6mz6Rd0R/OBHo6Ey+8HWH1557I=
X-Received: by 2002:a17:906:ccc6:b0:c51:f757:12ee with SMTP id
 a640c23a62f3a-c566e6090d1mr183605766b.3.1797414817294; 
 Wed, 16 Dec 2026 01:53:37 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ecf159sm61625166b.59.2026.12.16.01.53.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:37 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 27/63] usb: dwc3: import from kernel v5.2
Date: Wed, 16 Dec 2026 10:49:39 +0100
Message-ID: <20261216095016.1971946-28-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095016.1971946-1-anders.roxell@linaro.org>
References: <20261216095016.1971946-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:19 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jens Wiklander <jens.wiklander@linaro.org>

Sync Linux kernel dwc3 changes from v5.1 to v5.2.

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

List of commits: git log --oneline v5.1..v5.2
Commits imported:
2e487d280525 usb: dwc3: Rename DWC3_DCTL_LPM_ERRATA
8d791929b2fb usb: dwc3: Fix default lpm_nyet_threshold value
dd24f9b604d3 usb: dwc3: debug: Print GET_STATUS(device) tracepoint
b873e2d0ea1e usb: dwc3: Do core validation early on probe
c729969b2b69 usb: dwc3: gadget: Set lpm_capable
41a91c606e7d usb: dwc3: move synchronize_irq() out of the spinlock protected block
75ecb9dd56a7 usb: dwc3: Free resource immediately after use

Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 drivers/usb/dwc3/core.c   | 18 +++++++++++-------
 drivers/usb/dwc3/core.h   |  3 +--
 drivers/usb/dwc3/debug.h  |  3 +++
 drivers/usb/dwc3/gadget.c |  5 ++---
 4 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index a1b126f90261..4aff1d8dbc4f 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -828,6 +828,7 @@ static void dwc3_set_incr_burst_type(struct dwc3 *dwc)
 	ret = device_property_read_u32_array(dev,
 			"snps,incr-burst-type-adjustment", vals, ntype);
 	if (ret) {
+		kfree(vals);
 		dev_err(dev, "Error to get property\n");
 		return;
 	}
@@ -846,6 +847,8 @@ static void dwc3_set_incr_burst_type(struct dwc3 *dwc)
 		incrx_mode = INCRX_BURST_MODE;
 	}
 
+	kfree(vals);
+
 	/* Enable Undefined Length INCR Burst and Enable INCRx Burst */
 	cfg &= ~DWC3_GSBUSCFG0_INCRBRST_MASK;
 	if (incrx_mode)
@@ -893,12 +896,6 @@ static int dwc3_core_init(struct dwc3 *dwc)
 	u32			reg;
 	int			ret;
 
-	if (!dwc3_core_is_valid(dwc)) {
-		dev_err(dwc->dev, "this is not a DesignWare USB3 DRD Core\n");
-		ret = -ENODEV;
-		goto err0;
-	}
-
 	/*
 	 * Write Linux Version Code to our GUID register so it's easy to figure
 	 * out which kernel version a bug was found.
@@ -1218,7 +1215,7 @@ static void dwc3_get_properties(struct dwc3 *dwc)
 	u8			tx_max_burst_prd;
 
 	/* default to highest possible threshold */
-	lpm_nyet_threshold = 0xff;
+	lpm_nyet_threshold = 0xf;
 
 	/* default to -3.5dB de-emphasis */
 	tx_de_emphasis = 1;
@@ -1426,6 +1423,11 @@ static int dwc3_probe(struct platform_device *pdev)
 	dwc->regs	= regs;
 	dwc->regs_size	= resource_size(&dwc_res);
 
+	if (!dwc3_core_is_valid(dwc)) {
+		dev_err(dwc->dev, "this is not a DesignWare USB3 DRD Core\n");
+		return -ENODEV;
+	}
+
 	dwc3_get_properties(dwc);
 
 	dwc->reset = devm_reset_control_get_optional_shared(dev, NULL);
@@ -1600,6 +1602,7 @@ static int dwc3_suspend_common(struct dwc3 *dwc, pm_message_t msg)
 		spin_lock_irqsave(&dwc->lock, flags);
 		dwc3_gadget_suspend(dwc);
 		spin_unlock_irqrestore(&dwc->lock, flags);
+		synchronize_irq(dwc->irq_gadget);
 		dwc3_core_exit(dwc);
 		break;
 	case DWC3_GCTL_PRTCAP_HOST:
@@ -1632,6 +1635,7 @@ static int dwc3_suspend_common(struct dwc3 *dwc, pm_message_t msg)
 			spin_lock_irqsave(&dwc->lock, flags);
 			dwc3_gadget_suspend(dwc);
 			spin_unlock_irqrestore(&dwc->lock, flags);
+			synchronize_irq(dwc->irq_gadget);
 		}
 
 		dwc3_otg_exit(dwc);
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 1528d395b156..f19cbeb01087 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -406,8 +406,7 @@
 #define DWC3_DCTL_TRGTULST_SS_INACT	(DWC3_DCTL_TRGTULST(6))
 
 /* These apply for core versions 1.94a and later */
-#define DWC3_DCTL_LPM_ERRATA_MASK	DWC3_DCTL_LPM_ERRATA(0xf)
-#define DWC3_DCTL_LPM_ERRATA(n)		((n) << 20)
+#define DWC3_DCTL_NYET_THRES(n)		(((n) & 0xf) << 20)
 
 #define DWC3_DCTL_KEEP_CONNECT		BIT(19)
 #define DWC3_DCTL_L1_HIBER_EN		BIT(18)
diff --git a/drivers/usb/dwc3/debug.h b/drivers/usb/dwc3/debug.h
index 6759a7efd8d5..068259fdfb0c 100644
--- a/drivers/usb/dwc3/debug.h
+++ b/drivers/usb/dwc3/debug.h
@@ -250,6 +250,9 @@ static inline void dwc3_decode_get_status(__u8 t, __u16 i, __u16 l, char *str,
 		size_t size)
 {
 	switch (t & USB_RECIP_MASK) {
+	case USB_RECIP_DEVICE:
+		snprintf(str, size, "Get Device Status(Length = %d)", l);
+		break;
 	case USB_RECIP_INTERFACE:
 		snprintf(str, size, "Get Interface Status(Intf = %d, Length = %d)",
 				i, l);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index e293400cc6e9..d67655384eb2 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -2863,7 +2863,7 @@ static void dwc3_gadget_conndone_interrupt(struct dwc3 *dwc)
 				"LPM Erratum not available on dwc3 revisions < 2.40a\n");
 
 		if (dwc->has_lpm_erratum && dwc->revision >= DWC3_REVISION_240A)
-			reg |= DWC3_DCTL_LPM_ERRATA(dwc->lpm_nyet_threshold);
+			reg |= DWC3_DCTL_NYET_THRES(dwc->lpm_nyet_threshold);
 
 		dwc3_writel(dwc->regs, DWC3_DCTL, reg);
 	} else {
@@ -3301,6 +3301,7 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 	dwc->gadget.sg_supported	= true;
 	dwc->gadget.name		= "dwc3-gadget";
 	dwc->gadget.is_otg		= dwc->dr_mode == USB_DR_MODE_OTG;
+	dwc->gadget.lpm_capable		= true;
 
 	/*
 	 * FIXME We might be setting max_speed to <SUPER, however versions
@@ -3384,8 +3385,6 @@ int dwc3_gadget_suspend(struct dwc3 *dwc)
 	dwc3_disconnect_gadget(dwc);
 	__dwc3_gadget_stop(dwc);
 
-	synchronize_irq(dwc->irq_gadget);
-
 	return 0;
 }
 
-- 
2.53.0

