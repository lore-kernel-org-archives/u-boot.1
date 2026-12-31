Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4319F606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LvIOeMOn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVpTg7aZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03D6180BA9;
	Fri,  1 Jan 2027 01:46:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZooCWHgsqc57; Fri,  1 Jan 2027 01:46:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5B6CD80BAD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767970;
	b=n7Lb0XKmpG2viyRIzvmcFXi45HgHExFh2/13wXIrUpdXXtCrnVnBewNQnDJCG8heHkxi
	 xfehlAvbiCDxdAhNr5sz/VT/F5xa4hgG72KtlVtu06bAf8WpD0aV3hex6w/jZEpmmqlaM
	 4e2v/DwS7PiMksqW5Sj/YljHh8eWBO6qbkYy6znwr4OxvFCzm9HTLd+53GfZ74Ey9xPON
	 jC7XwmdD7RAkuOqf72sf2vZUrNvWdmrffdQO+qPJGV6kHHgHVt5YOAwFHREO27bEipBTI
	 2KTiu9KdoXvGDggDG/CAGlGEx2EeWSGdBW/lJA46p/HHq4WU1NFLFQ138AG99YMftpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=2L+QmygnVmKA+Z9/onyWDSZOCFay/gWUIYRzmFR8DUI=;
	b=GQMGhzz1cjsWTtBbeTMOheI9p08yc/AL5jhGlYmgJNqh1XY8XLDdUdm3HR7VGK2h4jpV
	 n6QaZPC7pTucwzFNvPXCTf2kvPtlSn2Fdc6mgECPng+I4o8QK0s5bt0fX5cMa/BMFKPYL
	 Lyd/abgvKRpvJVTPVyK28q8Rp0+g734WJ41hEfFRf1KOfQ4wJpfPjSWIHZ9A8JxLF5aAI
	 JS4dJ2Eql9s4adz0ynbJVPEMEQO0d/+ek7rgn76rTADzdOCTJe2GCmRwuUBYxGRJ31/Iz
	 Y+rg0uDlAiOa6pje3Xm2jMmnSK9fG6esihiDuZR9mDy4GaTX2bpn0KA4sv4vzIcopQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVpTg7aZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767970;
	bh=2L+QmygnVmKA+Z9/onyWDSZOCFay/gWUIYRzmFR8DUI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=LvIOeMOn43LfN+q6PruQZGBGRYI6LeZGO+9o96HxIRXgy1Cz8ujGHxDwOhj4XWm7Z
	 wogOuLm46zcEBZmSqsBr1fIq2yyRKlKnX3kwfvnwGn2ZimRDwRqFiw4OrQTolq2D7g
	 baiGIPyTY5CMmnE5xoQj6bP7v3C/Zgv5JNUAjDFBqj5DDT9IzYcIn3HMF9MwNaDTgb
	 uxMBsTmhAQNynLsvAkeJOxwrdistj/Q83St72b9IyUp38y25yKQxPyv3DC2p/MoUpU
	 WEPJOnzXcuAnQ/ihWA8QYWtwrfY0jp6cHHFNvdxFC54gtmQOIrXDHsdHPau+BDXJX7
	 2qqZ6pFrH3GVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B6CD80BAD;
	Fri,  1 Jan 2027 01:46:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C9E9A43
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BB64B80BB6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kk5x4LFv4kyR for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1F0EB80BB4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IVpTg7aZ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1F0EB80BB4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 007E840B22;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5D2A31F000C4;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744993;
 bh=2L+QmygnVmKA+Z9/onyWDSZOCFay/gWUIYRzmFR8DUI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=IVpTg7aZKLFgdjaXzXH/HmBMYw6KY6UFhLl7RHB29Wxb34WS33vms9Y226PKMbPQX
 dffhDs/qFzDnkgWC1UsvQD9s+zF3gwHqbJpnzHqLkYuVdahEJcYajIqhy7u8Wevb2Q
 vZ70CgTkfQ4unSexnnUpz/QtR0IJ6KFfEVPapNKpFUH9alfu5S0NSnSi0lB9NyScr+
 SIZZamhoY6BaqHUj4jePzcre7iC5L+noHa9oZy0xrDHxxw96nfAMfpWXHC9DKMuGgj
 rhCv6j1gXUmX0KYwRDrHhmyrolKgeCsfSCfrq9vWlEYuZ89NDjirUZwtynd70K88Vx
 g9Izl8zFucBbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E523154E99;
 Thu, 31 Dec 2026 19:23:12 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:11 +0100
Subject: [PATCH v3 06/14] configs: pinephone-pro-rk3399: enable the MIPI
 DSI display output
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-6-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=787;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=deL76ifJ9uS0ZUQyUSRsXP/jCJPTYs/OPqMy+ypVaEI=;
 b=FLBZ7VWXJzSmepB68lRVjPPPT+qYvSVHswMLwrCnOgL66K61zncaFjKrrJJSAbmu9NQpkS8K7
 E3q1N5gaCxbBnnDpbiBu4gh0Rdtj+mSSlzICOteVCHDt4xsj6ph1MuW
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

The Himax HX8394 panel of the Pinephone Pro is driven by the DW MIPI DSI
driver, which needs the D-PHY helpers and the video bridge uclass.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/pinephone-pro-rk3399_defconfig | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index 81bc6d5400d..edfaad80fc7 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -84,4 +84,8 @@ CONFIG_VIDEO=y
 CONFIG_DISPLAY=y
 CONFIG_VIDEO_ROCKCHIP=y
 CONFIG_DISPLAY_ROCKCHIP_EDP=y
+CONFIG_DISPLAY_ROCKCHIP_DW_MIPI=y
+CONFIG_VIDEO_LCD_HIMAX_HX8394=y
+CONFIG_MIPI_DPHY_HELPERS=y
+CONFIG_VIDEO_BRIDGE=y
 CONFIG_ERRNO_STR=y

-- 
2.56.1


