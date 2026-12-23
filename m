Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F96606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 19:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rQOg7bvO;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=yDjSbJpm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A06340B7D;
	Wed, 23 Dec 2026 19:54:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wv0C9pB1BL7y; Wed, 23 Dec 2026 19:54:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D694840A7A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798055656;
	b=e1APz6vpXwto4bhUdiMbVbEL0CQ6NEkx+qM6JH1Y1IgOQZ7s7a+971YE+ZAv2F5WF3Qp
	 feB5CZU4w9QkPLn+O5lkSxTKeInlwS4GxDtbNwIkfXzv/aQP8D0WSrg8TzsSgYYJ4ai7F
	 jJh4RQOzqwp8o/w5NqKcS0d18zvqAviyaP8JuFOaSFucdzsAlrGC/fvaLv/jtq/sSGZ0H
	 0O4HYu3tp9Zezvdg+abcdAF/yHT8k2wEChf9FL6lzT+qFscgtOv+y/5byASEbyjNwgg/f
	 C7p6lSgD/+b1dQ9JPGwiQsjvP8dR+9MSH+Ak3pJWSVGjNuz5lHSXn85Oqw/DLFxmhvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798055656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=vjL7+4ZynjMdXGaPnsPNKa0mPDGmfhFgzK3CqPSEgd0=;
	b=bAqdD6BOIPFHO7m94gsvmNUl17H3wF8rc4p2Bxs8+1EU+SSPDL24t2P7KhEhlI/9ktGo
	 t8WpkbRhnonyUKnR+YZycoJAwYPx8GiPWu1pax0b4icRwJaYIlzAvtnZdcgwfwANCftim
	 FplfRks7HTkwBN37IYaF1xd0SDfq+CM2/oHJnJludab4PEcqcex5UgUZR2rRDZWMDnex1
	 J5ahcM/JpfLX6AEMQAEguoQcIur+tWHKhfFGWhTaY6Nm2Ebfz6j3jZBY4PweIztFD1X7W
	 u2+0TRRX4UJgePS7VJKYozPho7MIKLRPycoxpqrtemI530R/Vn9WPEUkGPUlJA7UVbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798055656;
	bh=vjL7+4ZynjMdXGaPnsPNKa0mPDGmfhFgzK3CqPSEgd0=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rQOg7bvOaR7QAwMi0+S+/X62rE+BSKSX0lpSgpquvWE4hrSSsZ4qYCGkTa2LcrxxC
	 bKkhf2z9qWraFQCJAVvg5wXR/eojAQvTnxRjZqtc7V0hDHCv7K2LV7tHXrtkZVh6do
	 WSkrmzA4pGzIgM07pQalvhikz4pWM3c2y8VcWM7vw1uAsN4bO73+K/uBnwqRy/XHLO
	 Ag+PEbWebp/qr382P6NRfeJ/iT9jAtaavUG+Fjan3pVFw48GFLQXu2BzVty2WOVDZR
	 l+Maiq4jwasoDb5Xq2Ta+NuBGUbvxHwRPfB6ZDOvOzUamsHUNMYL9nqoN71HkNuydU
	 QnAPSWflD1IHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D694840A7A;
	Wed, 23 Dec 2026 19:54:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id ACD7A1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:54:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E85A80FAE
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:54:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gfRHcV1BjJNS for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:54:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7521C80E9B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=68.232.154.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.154.123;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=8105b25e0=charles.perry@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=yDjSbJpm
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.154.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7521C80E9B
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1798055652; x=1829591652;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=6Ts4V3mnk+I0wx654FTlxixauoFC1baA15g+Vz1XpB4=;
 b=yDjSbJpmlJcITzCLTUa/jekGS3qzxjw45G8LaMI+lUJGjVw6ypQKsqLc
 rlPwF5ZcwaKSxQOOO49nSbzn+m9sYni65F4EFj4JK5P6A/46EZWTNJzqx
 BWtITWxLHiE2ansSFK0aMrF//35K/D3yWSnCd98pgCneZcw2mdMDT0Vee
 H3vAvEoyKornjPzew7SIfvOjApH8G0rtD16f7eXuEKcFz4hr1P/y61QMW
 NSEkUkmwDNkt4dYywVVkwdJxW+SJUNWK8GQYgtsnAFfqgrY/6XqkL9U/2
 VHrz8gUIJxL88MxdT/ISHMMHQu6QML53tMDfQVBMa4oJTqpUihZV42Lgc Q==;
X-CSE-ConnectionGUID: kmli2O7qQSi9OgMbWMQhNA==
X-CSE-MsgGUID: iDezGvJ7Sa+XvsYEdwP0ZA==
X-IronPort-AV: E=Sophos;i="6.29,123,1794898800"; d="scan'208";a="235304045"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 23 Dec 2026 12:54:09 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 12:54:08 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 12:54:07 -0700
Date: Wed, 23 Dec 2026 14:54:05 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
CC: Charles Perry <charles.perry@microchip.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "trini@konsulko.com" <trini@konsulko.com>, "leo.liang@sifive.com"
 <leo.liang@sifive.com>
Subject: Re: [PATCH 1/2] firmware: rpmi: Allow RPMI in SPL
Message-ID: <aywm3S1w-ygH1viN@MON-LT-C78453.mchp-main.com>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
 <20261222074929.485294-2-joshua.yeong@starfivetech.com>
 <aysVraTuvkFONUrT@MON-LT-C78453.mchp-main.com>
 <31a3e32a-702c-4c3a-b8c9-aa31052a9a75@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <31a3e32a-702c-4c3a-b8c9-aa31052a9a75@starfivetech.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 02:06:45AM +0000, Joshua Yeong wrote:
