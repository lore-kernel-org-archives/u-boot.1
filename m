Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4ED606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zSVqs7dD;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xdTnvefl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0066740F70;
	Wed, 16 Dec 2026 11:32:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hV4jrQv-BsZV; Wed, 16 Dec 2026 11:32:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4410240F98
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420729;
	b=IMOL/g5vsf55TEKCm3XAgaW2uIyQvZEY89Yma1ZFZfPljLTZg8cAggwMiW+3/k53qGg+
	 ry6ZvneK84NpuzvE+GTRksZ+0pREvNe2HVIOQxSmAIXk2M2PTCfhlkk/VDwCK2ab50THK
	 9B+Q0ypptradMPXFd1DtHdYD8jXg+Yh9p6B7nxRM08B+Fj9iY8IfxVv5hZ/16AEsO4Nk6
	 n8MyxijLORaU+K06rSPaPot+vXHm0QHksxhoDRvXRUwVXNxj11cOVGh5nsI8+y/aS5+N/
	 Xn0kUkqBn+Pa4g7TRMsDdZ2VXDuYPJAtPrHdYJs/9m88r6Wl5xzqd1qzDYUzc2B7MvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EORD6feofv6ukFDg08PVqE0xKJhH+RRnyl7ISddVELA=;
	b=msJikiIK7o0Rf42vSscYopD9ou+te+PfVHjJxY+V3uhTETb0dd2ZlLUq2mLiic9z9oPP
	 WvGIm8vtg+za1YIecffJtuyY8jUVUnCn7hBf0upVcvTqF/c7txwsAHL0CXuoGbEkyOp5B
	 x1AauER54N2LiKR4N0Ns/lYpIdHEpm1BxfPiFQHeLzKEjNz5YpJF4CPhVJ7l6SXptJvxT
	 Iv3S6D8veUMeXiwX57GX62M+LaHQWL+pFY8KjAe2cM5PYsDH3XtKORiE71VF4FAJPRK3N
	 bQJY3pIcX7Nt3V7eul7XniwmRdc1vcC9Ith73DfQ3n1sRYnx4HnROomH82+TV+j7/Ng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420729;
	bh=EORD6feofv6ukFDg08PVqE0xKJhH+RRnyl7ISddVELA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zSVqs7dDQJ9Cf+5Owi3N3D/1IXOWDKEC274jFzXzqrPceh+zx8Z9PY/eKZaVort+x
	 XzxMfK/E64uArIukOC0r0/8GgR024X3iCB557DkMWAuNUQkwmI/wtoib4PWzWN/5jH
	 fPOp8WMLcm4YqC+8nFlyibdiC4r8M8sRjzL7Ug31otRLSMj8HEm5GPseFrrjvS0ZBb
	 gL4AUFgIvFsKmqTGcJc5QlVKGzJN19PqPEoWOuducmPO4WlyAB6R+5+9LGyMCVF8iE
	 elShX38mXEn3Evzc9fEWTl8aOicPciDSczvnkKpz0ghTh0iFgOHixcPJfxZRCuvvbp
	 PuvCUczp7OHIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4410240F98;
	Wed, 16 Dec 2026 11:32:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA387762
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:53:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C09F160858
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:53:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n36QCNg05e28 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:53:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A60D8608BB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=xdTnvefl
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A60D8608BB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:53:36 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c52759d62feso35036466b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414814; x=1798019614;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EORD6feofv6ukFDg08PVqE0xKJhH+RRnyl7ISddVELA=;
 b=xdTnveflrZVAZTUHWkMpgl+pDvhKMU1oxd45xrZgt6pokPKW1B4TNsRh3MK3WYOXA3
 qxHtiYmwZbPt286fUHFwpz7x6FkL9HvsX2KiJGS8Jza6K+TtqPjbKlmnlqs0DNf84I9X
 ZWEJXXuKL9WjNquoWYS0iv2Q0BQJYiAps7s1WN4x12F4hw93AMo1ZuaOjxneUcxQwQsa
 PNBFkjerj3QdL4zhTqIkjd3R2rC/g+edDwgbuol5dnZAgVDoDxD5RafI4/MUDq1rxJNb
 reS7bBPJyHAIdHU90dQW/v5iY4LPPWO5bA76EMdjrmMygErPN3dSnUlq92p7id5UDCdh
 qZkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414814; x=1798019614;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EORD6feofv6ukFDg08PVqE0xKJhH+RRnyl7ISddVELA=;
 b=xEMyJ3z+UTP+MUbX5iKE0TSvE5gO/a4whtznHWUbW//A8IWVdlcWmdXJy+kUnita7I
 19IARULWRnpkmKTdF2HnDDEhBqrWObKJ5ycdjq90qzvg8SyyWcgEIx8aQja5trPhZRIl
 y/8b6Hjnu3XhrtQiOl7X/IndpLApYLyxVHz2do6pojmZz8pWrnoYMxUMnatX5FiuFcV5
 3ElEF9NhBG1ALVaCLwsZAK6F3YsRmEmWXJXt2NylfxYMbU7lYNERTnUuXxhOZB0pjjG2
 nWjGChRXY5ern1xs6LCTRcz9CH2tyoaTI9TOVw/JCG1FzFIm5Ou2elT4v84lMgsHL8be
 i3ow==
