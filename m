Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F94606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 10:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xbCfIX6M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFzIEZvM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D063840525;
	Wed, 30 Dec 2026 10:35:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ku_4vqI24ogk; Wed, 30 Dec 2026 10:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1A6A74052F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626926;
	b=mdB3EHhyTqIRbud8ntZTMUtNM6onvsxDZTU2wOV4yjBrGTFKC2iExNRmS7s82xG+Krn1
	 KTMINQEOhkFmTpmvV+6KgoGRxgj/oK72rJy2oMf2AFdvwd0H7LIvEhE1QMg5Qxz90pZrQ
	 t3tpBQTuNpWU2j7vdUM2EUBB0p3mXRP3RfwcyIoMj2Dwq1W8q45ij9SykInTe5Rrizr5L
	 wixC5V+LfKKPs1a8qHBIr+Bvzf/5N+gj5pyPouGrdo2A87K397/I964TXD4TPgxFiKFcs
	 jL8YGl0vbl6iCtA6/VGVdM+xGjlKFBPyHTOIT74zisqkGu3TwJ84Q+siOArzn+SkrIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626926;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jZhENqrvqw5l3XScWsmJGsFrvlA1vuRuyOnU6N/GhwE=;
	b=Tqp3G5g5P2KJumxqSbhvbEHPTz5ATOURBhccFpg0Px3/x/hFjdmGimHT7oUvZGA5xlnO
	 O2b+nCXLiFhaIzL/zcpjw0soWU7/Yw4YhC7olpe/zSt7XzK1Q27sb+ZLTNFs7PGANjoOD
	 b5kF6pqSzWaUm3KBKwHlaNFEYUCYlUHciGzU/fonbPo6FLMVyHFnt6sLGyCq5YrJzHnpB
	 LOe9nJhhVTsNfWUBn1Y2ORA1vkSX4MkqpY9jL3QFaZDf5yKUIg4kA/ZiYUt2nzWgOgEIM
	 GSApu/et2lV9DbYVBsNq6dQhquIon4r4hdEMbd3PFYYNIVZ96GDpKv2z23Uuxj6g5Cg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798626926;
	bh=jZhENqrvqw5l3XScWsmJGsFrvlA1vuRuyOnU6N/GhwE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xbCfIX6MP6FWwqX2XbKywAY0naddBG0It3yJsPJ8Ao/+uH9zKHE660aM0wi8VmMxz
	 VmlmdB+KMszrSTmaH00aI/MpLVKQf8Jml67NoeysArl5OsLbnZk9kmSXlEf4+A227H
	 xmvBbuetD1VGCQBH34yeddfs7W7i6oaJ/QnhPLUc6LIp0RgqucQhyiexfJp08yWiQL
	 c9IUjKzn3M3wouAL8Z/cQyzCO64jNs2XuJVFg7Wt/q4LNDLOQZAE3nd3ZsYfT2Hr7w
	 t2IdsichhuJbnsbNwnm21gYtfSBt4BycZKnXjPK82uymD7/1AtlvwWsy4t7KcFBYZ0
	 F8gLj0FFZ25xA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1A6A74052F;
	Wed, 30 Dec 2026 10:35:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DEA9D3D9
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:35:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C4A56606B9
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:35:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id huxAgS3tuAi5 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 10:35:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0B4B7606A6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TFzIEZvM
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0B4B7606A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:35:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1AD5344651;
 Wed, 30 Dec 2026 10:35:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7583F1F000DD;
 Wed, 30 Dec 2026 10:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798626923;
 bh=jZhENqrvqw5l3XScWsmJGsFrvlA1vuRuyOnU6N/GhwE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=TFzIEZvMruDuFeqA9GF274PconwB6MlaSTfIb0V3CK5legnpYHe4Sx06S0Pd23VAL
 zAgZA6memZNPiVYmUEfnRVYX8MWwbVuDAf+/HoIytxErfNZ/C/tRpYRSpaUfrEpVYv
 s1tqoClZZcFx5xsydTfaeSde0C77m6oK7poBRRzjyz60sewu+WNjT60EKXEQ2sWKVV
 en+qamsU8Pa+j01qcyKot8fAXLBMARGiMxsTxuIh8AdgFzpsj+/8MQZpfj2fB2alX1
 H1Gr/znHI/9dDTNyYtwwdbMLZyX+n6Pi6ry6CKRwVgItkCSEQcaEIBx/ijIId8R4mB
 tBoMqJmOBaN0g==
