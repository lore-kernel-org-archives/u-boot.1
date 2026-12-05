Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6D8606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 10:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uYfitnmG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfjhbuId
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A57C40E08;
	Sat,  5 Dec 2026 10:06:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FVn68VzXQIIw; Sat,  5 Dec 2026 10:06:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 092A440E46
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465196;
	b=ab04tDQ4xqoh35hz8NDjwCyUKNfeEB176bZHRV7yygkNg/9gJZtlI8BHzf80TYzS/3UQ
	 QesvE5QVC+1VV83dVsMq8IUuLOq5hpCE+c44a1ZUZv2OBu/PtC4dRoNCBMve5TAb1u9hL
	 fu/RgkgS5TlsGIdVMWLgNpCDIiYjuIOOUjKjvrV0k8BJo/IajOr6CcCxt5O62WyEEWm82
	 e2cf1Q/4EsSYTeH4HinP8u8n3x2Mxy6/2nUytTIX7To3I0ZF5jeUmoQRk9VvuTKZtUHNI
	 Fjswvw0dJRaOc7UUFSthUzw7gRTwi496AB74Zxilz7yRiyg2//s1vx8IGberFzr15wQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465196;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=f2lISJX7bHSZEiKkYryc4BSLbwD43+MlLyzj5nkxcec=;
	b=btygPIf8+cAFF+z+2/Sc5Xj0YrGsuJbPUekyQqYevO+4ffrzgVLgKE+B6ePkuw5fKfq9
	 Pr7XgrAWVnglpEmx5smyO4V2rrgY5AQy+1FS/731WONoSfmtW7/VylmN7Q+UOZU/FR36l
	 yDCIaT9ZNRR8l97jb9QyPS4oaXMnEOrxTZyQef/1Ncob5Q6PWPDGh20put/fTlkXI+IeZ
	 h8T/SxDxwWiOBZCMNEXIig8sjqD5JDx13uf/uOWj5vxEgtq4N3tRSGX3OikoMwCunawru
	 xuodus3BLI4JIz4ntrLguSmWvhZXftfyZNR4O1wVuz4MCSXLubErDrYNG+jvs43FGjw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796465196;
	bh=f2lISJX7bHSZEiKkYryc4BSLbwD43+MlLyzj5nkxcec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uYfitnmGmeeitJXKgDacIYR4IBDKUINCRUdJjx9r+ZtuhhHVUyIK2adfdYFVgUJcf
	 15udCObb3eN52p/YSr6Rf59bl3WwYJtilrtoG/eFuteZXWSadbXtLeMSxeGd65k1vB
	 9bHAzNntAT68zZnpKmhSk2WKWYRFGgassDa6DwJZRMQ7s0Cw30/Sr88toLxaVCFjYy
	 UQq1kPl2nX3rQvK9euS18/4dF+poYYlG6MpaGOzuKZMN4T1go6nOd5vXrVLTxfcY3m
	 H85DKQhTj+tXXx6ypwP4grCwQqXkX1B/s1NqOtnm3rIeXgvtJPFXFx8YMpo9UWTr01
	 6lhU3jcSHQkzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 092A440E46;
	Sat,  5 Dec 2026 10:06:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 45A472BD
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2AA4181116
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lT-OtBVLTIkb for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:06:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B4FDB80C7A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=qfjhbuId
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B4FDB80C7A
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:26 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 0C9D483EF9; Sat,  5 Dec 2026 11:06:24 +0100 (CET)
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 01AD1847E3
 for <u-boot@lists.denx.de>; Sat,  5 Dec 2026 11:06:16 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c516a192844so252951866b.1
 for <u-boot@lists.denx.de>; Sat, 05 Dec 2026 02:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465176; x=1797069976; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f2lISJX7bHSZEiKkYryc4BSLbwD43+MlLyzj5nkxcec=;
 b=qfjhbuIdNfjCaN924/I7/VPxlpreIyd8DWBRwYFPSG8Lyi2G5Sr1BpDlBRIgyej20/
 YILHlZr2jjWJQHW6ORbb+zuobYKI6wtvupdRwK6e/U5JGVXju49+GftJaaiHPjc5S3Dr
 22+ieEyW+xKkMCvLc/XlNERfOaA4hz7z9cIXJrsqPd7f9UKzJOojgVUUGQSd6yKv43gV
 xBsgBi/IP0am16haI3FFzYMHjyRs6OGSFZJHAf+eQ/sbugiyCUEowG5M+T5agsZoHKEw
 7CVWS5X+ttWcgwshH1WUULWy9dD5j760Tve5Hv2WEtF9EyCaRyCbUAF7/PdV9viaVWS8
 63SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465176; x=1797069976;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f2lISJX7bHSZEiKkYryc4BSLbwD43+MlLyzj5nkxcec=;
 b=U5tRJprdPeyNl7aAF/rRl6VB4MIWOvTOyYptMH3LOvTDnCzzAdh/cMsmeCQore8ZKa
 DC+DhaIlf2m5pZrP3+ash0Y44dY4MrmsManZ75Ve36X8GzQ8sgxmVAj9n/4mDl84mmi7
 VMg6ukrC20OVVrWbMKXyZ06ZSj+p8+mczX+RdYN+NyDB5tx7Rlxeohs96PWzSAN33xWU
 Nd5b86N2J2cqCiNW1iCi2wqxYCalR0cRQZfye5F9xAUCEN0Xd84ReZf3QL8KXmQ+kMXC
 7O8WmRk8A7Fh2gBu9UceCmTAsNNJu4wAdthgJ7SZXpIGmy7p2DPnKAf2vkbAopa18dQ0
 xhFA==