X-Gm-Message-State: AB4q+uGRn7ty3I2A3qZO4z04PTE0vmx6oyYMzUFnIYYueV17cwFcoJ7F
 B23K/fPKKQ0d8/KBjSkZ6JARros3lRssL16FrMolpFpi8fnMU64zpXUz1icVo53zuM+rq/nLOe1
 EJew1
X-Gm-Gg: AZFdTZdksyWiYRbB/skEpiPaKJzhTdzdBwCtj+K3qDnm5assHIvSoLGTMl3TBOJtoTd
 L5ONvHWY9fm5Sf9sFQe2DKdrasCFFZKIIT6inZYveexPbqAadHtECT8nv5slLnMw0Cc1Y4MM97E
 YBQFcsPuL06es0hVZseL6LGWFaykVb7Vxdd4LRRuMTbupq00rdCqivXur9Ec0c6mFTUoBo1QKwn
 UrKf5e3H7q69s/mkAl+YUQlYWabTqpmSXcGv7s90ATpAaTenNz9Q2NlaBOr1kVHcxwBpw1fsvcR
 FJQeAoR2NbFaU9FmiH6h+cj6EjA/+yv3ybHa+JZAU+wNxfVpBwvKytojDhBIVy3R9FiqNmrSn+U
 GH/aA/HV1f2ennlcZbiKkC/ajXqN0VihlY6j6kXUhiK8Aw9MDCV3IE8VrHM8Q/DzjKhaiEomRuO
 E1J/c6TB5K9DJ5jZCs6HkICo6Sp61XimW72UhFK5KqqAAhUTq0aqcrm6WyaUx5e9urJITtjMj+0
 eBv8A6mb20qDYcziHKuvXYCU9KgxnatsF8AfrWPdq9WW36pv9Avyjf1yylJE5gl4nRMYzY/S/b9
 EFSocS4pudW0TvfPHpVfhwvMGcH4qt8MONDuHG973cMCqsZHzWc6rBcwy5QFiei8w11RHVLZqRO
 vDT+H6yX2mAhKtxeY+4N3gam6s78Eu4pyCjER8lyLciW+afAA4TyS
X-Received: by 2002:a17:906:2689:b0:c55:8120:fe58 with SMTP id
 a640c23a62f3a-c566e4286c8mr159535966b.1.1797414814408; 
 Wed, 16 Dec 2026 01:53:34 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ecf159sm61625166b.59.2026.12.16.01.53.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:34 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 24/63] usb: dwc3: import from kernel v4.20
Date: Wed, 16 Dec 2026 10:49:36 +0100
Message-ID: <20261216095016.1971946-25-anders.roxell@linaro.org>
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

