Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0895E606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oFCwznB6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB4Ewr5X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D02B8606E8;
	Wed, 30 Dec 2026 18:28:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WoiWyW9XhApI; Wed, 30 Dec 2026 18:28:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 75220606CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798655338;
	b=fVtK6OZpv6gY2e9J5J/a5hTcVSvBdKLN+LLIYGK0ANWWpvquDrMtaaQlp9BnBMAyGZiJ
	 4e0WDjchB5kFV6RjbbPs1OWuh1TNd0QizHHAzDUTVVXVZC1EwHO3FjaHCK04LKl70gMpl
	 Wk3hOnVM8Lmo33yEcHcIE8PXaLhEOImAYCIhPtIlxgL/kDXAvTwrIHBH149rn7pQ7ooOF
	 G4m6XEZ7ig+fSG0qE7MWy1npWEc0+ksph0FxnME93nAOqEI2fJ3jBgcmxF4AOvLQt5TMQ
	 oi8SA4QwoLRU8gmwjrihMyBvrQrE4bE7KMX8vIJhe5PfbivVwvlWEivTfLGUPYWaskA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798655338;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ko8z8qUUltoH1PGcOSZLNxc88nglvSNHP4JGv8xJ6uc=;
	b=PbS40M6CmLEvUaxngrHbLYthwIipugyOwmzDzJfDUSXOp8THJoE5JO3fYq/DxCZd4Wew
	 GvyviFr5KyosS1fPYGxK4fzHbNZOFoX+J/p7xMM+loRjIeBCj2daESp9toM1bvupM6Zha
	 X+ktBziGApfVpXYFdX3lg7v5zYytfRCZXc1UK1CJaSr2C95EYhXuQXElcwNZrZkXwO5Wx
	 L7ho9aIoN49dn7RiTY5LS807BFodaTts7KfQfn1qXBdhV9KEEyvgKbg9JMWnZVXdwNiTk
	 tbn+kJn/AD9d6l0wokWg3NxNvwDP8sV6wKbF7Le1s6kvHgnJ7PFHL2pnkog7WfdYZeA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB4Ewr5X;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798655338;
	bh=Ko8z8qUUltoH1PGcOSZLNxc88nglvSNHP4JGv8xJ6uc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oFCwznB642pk+/avaBaNCbKylRwyzhnRBYSmWbc8TfiBoSRXXTKCRmK0ET3Fh7cq8
	 Z2muuHxSLxbrKiFFQDMrCA1um3Jtiwqc5yfkBXqD7+GudG5gAnu8uTyRwobzw1CsHd
	 bYNC80AEAdz+ujFq0ySzeStQ+kehV3Gk0yR3EqJomQD0jB6qaREg8mXiCdZ3c4CYw+
	 soSorTBCL5YDFmtBxKxO1G9N5r/2PssKZ91xtBQOdCswG/pYJBU/gBtVZt3cWJv+n/
	 LTMjXUOloyYPpTpYPTNKka1zO36Kd2jhnw0WKXdXxr5uAMRc3A+MUB7PNBVdWwndld
	 zePzVCSWxVHgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 75220606CB;
	Wed, 30 Dec 2026 18:28:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 20507D3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:28:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 056B3606CB
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:28:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LiYzsospiEo6 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:28:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9E05A60668
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=zB4Ewr5X
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9E05A60668
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:28:55 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c598afac7ebso941140266b.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798655333; x=1799260133;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Ko8z8qUUltoH1PGcOSZLNxc88nglvSNHP4JGv8xJ6uc=;
 b=zB4Ewr5XSkN8ujCJls+ckNXU6P7fO1GndbKYoGfrNYGoi95fsYmBSlDQ0fNfOls96X
 CDPoBpLZgrCkH+8QbUrzaKyEFUJUzePwidjKAva646RXB5uTsO/kBUjjKIS4+R2vJEb0
 eXuRiKaDRW9BGm3uk2cdkjtsAb9ZkBMtcNRsf/kAaqBrliQr+Ogq440+zUtZkMQnfhVj
 XuKGJmO+AE8ir7kXJxWiA3pmDxIQb30Q1uwRgSQp9m5zYaBtXqVbktDdqjatpuBURF4o
 Db7TQM0otkaspY/jn1zsSELaWdxEvD25UflTdCgdoOJPtey/Vx19IpxbCV/3W7Lu8Z0E
 5nsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655333; x=1799260133;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Ko8z8qUUltoH1PGcOSZLNxc88nglvSNHP4JGv8xJ6uc=;
 b=vZm1FVnGvd/a9aFjx91cpdw40n6tRPzJURf7tRIUJQ54UDVX3RADtabHQDo+H8qCf+
 P+S33d49GM51Ngshka1z6d2BPEf13AtPcQ4LFuxOsQv5hYQAwQatP5HUUsVCa/jUa+wa
 KeFO0DiY0B5DvGVpRyQRvTqzjEoMfccWxOf2nzc1aqGv61+yUB23Mwxg14Yie9CexZGs
 duFGJth2LKeTiqc7D0LxSJ+tW9rCc+uZ6HMS4wgFPp1WpjK5f25Fj8TLB1NJlPHI5HMr
 V0tvm0MI0lmM7hGt25UuzKav2dIseIElpjdecxMeDQK2IPp1ZvV83+ZQAw3DgA8bOwTw
 +shQ==