X-Gm-Message-State: APuU4Z80p2btIq9nYNK6op9q/oCUFwr4enRxJh6nrZLj71TDao/OxGD2
 t8puntDTOjZToHqacHLb/h/wA7yHIFRr+OxklpYXB+etBJikRI5dI8Cs
X-Gm-Gg: AZFdTZfo5JJYqf4yGpxpyvufFQPaX6sn/8Cs3klBvfeK3q4kPTOv1gdmTUuM7nFzaDO
 ZzdoURi/LpmVKzZJK5tdjIsccusf5CGvUh1CjoZMCfFtfTDP172qRoA71qwf9lJaaSYbKPMzgvu
 r2QnNeA2Tk8f7vxQVhwv7dJQjKiR59y8QAYYxo5zs/FMP4dcQ50KamBnqm2KhIdkczA/AIzXhGQ
 bcKgwQhzOQ7CYN5DKlwIMu1Rj76N1te3Ipobf+aVi9LDP0xoLlJJX0cOm9B1hDnBkuTaOdfvnDy
 shLKgL0Lgz21nXOGdQdaqShTaPnYAnq66wJp4rWkP+1bmTF72v+mIANHVlT2S31hC75Ccl3IxU7
 0s7/7yVtXweDTMhJofYO/U5BGMdBPa4V1cXAGOK8tLo6GgHJ/JR0oTCvCYEvIDPWMr0Zmr5E3ef
 c8jJGWMENdCS7zOtaC3u7Oa1Ks8BGTPCqfurwAbRxEF3KSydVAL1CvzBCS/VVmEjUQ79FeT2OG/
 vXYJLadydgKPxPb7JVcShB4KJA9U6zwkypr/kKDc86/oLCKTwaewL8FjCmkFuuUNNMAscbDirsa
 pBjgwxzwN4iTT2qCJ8d8T/urcKIr2g/h/NRo0AQzz/TtFNcGSqz57HTDUYtx2mUPFWu9ZDGN1PZ
 XlCSs07Q2MQ==
X-Received: by 2002:a17:907:80b:b0:c46:645f:cedc with SMTP id
 a640c23a62f3a-c5262569be4mr313138566b.46.1796465176298; 
 Sat, 05 Dec 2026 02:06:16 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b64dd0dsm231759366b.83.2026.12.05.02.06.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:06:15 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?q?Jonas=20Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>,
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.denx.de
Subject: [PATCH v2 4/9] configs: tegra: Enable TEGRA_FASTBOOT_FLASH option
Date: Sat,  5 Dec 2026 12:05:40 +0200
Message-ID: <20261205100545.106967-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205100545.106967-1-clamor95@gmail.com>
References: <20261205100545.106967-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ion Agorria <ion@agorria.com>

Add the fastboot flash bootloader support for devices that already had
CMD_EBTUPDATE feature enabled.

Signed-off-by: Ion Agorria <ion@agorria.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 configs/endeavoru_defconfig       | 1 +
 configs/grouper_defconfig         | 1 +
 configs/ideapad-yoga-11_defconfig | 1 +
 configs/mocha_defconfig           | 1 +
 configs/mot_defconfig             | 1 +
 configs/n1_defconfig              | 1 +
 configs/ouya_defconfig            | 1 +
 configs/picasso_defconfig         | 1 +
 configs/qc750_defconfig           | 1 +
 configs/star_defconfig            | 1 +
 configs/transformer_t20_defconfig | 1 +
 configs/transformer_t30_defconfig | 1 +
 configs/x3_t30_defconfig          | 1 +
 13 files changed, 13 insertions(+)

