Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03408606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 00:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U+DF8oCO;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=WCib9wZX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E1D9403B2;
	Wed, 23 Dec 2026 00:28:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KiZuVCuf5prk; Wed, 23 Dec 2026 00:28:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 40DDA40430
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797985717;
	b=YOw0IPtM1s47cHhDPBrJMbDDaHLtM2HxbFSDmzNZWqSI4tGkoubUwbbsjb0irNzzYndw
	 QTM6rMbc3ee2pfWhStllWZQrD9ird4sSy71mB9BbKaIWuM+jLB8xG3HSz0spmWp5qVSsp
	 pEI19qBsLWy9H+rLF+2t9E9JfU32UeSiwkNlAkNjeuv6Y7COliasLJDCryvZpxBa9CvQa
	 Jum3Wov/OWS69IshFb4wP0QpDOoQofAQRoiXc9PfetdYafu/82Y0VrFInroqdzXUegxFS
	 UmXtlca3dbe3xLGHgrAzdpOLEvc6qBTJCGHTye0rHVaezWJ8pBM3CXtG0euif4L3wow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985717;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HBZ4m7Wd7f+SXCpiwGu3CdtKmWKWbCoaNUY97fwKxDw=;
	b=RcitzlI4sBEPqiimtT8ock6HywD4OAaC8kx9Qmy7tfCzd5HIk9AXjn005BDMzaFpCoWa
	 H03dvl2r2ktYGFNEMKSjNt15W203R+l4BgVcuDgx3tP4wmdfqed+yxpj+Aqfh9sz/HylD
	 SCgVmuTHcVd67LPbQJeirtjRx1k5M06Bd76Ty/3rm5JQill8fIREweDm4YLul5JWsFe6s
	 BTtZ9VHIZpMNz8/FP3jpdxJ/LNLGXBdtxu8JsUwAUJ/haSoAJhdrWdUvIBMuQ7U7BIAuh
	 m0BCNfSJIDEwOmIFvHP/E7kkL8+fjqJ6+3gUU2ICea7xEJiY2ZbFWsJDrETEMe2qE9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797985717;
	bh=HBZ4m7Wd7f+SXCpiwGu3CdtKmWKWbCoaNUY97fwKxDw=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U+DF8oCOEbXGUWsHtoYniAlY+HG13VfqV6RCO1raXMzFujrRIBZpm6LAVIhpkFrK+
	 5sgwzXWM8ujGTnmeKZl4vj8xR3fH/DLLwsCXd0byLuZowtWmIA8KXDOiRtpXVsp0zk
	 Fkeani+TjJkINnCkGaeHO810Gv18zXYujT9MLWWPQP3/B6a4tMZq07NC00B2Nsh3DF
	 qT0q5yoNBGAJtiZX9ghbV/236uNm6JYu96Y7iWsgFuQ/NFNH77nFy0AXuFVENE2yEx
	 4g0D02TwgQGUacx5g56ljQ09w2RLR0GCpJteTdcrGdJ/xoF2m7IlmKAP6wvzompARE
	 ld9jIQoXUy4bQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 40DDA40430;
	Wed, 23 Dec 2026 00:28:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C9E1352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:28:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2660A60A3F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:28:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KRzColwe4I-J for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 00:28:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D55960A46
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=8105b25e0=charles.perry@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=WCib9wZX
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3D55960A46
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1797985714; x=1829521714;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=EB9CoZ2uXXS8MqvXjMHXhbNepoPeilQuo7LA4yys+9Y=;
 b=WCib9wZXnmHUte3cn/kFgKmNPZYOomktyOpGsw1rAtgAmznWgcwLyJM+
 YY7hMQqe3mEljUK0oGxMXFP+DIlfuGZ0mkFpeiy1HEckSKfDfy1cfUWQv
 f8NkQDq8W6BJUzS01v8BVyQ1TZNrq+tDCSqkekovGYlMZaYCqgBXrK0zA
 N31upRIWEFhDd8B8I8g2d5RmCvgraJ6to74gSTfAf8Re9oPZse5tnCmwS
 zGctSMh3knEZyJwJcpztNad5eNA8AGXSsHUmoqnZHt1u38NUk3Ky3X9vq
 GjwEuTLn9dinaZ1kOEyvBfijJ/Q4nudvAEhBr4GHunQKrd1dQG0Tv23Mr g==;
X-CSE-ConnectionGUID: GpSCSS+SQc+fBOQxgSnrlQ==
X-CSE-MsgGUID: AB5ISawBR6OiCYA8p3IKDA==
X-IronPort-AV: E=Sophos;i="6.29,121,1794898800"; d="scan'208";a="79368599"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 17:28:32 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 22 Dec 2026 17:28:31 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Tue, 22 Dec 2026 17:28:31 -0700
Date: Tue, 22 Dec 2026 19:28:29 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
CC: <u-boot@lists.u-boot-project.org>, <trini@konsulko.com>,
 <charles.perry@microchip.com>, <leo.liang@sifive.com>
