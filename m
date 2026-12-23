Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67778606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 13:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s4l2v8BQ;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mOF7w9bQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BAE8260B29;
	Wed, 23 Dec 2026 13:44:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_bcLr2bLBuA; Wed, 23 Dec 2026 13:44:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D058160B50
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798033449;
	b=Lcgnd7PKGPaojDX795xOiHp7n92hujYj6vRL+Ndz2f6H/232Zqol0/PByDBrAxUDQekG
	 tu+diFpcKvOHQwT8ml7iB6dtRUJ/3ePqlzS89Cotc63edqErylOavvkqmmw9uzjW0B2o8
	 1XcTJ3o7LGMg7yOhcWiD//+XvFbihWlyGx0MZRjWs4zb//IEOVLzlz6TDwQRSOg/d1rmf
	 HKki8hWbhjTCcaPB6uZfKWobv/7kM32NMXggZ+ILThqyKs60Lb/p453JFvvohRwSkkZgZ
	 /99gOQRapBiA1tDPOjoFYgnImLZnjMcZLA2gHZqCL7pET0O4ykU9jYS3JTf9RtxREdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798033449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vpaaYkOoZxIYBj/EwuYka50VJaRBGFcWwDVZ+xnCS4g=;
	b=hSN2fw9CarMR67tDqIQ8TN/FQQfPXyrzyd42rRf2PTrC6IECZl0c5WRIuqCeRTMMpBYe
	 dEKJzZODN3tCbBH1eeqj1UvEAC5gpY3tNnSlE6PYTsuGN5T4OlcYr5VdkPq9rFm6/tR33
	 UvNVheLDJCWw3rvGc/RhMnodzM6aMSfK9C6oYqaUMPfvuKDE4yGLY1OweQ0KUmXZ4Z4q6
	 H1oNFZKHhjjAMHjwiXp7kFNe2hpIeIYODi9XHsdC0C3Ak2Mm8bmPzBD+lAceC2SzsjXdZ
	 y0KbszAMFy01zOs0Zceqknk+D4EzB5WmeMaf+3MLXpJSJxpiN044hVUA+VKLhCTG6Jw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798033449;
	bh=vpaaYkOoZxIYBj/EwuYka50VJaRBGFcWwDVZ+xnCS4g=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=s4l2v8BQsIHryHK+/AUHxs8kYvsUm7RrBizilvnPCJVGqiu8EB5puZnQfBekplS1y
	 Gm3ZT9SgavsNZROcQTSA0aq0IsK7h9P4aXIO4DlRv7vMz385i1Xxrsl/1WDT0/AMDf
	 p02BU6qOdZbvNutO+AFiDilsv5nSYCNj880HF0n3iL60tzA0eMOFHc0aaA8aLH992G
	 nhlY9Y2EurS8DA6svvyNgTjF0beLXIYYVUmulmyMA7q/wkyMeapfceZTjYY5T/MBt0
	 5TSKB77xQjXGNymR9pQ1zqWAwMxgagYMrLUnFbhREtUJ8GYajgjX+7TmkpL6Z3myJK
	 Diuc/kxDSfIog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D058160B50;
	Wed, 23 Dec 2026 13:44:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CEB16C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7EE66401B9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ITOIi7ikX1re for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:38:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D9FC440120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=mOF7w9bQ
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com
 [IPv6:2607:f8b0:4864:20::534])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D9FC440120
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:53 +0000 (UTC)
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-ce1b8d16c31so942663a12.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798025933; x=1798630733;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vpaaYkOoZxIYBj/EwuYka50VJaRBGFcWwDVZ+xnCS4g=;
 b=mOF7w9bQYVehKRaeEjqv9p1VwfOsI7W9TW0iJKDOqvzMyQMhGAPrc+DEwNEotiV8B4
 oVkJ95cRTolrqxPJjWq4wsbbZSWnoqZGNlsgn30Zp0wjUhZJtd8ymnJGmkt3tM/aPYAR
 vItcwmIDuS5I9uCpuHzPQ3JROQCspQOSflHWAHWLNwqrM/LcHXAjiClzw4R2kMqTggPc
 zDdixItVQ3XqIRMVSC/3Gb5BQAhIM99WlDkqdZRhdtClRour0Hm6vWs8BGlWYLHTqOe9
 T53T2UrhghvKWKzfXjv8AOXEeRRtvkDCPNlJKsEc6ZBO3K70xnew6Jpdh2oGluZm18u/
 MsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798025933; x=1798630733;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vpaaYkOoZxIYBj/EwuYka50VJaRBGFcWwDVZ+xnCS4g=;
 b=cnHFWVyzyuAAlbfTdtJSmABbD8iDbzxJHzA8gVR72Ln2KNawc2VevElh9p8W+Ej/za
 KsPgSSAeNSCLMY/K0V4x6BwdHU1Hn+ZEGRHrAum9DSDBRv6ng8M1s0YOoBL6Befmp5Cj
 QrEjieO73+UB8RtGgFo4CNb3fxzxlXwRxC8nmW9aRy4t/hsN4bPiHlOxjO/Vp9ZNtPt3
 YOb2rjXsNyX3oAjd+Gmje/vcCKYUEPiGZMpT6wSIsRGUUiHHQqcuS+pkhce00JVpFpYG
 qiilRjP9269AIho4dYT3tcRXXfpGAtIC7bXLXDyoyEAmLb9sXwnMrNdwN2eWfjJZdkZj
 FQ1w==
