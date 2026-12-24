Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2D9606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 11:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UrO7xsZS;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FRyR1dZD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1A1580DF9;
	Thu, 24 Dec 2026 11:58:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mqbeWifsT-qO; Thu, 24 Dec 2026 11:58:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CB30980E0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798113484;
	b=rYv6o004L6ve28kIkRL7eZGkUJKd5HGX/yJJPmQa7/TNmzpiRFKDaYTAy9FKDudbku3s
	 QdSr3ysMMQ3k2ZZrApUz0gVWQXLqUF1G9WkRP6z5SbcDy2c9A/A9JcXy7DF4tCDV+cvPm
	 +IixIscZHtFKiJXNCkJfjI2oZB5hLV/qgroUALsk2OingZtZWlegWqm3UWr6EJMVklCte
	 WVbLko00N9rNg+SMZ+60l0n6SC+Jr5OVArSMe8h9dO9bKxHzH41SH8TNSdZcAZdkwwum3
	 Pu2WCUK53CBRcXRdGIMVIzZBdKkv+Sk/pvyFIpx3HCH9XTRIPcBME/ldY+Ejj2Ey4Hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798113484;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GzJWzi8OtZSozokjeyqA45HIDODVah/s4+Om1qAO1Bs=;
	b=KT14CxPMe1wKLL2Yuo7V8wvOcCDNwVKIiRIYC4X8Ltcb7K5r/FbmdpceqKTzSXOm4Ixu
	 3AjeWKV40Qvbh/7xMVUp1KLY7vl8dIobBEs3neN6t4Fi88Y74j4okOyCKoB8dgjDUwNOa
	 DogffQwerlCIdYyETwKiqxoLzLj8yQFpJ3u5925tfAGIcqYmK2lCe4occqv4/XF4x330t
	 l5uGFRmhSGzgkh3FiEFZr9ZzHboHI/ptn66UdrNP+WiYUYukzAgh2N/eSoaEMtCthlLBG
	 KzYc/9sCdg7xM0TpTnoNVkFB5ms3DjX/KxblWPhqBMrusPWd7gazqQx6e5IdOpMBvIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798113483;
	bh=GzJWzi8OtZSozokjeyqA45HIDODVah/s4+Om1qAO1Bs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UrO7xsZSIZ4EG+coxtRdbtTTlO2IjoMB2vXZj1PBAxZgoeGtYUKd5p7rKN4GDpFTj
	 IGLMeSBMYa7Jsq6bHt1iQ76we/LR/CC15Zn2/y8LI8vEfYHBn3oAei8ldlU5I77Stl
	 AE2n0pjtb39gW2w6wjybfZ6r9L8263bWi8UxC0rRfNinqc7ze33i4Kec2ny0Sqa0UD
	 x3ffuzuMptjmpvjpX8Jj4Q6svkuMlM7JCI6FJIIc8gmrxKd71KjdhKu+AnrRGdi9/h
	 vI6r4mNLEDyzlt3qkcZ65qdiucYlSua6FL/VXU/37fmt5bRbmZmXJc/CdBGQc1F969
	 LsgZfHXWvwobg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB30980E0F;
	Thu, 24 Dec 2026 11:58:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B4463D3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B20A560B36
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h4dWdftqBOmr for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 11:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 21C64606A2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=FRyR1dZD
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com
 [IPv6:2607:f8b0:4864:20::636])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 21C64606A2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 11:58:00 +0000 (UTC)
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f7470ce351so27389355ad.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 03:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798113480; x=1798718280;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GzJWzi8OtZSozokjeyqA45HIDODVah/s4+Om1qAO1Bs=;
 b=FRyR1dZDAfV+/6oVNgGBqSEMbSGpR3Y9ypZMxcn84xKIGi58FSsroTAFvEqKw6l2T8
 cNR1RO2K87seI6I2aQSbJcRugZRnp3qlxX4wNlhZeGuAr4XLYxSCz+OgVC6RwopihmAK
 3LS8RByPF2SJgFs3bOUbwGUASWkxkluek5/2ivX71rUreHKxlhZQ9wGOicHZVJCSXHtO
 fnFkaLdP99Kz0AudUX6GRt2TJADsd4QqWtav59JOR6xQMjZdsf8qOweATZ6JVuumLux7
 fXVgTCoL7YVBzrq/gFJAwJi6lVknUHry4Zai48Ugxsr/NpsHjiNfRZRpZHn3Ze5ljbLZ
 0uPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798113480; x=1798718280;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GzJWzi8OtZSozokjeyqA45HIDODVah/s4+Om1qAO1Bs=;
 b=l9neqVEbeWcTSG+hr7ERR4o6Cm9Ac6tSK7eIBvUjwffoLBBPaVBkZtiK+Y6Kg41rBj
 pLGnvqxV7OrcitVnBxiZO/DdiJFEup2J+6uinpj5YcNksaQRLJ8QkeGKJU83RsmZWsKn
 xW7VtM1XsUPY4lv3/Ng/pgWXsPWnYbjud+zrM2flRQvjRl/cs0fzED6GXRiTHel5cngu
 i9BW6PuacpWmo8b7AiYqBrM+bfB0zO7R6Hdn4yMj/BpCwL1ZAcJcMq/yl24IWZnSMpMh
 QB7GBR9wP0ryC/0uDci6cnS5XclVZTryTVf+enbiUaaaiEi7FgXqknZwW2ucWqYAOLsE
 eC1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErECIdZ1ejasD3T7RrlU3yyi7IX5Z/EGoOBuvgx5kvISfRpcELxrQ+tNUS8d/wzKG1GiRypI5r0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEoVghLERmvE3CfDQzSn1COEZeNpB2XB83liSOliXLoJC698hEu
 m01h2e5Gf85qy1409N6Lc5e+prH3VBnkCrRtePsC1qXYXK6k0PG30CKuIEkhHO9yTA==
