Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188F5606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hnHsMeyb;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=vdB5IpQi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E698681211;
	Thu, 24 Dec 2026 12:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7-zq7uzZIgcy; Thu, 24 Dec 2026 12:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C6BA8811C3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114228;
	b=PDHg1ZNHEmQPO7aPRyG+8BquC+FfjUN1e3et4D1Rqlxxl1LGEKKuInnMVwyOlGsZsLAv
	 5+EbVSZAb7GFy6n36fPvgKrYExcYGdTJMrGzY/STWvuEq8o0fxtCIJFCfHljGG9j4YX6T
	 JKIpA4M4L0MMUfl/lud8PYWZqWQ+GVUlc2Bt3tUq2srw12N8NH+7YLPqy3K1kA1ciPXcY
	 t5ZiH3L2gC8oRi1JkA18OruHyMnYTFQ76eO8WvX/jhykzdL1wnDhHhHhZoSMep18QxVvQ
	 00DGSW7yjR6MDyDfXdDKCILJ13AOfwFBaCsFAs6OMbIvk6xAPkBSkuylb8ONcnOqiHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=a2kIqy7iguMSY5vat1Hju9en+qQLBtgWxnRwk0rHHn8=;
	b=ovyKcJcD1fDTXpWFmYOjDW6d1d3PmEoX01WPA+xYfmbXIxbIr92V7pIOGbrWC1FlCr1t
	 CuaVAzKGMMWBF4Tbv3nfDju2EHginNE6sU55VrZ4EZx/bmlCBR+qXTb2eLXUsrUm0aiQe
	 L0SZRE9LUHLRFMZASTsdYhoMkpWn0Gw3DFh1c4y/DlmzzKpFsi/ISgLKKpX7oD68MOMYG
	 BBkrXlw5Dv2978LDARSsCMH98wJnFQoPj1BlIIi7XZVkRsoO5oPO2zHiiqQTee6sLojRu
	 R00OYe93FNAS4jqaSYtfniWD9djPS/cEhHIcMlyXnmS0DkZaYpJVuMRpnpeX8qHY4Cw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=vdB5IpQi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114228;
	bh=a2kIqy7iguMSY5vat1Hju9en+qQLBtgWxnRwk0rHHn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hnHsMeyb8avblHwj0bYv7CZaGWSOyKsDzaG8LEKGEtDcZkRyRSrLI7CXVKxcH2aqf
	 hggMXrPbyqSF4KGRhp8R8dN4VOHCeYzDVbeUPnFzl5CgfO/p/lCIYkaR2uJDHE32Sb
	 UOsGY+6CdMngRHxiniKcjS9FXDMxQ31SIN7OSjsZxfcKZooI5A2I8IsvW0fxN/MJCU
	 0iAqLQlG61CDbNbhg0T2kJVFIv6v/MiDGlK/tBX3bVPJemsTASvNjYwoerVa6N/S+j
	 aN+0/re2xvYyAZRvSwiy5GwPP85yNYSBu0K1dXpJd/a7h30/tO5wOtEX+lDDYyI/s3
	 pSPKRTiUM3LXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C6BA8811C3;
	Thu, 24 Dec 2026 12:10:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 537DB389
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 43077811B9
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wZFOZ8qM4ui1 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 91E5F811EA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=vdB5IpQi
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 91E5F811EA
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso24597645e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114217; x=1798719017;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a2kIqy7iguMSY5vat1Hju9en+qQLBtgWxnRwk0rHHn8=;
 b=vdB5IpQiPSlJWqwglxQ08uQiroVFvE0bwVq7F9EcLx8m+TIPwtSPCwGhNrRhipiCB/
 4wNhYCqQlX4KM0kksXuLbqz5fsY8YV548/xndanluVF8XZxRvYpftpHXDS0scUgg/rQF
 WwSZqR2IxgmahkwGRKfzoVNbPwpagK/GP8hkaSLjtPzZDkn3i+lPgyApriWaEwO2u5H3
 LAGfiOMb80UYiHnEdjGtUrGGma6xSAl/tIN3Fd2rjak4apSZGpfSi7e9Z0fmrC0no9tU
 yoaSbBi4nN1SMC0yOfk0N3gDdjBdBiylWEbOTC4ky2fqWlTpntAc5spFJvpDDRXgtlAL
 wmsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114217; x=1798719017;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=a2kIqy7iguMSY5vat1Hju9en+qQLBtgWxnRwk0rHHn8=;
 b=s5wM5iSJke7Qdrh/9xdrexq9mAYEFims5rAoCh5Nm4l0pSWzd187I9YzIYthrNWIuD
 R2AntRMOlBx9te6TmYBVOq31WUc0FRbxNi4UYS4I1NxGu05UhfAcnNdKmI1PRTqatOiR
 9NzoZBje/hcOXvoXYjSdHp0hm7B8ZajqCQ7ijtor6+DPkc1CUyC6cUePheVzeZyRgi4s
 wILQ7LXSMz4HghAUAiPSFgJNKP76VlkV37U5kgiy3NZ+X/i7dLNt5nOvDC6WhxiVJ6Nw
 goDRczomHoW5b71o1lQikBQYp6AnedpmXcc1XYyZRccCjOaiCTs1Nj38dOvB9asZVfe4
 vyRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEqrE6NZfm4zZS4i4Mq3f5H/oo8ogd3Ldf+AukM3wVNqgsv8n9bUjbXPutaMu9wGV4II9Fh++w=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF+eqvU4Xw0v6f6qRCfmQfeGUgp3jRo1kOKnhu49rRLlcVlxf15
 B0S5IrDoJbA9snwGEOE0Ub8koWZ8WuPb7tB3kvZTOZmZNdnMM8hD8PhyQLLCT1g+Ds8=
