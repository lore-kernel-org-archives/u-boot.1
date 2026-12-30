Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A65A606A682
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 11:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TQMo4ZQT;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=D+J/P3HJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A00A2807B8;
	Wed, 30 Dec 2026 11:18:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hW87p-vrKDJi; Wed, 30 Dec 2026 11:18:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9A8A1808AD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798629498;
	b=Lc6cWkN52Xq8uzpKt1FGm21xqoM0wpJ6nkFDORColGhhAI+pYDihDZutfqXhat/miuHX
	 DGKdkguAgJt50ktLIrcBvSAUZcIOjR2GDuaEclxEKP5aFsNVab3+Zx6NIo5QYGLXngdAP
	 b+IbbvXilizxvRV+/adbYtqEqei24z5GEbbtN0rrCpDONe9HdBcojiMmjkRcUZH/pj9XY
	 903S659NJCcHP2BCX/KcUizZJ5WaGqB723XNpEpz3YfM3BJgofnV7NuuwmXTNOhp1r+lC
	 nr9rcuXYu+eve/UZx80SqyLGJQo10sPX8LoQZEDSEqCbSv9EBODBMHUSnJg26tU/r4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3WcaeAxlT2uzovTRutmSPTppJJU4BPA3cjkrFhvFRlk=;
	b=Bs109Yp4MHL84fOq5n+X951GntO9IMHrq3xL+GGMAlsHQB/Pyarc+JDotyFSJ6IeaDmD
	 mkjgdO4eoNgqsgPB0yhNDDi72UxtVGWFTK2rYCZcvWCqKHqJ+aNXGLxkqynize/JOnRIH
	 RtwoJ4nTypbiy/cx40MvPqc2aIqfkB44KWlp1MqjnaDOIzGcf4CtDAZjx3D2DwEjm6r3a
	 Pm2xDsc8kNG1lUk+qojzabDXr4pPUmxvWQ4H12I0fIBS8o8iFmmFrFu0Hlww3+0uhWd0k
	 KauBRE8aqoJ4dsqoAMN2Zx3ELsF9B1NqzwhdcERlP976ccSRHRtqy2cOSFg64SYn0Xg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798629498;
	bh=3WcaeAxlT2uzovTRutmSPTppJJU4BPA3cjkrFhvFRlk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TQMo4ZQTNwuxdeohD0g3pX5jbqO/Hy0ITWgHIiyQp1dDWxhPctVVYziCMso95P4av
	 UdILwhl8NOEUrpwm4qN/ENouUhgkKM7vCus7I0CesxGJtRrRG5x5EFhDquw4JXNxwg
	 l7NOQEHKoMQag/hIPiUk890oqvYXdsZgnRw6Tl8U1Luq1CFqK1VAsNHLXSrKX466zv
	 WQ/1gPbfDYPynWQRwRtAk/tVOmH/ML4azXnvVa+rm3MOM1egtOlxY2u1llStdbn43l
	 pa2bteANtIFhf1n7mk1zlcmmY1bbNS3tg+w1wcVXekUR1PgF6BqyLRkgq6FZvkFTje
	 G/njAJVAy2IWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A8A1808AD;
	Wed, 30 Dec 2026 11:18:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1636BD3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:18:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 136C3401CD
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:18:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tk_hmLEp268R for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 11:18:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 18B5C400AF
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.u703lfce1gvmy22=pqu2zno30wsl=sak72ygji5ujtt@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=D+J/P3HJ
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 18B5C400AF
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798629494; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=3WcaeAxlT2uzovTRutmSPTppJJU4BPA3cjkrFhvFRlk=;
 b=D+J/P3HJ0sgdtMPR8PamsdUbFjhb3bFZXRUhZYJGcs9/zv5Iz3FbP2g8133Dx40KE/ICc
 3/1mV/hblZLA0jXO5Ct6ci/E3kfhr9uKviLbTorbTJ4dtoQ4zqmFJ8jtHSnUqgXB61I4rFE
 PbHXGgAaUqqHJ7ziyn1r6xvokh+yGOM8n3j7Q4AiRs0rwcPDBGeWuNlXZwnshtxTgEZ5lax
 0xOWu3HSHirGZdK5DZCknI9M+iRTcAPUtbuHRWRnuf/5a7ceUmMYkjnRpIwcFcp2Fz1XNnt
 o84o7T9CWXElV4T7gmcfEseM3wOQsAOce0T5VAiy7hYfserastegS+z5zbDA==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xirh0-FnQW0hQ1iwx-DyE0; Wed, 30 Dec 2026 11:18:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/6] dfu: Unify PCI DFU implementation for SPL and
 U-Boot proper
