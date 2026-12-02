Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB93606A334
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 23:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZE/2Ukkl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i94Qe6x2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD6D06FC30;
	Wed,  2 Dec 2026 23:55:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DWhkI9iVcOG2; Wed,  2 Dec 2026 23:55:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA1616F8F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796255723;
	b=N+NGTzPB3DPAzCL6MwokryOnCFq3HF53D4HvjAFX64uKrx/kwG4xM4k6Wf5SaUMZI2fY
	 siiYU29Mtf0aaFZSSNDG/pSssb8KYtiY5F3KsjSiTdAhnw0Z3sjmiknkFBghx+GATctTi
	 pxbSvzHHqoRGySua3HtKZRR3OyYH55QrRRPvdxrxAPvuNA5daDXaZJpXrdgCcpeRmpG2I
	 t7dxu8Rmu9WhlBKVrkARugpW53iBYoTLcO2BjDP1q2GjSAWTZ41JBuhobQpiuhPhOBpmU
	 DTkcTiY+5O+wFSf7BN6XgnqbOkghVCsrMPXgPGomYAq2dqHDv+RnOMUqlQ6Gww+2jYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796255723;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ra3PRfobI3be0pRt25BcErbEpNKIvE651h331epoA7I=;
	b=Dhkkh1b8WA9zmfoS4s+HnznfQhlQqRQl45uiynbOYNnH/FVrcGfqMvSaWwlJ5m1azA5g
	 8NEoCWEDaWH1c+Qknh3elXDwUeLS5hMYIWZWnR8VXcuyNgYS1yjvf0LZnXWjBbKkDuU6U
	 MnawUcpZo0W+7Udxz9BRDgT0/bmBWOjyXRcDqtAHWisf0OKTSE8JYhrQLiyAYQLp8Gkp9
	 jVpZ5a2ofQQjzetel5AgckH3Lj1DHXW/Xj4BWMUSA8+XQ9xppBHYZ3150iQBJOsikBkyt
	 yOHeOf/QN1qS06Kep5y3PURE8eK3GPQXXcLgtftXXEhWTnS2mTOTgEENn88SvDQFrlw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796255723;
	bh=ra3PRfobI3be0pRt25BcErbEpNKIvE651h331epoA7I=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZE/2UkklKsblgA5SjQK75PCrOudFvshCBngzeN4eB+dT6Gfv84njjFRk2fYolv/5e
	 6eKAFHZv19Suj8vpRvDho5NT28mwJB9ys4Z9Z+V0vBKXTC+YA9HX6m45SZSFYsCNqd
	 peTqRTMHtzOozej2e5E9TSVsvaP7QmLGv0GtBoFfRI7TXbcWaBAjlBunbr7+asru+C
	 ZFR1Dk8tSnvK1mnewPOgdHgFUZrh0xJYt1JlZYUa0rhoKlIWx6Jj+QCnkvY0bVC0PJ
	 mkM1ykSD5Vc2TOq1JKkaOigOgXEHkg1iF9G4UfpaBPgCn5P+RKBX6w8VH+YLunmE4A
	 qnKB/j0KDUFNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA1616F8F6;
	Wed,  2 Dec 2026 23:55:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D1A812C7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:55:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B766586E85
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:55:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nJDh956DRh2G for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 23:55:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 840EE86E7F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=i94Qe6x2
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 840EE86E7F
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:55:19 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-843b6f8e2c7so12612162a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 15:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796255718; x=1796860518;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ra3PRfobI3be0pRt25BcErbEpNKIvE651h331epoA7I=;
 b=i94Qe6x2SF470ei21sX114NDEIwc6PcbJ90ZR+Qx2eI9nr/Eo9iCHMc1uHsYC8hHzR
 lKlRGxLkBjG4og8E62W847fE8/FjyHydiqRmCan3vDUmSXIgOypK73k52zCgbUhAq/4o
 msCXcPcL4hKE69DybZ4SXRXooG8vnPMYZmCxsmzrEEa0bRzva4RE9GE25wU4j4u+ZL0K
 dAYEp+8GAwnZVFnqzPT56FjGc0WML1x3BjIqFgBxU0UBPq8xRHdJv8PJfhWyKWpzPQe/
 PskLQL6nrNXNUigIEqkX4QMI9efQ5A9yU0RqYBPMBK6PQ5Bh7qCMSV8OwZrA/fpy/Whd
 l9UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255718; x=1796860518;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ra3PRfobI3be0pRt25BcErbEpNKIvE651h331epoA7I=;
 b=Ol1XI5JsxAyM9wrmIKXiivT7d8rtFLMOXMPg64abHoUezxlI98srahl43N6QbD9s8D
 eqLTUK7ZFmvLb+rOMYZm1L4Nem8GNcrp5kIx1GzmzPSf896buj4X7ZtRbX2M1mD4rZ+t
 61o6z0uiqObr55DO9hCl/2w42IdwN8IWYvsliDBpz2PFsjL/m4lsdcNOJNJlw/V+x8J3
 2v+VRoT7g9e6O9cYxK6ZCTh3Csl+N96VW08xIgUXpNhya+iWeiLi41XyFjTTHTIcQsc4
 wWQeU/fY6gJSJRuhG/F2OO3xtkbNSoY6fYJPIOWHiq768cgRov1PXGu6ivHLplOxhEyj
 Nqkw==