X-Gm-Message-State: AB4q+uHggsDHlCGk1amdr6bTaGF63afX0kmIhDHSJFpbhCgXdiaZunCB
 j+C90mFcavV0NGHX3QjdtREwJOPtXiH6DXKjQ0o9TySqiNCJZJhBANKP9vdcz47YXYWHJt6wMam
 U9wP9FhnUArxU55uyioblo2143QjOVfQ=
X-Gm-Gg: AZFdTZdRjakeY6VAEnk14h5Vh1lrA5pdcoqno6xMptN8yoI97KwyVZpm7Ez6O3tNwv6
 z4uzgqVYQ8j379g8rf6pJzzqbWoLGoUjlhoTvU2MXPdvpbIjl0gkURAjKOCE1sSpzU/pxqXtLFD
 vT6q0M55Jayx2wF+XnovTqtdvYkQs2zblSdRCZjh7aiKf950b/5np5U4/EBFITv6PcSda63Jn5k
 qIcThcV+plOUY8NofZKlJ3VCousdmVEwQdnpngI7pbnMAYvjMDICKWjzzoIKW9sx4VvEHuCPTyI
 hl/zzHYFJuc1ofSYD2zFIlxgDqUCNAhAdUPhJ7+OKLg2TG61aEY3RQKKkw4XAFrm9G8ZnrS/QAf
 bUhlIqctFuATp83wgspqMpY3NTURzvVC+i237Iax5BuOgdmvquXl4nRowXKM=
X-Received: by 2002:a17:907:859c:b0:c59:9b81:ccb6 with SMTP id
 a640c23a62f3a-c59ea7fe1f0mr1492392166b.10.1798655333265; Wed, 30 Dec 2026
 10:28:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco>
In-Reply-To: <20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Wed, 30 Dec 2026 19:28:41 +0100
X-Gm-Features: Aa3M54qY2FbzRRbyadG77ycV1NjAmNMqcUKsExfO-agBQhqnnlAHlRQ0roFwZ6k
Message-ID: <CAC928Hbsb2NrH3KR2CsJRHauNbe2yr5yi7CbPdTdUdfwbzMDiA@mail.gmail.com>
Subject: Re: [PATCH v2] block: add legacy block support for XPL
To: Ferass El Hafidi <funderscore@nura.eco>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexey Charkov <alchark@flipper.net>,
 Casey Connolly <casey.connolly@linaro.org>,
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>,
 =?UTF-8?B?SsO2cmcgU29tbWVy?= <joerg@jo-so.de>, 
 Johan Jonker <jbx6244@gmail.com>, Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno sab 28 nov 2026 alle ore 21:52 Ferass El Hafidi ha scritto:
> Legacy block support is only selectable for SPL. However it is
> useful in TPL/VPL too, where the full block driver (with DM and whatnot)
> may not fit.
> Add a TPL_LEGACY_BLOCK kconfig option to enable legacy block support in
> TPL. Note that it is hidden in menuconfig (just like the SPL variant).
> Also do the same for VPL.
>
> Reviewed-by: Tom Rini <trini@konsulko.com>
> Signed-off-by: Ferass El Hafidi <funderscore@nura.eco>
> ---
> As I've been working on some TPL support for Amlogic I noticed that I
> could not choose the legacy block driver (while I could choose it for SPL).
> Given we only have 44K available, DM is a tight fit there so I'd rather not
> enable it where possible to save space.
>
> Adding the ability to select the legacy block driver in TPL seemed like
> a good option for the same reasons it is already available for SPL
> builds. And indeed it works just fine there too.