From: Anshul Dalal <anshul@vominov.com>
To: Aksh Garg <a-garg7@ti.com>
Cc: trini@konsulko.com, lukma@nabladev.com, mkorpershoek@kernel.org, 
 vigneshr@ti.com, m-chawdhry@ti.com, ccaione@baylibre.com, 
 michal.simek@amd.com, Michael.Srba@seznam.cz, james.hilliard1@gmail.com, 
 neil.armstrong@linaro.org, quentin.schulz@cherry.de, 
 marek.vasut+renesas@mailbox.org, visitorckw@gmail.com, anshul@vominov.com, 
 padmarao.begari@amd.com, daniel@makrotopia.org, 
 u-boot@lists.u-boot-project.org, danishanwar@ti.com, s-vadapalli@ti.com
In-Reply-To: <20261230055250.948122-4-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
 <20261230055250.948122-4-a-garg7@ti.com>
Date: Wed, 30 Dec 2026 16:47:21 +0530
Message-Id: <179862944133.370741.7743718680009255127.b4-review@b4>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sZBuBq7Tx1
X-smtpcorp-track: EUCAKOkk246m._cqJEXQLzKhm.eWXIwQ_llSd
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 11:22:47 +0530, Aksh Garg <a-garg7@ti.com> wrote:
> Currently, PCI DFU implementation has separate, duplicated code paths for
> SPL and U-Boot proper, as well as phase-specific configurations scattered
> across common/spl/Kconfig and drivers/dfu/Kconfig.
> 
> Refactor PCI DFU to follow the unified code approach for SPL and U-Boot
> proper stage, where a single implementation handles both stage builds.
> This reduces code duplication, improves maintainability, and aligns the
> PCI DFU code with established patterns of the USB DFU subsystem.

I don't like how pci_dfu_transfer is handled between [2/6] and this patch. For
the last patch I would suggest you add pci_dfu_transfer directly to common/dfu.c
instead of cmd/dfu.c. Should help reduce churn on this patch as well.

>
>
> diff --git a/common/dfu.c b/common/dfu.c
> index cc297da14bb..2642ec7e05a 100644
> --- a/common/dfu.c
> +++ b/common/dfu.c
> @@ -171,4 +179,81 @@ int pci_dfu_setup(int controller_index)
> [ ... skip 71 lines ... ]
> +			       alt_name, ret);
> +			return ret;
> +		}
> +
> +		pr_info("Write for '%s' complete\n", alt_name);
> +	} while (!is_spl);

Why is this necessary here? Also you don't have to pass it as an argument, use
xpl_phase instead.

>
> diff --git a/common/spl/Kconfig b/common/spl/Kconfig
> index 21648c09e92..477f6b7195d 100644
> --- a/common/spl/Kconfig
> +++ b/common/spl/Kconfig
> @@ -1426,53 +1426,6 @@ config SPL_PCI_DFU
>  	  This config enables support to download bootloaders over PCIe
>  	  when device is acting as an PCI endpoint.
>  
> -if SPL_PCI_DFU

Why are SPL_PCI_* being removed?  IS_ENABLED(..) should handle both SPL and
non-SPL use cases right?

IMO users should be able to choose PCI support for SPL and U-Boot proper
independent of the other.

