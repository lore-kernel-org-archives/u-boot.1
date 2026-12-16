Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C75606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z+CwnmN5;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cXSkThi6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E86B94100B;
	Wed, 16 Dec 2026 11:33:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7C0LY6yaj8yT; Wed, 16 Dec 2026 11:33:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D466D410D5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420816;
	b=tOgszJqyyxRtVxwcHUuy1vo1s06Rs4G6ecO0nnzW7qZZhwMAm8C6m0TwWQHgSCsYoq0F
	 RiFBhfRxa7jvawBd9qdjDI3RDJ8mWyaY/vB5r/DcmPoP7u6c8cGwNeKN/EaqeVqylG23N
	 zCRr1jj2rYeC9oIHZRL4a+AzyxFMH+g1XkumZ7LvUCeyNTNuDAsVWH+qDLrWxAlglevnf
	 6CxbyaoRZd7dDLV7Ti1owtDra+wahCaItzZzIKK4SCf7o3GJGhiDHRJwVMBjbiG/cK+KE
	 Kb58g9aAyixWDwcoqJ5ZV05SM5X6vhHSscQkJTJbV1Bp5iz7tvIYPg1wz7VQKNnisNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420816;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=aaB9azxIljSGsyXBTTiFCJvVcq6IUfI8nTSqcEqFs6k=;
	b=FCqOMY203lkGmhNXNdGbSViTHlfgdE2HwX7ucAqOPIZjaqmZQa9AeIs+9izUsA79PJzS
	 LgUrnTIalBRAbqGHSZEK4/8NP+IV29zbIv0TICFtlLOEDKSDDnIXVNsW7OWuphZIoxGRg
	 QUgtiC2kdCcGDpw0MdVZz92az5jpc1bIfuwy3NilbIPknAhgNgI0vESWNxzNyC4tBVkvB
	 XIhJwwysuo/uyWSEFOB/6cUBuBOV0gi761nzYWWCCOiZQ9pMg4oAEtS1F6xQrLyQdLE+0
	 TMGv1zf70jSnkzpL1U0PPbq/Lyy1y6icjWc/2gcm4fMG29rujcEx5KHJ2wbFAJrNviQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420816;
	bh=aaB9azxIljSGsyXBTTiFCJvVcq6IUfI8nTSqcEqFs6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z+CwnmN5+3qdJ0yO9A9DY9H/rRK4390Fd6HlaHMwV3rG+IV/hCEDjFOg/2vwjYdT0
	 aP0qQzzHiqg+rACuUTdx+nng1mBb1gLSMILR8/Ltwc7flhLjP3b5Y1KYofElhbBtl4
	 JcKgkQNA/ilfqlwelvEsPoggl3lto57eUXrlglr8kYuoX9aLmA7duIwmjkqN+DCO42
	 DbY0b3U1ueukC7B2lp6ZWXA4o7wvCYUOX1P+Ng/e6JI/PGB2zH/a/pD52NoBBAAZ/y
	 +G9Xyb0qGXfvhZPZ9MTZD1TQEl+zH2mml4dqSE906uM73qOrgW6j66nt4MoY8fAqBa
	 0wg+EFH7fha9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D466D410D5;
	Wed, 16 Dec 2026 11:33:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CDA8C1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B3ADC82103
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Uhv9cYaqhFe for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C6CFB81FB6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=cXSkThi6
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C6CFB81FB6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:20 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c558d76a3fcso28748966b.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415218; x=1798020018;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aaB9azxIljSGsyXBTTiFCJvVcq6IUfI8nTSqcEqFs6k=;
 b=cXSkThi6G+5rIaUZlJDWkbPz/oWYB0NLovC2bYFGMtRdU5EmHUozbvpOPoMNrKZNGt
 5pzA2A/zXkCPpdOxvEOmtzkKar6/7xS/TcDhzclWhi0ELds4d+M6WobMGE/Rid7Kjkj0
 0HxwbeKixuQWuI9iA9nOxGDTX75CVoa3r+MLbNOv/XYjdn34D2T6k0sELNQcaZPp7iD2
 uoOwUJjezXWh5U+19XhrpKkFJmGuYENdOjfqo38g7NJjEcGoSsYHKglX3fH2aypAm+Z3
 Jyodb/R6rRreqXEiiD7hakAjvOUWknagghxyZ8z5daM66VBtLp7OwxZuUxnDRRSg4few
 leNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415218; x=1798020018;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aaB9azxIljSGsyXBTTiFCJvVcq6IUfI8nTSqcEqFs6k=;
 b=uiCWt1FCzxQGphQ7ht7+SN3cJOwFzag/2RigHrhfpONQn0k7LV79lCDrLDR9SUURTh
 KCxalWnkrbHd9CwNpff4K1wgtD7m5ib7DEU+pvhVQX+7oWu6Wltqq1vLyllGTnEoE9eF
 l/dDtVW8hbgBE4vTg/BJ9OfiNMqUwsLID0cm2u0lOKBTu2WzTkTYIAHnUPIJny7zkCt9
 IhG4dkxkTuGHT2x86pKL+T4rxGCgWA9Tv8x+9ubrfxiICPUg/iZ1QQWvoH3e5vb3D3jH
 cnswcNsRxWRo/tAqJY2Cs74WV+byFDYU5TxRMmhQniIeNlV067T6VS/Yux9w0Omec34m
 YATQ==
