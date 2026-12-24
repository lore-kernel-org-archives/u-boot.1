Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E542F606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kD+IQcSH;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=Sgs6cKi7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF69A60C18;
	Thu, 24 Dec 2026 12:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DUfMLqRsQ1F0; Thu, 24 Dec 2026 12:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7CAFD60B4F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114225;
	b=qy7cfF69BoAwwYQuhGX+HCIgYLKerRgnBbyAkkVVq32pwf9UnQlVlL+HizSHlR5bZSQC
	 8VIL7+Kb1l4IC0bLKkPtVG/hCOCm7yPFYk/P0lUJYEh/iX995C5cB4dhdFOn6I1ogFMW5
	 3GdHc5e0lvn6yTiVOLUdljcFgSsOeHgQ91PGnLD4RBTYNLgb1Vsv85A6C21nVjIie3JX+
	 NHm0X8AKYa7ZVjIwFFizTDfro+00AymN7XyFkSXExZ6KhYna0xFIlC3a+heNE1kVjHX2M
	 VG+4D2U1gL2/JwUVF1cn+HU0ab/Y0eSgJrRzdhCeENp5MOW88mdikoOqsvD/YKpNnaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xHmY99CLaEDfNZC98Ae3ZnItyFqzx61hcaWxfP1Bblw=;
	b=n7CXI/0BNQOXkjFMnM7YWPCdK/UN/jw88hgmtLJk4q16V4RvnJHbsOuXJYS67KpuUOXw
	 cRs1mU4DNcAPuYqozqqOlmLZcMqMVLJ2OI2qyHFbN5inDk92QQSSIz+ZYzkSBnttXo7hN
	 scWlu7ICPIYVOfFWMEh1NVNRFOK1iwhVr0UfAFpjwRzLZnU+G3lMsBGQR+vQVZn5s9UQS
	 qxYkwv9Vkn3+ymr2IwKdII6LnFU2+pflvEHfnV6qifGDQe9cl7fNivlfy5rfipm4CQ1Cg
	 AcpoxanmRMHG4T61Udc4dpWx4o0B/N6tGfOmPUIJ98e1jAG9Gmzh/a6vkIIjFwu2Lzw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=Sgs6cKi7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114225;
	bh=xHmY99CLaEDfNZC98Ae3ZnItyFqzx61hcaWxfP1Bblw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kD+IQcSHfNgqa7Vx3paQERz3JAqipN2ee37bqhZP9gY+8nViPmXrS+fxWcrzHB46Y
	 025mYyy/1iNaptbtyiOLHNUTnsdWg9tPmSlN3AdyoiyXaJkUGBF16iPuTlkRJCyUoY
	 912Tw+ojwayIiCWB1LaGBhfuVFaHivtyCil+UTYKUU6Wp63gnjORLHAhRQAlITfsov
	 XAm0voykOe5WGafqONTCF9eBxlhblkZncR2o74ea691kgbeichiL+b83OPto1X1PbN
	 o2UJ6As+ch3A4VmaIJDKDhGDVNn0Sg9dwdtaJPYu0ClH9atI7vpzS6hSj/MH/a3o+Z
	 X+9AzdJ58HtNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CAFD60B4F;
	Thu, 24 Dec 2026 12:10:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8C4E3C4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CEA6860B6D
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q9ZFSRjOMpZy for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AFC1660BA6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=Sgs6cKi7
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AFC1660BA6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:17 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4ee39ea767aso2265403f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114216; x=1798719016;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xHmY99CLaEDfNZC98Ae3ZnItyFqzx61hcaWxfP1Bblw=;
 b=Sgs6cKi7R7jbdjdrtmODtCabgbEVuwI2yxjJHZMEaCaGKMuzDZsSo02TbqRL83xK+9
 yRHHRtAxpqE39BCagpNdoG4yqOgNyrcXQbAq2dy4bhYUbhDqmtPArN6V2P4sQoDiLSMf
 hAjjX0StTzn0aBXUBE8UjnL7mlTABtGSISGEQD3oz214vb80X9NRix80SNuREZEx385f
 siRpDNwvDLc8TuZS8qOs43MyWLXqUhELbxobQk/8oAJPg3Y3Y5GHJY7Hd3xZ+MM3rMII
 QJt73ShmogO125BXL18iWFFqFN3Qc9oRJdaFWYTDrnzdcCY0olpJ3bdnG4XQ15X4bOWf
 tRZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114216; x=1798719016;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xHmY99CLaEDfNZC98Ae3ZnItyFqzx61hcaWxfP1Bblw=;
 b=VV5fDnZoBJrxDslMVv6Fs5B+zzX7DGEsk4uCgee+hQnRyNI1PmmR9c7OwVGy+DFBCl
 xOGFJyftp2KKAzKMF+3evb0mFlxKMm43okiABQzDOM8VKM90bvsfoofhR5eWg+lTgBRH
 pnntTX3hBLBxazYkf/7UeYyLlwurY5+7ertLnG0zrIkmdTZ11fzfhG8ZzwoYoNPbZ3oy
 lu3dfMe45QjvuMVLDVNYmqGp8ZgD0JFK9Srh57qCAufdzznQ5snxixAQBzWcX9Ex4VJU
 EaayRIjBVSN103n2hQdh2xVdoPaPcFuZVVuCcTOoVdq39V0fzpbQ+5/H0AivP0S8qFns
 CJKA==
