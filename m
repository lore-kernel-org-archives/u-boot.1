Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4782B606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ij87/eTN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMllF7bH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0A8E82203;
	Wed, 16 Dec 2026 15:03:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eLKsLlVdIIoM; Wed, 16 Dec 2026 15:03:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C35DB821EC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797433402;
	b=ZNiudyXJ5G6iiU+hSL08nzer5HV0hiJUS5Uj2RWfVpQC8rbYKqoeTaPPjlav5/BO3bqs
	 3sxQyiKncDos3VtvUV/EnnhNL1fnq2rvnKC40QWkwfvJ6cMtShIkLyBmZ4V+KA4K+IoPK
	 0XSFfzkE+/mL//gd3jfXJzw5lNxAUS4OILRQZ4bUreTcZ+s7a38SK7S1AyUajAXrvUz1G
	 PqB7pA/uPagduzeOgbu0TvLbBUMIy6CuksModASdfQyX7/m2KazF5aVmEqkHkU1cLrMc1
	 Dy29Og2l9Cr/d5jV8USmZWv1HLMp8AysuzCh3x9FhH3gumAkyeqs156psBl1U7hU/fQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797433402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XV8eYSHSGBIpjVd3egD60Ku7kSpd7sa3o4jV6MKHlRk=;
	b=NYDWUEFnZPhOTbNaGhQWv2mSL9HfXxf4/rlNMhzUtyRqxS6JNMHyKr8xldrNMYvid2EB
	 VVCoktIx0M7cUkoeYXLaeTdi2vrCBU0EMWq/fQhrEwinVhn6wp3MU6xKbHFuFK4C1UzgR
	 nD2sOG3n0stTpNGHbx1+VxKVdWPonU/dlJN4WIj7XBq66hTscwtkJ33Q1dsN+7aD+xQWS
	 k6moaQMkayPr+MX+5pwLzpgR7oeHlEvWtq0YzZVwq2xczDnt08OjC2Mc5EjzI8sFKLR7V
	 AqWbAaEFcu61fj3wIFPA7URrxirjSkrnTh7TYqlAuOCGxodkIdrK9bmnGSvp0uAVFqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMllF7bH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797433402;
	bh=XV8eYSHSGBIpjVd3egD60Ku7kSpd7sa3o4jV6MKHlRk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ij87/eTNykfgalFvxT8YvOZaps7BMx2xqxCzlrKhDUBqG0a0QVzFW+GWh5Q+xLCdM
	 kBhBr3BOs9y4wd8/RWYDVSaahD6OCQ6FuayMyVlLGIbHwy/o6a76zscO3KlndVSOns
	 TMHhPkEDO5nV9XNo27be6N4xLAQcZSlYClP1JVNMfGv4QttrNAxlH8DgKRXP1RhVZ5
	 jxV2eTbfYZdrgbTL0DWFzasSD+9n3OAYR22upDdL9J/EOyILhdJjitmRGYUE4NwEU0
	 cdVQexUlN9rMKcPMNuoGmpm2XIQeVU2rZ6SiP4OBIfeW+s7KBo6UhiFYSrAuUeaO5t
	 aqqEgEsY88PQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C35DB821EC;
	Wed, 16 Dec 2026 15:03:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 90BE71BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:03:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8265C821EC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:03:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g3a-cP8SNbUj for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:03:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74F96821E7
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=FMllF7bH
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 74F96821E7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:03:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 63E0C62872;
 Wed, 16 Dec 2026 15:03:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8C31F00936;
 Wed, 16 Dec 2026 15:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433398;
 bh=XV8eYSHSGBIpjVd3egD60Ku7kSpd7sa3o4jV6MKHlRk=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=FMllF7bHThMbeUkpBebMQO7AW11AlCqjGLRspD+NBbZtp8D8EYT3BFutVSihQH2gR
 awg2NoAUnQL/B7ecnCy8nj9GVF2FTotMA8rkfLMGwIdxIHsLeJ88ijM11mOgTMR8x0
 0tq/7iO4nM5toOq4awJu+MSJbidOKFtgiX9eoUzVZJN6cs0rFCg30jx/hCnI2KJkmP
 IHnJEF8QZps19Iaft65L2nUxX6cnEDAQzYQXMVAtwTLX2vOmRK8BCSJX98V5JsPWK+
 mSzfyxTcvupAW6i4M/cfq2a+hnogDx1bn3kNzZg8QkL1B7WJqaJBL++tJc+2oLvjtM
 96C+wMDrbmXHA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: David Lechner <dlechner@baylibre.com>, Guillaume La Roque
 <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, Peng Fan
 <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, Tanmay
 Kathpalia <tanmay.kathpalia@altera.com>
Cc: u-boot@lists.u-boot-project.org, Carlo Caione <ccaione@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>, David Lechner
 <dlechner@baylibre.com>
Subject: Re: [PATCH 0/8] fastboot: allow more than one flash backend
In-Reply-To: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
References: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
Date: Wed, 16 Dec 2026 16:03:15 +0100
Message-ID: <xhkdbjyl9mfnw.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey David,

Thank you for the series.

On Mon, Dec 07, 2026 at 13:59, David Lechner <dlechner@baylibre.com> wrote:

