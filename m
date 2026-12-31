Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89EA606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ypA6OntC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QX4I/Y3H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B1C1A80BD2;
	Fri,  1 Jan 2027 01:46:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rKSnNfDsVnUm; Fri,  1 Jan 2027 01:46:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 09BC780C0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767984;
	b=NH9sERAUAQdfyuZ+2UxeRMIlrUaqZIFbWKE8e6o+sUyeOOiQ+n9Gwm1SVYPxPjMj1Sgn
	 KkTktDkjH82R7lXBcVl3XxBkVVGBmGu/02TUqDBbh9ovxuxJNHD0kOlbpvm+tD7DxQDKU
	 pUmjqBjK/K2KB1eyP+tBR6wYY//7syJtj1lAzg0sUR1f6eOnw++uFFvU3FAHrJpq7KJES
	 5M/HOm075gS1quxZIsUAjSE4+8ysA00Y76Y1IHvwdPopYhOR4k3H2nKIvOHt0MiJlzTPa
	 KLCTIuTlPhCmAaeSCPnBzUah1sb8ZfTX6NmtvXgF9jNFELSX4RSYu5qhFLQQ4iQ0cXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767984;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=SBvMyEA3BEybR/tzX8JZ6KHKqLZiR00kGz8YLz9bYR0=;
	b=TPZJb+YdOsCEeQk4eg3V1vEepuGBHyoWrANBfWZjdD9eNKv9Z6qgR0zepspydJiY37eS
	 PAPg4L8S4kbJxP+9cjW+eGzbJ4PK83cWSUox2vmB1wsrxVz0nDGfQkIqShHb/VNij/EwG
	 K/XAzLHRcXphpIvtCPfrIUyJ+I9E/5zruZTSLafqP/1eq7QS6kiZoUuYULtwnEo5pmMiF
	 Mri0pn5ClrsS2bhOTq5Wkc2D2FB5awOTZsFg3fIgI3xYIyDmvJEBWhuFFFQsoYjwWexaS
	 rQfO8ygVo3NzpS6jBz+nO/pK2vY7KDBpN6bc0mpyawxxxgZArx0DfN/eMSFjplDELLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767984;
	bh=SBvMyEA3BEybR/tzX8JZ6KHKqLZiR00kGz8YLz9bYR0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ypA6OntCCk7WWHUXAuhHja9BOrm0gi/UTK0fMNZ1lLkqq5FqNoX74VjrbY3mwPiJW
	 6Bze4Iu7zrzNTSONPjdHx3RbWl00473u8pkDFx68YxTon4Hx7Xectr1TqiJXwagBTf
	 v6O50TTFvSH5aCbgXUyJPk6Fr58Z/XScYIxjSOCdGVXh9qP9goS3HhYMV2XQ/TBWMQ
	 LGuoFaP39Vxy4y4y2qVjBzT5rkm/aH2vw1L1A9RMJ2A5eelZcHZNu25Zww++mWCZOo
	 zZuxCcOFAm1f9G08RVp6Rox8S3KKgaZ9GBeHQt6h9G0uOh7uUA4ZVM7eyUVM2HpojJ
	 xtwNQW0eB/1NA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09BC780C0B;
	Fri,  1 Jan 2027 01:46:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F3E143
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 558414029F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 734jL7JgRtPZ for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B83B2402B4
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=QX4I/Y3H
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B83B2402B4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7EFDB41FE6;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D87421F000CA;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744994;
 bh=SBvMyEA3BEybR/tzX8JZ6KHKqLZiR00kGz8YLz9bYR0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=QX4I/Y3HsaAvfgo1nBQ7X1DT/ymSOHlMYn9DQazFs+rYErvr+vLqlEATY0jHg5qhf
 Z84ez3QOHJL9srOEDZUKvpUnT1FL+dMPuM2WRlg7bTzKU3S+vspubbdA59noO3tDcC
 dV/ez2Eq6oG2BsZxkqTPQXZmV2lVgw2XTHcIvAZVv4xzgSEmmQ2hPvBbrtH44fVmnt
 2OnyYrLVIPlok5Zi9GA9BbAsUToENrjlAeeaAeZSfC3ieHgN5lqJeaGnf7hgx6dPdp
 1qz43LJ+c3gmolYTD4BuC14zl3kihMzZvDHPd2QdQpjQH2AdBKkTE3fYQaIDiSKxDS
 BcIvK6lGuxKRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6B69154E9F;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:13 +0100
Subject: [PATCH v3 08/14] configs: pinephone-pro-rk3399: enable the ADC
 volume keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-8-6695bcd44f80@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=988;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=AI7ls7sMZDMyETilXOotMwvkGaaKLPkhJPrvqebU7iY=;
 b=bdDODUVbFUP+Vav7LkdpEtv7xF5ggUiwNt6hjZvwx+XX1D/S2IyY94Luwxd5hl9HKnIEZrXH2
 KQf6pVp8hVyCo1+t/jL0y79bhU15hWkB87+pC0/zZyzwhwYJs8PCd8z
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

Enable the ADC buttons and the keyboard glue, with the phone key remap,
so that the volume keys can drive a menu. This depends on the "button:
adc: implement get_code()" series.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/pinephone-pro-rk3399_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index f2ff7f64497..f58914bfdc4 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -42,8 +42,11 @@ CONFIG_SPL_OF_CONTROL=y
 CONFIG_OF_SPL_REMOVE_PROPS="clock-names interrupt-parent assigned-clocks assigned-clock-rates assigned-clock-parents"
 CONFIG_ENV_IS_IN_SPI_FLASH=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
+CONFIG_BUTTON_REMAP_PHONE_KEYS=y
+CONFIG_BUTTON_ADC=y
 CONFIG_ROCKCHIP_GPIO=y
 CONFIG_SYS_I2C_ROCKCHIP=y
+CONFIG_BUTTON_KEYBOARD=y
 CONFIG_LED=y
 CONFIG_LED_GPIO=y
 CONFIG_MMC_DW=y

-- 
2.56.1


