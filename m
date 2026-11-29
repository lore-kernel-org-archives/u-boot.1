Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E277606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 12:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SYiJzrZt;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=djxKL9ZD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F2D580A9F;
	Sun, 29 Nov 2026 12:20:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OWwaTU__f4bS; Sun, 29 Nov 2026 12:20:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 772CD80B08
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795954828;
	b=Hg56xdM8Ib7QjmA+NmyevcDuTg4zdRfLeyqNgFULKOt2NFKIxQQ59FeFFrQPaE8M8gmu
	 ItA8ViDzvhvWi9zep3BXQKfAprrD/33IZmQCtFyHlvb9QpsVz09LW8+pxZjwuFHmYgLbR
	 6v05D8uc2mUPujP7c0RDzjnuiwgUuSc5L3GKNQcqDC3zRJ+hiWdSrtQ6DroF1dFTJpZDi
	 oN4T3yb5n7FW9f/DPki1b5C14Q3+akQCyTC6v9ezQ5vgarX5QAlMjOItRETELAw9x1z+U
	 jeOtD47sPH+GWNWlrcznf6XPiWpN8tw0xQOgHAToLwQqL+SaIoZkrAEAmmczHA5EBPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795954828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3wADM7BYNQ40KjjsQmy7b/l0z4jVRMC12UVfel/Mh9c=;
	b=cS2jJdpbxUbW7SZFAWrjmcYU0D3/y9C0MW/4ZwdBcwYqiTK6d0iXEMhz5hyF6nI+80x9
	 GGMHXolmIJlSRD21A1Vnqu8xb88+AS+NNA2e86UbGh1LYSyCveNdqHKfqiHiSIz7DWNBx
	 GSNiGN8m6sCPiB+1yQqzK09SoJqRQvw8zwDQknJSxORlPBxbnvMKtq+GGmxhadMYRy2wU
	 xUDxiOPzRy4wn8wGjmWBQ5ubZxRPE00Z2moRg91BRJ10E/RpHGLSM0nq+kNENJblNOQoU
	 J1R5tcexnrSFKtjnhbwKGe1yiBzEGdFlFagUyfKd+kz+JGyFGE0bsAeTBUR018QF7LQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=djxKL9ZD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795954828;
	bh=3wADM7BYNQ40KjjsQmy7b/l0z4jVRMC12UVfel/Mh9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SYiJzrZthEmvDLb9Xxu9ZNVv+LzcJGz3Jd2BuvVkJ/oG9gmNHTnRr3VD1k5RKM0Xk
	 EyXV/VdidyIUf+tjICfuZuE37M+p9HXXD0JLybq+LIdxvWD1iYB1UqtN2HdABBmsYD
	 HF5JF7yEOrY2UMlj/hFmq/Zt4bmE99PJn3ycNca7kp6I9vB0hICPXH2IuhrnvnCBy4
	 cIly7agv1ER9Tb6dBVghmNT4/fKngCPEo7RK61aStXQAPCMlUttdxSn+G4MWwbET76
	 lGrFeo3k8fk3xWBdhA1bP3ZiH+cGCDd5SVwRsVtFmpJX3kGpQEOGXE0DyZlLoQbnJ/
	 oOXtWvsjjgXzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 772CD80B08;
	Sun, 29 Nov 2026 12:20:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B89CE373
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E05580B08
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1m1BJzCGfgbv for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 12:20:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 961B880A9F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=djxKL9ZD
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 961B880A9F
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 12:20:25 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so5622308f8f.3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 04:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1795954823; x=1796559623;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3wADM7BYNQ40KjjsQmy7b/l0z4jVRMC12UVfel/Mh9c=;
 b=djxKL9ZDX6Xh3+RTQsRN7y1ed6pNh7n5Rf5mljeDx3gd8+pqPTSPH7fiHQsVZQGU8O
 xJSkL6zYpS1NCquh7ceXGeiw8CGgQbC6xtznX2cqU9WAiBWDnh/KrgKg62vMBH4OIRs7
 tkN0cH3lGUMqUwOYfQ66kK8WNW03fsM/s3rS8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795954823; x=1796559623;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3wADM7BYNQ40KjjsQmy7b/l0z4jVRMC12UVfel/Mh9c=;
 b=rsemxqvtYAL1jlI3t0prPKVLYLx4qE23IDNPRyP+DWgu028riKGsT8HmcvChjaE/A7
 SbK0ZV6f2lWWIIBxYT8sN+ZzCBehmrZZxYXupzwMs8Y05tSXNwlf2CeZZG+tXH6ahGyb
 XcFUDprZ2oJibybcMUAJoq4RSH+3/1/sAweZ6rohB6qBh+pzJd/QoXJkm5AcXnZLVxsq
 pNTAGdED4W+TrTsvvecHvcGZWQWGKj6nwOVMvdMl/VpbqFvb+iW6MazzhXErgoITiLYl
 4XYhXiC6AAGs8T/Nwv7pTqCuvCqhanNtgkCXvB/x/msj2kxIul+w08fRhOmVpcY4qG7j
 V5NQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGa0cy/6AiMGxhAHwE9DsCVhS6JtBHoy6Dh/6HXbRTCBL1UxUbnsfgANcX/GIA2b32DK5WeOsA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9iQq4eJit5VVs7hWyJ8JvTg3IYmwYhgqizNjo9GKK17Z6iDYcV
 9lYs1c5qzdvRVZIatZOeahRWOVM8512EQv9tzKI05KIuzbx9fr7RcrIIkL7bNVfHFUI=
