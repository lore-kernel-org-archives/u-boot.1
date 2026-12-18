Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EECC606A68C
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LfmpZsYt;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XBst44qM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E4908223C;
	Fri, 18 Dec 2026 09:48:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UVrgsiMvw1Th; Fri, 18 Dec 2026 09:48:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4D8A582191
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587283;
	b=PbMfUJouisiBDCgz6xnqaXGAP8o3HSJ4BMqNNNWPoZCQQxC6NEoIbsThT5jZdnI8R/o5
	 nI8zkdPSYGLAGBkvZnCewLlVDWXzM8KyTPIjTyocSdwNZWRtRC2mwEM7KZTLKp0JkPfJe
	 K4BAvAvzN5YzmgQNaQOQafzWRdXiZUlhtbIbgkat5Y5c2Zs5Q4uhstJB64MSGhJx6uDPr
	 3tNUkwSxmmd1TpQ30NjVS0IMz0LgKlkdzrFUgAkBJOVzG7P2bqucJMdeA70NIMkZqM3ab
	 5Dl4Z4mBbC7hNSBf93+sVa5PwLLwfQzJ2D/PPWftHC0fr3vZPs1QWly2YHSlrtCmmVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587283;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5Et8uvOhKm502/7ymlkzcas+EQ3JX0FkMNo1EPpTgw4=;
	b=QYMrm49kZyNDOCVL2XCeGJhEDysU4TOt0W9IRy1zPL12kfbgdipLTpT/GBdpUgT4Pj49
	 zOnrhn+Tdv2hpOnRGi0dbBXU0JddarsUYUfLxCw8RGLY2E9ZrIIt8k5yC9lGHekRXN9YJ
	 nq68v3afDLDwQqpDc61nhFJOfR0+n6j/OqUsjOMOvJZMBWcnEAmqZMJhSbcmiWCaqZoNs
	 cLSkp4bUTBkVvkexfEXHkTR+YiONHQ/uxmN0h7cFtmaWKO7CrnjPCLzJlqpoGenLWGxUm
	 UVpq+bak/FUIJjqYi8QM0zYXAvWSECYBcwWZgnY+8bd1jOFz6wtWNLeQrpll7HJGMOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587283;
	bh=5Et8uvOhKm502/7ymlkzcas+EQ3JX0FkMNo1EPpTgw4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LfmpZsYtfpVn1bsPVMEJErfCtsotAv6OwyBg11UtRIg/Oa4xMrr2EL2Y3ThGh/mZn
	 A8FJ5GX0ZJVL6ExHsD4d0OIDPbdC8qBrqzTk0sRaPa+HHQXhFIoeypDcswSJ61EjID
	 tO1JNKvGR2VYyoeooxmFG4kNCfgO96gxc7bl2iQ340FkE8XpicwKFWZvRAFXlmYTtY
	 2Gy60G4416isTPb1w/uS5hWKt6yzYKPXiV/3Jhbo7fPGK8vLfKPDCZxlJTDnqlPhPL
	 LAHi2xOZDDH4vB8wQiVzOfrwh6GPGGhSFeyUmDja7YkMUgdB27bO7jKGp1IMZp3cI6
	 I958uqZcx8I9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D8A582191;
	Fri, 18 Dec 2026 09:48:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E3544169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CA005606DA
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jXDWLCqi_-tK for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B7C46606E9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=XBst44qM
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B7C46606E9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:52 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ed3146c1c5so364841f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587271; x=1798192071;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5Et8uvOhKm502/7ymlkzcas+EQ3JX0FkMNo1EPpTgw4=;
 b=XBst44qMo4/xooViHgUPX5LfUk5YYUDRAWhZmkLYWMANHjrK82U6yLC2lBGuiegKI0
 IecMF/PnSPbJ0LGVay9qtdAyrvvhrUwcnSkIOBf1qOGq/s1zBk3f4MlCS7AaaonwLcxR
 fIXc0U7qRDFyK1IxNqB73K/wuJlGVGZ1R5h09IuMDVNYSEtxt0nkwKcIbnigVJ09uZKB
 twwN/ZHrhuZNKaKmCqiMq0udeix4CQcq1MGEdKDd1eq9FRRQJuQ6oFEnfFBSYGFOIFmK
 /s/TOXK4RAl3Yxl5Ysop23Tjy4cE6Vhn4Tg7A4bjVG++DTdkXdAWWZx8YhqDiEXOWv43
 LCaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587271; x=1798192071;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5Et8uvOhKm502/7ymlkzcas+EQ3JX0FkMNo1EPpTgw4=;
 b=ZpdQeh0482gOP5XQFznegfhb4sdrlLLaCcZS2+1N7/WXqIpcnD6nMKV73PEhIkfPa4
 yVsIhl/w6lAnWXevjvdoCKNJ69DV/qJzQfSiXrMhdNhnFNZYsx6HYrtsMdoadIuA8qER
 obJbS+RYOlBC9NUMM3ps+7UUsjo9b9sLWFZfZ6JXeheuQyCrojnUg8bFN+YSOSv/owyq
 ecdzbwiePnDV2vfUSl9zo9SpDQeIL7ihBfwolLPGfQc2rkW29GUD4Z2vmK1vuWMyl0aJ
 8oLqE2QRix1WsIabnIT97vN0s0yTZPcuA4QDXWa5V9FZ4bQ9J3KRlATesm0Dc7szWIac
 wbXw==