X-Gm-Gg: AZFdTZd6NIrcJYYJgR2on9KtP57uV4ZojHoCNXvRQLq/LqxW+qTxcsOKpCKKVjaPo4T
 0rFV8O153eFFOLtGga4fplY6GxLo2EvRYPt2XDmP+ulaMP++TGYHhn8PvNBrK5O2SUeGpcE9Efz
 YhZkY8U84SUW75MxeS99SyrnI+zO3+hYyH5lZZAvUxYoOa7vW4mfATr4dFzpY19Atay1593+PjX
 PKKwIXAVKidrfUrT1C59D14l1YCkrwtbgEzl0kg6E+eBuXtgV3b8w1St2PtDg23Mpzmnsj0VEcr
 Afl0+ymRdZ3VMxPuo5gHZ0zCng4q4Wp95zZ7oAZF3mF48ZjYLdDofieE2qoi+f8BH124fOGNWoA
 rvQbnB7QUZzURNzqLM/fvesOmBDaw9OPpi6RvYaVv4kC0ZjrKXBmrOvkGKMcbF7HDueFyYGNFue
 DFSj0gTjxxtur20Aat8fpIhOTCVar0lumWqNxPhdt1YQLZoU98LltovYi8xoSV9kA/Zz+hFyZhR
 2gSnC2OTgZFxZul9vGQ95ekZJGcVOX4nSaDSqLTVgLfdYzHEPRVQNV/eKWETk5fJ7UGaOlJ7cf+
 T0xIpDpWF05AxLTJU1FM6922PnjZxE1tfPzuAOGxWPKx/tP32hx0qiVHDCVXfAS6cZNld2wH0wp
 ei/Yh+9tqZtEhQ7tRKXhxKaUJHBQvtmmycwidBM4=
X-Received: by 2002:a17:902:ef12:b0:2f7:6c31:2784 with SMTP id
 d9443c01a7336-2f77233b4b8mr76171355ad.25.1798113479406; 
 Thu, 24 Dec 2026 03:57:59 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f71c35eb42sm99047465ad.38.2026.12.24.03.57.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 03:57:58 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Dinesh Maniyam <dinesh.maniyam@altera.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH 0/2] arm: socfpga: agilex5: Fix SPL boot from SD
Date: Thu, 24 Dec 2026 18:57:52 +0700
Message-ID: <20261224115754.2810223-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An Agilex 5 SPL built from this tree cannot load U-Boot from an SD card.
Two System Manager settings are missing: one connects the SD controller
to the PHY it shares with NAND, the other lets its DMA write to the
secure DRAM that BL31 is loaded into. Each patch fixes one.

Altera's downstream U-Boot has both. They used to be in its Cadence
combo PHY driver (drivers/phy/cadence/phy-cadence-combophy.c), which was
never upstream. When downstream moved to the generic sdhci-cadence6
driver, commit b5e03867cb52 (August 2025) moved them into SPL. The
upstream counterpart of that move, commit eb367367301c ("arm: dts:
socfpga: agilex5: Upgrade SDHCI controller from SD4HC to SD6HC"), changed
the device trees only.

Tested on a Terasic DE25-Nano, with SPL written to QSPI flash:

- without these patches the card does not answer
- with patch 1 SPL reads the FIT header but cannot load BL31
- with both, SPL loaded BL31, U-Boot proper and the device tree with
  correct CRC32s on all of 8 starts, two of them from power-on

James Clark (2):
  arm: socfpga: agilex5: Connect the combo PHY to the SD controller
  arm: socfpga: agilex5: Let SPL load BL31 from SD into secure DRAM

 .../mach-socfpga/include/mach/handoff_soc64.h |  1 +
 .../include/mach/system_manager_soc64.h       |  4 ++++
 arch/arm/mach-socfpga/spl_agilex5.c           |  9 +++++++++
 arch/arm/mach-socfpga/system_manager_soc64.c  | 19 +++++++++++++++++++
 4 files changed, 33 insertions(+)


base-commit: a66f1ed5866a709e18fa91ce5bef1c00b67fe614
-- 
2.56.1

