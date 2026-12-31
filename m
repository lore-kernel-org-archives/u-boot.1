Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5FD606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GkjnYELv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGMxbYU5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2599406A8;
	Fri,  1 Jan 2027 01:46:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z9abXWwRzC2z; Fri,  1 Jan 2027 01:46:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A174B406A0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767988;
	b=YJcYwVkTw6SGEOEV/U43h0HCCwUrHvmsb55mXRcVINalWH4Rk/kAXdYNX8UHc2fugwAU
	 DDOCdY7u0WMYAAc1AHQhuzpySIQnWA6eJmvY/nB9H+7bTaALLNzi8y8gk8PboDgiXiQ03
	 mTvljon1xtF6aHuFK8iNGKuz6YCv9EKK+M6YgxESQXuOSidByYtNPy5im1HQW0DTpSiT3
	 l0YL+q4/lXs0y6QcszuPdB3KfPqYcjc752DX+ex5/3revQ7LBpC6Ro6Rxqxi+wESEmAHN
	 9WU55kj2bYbSB3HVIn/iVvLvLLMnPHWqobgDGvFsQDNm2JjyKDBlRYDLbEsPsq/TMVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Isuz4R+IGELmeaNb661roE+6/1PpS/VV2+lFLOiMqzw=;
	b=jEP/ElXlLDcyyzq/LiJtXHofqXB0vLkzh0GUF8CRqXO99WFfp72uo04SJN+Mec4I+Eyt
	 Mxe0sPzlKh8HhExn56cj0W+yVmr9U2eSPSY3dzMAnuuyi16PCJopo/B81bQOTig9LHocQ
	 DdiA+bsJaBLM4rGuQ3zj0ltlzL/mk0Q/2u8rCZ58KcLBJmPwy1i+oulR5XBVZPOePmV0B
	 qgby2Jx4LjWxNn9dZ9U/lrxrfLWIVclWX9VPalEcmQTiQRwO/9jiml8fW1JxLxZC6H9E/
	 LAs43VIPIvD13KQpnih2quo62kCz1SQylyvF89+eIqAZSvOFXNEGBNX0NPcYNEIKWeg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767988;
	bh=Isuz4R+IGELmeaNb661roE+6/1PpS/VV2+lFLOiMqzw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=GkjnYELv8i2KcbNY8rI/gE39GeEWBnR8EqKsumeeKs/yNeuwULkx+ErvRPJ7ZF3VS
	 MFpD9XzI5Qau/UeI1oJbZXuqtHrNOqzi7zsqhCSCbXC0npJ1XCo3dE6BKxBfYJRQJf
	 vHECBcPBk8nB6n3dOlrCrNNJ+Rcc1tjmqD3z7s0Mdz6tSph5uB1IU6V0FeN7P3b1iT
	 wKL65ezwLJSGL4cPJbwTurI3lGU9RmrzOOnCytJ6/nCmnPO7iqiT1Pb3pH29JXJHJR
	 l7+N5G8s21/Zav5LhV5qZjQeR8ggj144GFuH4KMrkD1VCFXHyeOHokBGZyKRJ5y9a2
	 MLFLPLKA2+acg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A174B406A0;
	Fri,  1 Jan 2027 01:46:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A091B43
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9245480BB6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rsh7g_esCG3q for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E773880BB4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=hGMxbYU5
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E773880BB4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6675E43E80;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D881C1F000C4;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744995;
 bh=Isuz4R+IGELmeaNb661roE+6/1PpS/VV2+lFLOiMqzw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=hGMxbYU5ULXyvJwmR2S32ZFN+KzYgHFZCc2KOJYOg4QrmpAtz7PPPbbUGABnrtaaB
 IxeXosla6LRr+fvIPm50tBuR1643In1w/6pgqyX/0HG2wH/hlF5/18hOfYFlO86eea
 uLaJeZlRiXVfL9FcJRwCxqizcoRxmT1ZUedeVLaQEHGoRhv6wQFAUfQIQZJ5No+LSr
 lsogfBntGb6H57gtzO71gWe/L/+2PowjOw/S7OZnnr0PezSLlfBUZBnqdEncnmbFwx
 QbHq0uKSropjSk4LdDLzIHgldd8YyBWtquE1v7HR9yI/l9qd3V1KZpETz70+uuVpCm
 v5ldCActQwOeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6B1F554EAB;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:17 +0100
Subject: [PATCH v3 12/14] configs: pinephone-pro-rk3399: enable the clk command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-12-6695bcd44f80@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=687;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=yQXYZOsWxM9S8NpkJLOScAK3zWXCw7oFXVbkv7EYP4A=;
 b=zP8a5PupzucyJpyXnhIYmtMarkRsyVSlaNQtdmUJMpkzF3i9q6sXOwbd4+11eTx7qWZsXIHLK
 /hkkOdiZ1dJCbJNWpaof5O1EYKmp2g+7X/w1oPxLXqe3hcnBaPU94ni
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

Enable the clk command, to dump the clock rates when bringing up the DSI
and VOP display path.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/pinephone-pro-rk3399_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index 1abccc78149..880c8ac07eb 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -29,6 +29,7 @@ CONFIG_SYS_SPI_U_BOOT_OFFS=0xE0000
 CONFIG_SPL_ATF_NO_PLATFORM_PARAM=y
 CONFIG_TPL=y
 CONFIG_CMD_BOOTZ=y
+CONFIG_CMD_CLK=y
 CONFIG_CMD_DFU=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_GPT=y

-- 
2.56.1