X-Gm-Message-State: AB4q+uH6RRERPnNh/e5uwPpBc+KtKByxk++LEf+Huy9wnkdDsWZy/S3H
 FCpHQdaLPr1BmbBZJKIyJ6xwDXs/I1CW4XGGBrRNXAZJfhApSmjsKI9hFkRDH5LWxyM=
X-Gm-Gg: AZFdTZdWUxL6Gnt1OO9mk8CUryHj+j3VF+zhNQC4IGWBBOE4Pu/VNH6zmDD3ePKzAR7
 +hH7P2ILV3ZiZJ96h19iw4O8rP/4MBHxTXHI+XG+DmEvb11Wlq8bpYmsdiPl9zKj7IcCI7m49LS
 2dh7zIoH9SqTz4RUF2kAVCW3B8OTpyohOy43axCNWTAkQL51wKHiUU9Hh5LgSOovpuWV3ifoZ77
 KlNI+xSLGi3FrL4w7mKE4ZA3QQzfI+q4WuRF6Fx/s7s6j13j0Q+MBNJY1732TKsTe7J7x20YO6Q
 LTyh2NaBqRFCbH2PyDHjKmNMolQ97BcyytGqKO2ege0+bWd1vrJKmtccPyZnAKjFDGW9PhVdXIL
 jr/q7MI+JkvEDTzQGd0dFOA1+KrOdUGRH25twjLOirZmjqDec4nORgd/2A5rMzDY6ZKNFe3wb2A
 D6D3rX0Q/vz1FlouRicNwrQes+ySCpw0TOGfZxqYL1KvGms8x4H4rshSQ5wRFPCIDoQoNg1mw89
 wZ7vS9hrGkb5wW6vxqXoWustiwdec9K51AMv8pNl8P3dwgmAQAFEMwJd+KIzTFVLW8wggOaZyDF
 A2i4907CXesNpDE7qDbjWivx9QUfeKhVBEfLBVx8Idk04pM3YYoN+uTLDBzHua+YAbcqSxyMCxX
 zsQ==
X-Received: by 2002:a05:6000:2f89:b0:4ed:5630:44fc with SMTP id
 ffacd0b85a97d-4ed563046b9mr2466882f8f.0.1797587270862; 
 Fri, 18 Dec 2026 01:47:50 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec982a2dcbsm7880632f8f.57.2026.12.18.01.47.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:50 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:47:48 +0100
Subject: [PATCH v4 1/8] env: Kconfig: Only offer CMD_ERASEENV with an env
 driver that can erase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-env-flash-erase-v4-1-65d35a7f7e67@baylibre.com>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Fiona Klute <fiona.klute@gmx.de>
