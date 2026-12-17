Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB3F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D79c9EKV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XQU2QZ9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B94A78226A;
	Thu, 17 Dec 2026 22:26:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IaK_bRz5BEpl; Thu, 17 Dec 2026 22:26:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1FE568227A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546380;
	b=MRSBKHqsrYwzJswggni/v3RIsQiq6ZvhM7ZTVWv8sQOuMndv9/+HKThlyHga23xQrHfp
	 khg1ERLP6UlvLfywvbUXhosrq2m4TJvVD13FO2uLf9UklOjllWzTdAXe5+5Ysqs712Oxk
	 Ere5hJmrKiNdTy4k0q6woUwxP3GYOpgQUhlaKZdu6ZI9t56D6ZbTxdHNvZ9YJRpo3ERi8
	 KRm1MNemOG6gV5/1rbOC/rO1Zc+JmFVfxwr21CGudpuW6i7cKyges4ZgZxblJTlP/zAFr
	 u2LzodVRgQpPL8ZeC1IAi1gZ34XbfdPWj6pbw/qZpO+t0x+EwI7dqv6zc4BwmcTtwDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=b6uP/Usy1AcsxHHQjKo/EOd7vI9p7dwL1Z7pQtwUEJE=;
	b=nAAP9tbnJdWzxlxEYzuuzhCIOyr/uJ1wSFbReo0WbbTBwau55pz5q/dm8kiYdSKh02+7
	 TFN1t0c7ENQ28G/uCc1fufK52zZEU/A8hFu+aSTNrBaswOfGiKPIUioi0jCtc1xkXr3ws
	 SM9R1CcUKl+UMsmocXxpqUg2OpvwN5vlMgEaVcYi2sMJp79ziCeEz3kMdKxqrWlgnUJPq
	 yO8SVfjVIy8nPF+LooPG1Lja6tfvH56IhtBIN0NlFIB0HGQX0Ib3Q25710ajQL5kCwqVh
	 RSXiKpXQPH95p9agMOEuppE2znRwHUtE+HZrbvQTVo1/MFz9y/eBng7i49zlwTVNuWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546380;
	bh=b6uP/Usy1AcsxHHQjKo/EOd7vI9p7dwL1Z7pQtwUEJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D79c9EKVcoMJOz9XfsLterO/FhQw5S1iEfOqR/R6ddLUFwS8vLojFa43UENylPlZC
	 J/QeSB/SgozJqhxafGPDAYfSpqD/M9b2B4kp1S7RcWEEo+z/8l7dCxUcoobcADXNpR
	 43xU+xtjiYMVWZ3yAIFHnM7CCYnNlwP/Az+zXRbCWHL9+ozqqJSIIsqsUZp+ny0zEi
	 3yrIWKovwifbkP8D+4iDWPUM/E8NSKWEkfStrOW75UWwvbF8udwVQpGPSHWB1I8evI
	 AIn0uBvFoBTkCJzGZHI/9p5LrKpvstHYfcoMwf3cd8qPcmWx/LhRBj8CoSKujmLiKQ
	 XqUf85wiPj3wQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FE568227A;
	Thu, 17 Dec 2026 22:26:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 424F5D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 33E1D402AE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xtnmop4pYjNM for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7D34A40286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::735"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::735; helo=mail-qk1-x735.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0XQU2QZ9
Received: from mail-qk1-x735.google.com (mail-qk1-x735.google.com
 [IPv6:2607:f8b0:4864:20::735])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7D34A40286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:16 +0000 (UTC)