Subject: Re: [PATCH 1/2] firmware: rpmi: Allow RPMI in SPL
Message-ID: <aysVraTuvkFONUrT@MON-LT-C78453.mchp-main.com>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
 <20261222074929.485294-2-joshua.yeong@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261222074929.485294-2-joshua.yeong@starfivetech.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Joshua,

On Tue, Dec 22, 2026 at 03:49:27PM +0800, Joshua Yeong wrote:
> RPMI_SHMEM builds the shared memory transport for SPL and U-Boot proper
> alike. With an SPL in M-mode and U-Boot proper in S-mode, only SPL may
> use it: after SPL the queues belong to the SBI implementation, and
> U-Boot proper goes through SBI MPXY.

What problem are you trying to solve?

Are you trying to get rpmi-shmem in SPL or are you trying leave rpmi-shmem
out of U-Boot proper?

> 
> Add SPL_RPMI_FIRMWARE and SPL_RPMI_SHMEM, so that each phase selects its
> own transport.
> 
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> ---
>  drivers/firmware/Makefile      |  2 +-
>  drivers/firmware/rpmi/Kconfig  | 18 ++++++++++++++++++
>  drivers/firmware/rpmi/Makefile |  2 +-
>  3 files changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
> index 7d7b09a5d39..cf9648e6ec0 100644
> --- a/drivers/firmware/Makefile
> +++ b/drivers/firmware/Makefile
> @@ -4,4 +4,4 @@ obj-$(CONFIG_TI_SCI_PROTOCOL)	+= ti_sci.o
>  obj-$(CONFIG_SANDBOX)		+= firmware-sandbox.o
>  obj-$(CONFIG_ZYNQMP_FIRMWARE)	+= firmware-zynqmp.o
>  obj-$(CONFIG_SCMI_FIRMWARE)	+= scmi/
> -obj-$(CONFIG_RPMI_FIRMWARE)	+= rpmi/
> +obj-$(CONFIG_$(PHASE_)RPMI_FIRMWARE)	+= rpmi/
> diff --git a/drivers/firmware/rpmi/Kconfig b/drivers/firmware/rpmi/Kconfig
> index c6a6b6fe61d..140098f487f 100644
> --- a/drivers/firmware/rpmi/Kconfig
> +++ b/drivers/firmware/rpmi/Kconfig
> @@ -9,6 +9,16 @@ config RPMI_FIRMWARE
>  	  platform microcontroller (PuC). The RPMI specification is available
>  	  at: https://github.com/riscv-non-isa/riscv-rpmi
>  
> +config SPL_RPMI_FIRMWARE
> +	bool "Enable RPMI support in SPL"
> +	depends on SPL && RPMI_FIRMWARE
> +	depends on SPL_DM && SPL_OF_CONTROL
> +	select SPL_FIRMWARE
> +	help
> +	  Enable RPMI support in SPL, for platforms where SPL already needs
> +	  the services of the PuC, for example to authenticate the images it
> +	  loads.
> +

I think this one is always redundant with CONFIG_SPL_FIRMWARE.

>  config RPMI_SBI_MPXY
>  	bool "RPMI over SBI MPXY transport"
>  	depends on RPMI_FIRMWARE && SBI
> @@ -32,3 +42,11 @@ config RPMI_SHMEM
>  	  Enable support for transport of RPMI messages over shared memory as
>  	  described in chapter 2 of the RPMI specification, available at:
>  	  https://github.com/riscv-non-isa/riscv-rpmi
> +
> +config SPL_RPMI_SHMEM
> +	bool "RPMI over shared memory transport in SPL"
> +	depends on SPL_RPMI_FIRMWARE
> +	help
> +	  Enable the shared memory transport in SPL. An SPL that runs in
> +	  M-mode comes before the SBI implementation, so it has to reach the
> +	  PuC directly. U-Boot proper can use the SBI MPXY transport.
> diff --git a/drivers/firmware/rpmi/Makefile b/drivers/firmware/rpmi/Makefile
> index 7c4ed755f80..0f4681bd5ad 100644
> --- a/drivers/firmware/rpmi/Makefile
> +++ b/drivers/firmware/rpmi/Makefile
> @@ -2,5 +2,5 @@ obj-y	+= rpmi-uclass.o
>  ifeq ($(CONFIG_$(PHASE_)RISCV_SMODE),y)
>  obj-$(CONFIG_RPMI_SBI_MPXY) += rpmi-sbi-mpxy.o
>  endif
> -obj-$(CONFIG_RPMI_SHMEM) += rpmi-shmem.o
> +obj-$(CONFIG_$(PHASE_)RPMI_SHMEM) += rpmi-shmem.o
>  obj-$(CONFIG_SANDBOX)	+= rpmi-sandbox.o rpmi-sandbox-clock.o
> -- 
> 2.43.0
> 

-- 
Thanks,
Charles
