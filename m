Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6E9606A33B
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h4lqIEA6;
	dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=h9whwzl2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 458886087B;
	Tue, 22 Dec 2026 18:04:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FqYr-oOD-bDc; Tue, 22 Dec 2026 18:04:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7FCCB608D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797962663;
	b=GHD+4EnVQSvh/ZVy92ixSa4W4mEc3Aa7qva0ty/P5ylUzNdb6YtsSGLht/qBXXFGFIUY
	 O5LLuRmQlHUOr/TRF6+Ei8wa0GoX14yVi9xKu5LjR9FEKbCIOo4u+7q+Z5T5aCDqa9FGS
	 G/rZOI5e98tvxR6jzBPLdMQcQNqKcQqyhOLbS7nPxEmkLN2AzWe/TKRqlbozNSrCe8+bb
	 3cQypQNvuWsZxCWK2CCOO/bG5/NwbA4Lt4icsdNg7WPfb54ehugLxqfZkg6bbCxN0LvSW
	 SlTZqweFFM12avgg2y1dLnbgueVJrH8yEP+22RqzItJLfBDCSdJR9rdWDVHI1PUXqFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797962663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L0kKQFM0TsSqH3D0LPnAyej6v7zvGOVCrvlpaMGtywg=;
	b=OQzqDrMWDqY48kVqwXd5CWCMzs0mWmZpLz1WaJ7+M7f4Mk0FqH4VK1N6L/+2/J2oXwTz
	 UrnEJzIgJuYO2BGVxKJ6n9n9xVaJxEXq9+ZMapQUMtMpr5ixvRFgriGEG5zD+TevRAeRv
	 Rf9YhkouiSFDty5Avz5kJjZ0WLlUBN/yntrEmQFtXARs0s17bfOfbS06IXwSYYv3OHkmc
	 WneNUsPeKOfw2+d02E6IATZjAQIJGTX5zVjNXRpkZ8wtwexkus/M1llYQex6365K4c5BC
	 50eLWsAPtfkkbbBoCTLJdi4W2NaKgz7qaBGaBKgTuV3FJaRCh7gHPV5uM6mr0RrrzYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797962663;
	bh=L0kKQFM0TsSqH3D0LPnAyej6v7zvGOVCrvlpaMGtywg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h4lqIEA6a1bjQPL+8pJ8u2oitedb2O92BKv27HGbkNM6nk4HyRgChlqQ7lNDr60vs
	 cNvZjugYnm9zZnlzI/kS7a54q6Yu/5DI5MB3vrpJ+r2/bwhKREFxPTE28oLb6GAjmz
	 GCcZKwfVqhz3gq1vML80KfM5rdGs9zn5sk7tA7bhNWSHwGp/qx/dnNXIUtycFgTI5M
	 nHwiQX/Pkd2c5/6RR4Vs80drjpny5RYhdi5dJ8xq0mWDGbADJbzbIBx3sDIIF/rN4E
	 Z+olxqu5X/nB3c3jJGS3lT9qFvgk4psSKYEAdrvHMYoIjxCNnciAl4t635euh4wEyr
	 /ojTCf2AN/EQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FCCB608D9;
	Tue, 22 Dec 2026 18:04:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F16FE6C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:04:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E32F580E5C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:04:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dP3PbLVBuD_U for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3146080E2A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=h9whwzl2
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3146080E2A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:04:20 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=h9whwzl28wixIJyRDnwlSFa8G1kkPJfMiPaiAqXXgQjD3gcJeNU2lPuMiq4NYyF4cQvz4LDoiDcqSbbyVAitQ92ShD4i69QJGlV517dte2Y3/avyuHPDuV8M/D+lYHN2xlcyRbN9+40pzrXhPq+cl7u39AM2m2O0WKk1Lw1Pcgg=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=L0kKQFM0TsSqH3D0LPnAyej6v7zvGOVCrvlpaMGtywg=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797962647404621.8650357991744;
 Tue, 22 Dec 2026 10:04:07 -0800 (PST)
Date: Tue, 22 Dec 2026 18:04:02 +0000
From: Yao Zi <me@ziyao.cc>
To: Marouene Boubakri <marouene.boubakri@oss.nxp.com>,
 u-boot@lists.u-boot-project.org, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 Conor Dooley <conor@kernel.org>
Subject: Re: [PATCH v5 2/2] doc: board: add OpenHW Group CVA6 APU on Digilent
 Genesys 2
