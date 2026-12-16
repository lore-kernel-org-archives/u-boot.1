Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE10606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VfWlje94;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp0K2ULr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA2B482216;
	Wed, 16 Dec 2026 13:53:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwoY5yHf6gAh; Wed, 16 Dec 2026 13:53:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 095C5821F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429215;
	b=RvtjGZVOoc7/t+HiNe9f6HjQbyF1/ig7JyWG0RQfMd9NNfz9UxQFmqrvzc4BfQeQfgWP
	 yRk69ACfbVX/irygzL5jhvhbw/jsY4yQY/mG3PazB81ivkJyRoERWCyIfeAZ4bDokjk1M
	 D5x7+fh1SQ3IrC0WMxAHUVG6yHEqwMfSz4+1rBYE9DWk7yOQKjj87Ox4bgm7t6s6AzkUX
	 J7wJDseIZcv93bKG1WhFD4CLAZjCBnwZvDBUK+l0kxyObAyYK3aqKll3nKZZojxxwqWdR
	 eihivCA0Cao5nYoJi3Fx/t6ZdsvGvfMTw/uOawwPjI3MR01t5JiT3SkGgo6/NhYZCSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8n3cWlkcEhM74FKdEEmqIyIwBFZ4hLoqWyEXxanEYW8=;
	b=Thkuh/NMQabLLXBYduFp5KbA95/P9SiIsI3Vos6R6WILZi9iIFHJaPYi/OXuFVKaiAdh
	 xQnO/G4dZeCHatFmb+9B2cRHiiahZfQNkzY5wFxaEJznfkVOUP44OA6zqcGqqr6EJs2kv
	 DTkpLEOQClqLPGS9Hy/pfkbVPIEm0zfH9lDn8eM4B5HwAMTw7BazIufmTEyDCleYmc7FW
	 CKz7Ntk5ipM4vvQpAHj6LW1IhCBt0aVunjggXDe/crAcT6QFJmX+XosYSXvoNPYZDt0KN
	 g+7O1d0JLu5kGuM4O4ZdbNbPpEcTSIJRJPCGW4parCMd60qjTH1afRNpRHKw3W+qrpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp0K2ULr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429215;
	bh=8n3cWlkcEhM74FKdEEmqIyIwBFZ4hLoqWyEXxanEYW8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VfWlje94/0LwFYwJowQuNOygpZ6Mq6eCg2NjgnoPLC3bSCsKrkI4sr6YFGkqcUXdG
	 PDv3/hSEMDZSmyXpL0JHjEn6nvhS1MD5QB69kUUoRUbxR8pnaGf7ocKAchHv5Hjd5S
	 0H73OgGWzq0nompJYcllTqEXu8zb9gnLpZ/M8ebB9kRR0Pcu+Lr2+GlhEajiCDHUXU
	 VIT+mqw8FUPiAJNUKxEDmiq5u/os2O2i+Dtsi30AsZXJtOkYEeA46wbWrt8VrMyL4w
	 yk1pbeX65O3hWlU6m96KYNgsru6O22XN7yFH19ywfzjf0YYxKTKWrwqO4XS7VJtnSU
	 DinfquBi7J7gQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 095C5821F0;
	Wed, 16 Dec 2026 13:53:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2ACE3111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:53:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 10AE6821F5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:53:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eq69_1lF0XPu for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 02697821ED
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=fp0K2ULr
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 02697821ED
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:53:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 98D7E61B3C;
 Wed, 16 Dec 2026 13:53:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B44C1F01567;
 Wed, 16 Dec 2026 13:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429211;
 bh=8n3cWlkcEhM74FKdEEmqIyIwBFZ4hLoqWyEXxanEYW8=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=fp0K2ULrYlXEVjHCoCMKBtwD3s0PYeGmDXViivFIogqHXqf5Pg9nv8Vp4dGbHWYxG
 3ot+a6izEW6Pfih7UsGUaTTEBDHRKwtSzDab+LM5Aeah4tHJBpd5/wJp7w4geqA4nq
 ze9GJMzglrQt4VSgMHxBupiPODn9oOnHtL0PzijPs+Npk1mvyhEfCfqsgORiWF2o7R
 G/rCaMBrtLd3rOTjegSwLzajzgHmOqliAmf3s4jQ/hK80PSGdsTpUWzNmCHPw/Zd/f
 NSdoOSMn56ViaXbqGi8XJPsNqjjhE3OLdTwFZOP3nhD/rj3ByaWvB4uU5IfclvW2FG
 +OtBlrWhgldkA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] arm: snapdragon: fix PIE
 LNX_KRNL_IMG_TEXT_OFFSET_BASE default
From: Sumit Garg <sumit.garg@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
In-Reply-To: <20261206-qcom-pie-button-fixes-v1-1-b03b055d3792@gmail.com>
References: <20261206-qcom-pie-button-fixes-v1-0-b03b055d3792@gmail.com>
 <20261206-qcom-pie-button-fixes-v1-1-b03b055d3792@gmail.com>
Date: Wed, 16 Dec 2026 19:23:21 +0530
Message-Id: <179742920143.2855751.7266678341717919236.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1154;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=KZseCNlkPiiOUn1TiOEMkjC4pPW27rgcI/TbHA0RE34=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVpl+vs2nU3XnOTnbOO5bQp867r65p+3/hnfzn2xLOs
 bcYa8+IdpSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBE3nEyMlxOitqV7L9preV/
 tvfn7JqvV8erTdwSIFyT6e/BaqvMG83I8K164SE5RcGzUj8fT5Sdd0Jgf3lzeGl9gql56QdvW51
 8LgA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Subject prefix should rather be "mach-snapdragon:" matching the git history.

> qcom_defconfig enables CONFIG_POSITION_INDEPENDENT, which sets
> CONFIG_TEXT_BASE to 0x0. Because LNX_KRNL_IMG_TEXT_OFFSET_BASE still
> defaults to 0x80000000 on ARCH_SNAPDRAGON, TEXT_OFFSET in the ARM64
> Image header (CONFIG_TEXT_BASE - CONFIG_LNX_KRNL_IMG_TEXT_OFFSET_BASE)
> underflows to 0xffffffff80000000.
> 
> Default LNX_KRNL_IMG_TEXT_OFFSET_BASE to TEXT_BASE when
> POSITION_INDEPENDENT is enabled so the Image header emits
> text_offset=0x0 while non-PIE Snapdragon boards keep 0x80000000.
> 
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> diff --git a/arch/arm/mach-snapdragon/Kconfig b/arch/arm/mach-snapdragon/Kconfig
> index 2c182c7b974..595e52c846a 100644
> --- a/arch/arm/mach-snapdragon/Kconfig
> +++ b/arch/arm/mach-snapdragon/Kconfig
> @@ -24,6 +24,7 @@ config SYS_MALLOC_LEN
>  	default 0x800000
>  
>  config LNX_KRNL_IMG_TEXT_OFFSET_BASE
> +	default TEXT_BASE if POSITION_INDEPENDENT
>  	default 0x80000000
>  
>  config SPL_SHARES_INIT_SP_ADDR

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