> On 23-Dec-2026 8:28 AM, Charles Perry wrote:
> > Hello Joshua,
> > 
> > On Tue, Dec 22, 2026 at 03:49:27PM +0800, Joshua Yeong wrote:
> >> RPMI_SHMEM builds the shared memory transport for SPL and U-Boot proper
> >> alike. With an SPL in M-mode and U-Boot proper in S-mode, only SPL may
> >> use it: after SPL the queues belong to the SBI implementation, and
> >> U-Boot proper goes through SBI MPXY.
> > 
> > What problem are you trying to solve?
> > 
> > Are you trying to get rpmi-shmem in SPL or are you trying leave rpmi-shmem
> > out of U-Boot proper?
> > 
> 
> Hi Charles,
> 
> Both, in SPL (M-Mode), OpenSBI may not get initialized, in StarFive JHB100
> case we are using RPMI to send some internal security services to get info
> from PuC. When OpenSBI is ran, the RPMI shmem should strictly only taken
> care of by OpenSBI not U-Boot Proper.

Yes, that's typical. There's a qemu defconfig for this (SPL M-mode and
U-Boot proper in S-mode): qemu-riscv64_spl_defconfig

If you want to enable rpmi-shmem in SPL for this defconfig, you don't need
to create new configs. You just need to enable CONFIG_RPMI_SHMEM=y and set
CONFIG_SPL_FIRMWARE=y which says "put all my firmware drivers in SPL".

You can verify this yourself (on origin/next):

	$ make qemu-riscv64_spl_defconfig
	$ echo CONFIG_RPMI_FIRMWARE=y >> .config
	$ echo CONFIG_RPMI_SHMEM=y >> .config
	$ echo CONFIG_RPMI_SBI_MPXY=y >> .config
	$ echo CONFIG_SPL_FIRMWARE=y >> .config
	$ make olddefconfig
	$ riscv64-poky-linux-nm spl/u-boot-spl | grep rpmi
	000000008000c020 D _u_boot_list_2_driver_2_rpmi_shmem
	000000008000c558 D _u_boot_list_2_uclass_driver_2_rpmi
	0000000080006aac t rpmi_shmem_base_service_req
	0000000080006840 t rpmi_shmem_close
	0000000080006846 t rpmi_shmem_get_attr
	000000008000b800 d rpmi_shmem_ids
	000000008000682a t rpmi_shmem_of_xlate
	0000000080006b7e t rpmi_shmem_open
	000000008000b7d8 d rpmi_shmem_ops
	0000000080006c1a t rpmi_shmem_probe
	0000000080006bd2 t rpmi_shmem_request
	00000000800068a6 t rpmi_shmem_request_priv

However, for the 2nd problem where one would want to enable rpmi-shmem in
SPL but NOT in U-Boot proper: that is not possible currently and you would
need to add a defconfig for that.

> 
> >>
> >> Add SPL_RPMI_FIRMWARE and SPL_RPMI_SHMEM, so that each phase selects its
> >> own transport.
> >>
> >> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> >> ---
> >>  drivers/firmware/Makefile      |  2 +-
> >>  drivers/firmware/rpmi/Kconfig  | 18 ++++++++++++++++++
> >>  drivers/firmware/rpmi/Makefile |  2 +-
> >>  3 files changed, 20 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
> >> index 7d7b09a5d39..cf9648e6ec0 100644
> >> --- a/drivers/firmware/Makefile
> >> +++ b/drivers/firmware/Makefile
> >> @@ -4,4 +4,4 @@ obj-$(CONFIG_TI_SCI_PROTOCOL)	+= ti_sci.o
> >>  obj-$(CONFIG_SANDBOX)		+= firmware-sandbox.o
> >>  obj-$(CONFIG_ZYNQMP_FIRMWARE)	+= firmware-zynqmp.o
> >>  obj-$(CONFIG_SCMI_FIRMWARE)	+= scmi/
> >> -obj-$(CONFIG_RPMI_FIRMWARE)	+= rpmi/
> >> +obj-$(CONFIG_$(PHASE_)RPMI_FIRMWARE)	+= rpmi/
> >> diff --git a/drivers/firmware/rpmi/Kconfig b/drivers/firmware/rpmi/Kconfig
> >> index c6a6b6fe61d..140098f487f 100644
> >> --- a/drivers/firmware/rpmi/Kconfig
> >> +++ b/drivers/firmware/rpmi/Kconfig
> >> @@ -9,6 +9,16 @@ config RPMI_FIRMWARE
> >>  	  platform microcontroller (PuC). The RPMI specification is available
> >>  	  at: https://github.com/riscv-non-isa/riscv-rpmi
> >>  
> >> +config SPL_RPMI_FIRMWARE
> >> +	bool "Enable RPMI support in SPL"
> >> +	depends on SPL && RPMI_FIRMWARE
> >> +	depends on SPL_DM && SPL_OF_CONTROL
> >> +	select SPL_FIRMWARE
> >> +	help
> >> +	  Enable RPMI support in SPL, for platforms where SPL already needs
> >> +	  the services of the PuC, for example to authenticate the images it
> >> +	  loads.
> >> +
> > 
> > I think this one is always redundant with CONFIG_SPL_FIRMWARE.
> 
> You mean to removed 'select SPL_FIRMWARE'? I can get this remove it

No, all of SPL_RPMI_FIRMWARE is redundant with SPL_FIRMWARE.

Unless you have a very complicated use case where you have multiple
firmware interfaces at play in a single config but I don't think that's the
case.

-- 
Thanks,
Charles
