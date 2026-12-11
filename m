Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B42F606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DRPrvTe5;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=dCPzDk9s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3824060AD3;
	Fri, 11 Dec 2026 13:38:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z4OuNvd_Hjtx; Fri, 11 Dec 2026 13:38:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7D65A60ADD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996287;
	b=p6AyQ30Ld9N6YDkutukTDKnOeBeLmOYeq47VGHJ+tmK4kPfjmHmskFLXfGn4h3KITSla
	 L/TqdSftNu9ZtmE/M503dqqK3xrE9vVWQ3nZ4x7bgasheJtwdekBgb9UwwKLlY4sAbaO5
	 De2IFYSftU4zmPjVnliswaIETkNGtlUZBEthrizNCngwRlupIN+ZEQv/WSxv7EDJO8ZJF
	 4wSkvB9o28Joae2mAYsRPdgQ/qHJhPssfrMkKpQU5nUgDiFTv0Pp+/ahbhzN0DyAU4Ecx
	 ZzvfgNXPHw9WaPG+5LxLM7Qw6jG6Od/JCDLuAIZgcWY2zV5gThuAAaKr4oD9LBFoyIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996287;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=btdhKb/6trAflS9R1/hYihYgKuos0QTNwPM03YpnWWY=;
	b=TouRojjGxO4FQ+x8zmZyu1tmhGsWjs/W0Bpj0GRmulWbX35FpZ8Z0mhKOJfvKw7e3m1J
	 jahXdcptcXGs2UrmqoVvGiAss9dWe3AGCkhv2k49D8ukeaEblY5cg9W4nyCZb/GpeglAI
	 i4UDnLDnCnp4ZBuBqqfaSL2ACb4FMlcwsX8pPNuaJO4RMlwicgjf6dM+RZGuzH8tLB3h4
	 uQXhMTudHWiFwIClabEuUGVhl194ehSdek7jS2EWtqizs1jaX2kBXwt9g7LF5dzrCOjIj
	 QUkm7iq+5WaoFhtCnE0s7nddd+DuDppZGpZtiJuxuFUEUywLA9g5Ir13JWGD+QIkLXA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=dCPzDk9s;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996287;
	bh=btdhKb/6trAflS9R1/hYihYgKuos0QTNwPM03YpnWWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DRPrvTe5iWRgzTkY0odO3mB7kFmyxv/qOrjgZnnXLTgF6CsY8YV2IRL13Q9FEb2PB
	 T4eECIOnfp61zw+6uVItYj9ZjmDKNSMbvjAXZHVnKaiZhtSDzRiEegm1603LqWXh/Z
	 yulRWNdigyXOCwsR+pgahvBHCuvHn71fc7Jzil3QSMwxv8Ur00nXnH6WFAGe4gE5cd
	 HgfWyaHE5oQRpUKOh3LytX8X+HZ1QCF48eoXl3RZBr9Z53qMl9aMOp6/6ITiEhZnvz
	 4RbJWau44h26C8xLgNaclY9nQBVoG+Azmv5Ae2X7i8myP5tH4egcLEufCOa47xL8dj
	 4Z6UoZBMaSN3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D65A60ADD;
	Fri, 11 Dec 2026 13:38:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A77A36A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E446360612
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 25eBT0d3Tjmw for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D265560AD8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=dCPzDk9s
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D265560AD8
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:54 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so7103455e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996273; x=1797601073;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=btdhKb/6trAflS9R1/hYihYgKuos0QTNwPM03YpnWWY=;
 b=dCPzDk9sqh8LSnLfvDXaAezg+38UZhZ/uYAUML9PM8g2C4FzOteR/CLchbwY/4iOdm
 Ye0wdl2NritSYQRNtgMKbulDmS7xk1sG4T+BbYJ2V0IJSkRKlkqOmtXt+dz3qdBrsbfO
 LubB+m7IhuJ9vz0m7kT8EtKetraIcapfgiVxyi6TnQexTNx1EsBGnVeVE7kGJmtNKwwQ
 57DwwdGvuHn39ktd8FcwjGKhmTqtxpBthXVj+08u1gjXW+MP87ME+Zq1Zx+miWa9ZNOG
 yw4pBUsW2eQGi/awoNnMK3A4COJBjofNBT2fmB5C/tnigHxe3zZwwbOoskuY1GLw9/ge
 z+zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996273; x=1797601073;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=btdhKb/6trAflS9R1/hYihYgKuos0QTNwPM03YpnWWY=;
 b=tBAKcc/Een+kOTEZXZhT3FtvyGxDLk4xEmEjhLD5q80TfSYQjnP8OhgMmnyOfypBh8
 wtdCJTvzPkBeeKSTFgkWO4rxtVamkow1QBC7NrCvdIGkUuVoAZNIKCnWlM7sXvBJvyWL
 vRsnM2bbqoiq4a0vN1VqUoqQL6yrdxtEu6VTMzXdP8IwunvMlC/povoUp3FKU3QklqcY
 KrdADWnxjWbd61OojbrVAnKiclNrWJDXIAEfuBSjUOAxI+caqz2k750r9Iyd1h//iKjR
 k7VCwbS7Qud24pIT4gZy8RL/c1Surceiv9fSN2np3pXYWXe41xZO0LfB4pK8tiuklvZx
 Pfaw==