Could you add details on what your use case is? Are you going to use
TPL_LEGACY_BLOCK enabling TPL_MMC, or something else?

> ---
> Changes in v2:
>  - add VPL_LEGACY_BLOCK too (thanks Massimo and Tom)
>  - remove unnecessary ifdef (thanks Massimo)
>  - add R-b from Tom
>  - Link to v1: https://lore.kernel.org/r/20261109-legacy-block-tpl-v1-1-aeee138e9288@postmarketos.org
> ---
>  disk/Makefile          |  4 ++--
>  drivers/Makefile       |  2 +-
>  drivers/block/Kconfig  | 26 +++++++++++++++++++++++---
>  drivers/block/Makefile |  2 +-
>  4 files changed, 27 insertions(+), 7 deletions(-)
>
> diff --git a/disk/Makefile b/disk/Makefile
> index c16876e2073..18b839f6ecd 100644
> --- a/disk/Makefile
> +++ b/disk/Makefile
> @@ -10,8 +10,8 @@ ifdef CONFIG_$(PHASE_)BLK
>  obj-$(CONFIG_$(PHASE_)PARTITIONS)  += disk-uclass.o
>  endif
>
> -# Must have BLK or SPL_LEGACY_BLOCK to support partitions
> -ifneq ($(CONFIG_$(PHASE_)BLK),$(CONFIG_SPL_LEGACY_BLOCK),)
> +# Must have BLK or LEGACY_BLOCK to support partitions
> +ifneq ($(CONFIG_$(PHASE_)BLK),$(CONFIG_$(PHASE_)LEGACY_BLOCK),)
>  obj-$(CONFIG_$(PHASE_)DOS_PARTITION)   += part_dos.o
>  obj-$(CONFIG_$(PHASE_)ISO_PARTITION)   += part_iso.o
>  obj-$(CONFIG_$(PHASE_)EFI_PARTITION)   += part_efi.o
> diff --git a/drivers/Makefile b/drivers/Makefile
> index ff6853b06a2..5c003ff0427 100644
> --- a/drivers/Makefile
> +++ b/drivers/Makefile
> @@ -22,6 +22,7 @@ obj-$(CONFIG_$(PHASE_)I3C) += i3c/
>  obj-$(CONFIG_$(PHASE_)INPUT) += input/
>  obj-$(CONFIG_$(PHASE_)INTERCONNECT) += interconnect/
>  obj-$(CONFIG_$(PHASE_)LED) += led/
> +obj-$(CONFIG_$(PHASE_)LEGACY_BLOCK) += block/

I suggest moving this line higher up, just below obj-$(CONFIG_$(PHASE_)BLK).
This would break the alphabetical sorting based on the config option name,
but here I think it is preferable to highlight the affinity between the two
options, which lead to the same directory.

>  obj-$(CONFIG_$(PHASE_)MMC) += mmc/
>  obj-y += mtd/
>  obj-$(CONFIG_MULTIPLEXER) += mux/
> @@ -75,7 +76,6 @@ obj-$(CONFIG_SPL_USB_GADGET) += usb/gadget/udc/
>  obj-$(CONFIG_SPL_WATCHDOG) += watchdog/
>  obj-$(CONFIG_SPL_USB_HOST) += usb/host/
>  obj-$(CONFIG_SPL_SATA) += ata/ scsi/
> -obj-$(CONFIG_SPL_LEGACY_BLOCK) += block/
>  obj-$(CONFIG_SPL_THERMAL) += thermal/
>  obj-$(CONFIG_SPL_UFS_SUPPORT) += scsi/ ufs/
>
> diff --git a/drivers/block/Kconfig b/drivers/block/Kconfig
> index d44cf4bcb6b..4355ee16b5b 100644
> --- a/drivers/block/Kconfig
> +++ b/drivers/block/Kconfig
> @@ -15,9 +15,29 @@ config SPL_LEGACY_BLOCK
>         default y if SPL_AHCI_PCI
>         help
>           Some devices require block support whether or not DM is enabled. This
> -         is only supported in SPL. With this, the blk uclass is not used, but
> -         instead a legacy implementation of block devices is used, with all
> -         devices consisting of 'struct blk_desc' records.
> +         is only supported in SPL, TPL and VPL. With this, the blk uclass is not
> +         used, but instead a legacy implementation of block devices is used, with
> +         all devices consisting of 'struct blk_desc' records.
> +
> +config TPL_LEGACY_BLOCK
> +       bool # "Enable Legacy Block Device in TPL"
> +       depends on TPL
> +       default y if TPL_MMC || SCSI || NVME || IDE

