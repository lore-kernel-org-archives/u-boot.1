Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D53606A31F
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 09:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FuaAWgdp;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uYrTUgrD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B631780D48;
	Sat, 26 Dec 2026 09:53:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ib2ENf-S_27O; Sat, 26 Dec 2026 09:53:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 12F9080D3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798278791;
	b=QW+c2Fq1Y1tC1JkdTawhybL3LnMwFUSoz7Kwblx4rt4y2/zRpxUjnA2+aCoxre0v3jqL
	 UoEAjcABhAa+AvMKw4zgVUu/IjzaqfFhuMomCERt3XcwyPTYMxshWAjE34NK2hWsuREUc
	 uBBsOd4Zh6VEtQDOAWUhNFhNkoO1Xq2qo3eK66RSxO6qMEtBfXGe6s0HX2NzA0ZdFZjiM
	 jCGl88UUdaKwGcD0rRKlZIHwiVHOMUOsS1Qj4Mt174fKUMAo3vfnvEt0KIODtBiuGrevy
	 FIRJdJNBPc5urb7FOVvDeyQOm7hJKJbMYugBUmw9pylbkPqyMvL2j/WaNiYXVFyOLhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798278791;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XMlvciR+le1KPaFLstwmo+WuSGXNv8gPLQ+lBniAkNo=;
	b=SJ+4SZQc5P9ErNp2JUvLREFY6g7lnw0k5zTIk2PPn3nnnVcX26wtvZXsYtCbHqi9ahYZ
	 FnHq3Z5EJZd0HGFHUq6sk2fvAJLI/wbq1kQ3cYD6ek2P1IeWD0C059ZYAyujGOB3T6nA9
	 VDehEqBP0acA15mLxsUZ/aN64Zq6SgJZ8sZ1PLGz5fcYetIyY8s9TWLfd05dlF9mdqiOh
	 KVX2ryja+KL+KNJVhxJBPzyS+YdVI7S9xGYa9PLb8xPPFFp0gCxrUmS3N1XgbfmN9rtXZ
	 J2fQZQfnnT/TunCiqhcx/YqM5RQ6V8u4hzXYUoG0rWTtKMPgKfLUHG0R2DaPonl3K6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798278791;
	bh=XMlvciR+le1KPaFLstwmo+WuSGXNv8gPLQ+lBniAkNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FuaAWgdphZr7i8HwLE7+wndCTyxnPYATanGzy0E6vrpdJUw7ZSEARTP7jNlxZfw5b
	 8LQuLL2PvAKHoy95ZdEwOd1sPmQK4+ZWfWwxuO/h9l6eQTO6iU/orv2AYhDsL8UUS3
	 LqxbKHhh9VGFvrdmxOBf3+Jm4m62jkwH1HHIqcMNCBNkCaERz5dyw1V8fiHwYqpSWk
	 ZoVirL/iw88zWgjeAxGcEFO8ydl7aePW18Qvx239dpGuiKZpYC13n+Lo+oIfAKRquo
	 5ClEb3s8z+CGhPKjtRCNUtReJMJCvbcd3ZxwcWOkTxuA/+A6O1mAE5966FoafsMvG0
	 l2aR/zFuZ1Pbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12F9080D3D;
	Sat, 26 Dec 2026 09:53:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A62CCD3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:53:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A3BDB605EE
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:53:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MylFqWDrVx-W for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 09:53:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DCAE6605E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=uYrTUgrD
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DCAE6605E0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:53:04 +0000 (UTC)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f5a03b2257so27179455ad.2
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 01:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798278784; x=1798883584;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XMlvciR+le1KPaFLstwmo+WuSGXNv8gPLQ+lBniAkNo=;
 b=uYrTUgrDcRAr156VrVCaLA1Q5ixcU1YAqvfFvAvbZfZG9Yn9SIvcrs/8DDq88pg2hX
 NayaiYyb36RYctKjCWo6igOa6RH3c3pbN4odPQ+QD5waOMe7TSvTC5QQ4aJ++zRDlgJI
 PU2OSr//8girB+82nFA7YykBW+pj2Y0NN0ZCmhwstrk0qNqugtVv8Y1I7SmcVesrD914
 ZqTbiG9559sZBNkkLDqwVqmHthZwxK7JKEE+SRFDQtoJP+BlWNXQclb4qvhf7RqB6HvY
 +Sw08JDrbz8rNhG00XecQMszNHB/ctpykwElkVjay1fwQkqkFzY4uvI5cYKX9wfg0dQV
 w1Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798278784; x=1798883584;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XMlvciR+le1KPaFLstwmo+WuSGXNv8gPLQ+lBniAkNo=;
 b=Yf9shTNZ9GyRlLwVGAJE5fnfvtyQ27czXwhRWZ+BHAXicgYaYK9C4ydmeVP2IKgvCL
 5kdelkIKHiZgvA6HkaqMiNvheJu+xjVEQoqpAMcX93jwvLtALF4KdqkTod5NKsGhC1tq
 LFFMe0UdN3+EVujrs+60V9Fy8OhElwwRW9Dxh+/h/kqsAngUxCzYPBwcpu4+gNTvSDhJ
 /cCQcOvAElMz+0lQf5/SkTWkNbj7in5FKaM71C6T9MgB8ziWTqNo8oDrELEE7ajmlEic
 MxU2Z8CYk2I84MfGNh5CY3McCsPLq+G6Q4Fkyl/OGqPpyEvsZkK0RZGgxePS8MTQ1K2R
 qzVw==