Received: by mail-qk1-x735.google.com with SMTP id
 af79cd13be357-94c649bfee7so89918885a.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546375; x=1798151175;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b6uP/Usy1AcsxHHQjKo/EOd7vI9p7dwL1Z7pQtwUEJE=;
 b=0XQU2QZ9bDSMYM2Kmv7p7qY7mUovM39IQf8/3KpItNy/Eg9RLb2rSE7CoWm7btrqoV
 8Bs053k7fv/13bJ0nYIbx8xB7AwDvwdLw6EZa6/431BxY7fqUycjXGYOO2jLnLGwvAl+
 RcnP/l0M1XyZa4K/WCCFPVboah3lC0lXGGCzfM6VTxl3OPtdqBzdb8CQvpQ89Xx+CuKY
 bRF6ijDrExl8a4uoI1jTTV6x2/K6YXBupd2oPLyfGInPjQZG+RCPMIfm268ZIFwBBPmg
 dZA37hy2t5HaoqWHtBkdPNzY5k+4w+h5hj/s8cvjsJCo5hJ/X0PbtQ+RFwKE/DPQQ2tR
 9Czg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546375; x=1798151175;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b6uP/Usy1AcsxHHQjKo/EOd7vI9p7dwL1Z7pQtwUEJE=;
 b=TELITi+macYL2VCOUMwqHVNDI7wap1irrLe9G4pQv09Pt0rYUJ2b4awe+Q/Q9ljLg1
 m7t/+Qd4feu5vaFGYbo8T7WlsASzj8aZ5+a/5ZAcelVA6VZ/tapEvgw7rQKvTt4x9grU
 H6ExSpRalb7TW/8LdIre06385Njk+rn44GEJo04tk06nKA4EbNmA4PPfq0AH11m7T4wc
 gmYGEF6VC6RSVRRR2vXv+WHSUvlbCGX8fTRKTsDUrNOBoEPEfvJGvDLWRI81X93nPVA1
 u2Syfjv2mVJMWg71JNZd8FqpCaKBHPHlZ24eHZ9Rs21Ds5IAcgrvDalowCVCpYXIoiZ1
 +0RQ==
X-Gm-Message-State: AB4q+uEVltcYscbLhU4makw+MwgH27Cy7RASO7dLbDO0qbPVfTPI4yH5
 OdKEN3U108T12IL/8GUglo31oyVlQ4V4+SxItIbSBDnjd/pjXzdIjlGw9WU5mA==
X-Gm-Gg: AZFdTZddtrxT+XOfZIeE+CvyiCp/33p0bLly+wQal8dP84dGCzbLHrhDsBR5gZDzDrp
 exdkoUPhoVRpuHH91YICscADgcy0kvL6QaA8hMCLOXab5a4C0LYyZ+U7O32vcNBh+fMbO+WlwS6
 eyly1ylHEixhlNlVvAigkF//jR/HHpN8iENP6IMKJU1HlU3f3LwNpqMQSdkFwxBUGb6EDeF+Va2
 RkssWTNSondCqcxu0Dfk2Z5wxVC/fWniELO0RZmHoWAnGpkhgJmCpHmFo4evET3bXQ0PdE6NB5o
 LZ/+fcPNi/cgOwqfh7wkh+i9aNdAeGZoper+Ll3R4m8YlOQ6FUpSBmjQMERtC0FcoA4VjIoGE3C
 l5Mrf3lrLc+bvoH6ZwmFyeWC31WsodAhJo/S77DB8g+WNvkZee0vgNOmGWGOz21b9McmZ/FQkzz
 p0pANCrnsdwurt+SwNi8E+0AFb0QzBHzzBBAGCRRkfNeFZ2tWDB/1B3sQ9h18MWEjnDYebKOoW4
 6r/qJPBvaGaEnA/RaYaP7JX9dsSk9wwhD7fiB5dgCYR3QaMOs6L8X4Z2zYGn42q5hvJufBNpYQI
 pn0+AUJYAOBq1xSsMQ2KRMfNXaWM62b1HgWy4Z7BsYsmAB95tm45lVh5wRv2m/SyTgTA9Q==
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id
 af79cd13be357-94f11810f22mr625696985a.31.1797546374935; 
 Thu, 17 Dec 2026 14:26:14 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:14 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Subject: [PATCH 08/25] arm64: Require native hash contexts for SHA-1 and
 SHA-256 CE
Date: Thu, 17 Dec 2026 17:24:05 -0500
Message-Id: <20261217222424.834621-9-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217222424.834621-1-raymondmaoca@gmail.com>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ARMv8 CE routines access the state in U-Boot hash contexts.
PSA hash operations do not expose that state. Follow the SHA-512
selection rule and keep CE available with native and alternate
hashing.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 arch/arm/cpu/armv8/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/cpu/armv8/Kconfig b/arch/arm/cpu/armv8/Kconfig
index bcc850b1bf5..abc936f2a6f 100644
--- a/arch/arm/cpu/armv8/Kconfig
+++ b/arch/arm/cpu/armv8/Kconfig
@@ -213,10 +213,12 @@ menuconfig ARMV8_CRYPTO
 if ARMV8_CRYPTO
 
 config ARMV8_CE_SHA1
+	depends on !SHA1_MBEDTLS
 	bool "SHA-1 digest algorithm (ARMv8 Crypto Extensions)"
 	default y if SHA1
 
 config ARMV8_CE_SHA256
+	depends on !SHA256_MBEDTLS
 	bool "SHA-256 digest algorithm (ARMv8 Crypto Extensions)"
 	default y if SHA256
 
-- 
2.25.1