> Fastboot can only use one flash backend at a time: MMC, NAND, SPI flash
> or a block device is a Kconfig choice. This series lets a board enable
> several of them and sends each partition name to the backend that has
> it, and adds the block device and SPI flash backends to SPL.
>
> The use case is a BootROM download agent running fastboot in SPL on
> boards that keep their boot firmware in SPI NOR flash and the operating
> system on UFS, or that boot from either UFS or eMMC. One fastboot session
> has to provision both.
>
> Patch 1 makes each backend return -ENOENT, without doing anything, for a
> partition name it does not have. Patch 2 then calls the backends in turn
> for flash, erase and getvar partition-size and has-slot, in the order
> getvar already used (block, MMC, NAND, SPI flash), until one does not
> return -ENOENT. Patch 3 replaces the Kconfig choice of backend with one
> option per backend, so several can be enabled. The defaults keep existing
> configurations on the backend they use today. Patches 4 and 5 add the
> block and SPI flash backends to SPL. Patch 6 adds a weak function that
> lets a board name whole block devices, such as the logical units of a UFS
> device, which have no partition table entry. Patch 8 stops the block and
> MMC backends from printing spurious "Bad device specification" errors
> for partition names they do not contain.
>
> The first backend that has a partition by the given name wins, so
> partition names should be unique across the enabled backends.
>
> This series depends on "fastboot: block: Add GPT/MBR and device
> selection" v3. It also needs the four "fastboot: spi_flash" fixes that
> are in main but not yet in next. A branch with this series and its
> dependencies on top of next, where "fastboot: block: Add GPT/MBR and
> device selection" needed a small fix-up in test/dm/fastboot.c, is at:
>
> https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/tree/b4/fastboot-multiple-flash-backends-v1
>
> Signed-off-by: David Lechner <dlechner@baylibre.com>

This overall looks good and sensible to me, but I'd like to focus on
getting the dependencies merged/in place first.

Therefore I'll do a more thorough review a bit later when things have
settled a bit.

> ---
> David Lechner (8):
>       fastboot: let the flash backends report an unknown partition
>       fastboot: send each partition to the flash backend that contains it
>       fastboot: allow more than one flash backend
>       fastboot: add the block device backend to SPL
>       fastboot: add the SPI flash backend to SPL
>       fastboot: block: let boards name whole block devices
>       test: dm: fastboot: cover more than one flash backend
>       fastboot: parse only names that can be device specs as one
>
>  configs/sandbox_defconfig       |   4 ++
>  doc/android/fastboot.rst        |  33 ++++++++-
>  drivers/fastboot/Kconfig        |  70 ++++++++++++++----
>  drivers/fastboot/fb_block.c     |  56 ++++++++++++---
>  drivers/fastboot/fb_command.c   | 154 +++++++++++++++++++++++++++-------------
>  drivers/fastboot/fb_common.c    |   7 ++
>  drivers/fastboot/fb_getvar.c    |  70 +++++++++++++-----
>  drivers/fastboot/fb_mmc.c       |  94 +++++++++++++++---------
>  drivers/fastboot/fb_nand.c      |  29 +++++---
>  drivers/fastboot/fb_spi_flash.c |  22 ++++--
>  include/fastboot-internal.h     |  19 +++++
>  include/fb_block.h              |  31 ++++++--
>  include/fb_mmc.h                |  12 +++-
>  include/fb_nand.h               |  12 +++-
>  include/fb_spi_flash.h          |  12 +++-
>  test/dm/fastboot.c              | 138 +++++++++++++++++++++++++++++++++++
>  16 files changed, 610 insertions(+), 153 deletions(-)
> ---
> base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
> base-tree: https://git.u-boot-project.org/u-boot/u-boot.git next
> change-id: 20261117-fastboot-multiple-flash-backends-60ad65b99bb6
> prerequisite-message-id: <20261117-fastboot-spi-flash-blksz-v1-1-17965dcd19e1@baylibre.com>
> prerequisite-patch-id: 56e86dea3e632372d6d7799a595ad09f5faedc09
> prerequisite-message-id: <20261118-fastboot-spi-flash-fail-response-v1-0-98c2a4748bae@baylibre.com>
> prerequisite-patch-id: 654d4ca12d79cd12ed31fb290da761c59200cbe7
> prerequisite-patch-id: f7e38c342a94ce51331593dc6a45173b2a621765
> prerequisite-patch-id: fc8c706e3be9606488f264d2a8e03b39e7ab9af3
> prerequisite-message-id: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
> prerequisite-patch-id: 5dba133209df3fed415908d4bef6072a3028f789
> prerequisite-patch-id: ff2785b5b7b6c2a9dabf6500cfc09398af1b5c3a
> prerequisite-patch-id: 4c9447dfc4e4114b8776470d1da6e215ccccd6a2
> prerequisite-patch-id: 19dde1ea8ae5548eba514e049a986034a325d956
> prerequisite-patch-id: e77ebf662e199f40ca1caf3aef5c8b426c849121
> prerequisite-patch-id: fe3f2ef845838ec90341d2ffcecb8ab6edf69f86
>
> Best regards,
> --  
> David Lechner <dlechner@baylibre.com>
