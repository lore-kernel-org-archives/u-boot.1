Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AA3606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yYFwfW3i;
	dkim=pass (1024-bit key, unprotected) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=E9XY/GVh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BDC84406DA;
	Mon,  7 Dec 2026 13:15:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E1rjwf7WUXUX; Mon,  7 Dec 2026 13:15:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B4F340786
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649335;
	b=CZhxMqeYMSRZnX4zkkcY158fv9g+hj2Etr87JOBieJ9CYuFuSysU77R7+eVZ4i7SlILc
	 885zAY329LykStGvB8tX9nQfybps8WYc1llOzaY4qsRDPWPZ9XM/MDIJhS9jgH2VdbOcQ
	 8fMGBVWk0muwKFApUd8wX19JOEU3jj24PFzZKcJguK2s8n8eCDb2XIXt5jc2imYqoOqHz
	 ubkjHzQ/7TxRniRm5anzsYXbpkOvKO9v7vjhh7P1qo/sSw0n+/nAVP/U/8fU55UcLRZ7J
	 /HF9kZY79VeNTpuexGFJv6ufPEDEviDgkmrburF4dQZzxPWirb1Fu3Jc8p0XZws6Nyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649335;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam:
	 X-Virus-Scanned:X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hoVR2ZFZyLNfZ1QVjckj0ASPbCLeAEpV61E1g6qMc8A=;
	b=clD/kQ2946ysirzHYuxoemkZyMvqCAii0ynpz6JWYZjHhmPXduE1YBsjqw7u0JKze4AW
	 eaQ7uUQN4GQ4aT0cKamvXTu94B2MNZfvom+mpFkfZXgedGlvygShBbEyDuZOdKs4avl09
	 m+J/OvImkxcN5AES8tDjrvY6hDWu43YNDEIQeDaKrp+NXWpWkeQQi1ZArfJJiBuD7NOBI
	 X/a3RFycsHqoAe+VWiuAI9ASqSErM2yIDvjaobd7SzJqrMbfa+gBwJcq32eWjTDqcmpM4
	 YGj/nCnelFUp1ZHULir+iUVExmA6LzacVpwWKz92dikJmeeuZf5Ob15bLwo3RhaUnrA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=rambler.ru;
	spf=fail smtp.mailfrom=rambler.ru;
	dkim=pass header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b="E9XY/GVh";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649335;
	bh=hoVR2ZFZyLNfZ1QVjckj0ASPbCLeAEpV61E1g6qMc8A=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yYFwfW3idTylcNqPONWbBYdrxlfLAZubHaUgEHLCLtGXO9ehCyzu71ni2Au5ZtAr2
	 U9lQrNyc0lefevOn+se7kPRo4AYX52QbE8Ws3uo1FcUh8ruxUk7TYgLYEEz/Yg7JPM
	 GAlHqD01Uf3ljGwfu+aIfJmjMVjcQx452DHyFrPBiKxRTz6b5D2vU+zy0LVwPQc9AY
	 0kXfjWHnMGcx4VXvFhI4O8ZcSklk6wmrhtlOQUpJJS/bneARaDsan8yQdYB7XDlJZv
	 XUMDL3kN/BlsjAKKQTLKODHejTrCq177uqu/SyAhkwoc2ScKem1HdDl8F91susEuhG
	 joxIUhsOB9D2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B4F340786;
	Mon,  7 Dec 2026 13:15:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E7A8795F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CDC87406BA
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aFL1iU0GSO3D for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:51:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 69C82406A5
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=minimumlaw@rambler.ru; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=rambler.ru
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256
 header.s=mail header.b=E9XY/GVh
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 69C82406A5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:40 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 9A698844F6; Mon,  7 Dec 2026 10:51:37 +0100 (CET)
Received: from carlos102.mail.rambler.ru (carlos102.mail.rambler.ru
 [81.19.78.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 7BFFB83108
 for <u-boot@lists.denx.de>; Mon,  7 Dec 2026 10:51:30 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=minimumlaw@rambler.ru
Received: from localhost (localhost [127.0.0.1])
 (Authenticated sender: minimumlaw@rambler.ru)
 by carlos102.mail.rambler.ru (Postfix) with ESMTPA id 6EA0A3303751;
 Mon,  7 Dec 2026 12:51:29 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
 t=1796637089; bh=hoVR2ZFZyLNfZ1QVjckj0ASPbCLeAEpV61E1g6qMc8A=;
 h=From:To:Cc:Subject:Date;
 b=E9XY/GVhmWDU1v2N/to7XRbm7PbSxJnHnuANMfEUVi99Cvvc7lEmkbjfNRIj6BT/a
 C4n//f1k7ETNuufdE4l8IiV++hkS2fekGJIz09JzskgJw2WXCZRPp+rW/sZGkp8uEo
 waB5NFLwPrVNPQ3FPwR/i7dRFG/GKIkHVEDzANVw=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: u-boot@lists.denx.de
Cc: kever.yang@rock-chips.com,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 0/4] rockchip: rk3568: enable SPI flash boot,
 USB host and HDMI on ROC-RK3568-PC
Date: Mon,  7 Dec 2026 12:51:13 +0300
Message-ID: <20261207095117.236795-1-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam: yes
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds SPI NOR flash boot support for the Firefly ROC-RK3568-PC
(Station P2) and resolves two platform-level driver issues encountered
when running U-Boot standalone with HDMI console and USB peripherals:

1. On RK3568, the second USB 2.0 PHY (usb2phy1) is wired exclusively to
   the EHCI/OHCI host controllers, but U-Boot leaves its OTG-capable port
   in default device mode without the 480 MHz UTMI clock enabled.
2. In Driver Model, uclass_post_bind() runs before drv->bind(), causing
   video drivers that set plat->size inside drv->bind() (such as VOP2)
   to miss framebuffer allocation from the reserved video window. Wiring
   rk_vop2_bind() to rk3568_vop, clamping EDID timings to MAX_XRES/MAX_YRES,
   and claiming the framebuffer in video_pre_probe() fixes VOP2/HDMI
   initialization and prevents simple-framebuffer overlaps when booting
   Linux via EFI.
3. Add rk3568-roc-pc-u-boot.dtsi and roc-pc-rk3568j-spiflash_defconfig
   for booting and storing the environment in onboard SPI NOR flash.

Alex A. Mihaylov (4):
  phy: rockchip: inno-usb2: enable 480M clock and host mode on RK3568
    usb2phy1
  video: allocate framebuffer in pre_probe if drv->bind sets plat->size
  video: rockchip: vop2: wire up rk_vop2_bind and clamp timings to
    MAX_XRES/MAX_YRES
  board: firefly: roc-pc-rk3568j: add SPI flash boot support

 arch/arm/dts/rk3568-roc-pc-u-boot.dtsi        |  83 +++++++++++
 configs/roc-pc-rk3568j-spiflash_defconfig     | 139 ++++++++++++++++++
 drivers/phy/rockchip/phy-rockchip-inno-usb2.c |  17 ++-
 drivers/video/rockchip/rk3568_vop.c           |   1 +
 drivers/video/rockchip/rk_vop2.c              |  32 ++++
 drivers/video/video-uclass.c                  |  29 ++++
 6 files changed, 299 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/dts/rk3568-roc-pc-u-boot.dtsi
 create mode 100644 configs/roc-pc-rk3568j-spiflash_defconfig

-- 
2.53.0

