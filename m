Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2534D606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 06:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gj4W8isU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLUAfDhF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF68982092;
	Thu, 17 Dec 2026 06:38:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 34twxOoQkh-h; Thu, 17 Dec 2026 06:38:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05537810D2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797489514;
	b=C0tyUkLHtpwG3Tkc7fiC1Z5peYxoFBDyAVXrv0AFvwRSfunIaLhO2vBBA+DiUlCFFysn
	 Lif73cyWOezy3qTQXgRzM8LRRkYkvs4hndnR8chF4P88pniTLCBcZzE/zgfuFDV2b1r7J
	 Gz2Vlbbbaf+KPQ67NtbNTcbs7NIPTpD+PYmCforiGF2VxRc8LYRwYQCuMegalf2V/9ivM
	 EIxiNRs4B9+5XcQUNLB2wxZgcycatGhHZLDUOOJyU//u096NEYHa8AW/h6Axx+tUf4Z6W
	 DseIdQi/rBSGHW3bgyev1iaRnDUJEzT0434IGcH4+9Kppkh0G8ZleI2wmpCKv+0StAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797489514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1S6sDGu/jGhqBDQPr7x4oAzC+0z20wNEhjl0EDtEaS4=;
	b=LTVk9QdMXL3ys/C736NIU0Ur0f7mujcK6dMT1JteGcZ0ShL/aJbTQ7emB86LLHkDiHvd
	 EFU3HPTYU67P/NG8XQiJOq8GH+DmfgIS9X20jzmj7j0lls08oTyLHJoNvWH3rG5ngWXVi
	 /UQdhdTDJijS6kjvmesBjkxWmAmWjzSUNBkYbJwFHeYlegwUC3CN/ZCiP6H0YKzCpYRuk
	 WzXFvpqxXYHwaYjaqMMe35utVJYP7pmD4v+yjCj49CrbhDG22OVSP9dlxK5DDz4FBCRo/
	 zXGvL6KhwSxYJQy9XpwDVmKZBLqnI7B3X6Rm9AwQ6Rui3M+nYG+lcf+LOi7VUzX7U8g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLUAfDhF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797489514;
	bh=1S6sDGu/jGhqBDQPr7x4oAzC+0z20wNEhjl0EDtEaS4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gj4W8isUKrLG4vuKFXsUpHHaRpQZBbH3OTicmswSCeeaDGlMK32boXsqJK3s7R6RS
	 dCzEs0/hr2DsgJbQskzHZucmL/v+6WfHIKzv9i6Ivra2FSUryb7YlNJPgWk0EmplG+
	 ql/jR5owzP81/AzVH8z+NWQMhfsE51ZpBxT4guUjJ9mSjhbnhfsn7LKGGOZCiMh8/B
	 96geFRAvcuI9h2Ft0Lz0WKHHZ+z+iZJmt22t5s89FaspMP0T2XNeHd/iAoeqGiWiEh
	 Zi/aGd93eCoyVITKT2a5JupoCBfrf79m5Z9yVsw2loJgvqAWvm0L9IiSYaIiNKTuZg
	 LkbxzwscWV7cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05537810D2;
	Thu, 17 Dec 2026 06:38:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A2FBA25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:38:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8962D810D2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:38:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2L5EV5_PDKMV for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 06:38:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 86DDA80F79
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gLUAfDhF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 86DDA80F79
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:38:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1CB7645DB2;
 Thu, 17 Dec 2026 06:38:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDCA1F00936;
 Thu, 17 Dec 2026 06:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797489510;
 bh=1S6sDGu/jGhqBDQPr7x4oAzC+0z20wNEhjl0EDtEaS4=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=gLUAfDhFdLkpu2eXOA+/juK6sSFRndGFU60ksr66HZlyZ8LKl+JSOnPYBgazkyJB3
 7cLN7EJrk6GUvdwvWo/io9oz1rD/V5vIqkWCZpNckHGMFr0BgPz6903Gc91hNcsmUJ
 HBtN7qu5MxX0OJwenUEsYxjna+SEzZgLIJE3lYZlnluNuhz1M226sX+aRYDypWs/Uy
 db/k5c9YRNS2KMOtCEo4qs1TFQEtoZ4denRF4PfAIHv882nMnUHYsSQGfpgAGH1fe/
 hZQsGZa3QKl7I3T4heqFO5490aMjy3MeL2tOT3k392FeJTowdyEAELhODc7d7D74Wk
 YW5DIo2UeK7Ww==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] misc: qcom_geni: gate late firmware loading behind
 Kconfig option
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, nathbappai@gmail.com, 
 quentin.schulz@cherry.de, jbx6244@gmail.com, anshuld@ti.com, 
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20260918094950.1186434-1-aswin.murugan@oss.qualcomm.com>
References: <20260918094950.1186434-1-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:18 +0530
Message-Id: <179748949826.26825.9611654864755054632.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2399;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=9ORlCRiezpLoK4YGEB1Dtai3tkINz1zXrQxAzwu0iTg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVm+OUXFhvSHxt8rzia5y1ruif4Cnhw4bXN39Rc3zSf
 6Mpvyqro5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZSsYzhn+nJfzu/HlCIEZ9+
 VHapzAaDPV9ld+Zs6Nm9pX5G1Iom9muMDJs2agjclVZsVc3pLhab8GlBDvu9cxL75qtlsX5uinl
 ymQcA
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> GENI QUP firmware loading is normally expected to be completed by a
> previous boot stage and is not required in production U-Boot builds.
> Add CONFIG_QCOM_GENI_FW_LOAD to make the late firmware loading path
> optional and disable it by default.
> 
> The option can be enabled for engineering and bring-up builds where
> loading GENI firmware from U-Boot is required.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
> index c52f619850d..9498583b97c 100644
> --- a/configs/qcom_defconfig
> +++ b/configs/qcom_defconfig
> @@ -99,6 +99,7 @@ CONFIG_QCOM_HYP_SMMU=y
>  CONFIG_MISC=y
>  CONFIG_NVMEM=y
>  CONFIG_QCOM_GENI=y
> +# CONFIG_QCOM_GENI_FW_LOAD is not set
>  CONFIG_I2C_EEPROM=y
>  CONFIG_MMC_SDHCI=y
>  CONFIG_MMC_SDHCI_ADMA=y
> diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
> index 44415f24ae1..8320fbe28e0 100644
> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -93,6 +93,15 @@ config QCOM_GENI
>  	  for providing a common interface for various peripherals like UART, I2C, SPI,
>  	  etc.
>  
> +config QCOM_GENI_FW_LOAD
> +	bool "Load Qualcomm GENI peripheral firmware at late init"
> +	depends on QCOM_GENI
> +	default y