Message-ID: <ayq7kmiiBGCDPQj2@pie>
References: <20261218180408.1050541-1-marouene.boubakri@oss.nxp.com>
 <20261218180408.1050541-3-marouene.boubakri@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218180408.1050541-3-marouene.boubakri@oss.nxp.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.951.36
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:04:08PM +0100, Marouene Boubakri wrote:
> Describe the two boot flows, the memory layout, how to build U-Boot for
> the cv64a6 and cv32a6 configurations and how to prepare the SD card.
> 
> Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
> Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>
> ---
> 
> Notes:
>     Changes in v5:
>     - Rebase on u-boot/next
>     - Booting section: replace the example log by the one captured on the
>       board with the EFI loader disabled, and drop the sentence about the
>       EFI boot manager
>     
>     Changes in v4:
>     - Rebase on u-boot/next
>     - Building section: add the command that builds the 32-bit OpenSBI
>       fw_dynamic.bin for the cv32a6 SPL variant, with the ISA string of the
>       core, and refer to it in the payload variant (Raymond)
>     - Add Raymond's Reviewed-by
>     
>     Changes in v3:
>     - Booting section: replace the example log by one captured on the board,
>       which boots Linux through standard boot and extlinux instead of
>       stopping at the U-Boot prompt, and document that OpenSBI does not
>       print its banner by default
>     
>     Changes in v2:
>     - None
> 
>  doc/board/index.rst                     |   1 +
>  doc/board/openhwgroup/cva6_genesys2.rst | 187 ++++++++++++++++++++++++
>  doc/board/openhwgroup/index.rst         |   9 ++
>  3 files changed, 197 insertions(+)
>  create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
>  create mode 100644 doc/board/openhwgroup/index.rst

[...]

> diff --git a/doc/board/openhwgroup/cva6_genesys2.rst b/doc/board/openhwgroup/cva6_genesys2.rst
> new file mode 100644
> index 00000000000..087d8ca425a
> --- /dev/null
> +++ b/doc/board/openhwgroup/cva6_genesys2.rst
> @@ -0,0 +1,187 @@

[...]

> +Flashing
> +--------
> +
> +Create a GPT partition table on the SD card with:
> +
> +1. a raw partition starting at 1 MiB holding ``spl/u-boot-spl.bin``, or
> +   OpenSBI ``fw_payload.bin`` with the U-Boot payload
> +2. a FAT partition holding ``u-boot.itb`` (SPL variant only), the kernel
> +   image, the device tree and an ``extlinux/extlinux.conf`` for the standard
> +   boot flow
> +3. the root file system
> +
> +For example:
> +
> +.. code-block:: bash
> +
> +    sgdisk --clear \
> +        --new=1:2048:4095 --change-name=1:spl \
> +        --new=2:4096:69631 --typecode=2:0700 --change-name=2:boot \
> +        --new=3:69632:0 --typecode=3:8300 --change-name=3:rootfs \
> +        /dev/sdX
> +    dd if=spl/u-boot-spl.bin of=/dev/sdX1
> +    mkfs.vfat /dev/sdX2
> +    mount /dev/sdX2 /mnt
> +    cp u-boot.itb Image cv64a6-genesys2.dtb /mnt
> +    mkdir -p /mnt/extlinux
> +
> +With the following ``/mnt/extlinux/extlinux.conf``::
> +
> +    label linux
> +        kernel /Image
> +        fdt /cv64a6-genesys2.dtb
> +        append root=/dev/mmcblk0p3 rootwait console=ttyS0,115200

I personally prefer to describe only board-specific stuff in the
board-level documentation, and how to boot the kernel seems common among
U-Boot ports to me. Please consider removing the kernel booting
related stuff.

> +Booting
> +-------
> +
> +Connect to the Genesys 2 UART at 115200 baud and power on the board. The SPL
> +loads ``u-boot.itb`` and runs OpenSBI, which does not print its banner
> +unless ``CONFIG_SPL_OPENSBI_SCRATCH_OPTIONS``

This is described in the help text of CONFIG_SPL_OPENSBI_SCRATCH_OPTIONS,
so it seems a little redundant to mention it here, too.

> is changed. U-Boot proper then
> +runs the default boot command, ``bootflow scan``: standard boot finds
> +``extlinux/extlinux.conf`` on the FAT partition and boots Linux::

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