X-Mailer: b4 0.17-dev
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

CMD_ERASEENV can be enabled with any environment location, but only some
env drivers implement the erase operation. With a driver that does not,
such as the flash, NAND or FAT one, the command is built in and only
prints "not possible".

Add a hidden ENV_SUPPORTS_ERASE option that env drivers select to say
they support the "env erase" command. The drivers that implement erase
select it, and CMD_ERASEENV now depends on it, so at least one of the
enabled locations can erase.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 cmd/Kconfig |  1 +
 env/Kconfig | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/cmd/Kconfig b/cmd/Kconfig
index 894fb776eebb..ddb3d4deb53e 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -754,6 +754,7 @@ config CMD_SAVEENV
 config CMD_ERASEENV
 	bool "eraseenv"
 	depends on CMD_SAVEENV
+	depends on ENV_SUPPORTS_ERASE
 	help
 	  Erase environment variables from the compiled-in persistent
 	  storage.
diff --git a/env/Kconfig b/env/Kconfig
index a353ff2ddecb..f3a7a6578d64 100644
--- a/env/Kconfig
+++ b/env/Kconfig
@@ -100,6 +100,12 @@ config ENV_IS_DEFAULT
 		     !ENV_IS_IN_UBI && !ENV_IS_IN_MTD && !ENV_IS_IN_SCSI
 	select ENV_IS_NOWHERE
 
+config ENV_SUPPORTS_ERASE
+	bool
+	help
+	  Selected by the environment drivers that implement the erase
+	  operation used by the "env erase" command.
+
 config ENV_IS_NOWHERE
 	bool "Environment is not stored"
 	help
@@ -143,6 +149,7 @@ config ENV_IS_IN_FAT
 config ENV_IS_IN_EXT4
 	bool "Environment is in a EXT4 filesystem"
 	depends on !CHAIN_OF_TRUST
+	select ENV_SUPPORTS_ERASE
 	select FS_EXT4
 	select EXT4_WRITE
 	help
@@ -229,6 +236,7 @@ config ENV_IS_IN_MMC
 	bool "Environment in an MMC device"
 	depends on !CHAIN_OF_TRUST
 	depends on MMC
+	select ENV_SUPPORTS_ERASE
 	default y if ARCH_EXYNOS4
 	default y if MX6SX || MX7D
 	default y if TEGRA30 || TEGRA124
@@ -312,6 +320,7 @@ config ENV_IS_IN_NAND
 config ENV_IS_IN_SCSI
 	bool "Environment in an SCSI device"
 	depends on SCSI
+	select ENV_SUPPORTS_ERASE
 	help
 	  Define this if you have an SCSI device which you want to use for the
 	  environment.
@@ -392,6 +401,7 @@ config ENV_IS_IN_REMOTE
 config ENV_IS_IN_SPI_FLASH
 	bool "Environment is in SPI flash"
 	depends on !CHAIN_OF_TRUST && (SPI_FLASH || DM_SPI_FLASH)
+	select ENV_SUPPORTS_ERASE
 	default y if ARMADA_XP
 	default y if INTEL_BAYTRAIL
 	default y if INTEL_BRASWELL
@@ -426,6 +436,7 @@ config ENV_IS_IN_SPI_FLASH
 config ENV_IS_IN_MTD
 	bool "Environment is in MTD flash"
 	depends on !CHAIN_OF_TRUST && MTD
+	select ENV_SUPPORTS_ERASE
 	default y if ARCH_AIROHA
 	help
 	  Define this if you have a MTD Flash memory device which you
@@ -498,6 +509,7 @@ config ENV_IS_IN_UBI
 	depends on !CHAIN_OF_TRUST
 	depends on MTD_UBI
 	depends on CMD_UBI
+	select ENV_SUPPORTS_ERASE
 	help
 	  Define this if you have an UBI volume that you want to use for the
 	  environment.  This has the benefit of wear-leveling the environment

-- 
2.56.1

