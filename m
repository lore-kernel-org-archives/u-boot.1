Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D1D606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LQT57GJQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFFghrrQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8D08840B1B;
	Fri, 11 Dec 2026 10:39:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id in8ipr9Mhgy8; Fri, 11 Dec 2026 10:39:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9E45E40982
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796985577;
	b=k/auzFefBBTiBaMKWEGB+oMiOK0Pit3c82v8PFT2N04JsXWrA69e16t6C88JUKNX8dFn
	 RL9/hp8bC7BJ/cNez9SMJ5dpzlqIaLdjZn+HTGv/wp9WPcMLWCg5eGdUM3fE0suiaPlFp
	 c2fDepc46KOENjAAvlJ4zqQdnyhuchitZR2iJgBni2GnzBDY/Ezgfc/xWWFIy9t3EbBFg
	 17GogX3hPODNED/G5RuD0wDXHqcfUfB3v+Rec/GMwxPom37bq66mgS0snX1bXuVHBiq+y
	 x96bPoXbsFPe/SarGNfKXSgM7GVBIjqISASbgpGnMN9y1RvGoW3x4CFRutFnzKgIFFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796985577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1d0E1GaRTni6LYHwSDlu6d/tdEG8Vk42ffb92LkXp9o=;
	b=UiRSiv67dcFFLWm8cpjBUy1JifqdFHyUwgIZj84v2DE3i8R+82hPHSCg57eV7lPJWCqQ
	 80D+tDnkxNwyWRV7IHXbfbrqpr2mjIQUz15Fug5LIV6xeQOTIxWqB/4Mo8sSsYudogeW4
	 0MSPSELW7eKE1KMnctc1Xp/Sb/EVWBirRXkP9rVbY+eUfKb8udyjaREluIPsmYqYwS2XM
	 nRUD0yONs0eMdlL61rTDgT5ljXWJyrD3lToVbJTfm9K07JB4uDxRBNNZx4aI1WDWJjLRE
	 yJKzWkRuQA93aWQDBP+jTKyd5Em2JC0IoW/hYlzsuR9PaaPGIcHRpKLYL++Ku3jfY2A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796985577;
	bh=1d0E1GaRTni6LYHwSDlu6d/tdEG8Vk42ffb92LkXp9o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LQT57GJQTSVDWAbBgGcp5L16itgxqXuUmhd/O2/C2urTMPMdwKTVJlLz4KpgxConr
	 7Ygk11IHoVNZpiRYepQJA3OjbC4oaoDu8Ox6E6FJ23QvcF1WGgY86+E+TT01Ibmxzt
	 Fkd+XFVyFs3HN4MGH78DuECXFie8w9cBSuj0QeFhikCtkdpeEeYigOAvk/1zuFalH3
	 mUnKTExqHITCnEJ2MGMe+KaysGXG4elYPEzrqVnpIJ5hNzRbtt2pI0QSYEF2+Wht1R
	 Yu3DS2rE8QI2vx8AgBEFOufvloGD9x+TDUov2qqWzzdDvkG+61ZDI9whArGNSRJHrq
	 WC6mCytou8AAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E45E40982;
	Fri, 11 Dec 2026 10:39:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AF1E2FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:39:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6CB3580D32
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:39:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fpBr4uqLC4fe for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:39:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A04288089D
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=cFFghrrQ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A04288089D
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:39:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B9F8D410FC;
 Fri, 11 Dec 2026 10:39:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AC91F00A04;
 Fri, 11 Dec 2026 10:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796985572;
 bh=1d0E1GaRTni6LYHwSDlu6d/tdEG8Vk42ffb92LkXp9o=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=cFFghrrQoQw6FEjkkfCXfFgq9+qvVV0QWphhaZD3jKpyWHZ+tc2tftfLmtFhaqpfR
 EennD19ZKCCV7ILp+YlbjEZT35ZBWCtpPG6l5l0XZEtQSTZwkUKzGggkXGT+tilb0l
 Y7Wqc3vzaoCw9ssYWrX2amNIdPpjSrzM+z1nCS1JC4hvGQMqmREiYkXzcwYjNX/nOj
 SMrSyfTNbHAho79yFLVF4FOgTBpXYk8nhRrBiASiAGP2OAqEq9ALcH2p2bCmMu+Ars
 i9JM52ZfPVe7QyxEe1xUndDtCib439WBm15ht0swThJswo4Bq9D2SP6/rNX1x1HAJD
 O/tlKn630Eq1Q==
Date: Fri, 11 Dec 2026 10:39:29 +0000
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
 Guillaume La Roque <glaroque@baylibre.com>
Subject: Re: [PATCH v3 4/6] ufs: add SpacemiT K3 UFS host controller driver
Message-ID: <20261211103929-GKB230918@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-4-5623243c47e6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-4-5623243c47e6@baylibre.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> Add support for the UFS host controller found on the SpacemiT K3
> SoC. The controller needs vendor specific M-PHY bring-up, UniPro
> attribute tuning before link startup and analog tuning around the
> power mode change. The M-PHY supports up to HS-G3 on two lanes.
> 
> Ported from the Linux driver posted by Yixun Lan [1], keeping its naming
> and structure to ease comparison; the hibernate, event and PM hooks are
> left out as U-Boot does not use them.
> 
> Link: https://patch.msgid.link/20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org [1]
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>  drivers/ufs/Kconfig        |  11 ++
>  drivers/ufs/Makefile       |   1 +
>  drivers/ufs/ufs-spacemit.c | 440 +++++++++++++++++++++++++++++++++++++++++++++
>  drivers/ufs/ufs-spacemit.h |  60 +++++++
>  4 files changed, 512 insertions(+)
> 
Looks good to me, thanks for the update

Reviewed-by: Yixun Lan <dlan@kernel.org>

-- 
Yixun Lan (dlan)