Sync Linux kernel dwc3 changes from v4.19 to v4.20.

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

List of commits: git log --oneline v4.19..v4.20
Commits imported:
38317f5c0f2f Revert "usb: dwc3: gadget: skip Set/Clear Halt when invalid"
2fc6d4be35fb usb: dwc3: gadget: fix ISOC TRB type on unaligned transfers
ba3a51ac32eb usb: dwc3: gadget: Properly check last unaligned/zero chain TRB
08fd9a82fda8 usb: dwc3: core: Clean up ULPI device
6af19fd10595 usb: dwc3: Fix spelling of 'optimizations'
87dd96111b0b usb: dwc3: gadget: Check ENBLSLPM before sending ep command

Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 drivers/usb/dwc3/core.c   |  3 ++-
 drivers/usb/dwc3/gadget.c | 42 +++++++++++++++++++++------------------
 2 files changed, 25 insertions(+), 20 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 88c80fcc39f5..2f2048aa5fde 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -756,7 +756,7 @@ static void dwc3_core_setup_global_control(struct dwc3 *dwc)
 
 	/* check if current dwc3 is on simulation board */
 	if (dwc->hwparams.hwparams6 & DWC3_GHWPARAMS6_EN_FPGA) {
-		dev_info(dwc->dev, "Running with FPGA optmizations\n");
+		dev_info(dwc->dev, "Running with FPGA optimizations\n");
 		dwc->is_fpga = true;
 	}
 
@@ -1499,6 +1499,7 @@ static int dwc3_probe(struct platform_device *pdev)
 
 err5:
 	dwc3_event_buffers_cleanup(dwc);
+	dwc3_ulpi_exit(dwc);
 
 err4:
 	dwc3_free_scratch_buffers(dwc);
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 2b53194081ba..9f92ee03dde7 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -270,27 +270,36 @@ int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned cmd,
 	const struct usb_endpoint_descriptor *desc = dep->endpoint.desc;
 	struct dwc3		*dwc = dep->dwc;
 	u32			timeout = 1000;
+	u32			saved_config = 0;
 	u32			reg;
 
 	int			cmd_status = 0;
-	int			susphy = false;
 	int			ret = -EINVAL;
 
 	/*
-	 * Synopsys Databook 2.60a states, on section 6.3.2.5.[1-8], that if
-	 * we're issuing an endpoint command, we must check if
-	 * GUSB2PHYCFG.SUSPHY bit is set. If it is, then we need to clear it.
+	 * When operating in USB 2.0 speeds (HS/FS), if GUSB2PHYCFG.ENBLSLPM or
+	 * GUSB2PHYCFG.SUSPHY is set, it must be cleared before issuing an
+	 * endpoint command.
 	 *
-	 * We will also set SUSPHY bit to what it was before returning as stated
-	 * by the same section on Synopsys databook.
+	 * Save and clear both GUSB2PHYCFG.ENBLSLPM and GUSB2PHYCFG.SUSPHY
+	 * settings. Restore them after the command is completed.
+	 *
+	 * DWC_usb3 3.30a and DWC_usb31 1.90a programming guide section 3.2.2
 	 */
 	if (dwc->gadget.speed <= USB_SPEED_HIGH) {
 		reg = dwc3_readl(dwc->regs, DWC3_GUSB2PHYCFG(0));
 		if (unlikely(reg & DWC3_GUSB2PHYCFG_SUSPHY)) {
-			susphy = true;
+			saved_config |= DWC3_GUSB2PHYCFG_SUSPHY;
 			reg &= ~DWC3_GUSB2PHYCFG_SUSPHY;
-			dwc3_writel(dwc->regs, DWC3_GUSB2PHYCFG(0), reg);
 		}
+
+		if (reg & DWC3_GUSB2PHYCFG_ENBLSLPM) {
+			saved_config |= DWC3_GUSB2PHYCFG_ENBLSLPM;
+			reg &= ~DWC3_GUSB2PHYCFG_ENBLSLPM;
+		}
+
+		if (saved_config)
+			dwc3_writel(dwc->regs, DWC3_GUSB2PHYCFG(0), reg);
 	}
 
 	if (DWC3_DEPCMD_CMD(cmd) == DWC3_DEPCMD_STARTTRANSFER) {
@@ -389,9 +398,9 @@ int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned cmd,
 		}
 	}
 