X-Gm-Message-State: AB4q+uF5puI2fiPYfRlnt7q30Eme1sD3dfgfkloXgsGoE3PcczRJhA5m
 45DaI+eR9FHGoY1UjezTqOy4vOeeO651LNg0BvofzfPzrXpycsqpe7iOII5EM2b2su8S5UjRGOJ
 cXElI
X-Gm-Gg: AZFdTZfBaRW93fJSY9GBxkvjuQUW3sXDPn1VutH510apWaucKrbTIMA4dmtIaQ+xCFF
 D541gkV2QL9DptvrZuDFXg82mnaKfNP/+hlh34Pm7ZvEbItPjxFi37YH6BeceacEzoVLg8zj4Xh
 GSdde62gRfywsuG3yH8/HtumX2YRlC5+z1iiUSrNVNH12fUEL2/k0yPMG4/unorRtAlJZ0P1A8R
 nebXxzTNusDnhVlOeYBgcyt/WksytMt5l3O7//SzB86oahkcjM/eZ21FvXA5besuj6NwpGpz8H8
 LRcdM09MnsJOYubYHfP1y6MbUNI6A/91nUYDy+rrtfZdwk8FA+MtLgbYuzKykk56bEmmk+yAb4k
 Hl2VZQM05oKYNy96vTFpyYgrzBZqrhZ4kekTL1G6egVu+Snus4D0vx4Q0og6m6zKGuDsSS7UR15
 9gsm1tk5L9wucn0Se+v3YW04YtskD7YNwEHWGeYRPCsXfOjVeCh18ss60hGeesH2/QFlp7+/piL
 PEPiQUy11m4sxSyiQt092YVlBgx35Sl0uy/q9w1C+o4ZBIuXQtPWt3Otx4+KwDxLaiqN/mNFFW1
 hnUZ2P39kVdBRZTCYgnzFdw8x1+ZjszOJEosMWSPiUen1OSDQaRDSESRFW+QAfAqFSZLjzFeIJZ
 qgpjJ7imO38r4xM//vlIJUhEe4xhUWSo=
X-Received: by 2002:a17:906:2689:b0:c55:8120:fe58 with SMTP id
 a640c23a62f3a-c566e4286c8mr160735766b.1.1797415218310; 
 Wed, 16 Dec 2026 02:00:18 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90714sm63123166b.13.2026.12.16.02.00.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:00:17 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>,
 Jerome Forissier <jerome.forissier@linaro.org>,
 Jens Wiklander <jens.wiklander@linaro.org>
Subject: [PATCH v13 08/33] usb: host: xhci: fix up after the resync
Date: Wed, 16 Dec 2026 10:59:34 +0100
Message-ID: <20261216095959.2079218-9-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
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

The resynced drivers/usb/dwc3/core.c has a global dwc3_core_soft_reset().
xhci-dwc3.c has its own function with the same name, so a build with
both CONFIG_USB_DWC3 and CONFIG_USB_XHCI_DWC3 fails to link.

Make the xhci-dwc3.c version static and rename it to
_dwc3_core_soft_reset(). Drop its prototype from
include/linux/usb/dwc3.h too, since it would now point to the core.c
function, which takes a different struct dwc3.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/host/xhci-dwc3.c | 4 ++--
 include/linux/usb/dwc3.h     | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-dwc3.c b/drivers/usb/host/xhci-dwc3.c
index 5b352866a5b7..ce740b8f51a1 100644
--- a/drivers/usb/host/xhci-dwc3.c
+++ b/drivers/usb/host/xhci-dwc3.c
@@ -51,7 +51,7 @@ static void dwc3_phy_reset(struct dwc3 *dwc3_reg)
 	clrbits_le32(&dwc3_reg->g_usb2phycfg, DWC3_GUSB2PHYCFG_PHYSOFTRST);
 }
 
-void dwc3_core_soft_reset(struct dwc3 *dwc3_reg)
+static void _dwc3_core_soft_reset(struct dwc3 *dwc3_reg)
 {
 	/* Before Resetting PHY, put Core in Reset */
 	setbits_le32(&dwc3_reg->g_ctl, DWC3_GCTL_CORESOFTRESET);
@@ -79,7 +79,7 @@ int dwc3_core_init(struct dwc3 *dwc3_reg)
 		return -1;
 	}
 
-	dwc3_core_soft_reset(dwc3_reg);
+	_dwc3_core_soft_reset(dwc3_reg);
 
 	dwc3_hwparams1 = readl(&dwc3_reg->g_hwparams1);
 
diff --git a/include/linux/usb/dwc3.h b/include/linux/usb/dwc3.h
index 9ceee0a1c9f6..e916275b9817 100644
--- a/include/linux/usb/dwc3.h
+++ b/include/linux/usb/dwc3.h
@@ -216,7 +216,6 @@ struct dwc3 {					/* offset: 0xC100 */
 
 #ifdef CONFIG_USB_XHCI_DWC3
 void dwc3_set_mode(struct dwc3 *dwc3_reg, u32 mode);
-void dwc3_core_soft_reset(struct dwc3 *dwc3_reg);
 int dwc3_core_init(struct dwc3 *dwc3_reg);
 void dwc3_set_fladj(struct dwc3 *dwc3_reg, u32 val);
 #endif
-- 
2.53.0