X-Forwarded-Encrypted: i=1;
 AL+hErHaxb3z5bQF8VP0Xc9q00jpP6zWYr83UUP59wf0hSXHsN6USxGpjJXh+LhEDDv1n/l7wZ33/BQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uET8HPxOs3npdQym0LxUKLEqHQ/OKsaNF6GD5Y+EEBVBsZnLHrE
 0wQI4FrJxxI1OWZNa5uztdW3D27T+pfeYcbGrfhH1yQnuROW36V/KiPpc/7tXFTGWw==
X-Gm-Gg: AZFdTZfcOA2HMmsc5hK0Mac7aQz60DUu94vh2/qt4zI0FzNJFHbvp59+L9//nofcKDD
 t1/KZdeI8FX5pq1GSuLsoB9Jd1Us+fqXpWcqq8ytgEOr4hGH8ROzoSUc+hu/wQR7iVKR1pPBUjL
 fcryRAHKFGYxsEKzUGGUWvObqKmsEwae/GI8TWxS5f+fWhWK0l9UDmruYLivPfCqry/S0Lvrtxe
 6vh2ISw8/LvokiitfFClzPO/XpIFP/yciXt1YhdKyrZjnLcX/OVWE59sBtGEG7+cR088eel3cBg
 ZHbO1h8PsQNZCVQW1OWnreC+BmrN+U287hCdjkhPE1/PL/qxbT4r6o/iY0IngE4QJZGgH09Q27V
 2DSDCtnswEyXYtVbHsAV6PD86IKH/Kvq/JJbgR4aufihoLo36877yQNcZiFC4WBqik4mXybRAfA
 j6+b1Wd7k0c4RhWiB+cfftBanOtSHkYB5lpOJojjYUzdu9sjNmOzkyLfNMS+4Qnm4qcQBQIQKdu
 qdUBaev9sVbt2hjKQCcUiKG8asT9bJZDip7v5fQpzjDRWNNDEm8jG/eDYwPti5nW4EjLLwVfkQM
 zdQdUEm57yAPXk1TPT7ABe2ng2Q6vdo/VfwhjqLe+KLOUCAV2BLbm9cncEjbPqCzhnYQeg5s9T9
 HyYx/61KtDZZkNuvcL88IwO8ypXQoQ0dUS7p6bg==
X-Received: by 2002:a17:903:8c7:b0:2f5:4320:cc2d with SMTP id
 d9443c01a7336-2f7722ffe38mr122974175ad.10.1798278783981; 
 Sat, 26 Dec 2026 01:53:03 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58d8ad16esm145823765ad.60.2026.12.26.01.53.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 01:53:03 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Bitao Dai <btdai@terasic.com.cn>, u-boot@lists.u-boot-project.org
Subject: [PATCH v2 2/2] configs: socfpga: Disable UHS in SPL on the DE25-Nano
Date: Sat, 26 Dec 2026 16:52:53 +0700
Message-ID: <20261226095253.3047698-3-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226095253.3047698-1-jjc@jclark.com>
References: <20261226095253.3047698-1-jjc@jclark.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DE25-Nano inherits UHS support in SPL from the Agilex 5 SoCDK. On
this board, SPL is stored in QSPI flash and loads U-Boot proper from the
SD card using the same controller. In U-Boot proper, SD card reads fail
intermittently with UHS enabled, and SPL uses the same hardware path.

Disable UHS in SPL, as Altera's configuration for this board does.

Tested on a DE25-Nano with SPL in QSPI flash, together with the separate
"arm: socfpga: agilex5: Fix SPL boot from SD" series. Without that
series, upstream SPL cannot load from SD on this board at all. With UHS
disabled, SPL loaded BL31, U-Boot proper and the device tree from the SD
card on 8 of 8 starts. SPL was not tested with UHS enabled, so the read
failure has not been seen in SPL.

Fixes: 25cc8807d93c ("arm: dts: socfpga: Add Terasic DE-25 Nano Board Support")
Signed-off-by: James Clark <jjc@jclark.com>
---
 configs/socfpga_agilex5_de25_nano_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/socfpga_agilex5_de25_nano_defconfig b/configs/socfpga_agilex5_de25_nano_defconfig
index 24a1a234213..d984b1ac1c7 100644
--- a/configs/socfpga_agilex5_de25_nano_defconfig
+++ b/configs/socfpga_agilex5_de25_nano_defconfig
@@ -3,6 +3,7 @@
 CONFIG_DEFAULT_DEVICE_TREE="socfpga_agilex5_de25_nano"
 CONFIG_MMC_SPEED_MODE_SET=y
 # CONFIG_MMC_UHS_SUPPORT is not set
+# CONFIG_SPL_MMC_UHS_SUPPORT is not set
 # CONFIG_ISO_PARTITION is not set
 # CONFIG_EFI_PARTITION is not set
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x0a00000
-- 
2.56.1