On second thoughts, I am not sure this is a good default. If a configuration
includes both TPL and any one of SCSI NVME or IDE (but only because these
features are needed in U-Boot proper), is there any risk that the TPL size
will increase due to unnecessary TPL_LEGACY_BLOCK code?

In that case, it would be safer to enable it only for features that support
phase-specific config options, and therefore only for MMC. Moreover, as xPL_BLK
and xPL_LEGACY_BLOCK provide mutually exclusive implementations, they should
never be enabled at the same time. In the end, I would suggest the following
default:

-       default y if TPL_MMC || SCSI || NVME || IDE
+       default y if !TPL_BLK && TPL_MMC

The "default y if !xPL_BLK" should be applied to SPL and VPL cases too, IMO.

> +       help
> +         Some devices require block support whether or not DM is enabled. This
> +         is only supported in SPL, TPL and VPL. With this, the blk uclass is not
> +         used, but instead a legacy implementation of block devices is used, with
> +         all devices consisting of 'struct blk_desc' records.
> +
> +config VPL_LEGACY_BLOCK
> +       bool # "Enable Legacy Block Device in VPL"
> +       depends on VPL
> +       default y if VPL_MMC || SCSI || NVME || IDE
> +       help
> +         Some devices require block support whether or not DM is enabled. This
> +         is only supported in SPL, TPL and VPL. With this, the blk uclass is not
> +         used, but instead a legacy implementation of block devices is used, with
> +         all devices consisting of 'struct blk_desc' records.
>
>  config SPL_BLK
>         bool "Support block devices in SPL"
> diff --git a/drivers/block/Makefile b/drivers/block/Makefile
> index c827fa81a2d..e88914db283 100644
> --- a/drivers/block/Makefile
> +++ b/drivers/block/Makefile
> @@ -6,7 +6,7 @@
>  obj-$(CONFIG_$(PHASE_)BLK) += blk-uclass.o
>
>  ifndef CONFIG_$(PHASE_)BLK
> -obj-$(CONFIG_SPL_LEGACY_BLOCK) += blk_legacy.o
> +obj-$(CONFIG_$(PHASE_)LEGACY_BLOCK) += blk_legacy.o
>  endif
>
>  ifndef CONFIG_XPL_BUILD
>

The patch lines below fix the issue with sandbox_vpl noted by Tom. The SANDBOX
code under drivers/block is not compatible with the xPL_LEGACY_BLOCK
implementation; it needs the xPL_BLK one, so compile it only in the latter
case. I do not know whether SANDBOX code is or can be useful also in xPL:
if it is not, SANDBOX targets can be moved under the 'ifndef CONFIG_XPL_BUILD'
condition with the IDE and RKMTD ones, with no further guards.

@@ -13,7 +13,9 @@ ifndef CONFIG_XPL_BUILD
 obj-$(CONFIG_IDE) += ide.o
 obj-$(CONFIG_RKMTD) += rkmtd.o
 endif
+ifdef CONFIG_$(PHASE_)BLK
 obj-$(CONFIG_SANDBOX) += sandbox.o sandbox-bootdev.o host-uclass.o host_dev.o
+endif
 obj-$(CONFIG_$(PHASE_)BLOCK_CACHE) += blkcache.o

Regards,
Massimo


> ---
> base-commit: 8e939402ab242b02e50cea8b98c51cb4c51546fc
> change-id: 20261109-legacy-block-tpl-c5b09e42bc3f
>
> Best regards,
> --
> Ferass
>
