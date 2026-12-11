Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C62606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YIQl/RiL;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=k760LH/Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 70CC140B44;
	Fri, 11 Dec 2026 13:38:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zdgZGdjDqRFX; Fri, 11 Dec 2026 13:38:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA92D40B41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996283;
	b=p24LMVDaPWtTKrw2ce8CTZ55wvfEZgDPxPPkX7MoxGMdvJ4FNpXaL2U0Gf/Xr8XuvI4u
	 Ov1BaFQnU/hvox/jKYspLjL6wTjiGyxPqmSe8dZrJQWG7ZLY4ALH8Ubq9CjtsHjjqWXk5
	 nqqNm9gCb1k1lNH8Bc6a2GDfHDfk+RmWftejAMP7wZasL0Lb9O7V9v8ey/mrA0Kz9XGQN
	 PSYbg7OaLcBxItr7+vCftGtBLCm1LUkBwBfPvAcKPDcFf2kPX8UwXnRG2w6zuonQ1NW1A
	 Lv1ACRSDv1xSjI05j1ESYvCfw8jiTab614+jPXM0dnzB/FZ0K0PNuCw3GrXx/o71IZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996283;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2DCOuOc7RkdDJqjYN3U0OHioS6iklYzU8eBGIvTCrDg=;
	b=Hq+1yIOyGuILtIlOejgAWO5C7l+GMQLrgulU1ov4ahybkVnx+r44u4vlcijDJOoJpYVh
	 E3+U27RbXrK2Y/KU5JQijZQjglJxclNYYFnlN3tthP16AJPsqSfkVPdnrKWQ83sjXWi0z
	 bDl28ois3YlcBSh52y7Ipq4RuXx9gbSnX7Yks86HeZ4rnKDjN0L7sRG2BrkIOKummeNmr
	 bVUaRWM+0Gg7kO17Kc7qc3fbLXhgpVExIGdhS33qUWcyOQGcLykM2e5o2zkcxuj9rbwIG
	 kuY3EomD4ifAWZmo8yvq7hcO7h2JhYup8tgj67BDoT8umKTUNUexbFq5JBQ8GgIL5Zw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996283;
	bh=2DCOuOc7RkdDJqjYN3U0OHioS6iklYzU8eBGIvTCrDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YIQl/RiLP6nRqb9N1/TBDiASlCvG659cTxWz99PVmobmnseDAldZTRjIzWD/ca7mK
	 JYGTQDiPTV51Ikl33nOGtqEWAS9F6Hs4stL0eGKzW2B0jYS5P37swD1DqGz5eu5d+1
	 DqPvqyumiGMSFir35OHwyNOb63iRuvdzTYYjqEnLWlEQEv8Cij94IP31LmFNUzH7zF
	 sK5r2+09SZVBIifg9tbFA2kB9xe1ypiDzgCeYen/xOgBl7JiGSx/rqDeQNdi4HT9jK
	 AP4lIcdWV2pQ26Uc3tWca+2eCUhHKST8N5HEf9zJOEASRIutprWYsIM3aM5+F2l7ts
	 8uwsEkdKGzWLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA92D40B41;
	Fri, 11 Dec 2026 13:38:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B5A7BAF2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A7891406A6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hDDfMKKvfD79 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C38FF406A9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=k760LH/Q
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C38FF406A9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:52 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so7276055e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996271; x=1797601071;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2DCOuOc7RkdDJqjYN3U0OHioS6iklYzU8eBGIvTCrDg=;
 b=k760LH/QZ2VYKGT7l2F3Q2AslZkOnUs+xjspkXj3rWS+Ibfm1NHqZjhRTGl7idZ+NX
 hr9PRnhNRdmIPIfvnIDlBMLxpIPSwPrE6ZQmp3oCKLvh/4VTkhFKEBlA/JBSacG/erI5
 tImcOB4blzoW0aS5kG2h6ULpnKGSTiT8QSFfwIuzME53E4AS5wnoM2MPyaZfh7y25jAv
 OY6KKIxYVPjJSFlpksYUdDM7X4qPsTcD93QyWidKQYSvQl66DwCQBMWgTEdhkHv/QeIq
 Ur2uBTJUIK8AH4/STY3v1mYCOHPe1+g48pKIAmZXgk7BQGd2EsSFrNI7A5SSY21CnNQM
 BPMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996271; x=1797601071;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2DCOuOc7RkdDJqjYN3U0OHioS6iklYzU8eBGIvTCrDg=;
 b=VGsiVY9AN2+hmLMfOsElOhHLuaCs3mPI+jZ8E3A2xc1LrtgRUnZpBQ+EjXbVPTEX34
 +NzNo/7TcOa/IQbEKhMYcADjsd4SlZqpZrb6QF1ajG/R3O5940VkAnWryB8XRXv2z4mj
 KhjVE1Kzv5CveTVKP4rnGphZ/wZv5tissVa718tsJLA14y++fx+1hhcs12/EkH+IVajx
 I/S/EdloYAR4UyroQiEj5FQI3G1Bxrf5m3X05HU+LDRzvEd4ihPOV6soU7kefZRrHW49
 fsJ0mF4W6azMraKfalfoOFpugYttskf0UU6PVj8tqMwgDxmPMdV9Xj1o5XciWFY1ReEq
 L2Cw==