X-Gm-Gg: AZFdTZdtB6LOR1ys+BjJpl9rtbl11WfNyb6mBhxdiCbzGWixWG04aWSIo+zt2XT+4Xc
 /Qq/UtRhRHPGna+KpsAAIdK5jK89sJxEpP9Yh7BXxqQo8rB4WnfXtHNIP9wwH+8mNJOa/i8C7Mt
 0KHWgV8Akl+YsKybCwUw8AlaRwZqB5y04JKGveNksGI28spOcidc1SDcXwQdM+65ihH8uoRicQA
 7t11tg4OiDaHNk+Qy20TSI6c1b7Xprezu4W0Nq56X8uWTpPeF57bQUO46U9BTgd+yJNSfITmCbj
 kpo5XgfTEwuQkwZlkqw8euOdgwIb8aBfM9Chu4sk5eJafQw812W6NHRxif+ULp3Qxo3rMJOOJi/
 WIKl/16hPxEqIUDElUxR2jQwWqPsa24Q5XOAL+3Iu5zTwf6F/pcfgxNXCbJmHWLk5nxnlY6MtRe
 sTcTPf5lVDpo3bMSilzOdY/kz3udGBRMqSXi+ZoMEiQRq5kzADhIRF4B1axMLHCWiaoAKE9adrq
 DWZT41TQi5DHr7whTz9cdioz1f0j+xMFxc535OMUmbVGOr9X3pgHrBui4x2NXgn5jfab08ZRqzq
 EMhKoyd7cSCSUebV9ZDXc85AJcw23lLtQcMxhbqi//9Kt1LxEEFwGqaAj+95vVtvI8/WhYoaZVO
 HKI8UAGboJJTM2/WAMSxXyinl9B1y3J4V8iARlYEId7CpXIXupMeagrspmF56tdgzTrwlAr289A
 9hCbdfrQ0kpCi2U4/cWPUvweJu5ygEiriDP4iv5OzTQmQtc6IWatBSuFczb2dWvh7UZ0DsHoyKu
 EN5s6cRXw==
X-Received: by 2002:a7b:c311:0:b0:4bb:5f12:336a with SMTP id
 5b1f17b1804b1-4bdccf5624cmr139478785e9.10.1798114217707; 
 Thu, 24 Dec 2026 04:10:17 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:17 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 07/13] mmc: atmel-sdhci: add LAN969x support
Date: Thu, 24 Dec 2026 13:08:30 +0100
Message-ID: <20261224121002.254921-8-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Allow the Atmel SDHCI driver to be selected on Microchip switch SoCs
and add the LAN9691 compatible.

LAN969x provides the GCK rate through assigned-clock-rates. Leave the
rate override unset so each controller uses its device tree rate.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Leave the LAN9691 rate override unset and use the rate configured
  by assigned-clock-rates.

Changes in v2:
- Patch unchanged. ARCH_MICROCHIPSW is now defined earlier.

 drivers/mmc/Kconfig       | 2 +-
 drivers/mmc/atmel_sdhci.c | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/Kconfig b/drivers/mmc/Kconfig
index b8735bb1f56..5d71740e172 100644
--- a/drivers/mmc/Kconfig
+++ b/drivers/mmc/Kconfig
@@ -596,7 +596,7 @@ config MMC_SDHCI_ASPEED
 
 config MMC_SDHCI_ATMEL
 	bool "Atmel SDHCI controller support"
-	depends on ARCH_AT91
+	depends on ARCH_AT91 || ARCH_MICROCHIPSW
 	depends on MMC_SDHCI
 	help
 	  This enables support for the Atmel SDHCI controller, which supports
diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
index 08d79d4e75a..10dd81420f4 100644
--- a/drivers/mmc/atmel_sdhci.c
+++ b/drivers/mmc/atmel_sdhci.c
@@ -168,6 +168,7 @@ static const struct udevice_id atmel_sdhci_ids[] = {
 	{ .compatible = "atmel,sama5d2-sdhci", .data = ATMEL_SDHC_GCK_RATE },
 	{ .compatible = "microchip,sam9x60-sdhci", .data = ATMEL_SDHC_GCK_RATE },
 	{ .compatible = "microchip,sama7g5-sdhci", .data = ATMEL_SDHC_GCK_RATE },
+	{ .compatible = "microchip,lan9691-sdhci" },
 	{ }
 };
 
-- 
2.56.1

