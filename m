Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E79606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 21:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RARGjak3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJVdoMdE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DD4040C1F;
	Sat, 12 Dec 2026 21:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WW9M5agde3uq; Sat, 12 Dec 2026 21:49:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1588A40AEE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797112146;
	b=ejbzWu8oYz4Rbj0BijHHaqpl1XSXd8m6vRqfv//kfLGSmWhdhmmHO20jREpLTdWuJB+n
	 aQ2uwKdouE+Uv3L3Ep86SpEErUHMZRdW5u5ZgK9B9HXS/fDSiDkUnfu0MbAu7rTT54zXM
	 qyWVVU0/St3a+eyfWndgDc3QipIrEe0uHxV6h7b6exrE7XtXQMsi1g4xSnqjyBxzuzB7F
	 Id64VWRHuLxboNKkudqJ4yw5E02M67y7F9RbcKHnCfyACExKieQhUerahHkbB+DqC37FH
	 GAsODeKS28H9Cslw40TXSUaeAaw7w50CjCmLJlBxNjx95IFwJFNajGx34RPjpJ891JQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797112146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rDAA/CqU+Pv2UUeUvtUGOrfZngWG+0yTdv50lOWoq1w=;
	b=TVyUHPfTrN+vxJ7Tr+ut3STpqh6YLpMaS1NQri+i1GPe0pCPlryt4kfUAlWHn1gEiTmJ
	 6EwYAJk6QVjmeVwAhdP/4NMCgjMGxxahPL6L/XHFdOMUhOys+kUIoxIQSP0iD8esDNeqV
	 PeXSkQzQK9d5RB2eM1/KFGlyiWduLKTkatOorMl5ODMhfdQ8QSxkibgo4McGiYDwWpzDF
	 NmMDj7VPk0BRoDLpjXpq6BVI6OzpgVKQZUqt3znDTYu9Ks1wGLRs3jPAHpbsorhbpLGUS
	 GQi/h48pLMkpYIRHwMQYC3ZIYGH380kbEzdmExh9F3UMfU+WUQkpUnONzpy/qtLTzWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797112146;
	bh=rDAA/CqU+Pv2UUeUvtUGOrfZngWG+0yTdv50lOWoq1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RARGjak3zUwUapdCYGu1dVimB+PFln11Iu6pxgCuH1dHMLWUjXNTahUNpMuQh5BCX
	 2GcmQ67Qm+pSsnkcqbUw1XtjshP+6j7L0XSQQLcuoLa1Kvk+fMlwaCeHR6bHUpe6iZ
	 RBS0Ka0Kf48h0Yhor91msqqJ31eWXU2EqlK/mfgc4dlGs4dZiIHv398xtSupDw3tzS
	 u3bX5RU2PWn3zu83gcUTeKKoonzlZSoum9GneHUw8UUyjnd6Bzf456hdu6NoJMBKAT
	 s05wbRQPFzHUZJRTwRwx8N2nBehfg3rVWyUzd85LpQLwt11PvLT0UXPKRsITgtRyQU
	 ykKHzjbI9YgVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1588A40AEE;
	Sat, 12 Dec 2026 21:49:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E2BAF2DF
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 21:49:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C519B81213
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 21:49:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wlytMLL96ixx for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 21:49:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F420B81203
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=VJVdoMdE
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F420B81203
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 21:49:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 876144345D;
 Sat, 12 Dec 2026 21:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2F481F00936;
 Sat, 12 Dec 2026 21:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797112142;
 bh=rDAA/CqU+Pv2UUeUvtUGOrfZngWG+0yTdv50lOWoq1w=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=VJVdoMdEL4XfKy8W7JD1N7vGUFaMcPrzKQwrfPC6TuC1pW1j/t31DCI9r0nEDs5Xx
 CwzwEvmYBWeKA8hnTRGKb3h/ScyHyPN8j6qQFnrlq7YV6qZR64cdR+iiFgXnlap6wa
 M1zRI6rZJs7Wt53zBsn3g1hWSMLE0KkSxPiDwT70nAo6kUuEJdgX6x+pKSlm1HxB2W
 ea6XcBHY+PcPsxsQ7y7vMJol8C1DN9uirFnxDUk7tMlyqFxB973qYIcufipr5eD1Sv
 oHSStN9vRR2WTrS+QM12qNKK4h+unqLO8ILOWcfGWsVdKVjyvS7u4xOYWo7nzWlHtV
 TC4o6hYeokyOQ==
Date: Sat, 12 Dec 2026 21:49:00 +0000
From: Yixun Lan <dlan@kernel.org>
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>
Subject: Re: [PATCH] clk: spacemit: k1: Add QSPI clock in SPL phase
Message-ID: <20261212214900-GKI94693@kernel.org>
References: <20261211-06-k1-qspl-spl-clk-v1-1-dfa33f98b9c0@kernel.org>
 <20261212141824.3708589-1-alan.tseng.cs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212141824.3708589-1-alan.tseng.cs@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hung-Chun,

On 22:18 Sat 12 Dec     , Hung-Chun Tseng wrote:
> On Fri, Dec 11, 2026, Yixun Lan wrote:
> > With the fsl_qspi driver support optional clock, the SpacemiT K1
> > board got a boot failure in SPL phase:
> >     Enable system-controller@d4282800 failed
> >     fsl_qspi spi@d420c000: Failed to enable clocks: -2
> 
> Hi Yixun,
> 
> Tested on the Milk-V Jupiter (GD25Q64 NOR on QSPI), on top of
> 496cb67596c plus the Jupiter dtsi, with a local hack that makes the
> SPL try SPI first. With and without this patch, the SPL boots from
> SPI NOR and loads the next stage.
> 
> I could not reproduce the failure without the patch, though. On main,
> fsl_qspi_probe() ignores the return value of fsl_qspi_clock_setup(),
> and clk_get_bulk() returning -ENOENT is treated as "no clocks", so
> nothing is printed. Which tree/board did you see it on?
> 
If you are testing with 'main' branch, then need to pick Junhui's patch[1].

But I found while booting from SPI, the BootROM already enabled QSPI
clock, so even we see this error message, the bootflow continues,
because we don't check fsl_qspi_clock_setup() return value, and QSPI
driver still probe successfully, so it will manage to boot into U-Boot
 Proper stage. The error message bothers people, but doesn't really hurt..

For the verification, I've done a test, to explicitly gate off the clock
before QSPI driver initilization, then you will see actual boot failure
without this patch.

+++ b/board/spacemit/k1/spl.c
@@ -428,6 +428,7 @@ void board_init_f(ulong dummy)
 {
        u32 mode;
        int ret;
+       void __iomem *addr = (void __iomem *) 0xd4282860;

        mode = read_boot_mode();
        write_boot_mode(mode);
@@ -452,6 +453,8 @@ void board_init_f(ulong dummy)
        fixup_product_name();
        pmic_init();

+       /* clear BIT 3, 4 to gate off QSPI clock */
+       writel(0xf43, addr);
        ddr_early_init();


Link: https://patch.msgid.link/20261124-k1-clk-fix-v1-1-fca6382fdf48@pigmoral.tech [1]

-- 
Yixun Lan (dlan)
