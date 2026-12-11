Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE9D606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=040wTFi9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geOSkmqo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C0B960884;
	Fri, 11 Dec 2026 11:14:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XVZz8xNTP--e; Fri, 11 Dec 2026 11:14:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 563B760632
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796987655;
	b=Ul6VfWzkSl1qRdozNMk1J8qgI9zbNDYjPOEgyaWjKMHzipGBOcxUFY0gDSKkmUWRtYuX
	 7QQb2U2NcYgSMcJ3O9FS6RP8thMlWU4dV62qLXeZLbNjoM5hCmCmLZlGhrqhxtk8qV/0Z
	 9wKn5tnZjRb94wP38zMah7/BLlhlZDanqJbka/rJsYq4WifYb3rV8MqnuxcWWkyL/RCdN
	 s9e3WJ3QmIa+id/coYMESoDHSX6b4fcvhMfyqXShi7TKniGBldrk8EAHwPghR14KQ9MGl
	 /h1Es27hslKLKSpAko0xEqr8ZwIsiFn3X+OjgL/kP1zSZTzfWTZf2zKF9kz0Io6zSrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796987655;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Wqs6fhnaJxElR4xX8ajD0UtcmhMabKQb/V9aPY+ykN0=;
	b=h/fMN5B+7m7Kdyxn7v3hgc5c5fgBFYulpCdn3PK+8pSNzSIlvXcOoyWap0dq16lYjT1l
	 V0yk4jIlVauoM6tLfufQnPmVYe8UXpAev/SziXRg6cM81y0X1Mc0NM+qhk81kgjJ1D9mq
	 mo6uVBP0w6pHn8tG3qpB7+fwPQLtMvrhhlVbLv4M8naVy78cAl5jWiMOp4D4spJ9rbeAQ
	 lLYOebmRvtq83Jzs5vq316k7cGiqAyj5S9OdsV7B8bLFU2PpnkCgH5LyBy+09vYLe48/b
	 b0AJrV9HyljZ7zFYpYhgNOWlyJ2jAKbRSUw5H2iHTw12SawaKq8XlKXfGw900R2/KbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796987655;
	bh=Wqs6fhnaJxElR4xX8ajD0UtcmhMabKQb/V9aPY+ykN0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=040wTFi9xkL3RCy7Vp/Hagvi0dnN61fchWyFA6lTLYq/YXkm5U8KsgRxaz5wj66Vv
	 AVUDnttH4pRYzZcKcxGOIMIlslQEtFIhBb0eTlakA4lXEJJi/1iGql0r8RapIARF1U
	 m+2DDa870i7ZVky0XMEJFpdo3M05YFJg7T1yUw/wPC2uAYcuQzZEhZSWKhPIJNKO3W
	 I5hOTWqLWOmRRU4BIHcnNmUH127lyF2nA0C8BSkhiUOYqVhbi94Q9/JSVlr6rG+PuI
	 OrOuAXmeyJCaFfRSkE6Ztr9Cum4IdgWAh31CnhYnZD7EAwmIoMwjypq8bmZ5Yh1yXn
	 5uc9LuK54/oPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 563B760632;
	Fri, 11 Dec 2026 11:14:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8874A372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:14:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8570040904
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:14:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tPyTVaHNXSpa for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:14:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D693F40902
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=geOSkmqo
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D693F40902
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:14:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51B4960E9E;
 Fri, 11 Dec 2026 11:14:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA511F00A11;
 Fri, 11 Dec 2026 11:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796987652;
 bh=Wqs6fhnaJxElR4xX8ajD0UtcmhMabKQb/V9aPY+ykN0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=geOSkmqofvuiUEAKUHAr1OPD3uV17KCMJEeViFM4unOmjVhrh5BVc3XVicGkfzRRT
 7cHuvx+3rik3C8+6Arh4Snfns/UdxkZ9Y8F8/+7X6qr3Dixty2282kfTUBVDKGDUwe
 sTKj009cGO73VraRY3HPuRwkaFdx/Ad593PxRqfwQ1FHvNVN15CPnAdkaP/QOYhrhn
 O/gfjAkecFYE9mwIngcMA5l+oSTKUJrGKglK4R7d/4xRfPRs9jxDNl38Ab9tPpuqhh
 g6z7beZ/BHeduL3lhixLSZtZIfFykdjfcPAphViVD6Jc3Vz7UpZL874/ClDatr/3+Q
 EkHpzGeESrKWg==
Date: Fri, 11 Dec 2026 11:14:08 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Trevor Gamblin <tgamblin@baylibre.com>
Subject: Re: [PATCH v3 6/6] configs: spacemit: k3: enable UFS support
Message-ID: <20261211111408-GKE230918@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-6-5623243c47e6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-6-5623243c47e6@baylibre.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> Enable SCSI, the UFS core, the SpacemiT K3 UFS host controller driver
> and the ufs command, so the Pico-ITX UFS storage can be used.
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  configs/spacemit_k3_defconfig | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
> index 9bf582564d0..6b8e80325a1 100644
> --- a/configs/spacemit_k3_defconfig
> +++ b/configs/spacemit_k3_defconfig
> @@ -27,6 +27,7 @@ CONFIG_CMD_TLV_EEPROM=y
>  CONFIG_CMD_GPIO=y
>  CONFIG_CMD_I2C=y
>  CONFIG_CMD_MTD=y
> +CONFIG_CMD_UFS=y
>  CONFIG_CMD_DNS=y
>  CONFIG_CMD_WGET=y
>  CONFIG_CMD_PMIC=y
> @@ -62,6 +63,7 @@ CONFIG_PMIC_SPACEMIT_P1=y
>  CONFIG_DM_REGULATOR=y
>  CONFIG_DM_REGULATOR_FIXED=y
>  CONFIG_DM_REGULATOR_SPACEMIT_P1=y
> +CONFIG_SCSI=y
>  CONFIG_DEBUG_UART_NS16550=y
>  CONFIG_DEBUG_UART_SHIFT=2
>  CONFIG_DEBUG_UART_ANNOUNCE=y
> @@ -70,3 +72,5 @@ CONFIG_SYS_NS16550_MEM32=y
>  CONFIG_SPI=y
>  CONFIG_FSL_QSPI=y
>  CONFIG_TIMER_EARLY=y
> +CONFIG_UFS=y
> +CONFIG_UFS_SPACEMIT=y
> 
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