X-Forwarded-Encrypted: i=1;
 AL+hErFH/x0MOlONsT98+aQocWkm/f0Vflmcm0+J+EpoYrOZ6lF8uOXrZOCpk26d6/gLO9/54gU06To=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+QkRWnFgobeMTttUxG3y1zr3pJ7Spq3Cp873xG8FL9dqxpfm4F
 NPjTwJcHL+7JCMG/APS3YSo0IA8imN3s1+FizJZVA7VS6Uitwxi6mY2VYA2IZ7VSOMo=
X-Gm-Gg: AZFdTZeyMkefhR7yhr24Qoboef+NmbhoHdDW7u4+6/Q6nS8sN/03oYvtHMpZykI47Ax
 9Agjf1ZGPDwrMrv9VG9poQZBuHcOvMFFRUut0r3pCvOxy3UIC+k5jc1+IjfzJG4buXWktmRsbNo
 KZ1G6SBHFiozL8dyIEQbL4oEg6BEFBcKijL8vGH+PdrApB71s9teLRYdLpxiw7hU9ouJdXScJV6
 zIQv5I+wSLK5lPsl6zd4UPVIcwcYJLs4YZOESqGUhhRDQzkzI4BD/ncLaQ/g3u8iE9JQdKNfTov
 80P9wGPSBvgcuJuWvSAyZ/35B15vC+Zsv+9qI8ZvCpjSFvyV6EkaG1ksKxrWeuA26YQI02VXJJ7
 6FLBveFadZsT7+PNNcjRf0PMxePYaPpN2I0pgj4xOkB4REO737jVTMzssNLyzvltWmAJAThpv5y
 kWvLhKcIh2dNoCzdRkkqOPUA8/cR3M//dV2MbgN8W/U89S1M4BeleG/cx+9qPscUnNlzk3Gu8y6
 qGLGRQLZj6u/QnKiOCYsxd6ae8ScykegUIWR1qVK/6G9TL3cQ0fxg8RflG/W+78oQtgMuV0e4+h
 d0ghRH6VlLcfkj5bRLfvQMG2ztbTCCCeeKed1Wx+eGkRdTSMSPq14AhZFNyGnsWrb63F6HBTicy
 uaNeRmZr9ah0lwqpLiwPLsyTG/tbvWZIq1yJKg5Uc2Qeh+u6/cZrHMCTR+iUTsdYDNU/WPqEIoR
 qOD6HYjTx7iG+5jBop7Vq3IJ4=
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bc27a34021mr51679245e9.20.1796996272743; 
 Fri, 11 Dec 2026 05:37:52 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:52 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 10/15] i2c: i2c-at91: allow selecting from ARCH_MICROCHIPSW
Date: Fri, 11 Dec 2026 14:36:28 +0100
Message-ID: <20261211133730.975206-11-robert.marko@sartura.hr>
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

AT91 I2C driver is reused by a lot of Microchip platforms, in this case we
need it for LAN969x so allow selecting it when ARCH_MICROCHIPSW is used.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged. ARCH_MICROCHIPSW is now defined earlier.

 drivers/i2c/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/Kconfig b/drivers/i2c/Kconfig
index 0b5225fd3f5..ce5d3be5a7d 100644
--- a/drivers/i2c/Kconfig
+++ b/drivers/i2c/Kconfig
@@ -163,7 +163,8 @@ config SYS_I2C_ADI
 
 config SYS_I2C_AT91
 	bool "Atmel I2C driver"
-	depends on DM_I2C && ARCH_AT91
+	depends on DM_I2C
+	depends on ARCH_AT91 || ARCH_MICROCHIPSW
 	help
 	  Add support for the Atmel I2C driver. A serious problem is that there
 	  is no documented way to issue repeated START conditions for more than
-- 
2.56.1