X-Forwarded-Encrypted: i=1;
 AL+hErF103fGVkRqUnnhG5o+asrPPSVmhGtY/kuHaYbhBYyZF+hSu41dJE8geFUUQpPCtoQcSA3kTMA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9NH6PzLzChr4j/hAeSAQY2VArOG2g7NlAU6wPO8NK+k0/KPyMW
 KHz2OUK4aB67sEbXsMQRt7HpcTYJVRotR9d2rArfqSKqWVPf67wxuV49pqqlAkYd9+o=
X-Gm-Gg: AZFdTZePLFkbx5y/nqGaft+EHm38CgvKO4si0bfd2bK91xVc2K//ksaPBiRatpAiPdS
 /z5Aahv5vsf1sQtnZ0Od+AH/2jkHJY0ESujzD1Bbl8/SomSeZ8w91zl2G+Wn79dGFicygfaghyM
 f4XRyeJowJBanbasDwtZ57JlzYixr98Yo91ZXmXyrbG4KUg7e4qQzDH39K5SI1zjLY/ALIrO17W
 /D1ApR047ZMvu666l8LFKshBd1nAq8t8OZOsayFm4LaQTk/kZELbasqCs5ZngifYTQBqC8Ldbwh
 cITW4SzfKM3+/ji4LTseoh7t7nPOvj2L7VdYXmQhLo7Q/qme9ruDMYMlG8CdSEYs1U41gjzIjEj
 I6r4PNmgey84+FJhoac6TZUU75neUyClYYAcemtmB1cfsmKxnMnQlGl26pTuRoFVuUSoBw03aDm
 lJI2t+N3OtUW4/sIK/3bY67IZGAMi/Xy8CiADwS6omN0l76lBCI4XAq5lym/A6KF7qXDc+LYcUR
 CO4HWLvXbAdTeqLfYMZgNmnbYD0XQrgMh/j47por0bfpz8qEidLeG6bXdoLWcZA46jMmgs5hi5X
 UaZ7aF6xl2mnFJz979phmdRRmTqM0SkUrbO63GXwi58rAEjH+X7T5xJP4gYxKGlPdYkAsi9SXCz
 sCfAEIHF8Qx5Esbinh9LYlqKua3td1GOvqmQlPsPItD51UsbhbUQIstzL4txleSNcxMo2WQqDFa
 opFr60SMLTgfOlrATSHS08CBk=
X-Received: by 2002:a05:600c:8284:b0:4bc:2f14:3821 with SMTP id
 5b1f17b1804b1-4bc2f1438a5mr24045235e9.30.1796996270830; 
 Fri, 11 Dec 2026 05:37:50 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:50 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 08/15] mmc: atmel-sdhci: add support for LAN969x
Date: Fri, 11 Dec 2026 14:36:26 +0100
Message-ID: <20261211133730.975206-9-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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

LAN969x is compatible with the existing driver, however it requires the
GCK clock rate to be set to 100000000 Hz instead.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged. ARCH_MICROCHIPSW is now defined earlier.

 drivers/mmc/Kconfig       | 2 +-
 drivers/mmc/atmel_sdhci.c | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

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
index 2b6d64d1425..712405e3262 100644
--- a/drivers/mmc/atmel_sdhci.c
+++ b/drivers/mmc/atmel_sdhci.c
@@ -15,6 +15,7 @@
 
 #define ATMEL_SDHC_MIN_FREQ	400000
 #define ATMEL_SDHC_GCK_RATE	240000000
+#define LAN969X_GCK_RATE	100000000
 
 #define ATMEL_SDHC_MC1R 0x204
 #define ATMEL_SDHC_MC1R_FCD	0x80
@@ -169,6 +170,7 @@ static const struct udevice_id atmel_sdhci_ids[] = {
 	{ .compatible = "atmel,sama5d2-sdhci", .data = ATMEL_SDHC_GCK_RATE },
 	{ .compatible = "microchip,sam9x60-sdhci", .data = ATMEL_SDHC_GCK_RATE },
 	{ .compatible = "microchip,sama7g5-sdhci", .data = ATMEL_SDHC_GCK_RATE },
+	{ .compatible = "microchip,lan9691-sdhci", .data = LAN969X_GCK_RATE },
 	{ }
 };
 
-- 
2.56.1