diff --git a/configs/endeavoru_defconfig b/configs/endeavoru_defconfig
index 54bf8367dc8..3d91ba7c7e4 100644
--- a/configs/endeavoru_defconfig
+++ b/configs/endeavoru_defconfig
@@ -14,6 +14,7 @@ CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
 CONFIG_TARGET_ENDEAVORU=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/grouper_defconfig b/configs/grouper_defconfig
index c26adb1190a..c329ced0d2e 100644
--- a/configs/grouper_defconfig
+++ b/configs/grouper_defconfig
@@ -14,6 +14,7 @@ CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
 CONFIG_TARGET_GROUPER=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/ideapad-yoga-11_defconfig b/configs/ideapad-yoga-11_defconfig
index 75f5fe24c41..7160029a646 100644
--- a/configs/ideapad-yoga-11_defconfig
+++ b/configs/ideapad-yoga-11_defconfig
@@ -14,6 +14,7 @@ CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
 CONFIG_TARGET_IDEAPAD_YOGA_11=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/mocha_defconfig b/configs/mocha_defconfig
index 1358834a66a..c5c072d8362 100644
--- a/configs/mocha_defconfig
+++ b/configs/mocha_defconfig
@@ -17,6 +17,7 @@ CONFIG_TARGET_MOCHA=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_TEGRA_GPU=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/mot_defconfig b/configs/mot_defconfig
index 8e4a3469184..4c96398f161 100644
--- a/configs/mot_defconfig
+++ b/configs/mot_defconfig
@@ -15,6 +15,7 @@ CONFIG_TEGRA20=y
 CONFIG_TARGET_MOT=y
 CONFIG_TEGRA_ENABLE_UARTB=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/n1_defconfig b/configs/n1_defconfig
index 22a04fe700f..9aa51b3cef4 100644
--- a/configs/n1_defconfig
+++ b/configs/n1_defconfig
@@ -15,6 +15,7 @@ CONFIG_TEGRA20=y
 CONFIG_TARGET_SAMSUNG_N1=y
 CONFIG_TEGRA_ENABLE_UARTB=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/ouya_defconfig b/configs/ouya_defconfig
index 7bc363aa5ab..5ccecee4ea6 100644
--- a/configs/ouya_defconfig
+++ b/configs/ouya_defconfig
@@ -15,6 +15,7 @@ CONFIG_TEGRA30=y
 CONFIG_TARGET_OUYA=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=3
 CONFIG_OF_BOARD_SETUP=y
diff --git a/configs/picasso_defconfig b/configs/picasso_defconfig
index 6d790b57ade..0ae401c5a84 100644
--- a/configs/picasso_defconfig
+++ b/configs/picasso_defconfig
@@ -15,6 +15,7 @@ CONFIG_TEGRA20=y
 CONFIG_TARGET_PICASSO=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/qc750_defconfig b/configs/qc750_defconfig
index cf73bfde9b6..588f6a621e3 100644
--- a/configs/qc750_defconfig
+++ b/configs/qc750_defconfig
@@ -15,6 +15,7 @@ CONFIG_TEGRA30=y
 CONFIG_TARGET_QC750=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/star_defconfig b/configs/star_defconfig
index 6d0c838eadc..04070d81728 100644
--- a/configs/star_defconfig
+++ b/configs/star_defconfig
@@ -15,6 +15,7 @@ CONFIG_TEGRA20=y
 CONFIG_TARGET_STAR=y
 CONFIG_TEGRA_ENABLE_UARTB=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/transformer_t20_defconfig b/configs/transformer_t20_defconfig
index bf3058440f5..e4ece34d16b 100644
--- a/configs/transformer_t20_defconfig
+++ b/configs/transformer_t20_defconfig
@@ -15,6 +15,7 @@ CONFIG_TEGRA20=y
 CONFIG_TARGET_TRANSFORMER_T20=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/transformer_t30_defconfig b/configs/transformer_t30_defconfig
index eb3e1e7088a..7324a24a429 100644
--- a/configs/transformer_t30_defconfig
+++ b/configs/transformer_t30_defconfig
@@ -14,6 +14,7 @@ CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
 CONFIG_TARGET_TRANSFORMER_T30=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
diff --git a/configs/x3_t30_defconfig b/configs/x3_t30_defconfig
index 0d5eaffd104..d8123e7ec07 100644
--- a/configs/x3_t30_defconfig
+++ b/configs/x3_t30_defconfig
@@ -14,6 +14,7 @@ CONFIG_TEGRA30=y
 CONFIG_TARGET_X3_T30=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
+CONFIG_TEGRA_FASTBOOT_FLASH=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
 CONFIG_AUTOBOOT_KEYED=y
-- 
2.53.0