> -
> -config SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS
> -	hex "Address to load FIT image when booting via DFU over PCIe"
> -	help
> -	  Specify the load address of the fit image that will be loaded
> -	  by SPL via DFU over PCIe.

These can stay common for SPL and non-SPL builds likely using a hidden symbol
as guard.

> [ ... skip 25 lines ... ]
> -	hex "PCI Vendor ID for PCI endpoint"
> -	help
> -	  A 16-bit PCI Vendor ID for endpoint device for DFU over PCIe.
> -
> -config SPL_PCI_DFU_BOOT_PHASE
> -	string "Current boot phase for PCI DFU boot"

Since you're removing this, where would the SPL get it's altname from? Does the
env need an update?

>
> diff --git a/common/spl/spl_ram.c b/common/spl/spl_ram.c
> index 17738ef99fb..a32d97d0974 100644
> --- a/common/spl/spl_ram.c
> +++ b/common/spl/spl_ram.c
> @@ -121,11 +121,6 @@ static int spl_ram_load_image(struct spl_image_info *spl_image,
>  	if (IS_ENABLED(CONFIG_SPL_LOAD_FIT)) {
>  		addr = IF_ENABLED_INT(CONFIG_SPL_LOAD_FIT,
>  				      CONFIG_SPL_LOAD_FIT_ADDRESS);
> -
> -#ifdef CONFIG_SPL_PCI_DFU
> -		if (spl_boot_device() == BOOT_DEVICE_PCIE)

This would change the address used for SPL to SPL_LOAD_FIT_ADDRESS, is this
intended?

>
> diff --git a/configs/am64x_evm_a53_defconfig b/configs/am64x_evm_a53_defconfig
> index 1ae26ead54d..012c2153ddf 100644
> --- a/configs/am64x_evm_a53_defconfig
> +++ b/configs/am64x_evm_a53_defconfig
> @@ -103,6 +98,10 @@ CONFIG_SPL_CLK=y
>  CONFIG_SPL_CLK_CCF=y
>  CONFIG_CLK_CCF=y
>  CONFIG_CLK_TI_SCI=y
> +CONFIG_PCI_DFU_VENDOR_ID=0x104c
> +CONFIG_PCI_DFU_DEVICE_ID=0xb010
> +CONFIG_PCI_DFU_BAR_ADDRESS=0x82000000

K3 SoC's use this as SYS_LOAD_ADDR by default, so this line is not strictly
necessary.

>
> diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
> index b418fefc11f..0d3a09ac55e 100644
> --- a/drivers/dfu/Kconfig
> +++ b/drivers/dfu/Kconfig
> @@ -21,8 +21,6 @@ config PCI_DFU
>  	  This config enables support to download firmwares on the target
>  	  over PCI endpoint.
>  
> -if PCI_DFU
> -

Why is this being removed here? Without any if guards, every DFU supported
platform would have to provide the values for PCI_DFU_VENDOR_ID etc.

>
> diff --git a/include/dfu.h b/include/dfu.h
> index 4fbea95460e..3ca9454e9f9 100644
> --- a/include/dfu.h
> +++ b/include/dfu.h
> @@ -451,13 +451,14 @@ int dfu_write_from_mem_addr(struct dfu_entity *dfu, void *buf, int size);
>  
>  #if CONFIG_IS_ENABLED(PCI_DFU)
>  /**
> - * pci_dfu_setup() - configure PCI EP controller for DFU and start the link
> + * pci_dfu_transfer() - set up PCI EP controller and perform DFU transfers
>   *
>   * @controller_index: index of the PCI EP controller to configure
> + * @is_spl: true if the DFU transfer is for SPL, false otherwise
>   *
>   * Return: 0 on success, negative errno on failure
>   */
> -int pci_dfu_setup(int controller_index);
> +int pci_dfu_transfer(int controller_index, bool is_spl);

This refactor can go as a separate patch in the series alongside the changes
to spl_dfu_cmd.

-- 
Regards,

Anshul Dalal
Vominov Systems