X-Forwarded-Encrypted: i=1;
 AL+hErFJ79SnoDbuFRt8aRbRwafDi2qhvvKaBFDfjI/oY+Baa/fE5B+Lz+auBYXz6FPetYB6ibp0V0g=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGMvRSz3Y/FyucWtvStjlqGfPI1EzpB6GHbryPNAcoXNE6v8xcg
 8CXCYh0XYXEe0lhsMUBUUkPiY/kpg1IOEYtoWim0odyT3D9fbEn0OlKOsxl8i7M0Ig==
X-Gm-Gg: AZFdTZdyTZUucOV/GqWPcTOTzftlCLYzvWQc+Ap/7u7k0Z/Nm+Z2SusW4dUM50/1lS+
 1PA+plaY02J+ArjnyCBPvLW8NWrxrNmU8wejPjJpgN2UtmHqKZY08NG6s995oSMeWhX8OU8y0GK
 dcOTxApzIg97rajepp3iB2aDmb4qZLHLWTKdeXBM0oWiTOT0j3qQzbmrJBoda57uEGmwK8x2u3m
 oVgtPGQaA5kaQwOlnqy8tVJiQyQBeDxOkle0ahehl5XBoyVeq8u1EaYG2fxNnCacPQzPc9Y+lTs
 UtKgrRRoBgVtYOiwab1xLftPBIBf8KBVaBhWx98wdOT4FmI1iiuHYAb4hx/O4DeY7aiumHVaRPv
 3R/R2Tp7vrjgL5ecAI+8oVuuhu7i0FqefB2hQF83+W8V2ckrvtLISFw2gmKkinN4DSr0XgKvdxd
 2avGywgQ42HhQ4JTOdUZh4jzsgrBwK1gphUuIAQseoJt5gExQKLxToHHXD1xr9Qv95PJJkEn9Y5
 KHwgGRB2kSnDdm8HhAvZLcAsKBE9y9xa0CcW8tL8fcyOu/8RpXO476z3xESXL/0fVAAhfTvr4tZ
 mRC+JBdiWJdVVzw8f6DM2sArHba5EsmldgTYtj6FqCSk3S+WTJm1ztKHebEqNfsQdrCpsDb7UQo
 abAoc93/oJJZxs/mZUXMcCQ+Gn2XBxRQN8YB8Hg==
X-Received: by 2002:a05:6a20:c918:b0:42f:7bff:554e with SMTP id
 adf61e73a8af0-430dece12a6mr4865999637.28.1798025932623; 
 Wed, 23 Dec 2026 03:38:52 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4534dde92sm2152820a12.0.2026.12.23.03.38.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:38:52 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] configs: socfpga: Disable UHS on the DE25-Nano
Date: Wed, 23 Dec 2026 18:38:48 +0700
Message-ID: <20261223113848.2638824-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 13:44:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DE25-Nano inherits UHS support from the Agilex 5 SoCDK. In U-Boot
proper, SDR104 tuning fails with "no tuning point found", so U-Boot
falls back to untuned SDR50 at 100 MHz. SD card reads then fail
intermittently with "fs_devread read error" and the board often does
not boot. The underlying cause of the SDR50 read failures is unknown.

Disable UHS in U-Boot proper, as Altera's configuration for this board
does.

Tested on a DE25-Nano with an MSSD0 SDHC card, alternating five boots
with UHS enabled and five with it disabled. At SDR50 (100 MHz), at
least one load of a 15 MB kernel image failed in each of the five boots,
and Linux started only twice. With UHS disabled (SD High Speed, 50 MHz),
all 50 loads had the right CRC32 and Linux started all five times.

Fixes: 25cc8807d93c ("arm: dts: socfpga: Add Terasic DE-25 Nano Board Support")
Signed-off-by: James Clark <jjc@jclark.com>
---
 configs/socfpga_agilex5_de25_nano_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/socfpga_agilex5_de25_nano_defconfig b/configs/socfpga_agilex5_de25_nano_defconfig
index a51b0ae..24a1a23 100644
--- a/configs/socfpga_agilex5_de25_nano_defconfig
+++ b/configs/socfpga_agilex5_de25_nano_defconfig
@@ -2,6 +2,7 @@
 
 CONFIG_DEFAULT_DEVICE_TREE="socfpga_agilex5_de25_nano"
 CONFIG_MMC_SPEED_MODE_SET=y
+# CONFIG_MMC_UHS_SUPPORT is not set
 # CONFIG_ISO_PARTITION is not set
 # CONFIG_EFI_PARTITION is not set
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x0a00000
-- 
2.56.1