-	if (unlikely(susphy)) {
+	if (saved_config) {
 		reg = dwc3_readl(dwc->regs, DWC3_GUSB2PHYCFG(0));
-		reg |= DWC3_GUSB2PHYCFG_SUSPHY;
+		reg |= saved_config;
 		dwc3_writel(dwc->regs, DWC3_GUSB2PHYCFG(0), reg);
 	}
 
@@ -1072,7 +1081,7 @@ static void dwc3_prepare_one_trb_sg(struct dwc3_ep *dep,
 			/* Now prepare one extra TRB to align transfer size */
 			trb = &dep->trb_pool[dep->trb_enqueue];
 			__dwc3_prepare_one_trb(dep, trb, dwc->bounce_addr,
-					maxp - rem, false, 0,
+					maxp - rem, false, 1,
 					req->request.stream_id,
 					req->request.short_not_ok,
 					req->request.no_interrupt);
@@ -1116,7 +1125,7 @@ static void dwc3_prepare_one_trb_linear(struct dwc3_ep *dep,
 		/* Now prepare one extra TRB to align transfer size */
 		trb = &dep->trb_pool[dep->trb_enqueue];
 		__dwc3_prepare_one_trb(dep, trb, dwc->bounce_addr, maxp - rem,
-				false, 0, req->request.stream_id,
+				false, 1, req->request.stream_id,
 				req->request.short_not_ok,
 				req->request.no_interrupt);
 	} else if (req->request.zero && req->request.length &&
@@ -1132,7 +1141,7 @@ static void dwc3_prepare_one_trb_linear(struct dwc3_ep *dep,
 		/* Now prepare one extra TRB to handle ZLP */
 		trb = &dep->trb_pool[dep->trb_enqueue];
 		__dwc3_prepare_one_trb(dep, trb, dwc->bounce_addr, 0,
-				false, 0, req->request.stream_id,
+				false, 1, req->request.stream_id,
 				req->request.short_not_ok,
 				req->request.no_interrupt);
 	} else {
@@ -1461,9 +1470,6 @@ int __dwc3_gadget_ep_set_halt(struct dwc3_ep *dep, int value, int protocol)
 		unsigned transfer_in_flight;
 		unsigned started;
 
-		if (dep->flags & DWC3_EP_STALL)
-			return 0;
-
 		if (dep->number > 1)
 			trb = dwc3_ep_prev_trb(dep, dep->trb_enqueue);
 		else
@@ -1485,8 +1491,6 @@ int __dwc3_gadget_ep_set_halt(struct dwc3_ep *dep, int value, int protocol)
 		else
 			dep->flags |= DWC3_EP_STALL;
 	} else {
-		if (!(dep->flags & DWC3_EP_STALL))
-			return 0;
 
 		ret = dwc3_send_clear_stall_ep_cmd(dep);
 		if (ret)
@@ -2250,7 +2254,7 @@ static int dwc3_gadget_ep_reclaim_completed_trb(struct dwc3_ep *dep,
 	 * with one TRB pending in the ring. We need to manually clear HWO bit
 	 * from that TRB.
 	 */
-	if ((req->zero || req->unaligned) && (trb->ctrl & DWC3_TRB_CTRL_HWO)) {
+	if ((req->zero || req->unaligned) && !(trb->ctrl & DWC3_TRB_CTRL_CHN)) {
 		trb->ctrl &= ~DWC3_TRB_CTRL_HWO;
 		return 1;
 	}
-- 
2.53.0