X-Forwarded-Encrypted: i=1;
 AL+hErHQIL6A9ebcwtEfeZzoykS2UiJU/bJ7GkrlYJKWqjpwtT9c5ds4b28cBuhSaFKBG4rBWbtIxvI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGgygUrJDRvsRACuC1cw7gOhpaTH89Dkpj4dsRqpopOeZ9P5rmC
 XXuisVlQfW0qPsT4yis52b6NNeGq5Qgnjf0DKK/vzGVQIrhy9ccwO49BGigX18G8CFw=
X-Gm-Gg: AZFdTZfWPRR9rewK4zI/c2hLP1omZt+KUGfkt3lTPcuvxj/OM1LkB1A5xg9zm6vARgp
 SFCn6jFdiy+vD/Sx98Lzl95gRNvMRPTaa6YlwUaGRhcHEsMPaZg5sFaOlUPdrTEwekBVoFarkll
 F6TkoJdgLbEw4RaO2QNJLBE3Bq+2FWcvzCpU8mud0WIjJ+g/O9xSNJbmQy9HNTpmQFvgPRNRxIC
 F/RffufD19BtjhuFT/Ae3Vlsxqs/PyCah5ZJFFA1l1+bsSP69DuiC2gweZBLn//rDz1UVpox93e
 bNTty13/BAX/MWIUlpzZT/fq7peYO0woG3gMtBPduMHyiYonJis41rSPXfI19nyXZzB1kgbR8Gc
 +LDqsVdHJrKCAkc24B1AKWNl9s+xmJSFFdwOD5hx0hX70tPULCd5hUinapxYNXmkeH/llEDxQF/
 LoFW+pNTFXTxNQlHYUPS9ZVbxyG//LAynCcgCY4FNyAR8GCJItq4RtMQH/SkmcFoQNmqiwIIpgh
 xSdxM2/OYqz6TzB3EeH5ScUMt2HdNnw/UlwynEY1JpX3eXPx3c/xyhnhJ+QKOGC+H+vn0p86cv4
 PYKt99BZRxmlU1qPwuzCEDf3/IrrY9lSM8XSDQ1WrX1u2IDlRcssLxxhRVqXIpXB85brNjoOIqh
 VFDMMFbPOywARjQkkLUDL1rVcWdMKApAwe4xkpenV8+gQiQfpzk5qsg12PEPZJ8av7attYAPDCb
 0+lu2NHFl1rVYH3NqaYM8vJxlO18X2dppbbWGWc6nnsOT32pLR2BJ4ElcE06GI+Q==
X-Received: by 2002:a05:6000:3111:b0:4f1:515c:6e98 with SMTP id
 ffacd0b85a97d-4f1515c7422mr2708421f8f.19.1798114215677; 
 Thu, 24 Dec 2026 04:10:15 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:15 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 05/13] mmc: atmel: remove duplicate depends on ARCH_AT91
Date: Thu, 24 Dec 2026 13:08:28 +0100
Message-ID: <20261224121002.254921-6-robert.marko@sartura.hr>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dependency on ARCH_AT91 is duplicated, so drop the extra one.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Patch unchanged.

Changes in v2:
- Patch unchanged.

 drivers/mmc/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mmc/Kconfig b/drivers/mmc/Kconfig
index b3731dfe4a1..b8735bb1f56 100644
--- a/drivers/mmc/Kconfig
+++ b/drivers/mmc/Kconfig
@@ -597,7 +597,6 @@ config MMC_SDHCI_ASPEED
 config MMC_SDHCI_ATMEL
 	bool "Atmel SDHCI controller support"
 	depends on ARCH_AT91
-	depends on ARCH_AT91
 	depends on MMC_SDHCI
 	help
 	  This enables support for the Atmel SDHCI controller, which supports
-- 
2.56.1