Date: Wed, 30 Dec 2026 10:35:19 +0000
From: Yixun Lan <dlan@kernel.org>
To: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
Cc: E Shattow <e@freeshell.de>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org,
 Anand Moon <linux.amoon@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: [PATCH 1/2] mmc: spacemit: configure tx clock
Message-ID: <20261230103519-GKE22052@kernel.org>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
 <20261213-05-spacemit-sdhci-misc-fix-v1-1-2b5a5cf58389@kernel.org>
 <11f57a27-7527-4136-85ac-c03434352c77@altera.com>
 <20261225114958-GKB15197@kernel.org>
 <663cb658-a1e5-4796-9f53-ac4e0f578d03@freeshell.de>
 <cbd0ce99-1d1e-4ae8-8d20-6c195e92f65c@altera.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cbd0ce99-1d1e-4ae8-8d20-6c195e92f65c@altera.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kathpalia,

On 14:37 Sun 27 Dec     , Kathpalia, Tanmay wrote:
> Hi Yixun, E,
> 
> On 25-12-2026 21:34, E Shattow wrote:
> > Hi Yixun,
> >
> > On 12/25/26 03:49, Yixun Lan wrote:
> >> Hi Kathpalia,
> >>
> >>    Sorry, I missed your email while sending out v2, I will
> >> address it in v3
> 
> No issue, it happens. Thanks for addressing in v3.
> 
> >>
> >> On 01:10 Tue 22 Dec     , Kathpalia, Tanmay wrote:
> >>> On 13-12-2026 12:21, Yixun Lan wrote:
> >>>> The two MMC modes - MMC_HS_52 and MMC_DDR_52, which also need to
> >>>> configure TX config register.
> >>>>
> >>>> Signed-off-by: Yixun Lan <dlan@kernel.org>
> >>>>
> >>>> ---
> >>>> I wasn't able to test on real MMC device due to limited availability
> >>>> of hardware. But in theory, it matches the controller's capability,
> >>>> it also align with kernel side code.
> >>> This doesn't actually match the Linux kernel driver for MMC_DDR_52.
> >>>
> >> Indeed, there is a mismatch
> >>
> >>> In Linux (include/linux/mmc/host.h), MMC_TIMING_UHS_SDR50 is 5 while
> >>> MMC_TIMING_UHS_DDR50 is 7 and MMC_TIMING_MMC_DDR52 is 8, so:
> >>>       if (mmc->ios.timing <= MMC_TIMING_UHS_SDR50)
> >>> evaluates to false for MMC_TIMING_MMC_DDR52 and clears
> >>> SDHC_TX_INT_CLK_SEL (same as UHS_DDR50).
> >>>
> >>> In U-Boot (include/mmc.h), enum bus_mode is ordered differently:
> >>> MMC_DDR_52 (4) comes before UHS_SDR50 (7), while UHS_DDR50 (8) comes
> >>> after it. Using `mmc->selected_mode <= UHS_SDR50` therefore sets
> >>> SDHC_TX_INT_CLK_SEL for MMC_DDR_52 while clearing it for UHS_DDR50,
> >>> which diverges from both Linux's sdhci-of-k1.c and the K1 TRM (where
> >>> TX_INT_CLK_SEL is for default-speed / SDR HS hold time).
> >>>
..
> >> got confirmed from SoC vendor, for MMC_DDR_52, it also need to set bit30 -
> >> the SDHC_TX_INT_CLK_SEL, so logic here of this patch in U-Boot is correct,
> >> while the kernel side needs a fix
> 
Got further feedback from vendor, which revert the statement of last mail:
The emmc mode do not need to configure SPACEMIT_SDHC_TX_CFG_REG for the clock
selection, it hand over to hardware PHY, so previous code is correct, and
I'll drop this patch

> Thanks for checking with the vendor. Please mention the vendor confirmation
> in the commit message, since the TRM doesn't state this and the kernel 
> driver
> currently differs.
> 
> Did the vendor also say anything about UHS_DDR50? It uses the same UHS mode
> select value as MMC_DDR_52 in sdhci_set_uhs_timing(), but the bit is still
> cleared for it. If that is intended, that's fine.
> 
Ok, the UHS_DDR50 is kind of special and do not need to set SDHC_TX_INT_CLK_SEL,
so the code here is correct.


-- 
Yixun Lan (dlan)