X-Gm-Message-State: APuU4Z9O3tNwiccMm/n0xr0l1VihGnE78KGADg78KsguoxHIK8iwEBnw
 E3qQFhyo4Ov8PcWcOk+BRBNhghjgvnSom85ztlhNj4p1DijfeWVTuMcDsHosjIX3lbs=
X-Gm-Gg: AZFdTZeXNANOAUfDSJ4kRgtzuf0VEkxDevrCwULv2rULBHhDbV9S+uJLNg1VxkzHcpv
 W/w3FZkbuoYMREoUHLhTrU4nflOLuEn3WLfPAnN0b5fKiooAm1EXIZcegeK4UIoqgLJJERxGGcK
 j3guOgckPByhqA3A3N5SjieVa81lUA0Ophm+MOLc1kowyeCHcKi70O6qbJaawMcjp2hpmdg9mCJ
 X6NPmBAQGXlx//euNkRaXEOS3nnauxGzwl7YUwTuyle2X/oaZW/0ZxGnMa3i7PhcBG/snHq9wpD
 GBA+ewPuGevLhnqEnC9lK6QoAXS0uH3NhVpcWE/cAQflSlPuewXJeEWvBgX+RrgF8NSAcf6t4d3
 f5T/zfg6j0F4e64TWUnFAU2l9ieWTWmygP2M9c/0lO9kNplVh6u9pKD0CVFrHy/33GIBd3sclR4
 mtq7CyRP75YEdRo3p+8Q+hnOY9hA/MPeek/P+io1j+rTfnaskiaIFhKgbk+8lcz0yyFdOpbXrnQ
 TWro1OqCllbjGt+CgOMH/EtqatTn2PC53lciz+ap3hsfnrlm6f8VxrdhRGf73XdtbLP6u/5KBI4
 DV7D58nKm/m8fxNRjF6Qyz3WtUzTuvQhyg==
X-Received: by 2002:a05:6830:680f:b0:806:d79a:c932 with SMTP id
 46e09a7af769-863159f2a98mr42891429a34.20.1796255718372; 
 Wed, 02 Dec 2026 15:55:18 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86385358ca2sm16144643a34.21.2026.12.02.15.55.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:55:17 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Wed, 02 Dec 2026 17:55:08 -0600
Subject: [PATCH] ufs: service the watchdog while waiting for a command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-watchdog-v1-1-05437511f23e@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOwqAMBBF0a3I1AbiEBTcilhoMtGxUMn4A8nej
 do8OMW7NwgFJoE6uyHQwcLLnFDkGdixmwdS7JIBNZZFGrV7UWe32dEtg3LGG0RjtMYK0mUN5Pn
 6ck37W/Z+Iru9DYjxAY6H8m1wAAAA
X-Change-ID: 20261202-ufs-watchdog-d4f422440027
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1551; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=VvWVyPysFj8XvspRreEVewwrxMgK8ZW+78BrgvgA1Cw=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEK/eETibEBOzOW+EzcA99ZkBOywt3JsSnEzUx
 jD3XgwyI4mJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxCv3hYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A41UH/0fSPeCTKj2qUn2uUiUt0KjdEQYq8mzLeV8BwTC
 W6JdAqcPiQKWvRTlBsTYGzIAa/SMQyefIr/3mjhwh9IrYfATJ2k4XMvED0B214zuHK/S0X9aeIW
 zuJOR0XOfcu9xYpPGaIhesTUK7ajtgHVJs+7SJGinIa4d3zxp1fQiBIZsu5tQYKRaFCaTNX9EIM
 CNJRq/SE4ZJL6gOl92gQf4Bh37mCyrackG4SC+k0xnL0zcJZLU6yZqLRL9jeGSloJb2miRwY3tp
 6+Vy5EtS4fRbBi+1JYMHG7munD5IGmFXVr6wnTs95X1SZy9fxHDdXeTshk9kPlW761wMVpqlpJI
 u/XU=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Call schedule() while polling for a transfer request to complete, so
that the watchdog keeps being serviced during long reads and writes.

Nothing else on the path from the block layer to the UFS host calls it,
so a write of a few hundred MiB, such as a disk image flashed by
fastboot, runs into the watchdog timeout and resets the board.

Fixes: 7feafb0ae4f7 ("ufs: Add Initial Support for UFS subsystem")
Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/ufs/ufs-uclass.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 2ca4fb2a020..8c2555d9a20 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -22,6 +22,7 @@
 #include <phys2bus.h>
 #include <scsi.h>
 #include <ufs.h>
+#include <u-boot/schedule.h>
 #include <asm/io.h>
 #include <asm/dma-mapping.h>
 #include <linux/bitops.h>
@@ -922,6 +923,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
 
 	start = get_timer(0);
 	do {
+		/* Large reads and writes can outlast the watchdog timeout */
+		schedule();
+
 		intr_status = ufshcd_readl(hba, REG_INTERRUPT_STATUS);
 		enabled_intr_status = intr_status & hba->intr_mask;
 		ufshcd_writel(hba, intr_status, REG_INTERRUPT_STATUS);

---
base-commit: b087acc3a35723739373fe074066cd17a95c123b
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git WIP/02Dec2026-next
change-id: 20261202-ufs-watchdog-d4f422440027

Best regards,
--  
David Lechner <dlechner@baylibre.com>

