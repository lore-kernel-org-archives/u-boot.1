Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E0D606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LOeUXWzi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bkwaw95c
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F19F805F5;
	Fri,  1 Jan 2027 01:46:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5OCQR7u5z3av; Fri,  1 Jan 2027 01:46:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B7C9A8042A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767995;
	b=lohkSDxknV+k+vIPCJHBFciNOpNYc4O0im6lM4nO3sjr7HJiOK+Ww22lFStsk2CbSTUl
	 +hNSt6Mx0ayFSv3Hh0CVpJQ71A9jsezJfGq8i2WpAayBrrmAevpOwc8toKdRIL2CcXY5v
	 kHwOG+KphQySwWa5yiB3i5nEDW3gDG1hCjEl0qS4ol4QCvYoGUndH7g9uOeJvUiLFtUmT
	 14RezNEsEtTXsgVPnxpBR57LB6suJGSiNgadPEFX4KU30Bo14ICITJwlA0kl2UuC4FJ0+
	 FZ2jCawRyG+lU4+erxwged/NybPHvsHRQSGXLtAvviNjpL/OoVawTlq7Q2OubgmpfPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767995;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Z9Zrzh3hLzR5dcikJqOdB3x2f7KoTBMHrEwmjGkLKEI=;
	b=oeDAmT7Hqs2bqF8P6WqpbEUntwixoUKI7+DyhkQgEZRc7nfz/1Wav0T6qIDO1VOB3Dvl
	 ofHyAofjjIIGwd0GuMw+B6lzorEv2xY+dg+6IPk0SKW18ANHjLELq6zz6MclP97ukIHCi
	 FoQ4Yx9k7aZi/hAtRtZuYzxlnQR5enjGaTywDQiQ2YuBDgmlxJc7mGhtj+8zYtQHVZuQ6
	 Aovj7IVmschUYw8DBZB+pavhLcVX3ntKHUTeVrAlchPAz/BqjoErZOWWWoBqYU9Q+/Cpw
	 YMVdbpzCCo3UO5QLxOHsAUUNTHuJhaWVhbiQlAptBHSnwov/kjn4ZRh7mvRF5HXifsA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767995;
	bh=Z9Zrzh3hLzR5dcikJqOdB3x2f7KoTBMHrEwmjGkLKEI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=LOeUXWziBx0uUii89V03pGh0jJXP3KH5r1aXscoaTTsAJuHvaI4LbRvyH4F/LzVM9
	 E0fj9ES1Zl+IFegP5twVEY+ezM7Yqrc1VO0qW8LMo1hlYI1aM8T2w6+tU3H/TBAMoB
	 NUuVZJlNw7cfONprCt8Z8va17vBN2mlCJ7KZlXWOFSYtIIvy0KEhVkZzk69N8A4+Jy
	 g5V/Vdox7VnsRrWNb978PBWRZgRMw02DmwzmXW8gkE58nnI8doWJMz3lyz4H+3b3c9
	 Nef3kXub4sesxzt1hj8WNC02wWQEkl1WhG0ncipCz58vCaifvWkZJ9Z/D3pVT1Zbkd
	 4CQXxwWZ8US5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B7C9A8042A;
	Fri,  1 Jan 2027 01:46:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 74CB33F3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5A8994024B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hi3oaAxJ5erJ for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 90B644029B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Bkwaw95c
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 90B644029B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29AB761172;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5BD3F1F000D2;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744994;
 bh=Z9Zrzh3hLzR5dcikJqOdB3x2f7KoTBMHrEwmjGkLKEI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Bkwaw95ciCBWCUyeDWCQP1pT028GvXkBE8r9+ewh+bQjgnZ4bSO2RHzlmy2fLcThh
 3nq/Aft+61EE/eTJUh0oZ4jxw3f7RFpC74hNL9D/JBCSfXeduC2xg+ZYH7PEdHAP9m
 /PxamIP5+PMR1+78kCbUIwfSqDW+m7pMac+M/iqWWLWLYt8QhaaXb+dgRxm5Sd4n9Q
 ypYn+YVn94mrvyUD4RKkEYcenrK6qCrUVDD7Rdu0HEiOBLq1iG/mYJI6Fmjo/uazFT
 t4byIXNSq8SKkDvLRcYy5K+ZODBZoRqrqWQQSHnLLBsJBoNvSYUm+cLDJmTzzg6GP6
 B/pJmkVSFOS/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E37C054EA5;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:15 +0100
Subject: [PATCH v3 10/14] configs: pinephone-pro-rk3399: enable the USB
 gadget and DFU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-10-6695bcd44f80@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=1228;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=zaubuP+s9i2yUJlk/1Wg8HoIr8ecgdMwEGwIebiAuEI=;
 b=rzuzYzV1lFvyWDPEZqTqwvb5KuszNP/NDoxvFNWFaJ9oEe/AhUZfldAgxUVyjOUjDYbv6c6+1
 TKwE9FEyFSQAHnOs02wGRF1HPfeofm/8e2vsuITlkE25EqqQjGlhqUn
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Enable the USB gadget stack and the dfu command with the MMC, RAM and
SPI flash back ends, to flash and read the storage over USB.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/pinephone-pro-rk3399_defconfig | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index 9f6251650ba..262e1b88026 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -29,6 +29,7 @@ CONFIG_SYS_SPI_U_BOOT_OFFS=0xE0000
 CONFIG_SPL_ATF_NO_PLATFORM_PARAM=y
 CONFIG_TPL=y
 CONFIG_CMD_BOOTZ=y
+CONFIG_CMD_DFU=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_GPT=y
 CONFIG_CMD_I2C=y
@@ -44,6 +45,9 @@ CONFIG_ENV_IS_IN_SPI_FLASH=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_BUTTON_REMAP_PHONE_KEYS=y
 CONFIG_BUTTON_ADC=y
+CONFIG_DFU_MMC=y
+CONFIG_DFU_RAM=y
+CONFIG_DFU_SF=y
 CONFIG_ROCKCHIP_GPIO=y
 CONFIG_SYS_I2C_ROCKCHIP=y
 CONFIG_BUTTON_KEYBOARD=y
@@ -83,6 +87,7 @@ CONFIG_SYS_USB_EVENT_POLL_VIA_INT_QUEUE=y
 CONFIG_USB_HOST_ETHER=y
 CONFIG_USB_ETHER_ASIX=y
 CONFIG_USB_ETHER_RTL8152=y
+CONFIG_USB_GADGET=y
 CONFIG_VIDEO=y
 CONFIG_DISPLAY=y
 CONFIG_VIDEO_ROCKCHIP=y

-- 
2.56.1