This contradicts the commit message which says it's disabled by default. Anyhow, I agree
with Neil and Casey here: this gets used in production too, so it shouldn't be disabled for
qcom_defconfig. Isn't the lazy firmware loading approach [1] the way forward rather than this?

[1] https://lore.kernel.org/u-boot/20261202-qcom-geni-lazy-fw-v2-1-76e6359fbb76@oss.qualcomm.com/

> +	help
> +	  Load firmware for GENI peripherals from the firmware partition
> +	  at late init. Disable if no GENI peripheral needs firmware
> +	  loading.
> +
>  config ROCKCHIP_EFUSE
>  	bool "Rockchip e-fuse support"
>  	depends on MISC
> diff --git a/drivers/misc/qcom_geni.c b/drivers/misc/qcom_geni.c
> index a62ae6a2478..b5c2a511ae7 100644
> --- a/drivers/misc/qcom_geni.c
> +++ b/drivers/misc/qcom_geni.c
> @@ -563,7 +563,9 @@ static int qcom_geni_fw_initialise(void)
>  	return 0;
>  }
>  
> +#if IS_ENABLED(CONFIG_QCOM_GENI_FW_LOAD)

Also, with this disabled qcom_geni_fw_initialise() becomes unused and triggers a
-Wunused-function build warning.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