X-Gm-Gg: AZFdTZcJbLL3m4O2IZHbiI/iZUB4TXuVq6uggUwmC2WKwXhRXNpUeLf3Jn1Ut0hZacx
 Z5FaH5rzcxyCmj14ZuXt1HwRZcILbTchp97LYOVJNFFMzRa3YJmVB7UgEPWYbgYgdvW0WAnHyY9
 ZSxCfpRdGQxArcoAX6/hnEobedJy2rTtNREQBYLYq2OBMBthqb9NFJa9pl1vucjPYbtUzjrFgxV
 qnxk1xRyxaKXQEudqEBZlaHgpGHVbItP6tWx8ZW1vjGrcQme15ehmqPn9jINXoiV3L+3BfPYbMJ
 laBsS9pmjwwixryLf0Mw/hRnPm9vWgiPHHg8l9HV2ewF7cPrHeo6sBqCKBpmaZcJ847e3Ly3eas
 NqBowzcaJQYnrCo1LewSQk9zTCM7mlTRall538bzBDJ1CL/B++tSzdAbML6IBAuF4b5GZMvXMHk
 u5tVuWLKJ2LnNTKCngNqH2SlQHpSvw6p8KeWmLOe05WflqCLb2Xab9jFamsujhZ+vdfCgFvISbQ
 hH4ZA/+PMXFkaJgEbnBS4NgQeXPefqZlvsbhsZ5KZH1tom8kcFcN/qvY/8Ttuy1G7R/FmoSEyoh
 6ZuX2RpFkvnyhZ5wCTwxsTyiMnyS0+MwpoTQQtqmkDEXRwHKmmoM8xUAjeXIk5BAi/MjalSGN0r
 sNaVQxMV+twa/iKmanw7ON8ZN1QRneWXMxrpKNbCWPxAAjzoRr+EQrrnmYYpr5bPc3GwZJPpXuZ
 TyUwO8rO6gLTw4hysYAEBXOe3/HQ==
X-Received: by 2002:a5d:5d01:0:b0:4a7:851a:e617 with SMTP id
 ffacd0b85a97d-4abaac5777cmr61995869f8f.7.1795954823429; 
 Sun, 29 Nov 2026 04:20:23 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe48sm53213586f8f.23.2026.11.29.04.20.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 04:20:23 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Fabio Estevam <festevam@gmail.com>,
	Stefano Babic <sbabic@nabladev.com>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Manoj Sai <abbaraju.manojsai@amarulasolutions.com>,
 Matteo Lisi <matteo.lisi@engicam.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH next 2/4] board: engicam: imx8mp: boot from the boot device
 first
Date: Sun, 29 Nov 2026 13:19:39 +0100
Message-ID: <20261129122015.2496161-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129122015.2496161-1-dario.binacchi@amarulasolutions.com>
References: <20261129122015.2496161-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.Core MX8M Plus SoM boots from the SD card or from the eMMC, but
U-Boot always loads the environment from the SD card and scans it
first. Booting from the eMMC with a card inserted then starts the
system on the card.

Load the environment from the boot device and scan it first, unless
the user has changed the boot order in boot_targets.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 board/engicam/imx8mp/icore_mx8mp.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/board/engicam/imx8mp/icore_mx8mp.c b/board/engicam/imx8mp/icore_mx8mp.c
index 547cfa3a35f9..88385811803b 100644
--- a/board/engicam/imx8mp/icore_mx8mp.c
+++ b/board/engicam/imx8mp/icore_mx8mp.c
@@ -19,6 +19,7 @@
 #include <asm/arch/imx8mp_pins.h>
 #include <asm/arch/clock.h>
 #include <asm/arch/sys_proto.h>
+#include <asm/mach-imx/boot_mode.h>
 #include <asm/mach-imx/gpio.h>
 
 static void setup_fec(void)
@@ -47,7 +48,31 @@ int board_init(void)
 	return 0;
 }
 
+int board_mmc_get_env_dev(int devno)
+{
+	return devno;
+}
+
 int board_late_init(void)
 {
+	const char *targets, *cur_targets, *def_targets;
+
+	switch (get_boot_device()) {
+	case SD2_BOOT:
+		targets = "mmc1 mmc2";
+		break;
+	case MMC3_BOOT:
+		targets = "mmc2 mmc1";
+		break;
+	default:
+		return 0;
+	}
+
+	/* Try the boot device first, unless the boot order was changed */
+	cur_targets = env_get("boot_targets");
+	def_targets = env_get_default("boot_targets");
+	if (cur_targets && def_targets && !strcmp(cur_targets, def_targets))
+		env_set("boot_targets", targets);
+
 	return 0;
 }
-- 
2.43.0

