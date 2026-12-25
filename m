Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4B5606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kSGFbfKf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKzNw/bz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04C0F80E1F;
	Fri, 25 Dec 2026 11:50:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gSqnakS0ZREV; Fri, 25 Dec 2026 11:50:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 42F9C80DEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798199406;
	b=Id3euVn5XP335SKwjCE2F3VohyktD5ESXJv4A1DNk/RCgI5cQdTYznmt3UoHrCbDf+im
	 sZbw1naq8I1SFHVQE+Fg1nNKWTfbhq/3ffymFljCc6uIG3/FPIM0RNqUPK7uEKaAzjr4R
	 8l1vkwI7NoeUAAgA3QFIEc8Qe+OjuWW8R1RqYj4nY4IKWj0wHfNFahiLgTMXV6wxHxHCY
	 9Y94pNBkHHFsT7NCRCrRtgEV2MQ0MnfmzY4+uN6hSPvcskJbmYfCaYn99LhYC9jFig0cp
	 tbCrMf3W1+yjvnU7ZG9K6aa4JU2w0TLvh9oeNQD0yndoGtLvldckDelptAVtXEh2x4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dnfIFwm3Q3YyIhaCLR2070niQff7zjxT5qQl8TMJrLU=;
	b=aUs+w+cWPc4uKujluh4mXdKFsD3OB93yCZ6D9z6k6JBhoDVyYKrYSP62TdgPHgqhInIs
	 usWxfer7UDqEOuwILDulx+S52qq6qbxOYvSo6PvG8JsglfA3oCIOa606xHRrzavpLkvje
	 cc/zQ/zI7Wpuw2yPp4dtty7iWBsJMd+1anSMiecgzrmqIZwrpd3Q4Q4pU645thE7hsRw6
	 4evOoepvCPrvcW7c4rA341fQDAr1OjIArUj+M9tGWkEFRRV0mMmtGsrqTeX6jItM9JRxF
	 yrStUMjIT4wZKzEcOXeXuGJVtVtBcX/rwSg1IYO4DUnexiWCMkl3K9cqFgSp8Co4AFA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798199406;
	bh=dnfIFwm3Q3YyIhaCLR2070niQff7zjxT5qQl8TMJrLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kSGFbfKfHjXcYYSjpoio8XnGBMTpUStOAs6jYMBY99BbgocoqbMJJwIls/7GlWpLL
	 gjl9PzdPwr50lT0d0MFJhAGN6j7VbggXFRd+A2L55vMez1kcJ4TWfoTeRbfUl7ONgO
	 g36X+QSepYWtz+I6JcHrtc27xsj/kqCv5DgK6H44ps6oRA57u9UQKSD2sz9oPcQ3+W
	 lnZ+/s7WyS7JN8MT4uhVsaRfQ1BPgwf34j+UU1G2BbJrS/Lj40jz9JWYoyrE+Ty6c2
	 DPCAKiybAXaDrcxq+Z1FvGJl6yOoY+YD5fgIR66/+xP71/wbTe5uL7jWKDSYnoQnJu
	 IWTgPGK5WYCAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42F9C80DEE;
	Fri, 25 Dec 2026 11:50:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C60B42A8
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 11:50:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C39F860649
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 11:50:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AbbbE_wZNrgR for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 11:50:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DB80D60644
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LKzNw/bz
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DB80D60644
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 11:50:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6DEBE60E78;
 Fri, 25 Dec 2026 11:50:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB951F000D9;
 Fri, 25 Dec 2026 11:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798199401;
 bh=dnfIFwm3Q3YyIhaCLR2070niQff7zjxT5qQl8TMJrLU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LKzNw/bz5f2W/M4HPYP28xoWrdgNnD0pAtOepo8TOy3Oh5KvvTBxzzoK6/3JVXziX
 Fw5o4xBe1u+XuU8HujNIf3I3iyR0S5wTpb95v8pxkdW2BSPRvlRVL/zHvwT8U2ennh
 ajCIQl+vQAMBWlUUBA3/SOSQXEnNtl/m71/EQZISpO/5DS5MMM/P3iv0Wn2f+JeXZH
 4UgjZNXSFu36RFOhe3xmnxLIrvF9pUNlj6QFfuXcpihIwIuKgZ9QwHWrt/ry7zFxq7
 rzIQnIar8e3SEffM5Gq/qjms/+feuizDPm78d+pT+9m20S+0xJgSqh27YexPL2/i7e
 6MDv/GqhHCKQg==
Date: Fri, 25 Dec 2026 11:49:58 +0000
From: Yixun Lan <dlan@kernel.org>
To: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org, E Shattow <e@freeshell.de>,
 Anand Moon <linux.amoon@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: [PATCH 1/2] mmc: spacemit: configure tx clock
Message-ID: <20261225114958-GKB15197@kernel.org>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
 <20261213-05-spacemit-sdhci-misc-fix-v1-1-2b5a5cf58389@kernel.org>
 <11f57a27-7527-4136-85ac-c03434352c77@altera.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <11f57a27-7527-4136-85ac-c03434352c77@altera.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kathpalia,

  Sorry, I missed your email while sending out v2, I will
address it in v3

On 01:10 Tue 22 Dec     , Kathpalia, Tanmay wrote:
>
> On 13-12-2026 12:21, Yixun Lan wrote:
> > The two MMC modes - MMC_HS_52 and MMC_DDR_52, which also need to
> > configure TX config register.
> >
> > Signed-off-by: Yixun Lan <dlan@kernel.org>
> >
> > ---
> > I wasn't able to test on real MMC device due to limited availability
> > of hardware. But in theory, it matches the controller's capability,
> > it also align with kernel side code.
>
> This doesn't actually match the Linux kernel driver for MMC_DDR_52.
>
Indeed, there is a mismatch

> In Linux (include/linux/mmc/host.h), MMC_TIMING_UHS_SDR50 is 5 while
> MMC_TIMING_UHS_DDR50 is 7 and MMC_TIMING_MMC_DDR52 is 8, so:
>      if (mmc->ios.timing <= MMC_TIMING_UHS_SDR50)
> evaluates to false for MMC_TIMING_MMC_DDR52 and clears
> SDHC_TX_INT_CLK_SEL (same as UHS_DDR50).
>
> In U-Boot (include/mmc.h), enum bus_mode is ordered differently:
> MMC_DDR_52 (4) comes before UHS_SDR50 (7), while UHS_DDR50 (8) comes
> after it. Using `mmc->selected_mode <= UHS_SDR50` therefore sets
> SDHC_TX_INT_CLK_SEL for MMC_DDR_52 while clearing it for UHS_DDR50,
> which diverges from both Linux's sdhci-of-k1.c and the K1 TRM (where
> TX_INT_CLK_SEL is for default-speed / SDR HS hold time).
>
got confirmed from SoC vendor, for MMC_DDR_52, it also need to set bit30 - 
the SDHC_TX_INT_CLK_SEL, so logic here of this patch in U-Boot is correct,
while the kernel side needs a fix

> > ---
> >   drivers/mmc/spacemit_sdhci.c | 14 +++++---------
> >   1 file changed, 5 insertions(+), 9 deletions(-)
> >
> > diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
> > index fdedb9a301a..089f7c1919d 100644
> > --- a/drivers/mmc/spacemit_sdhci.c
> > +++ b/drivers/mmc/spacemit_sdhci.c
> > @@ -336,19 +336,15 @@ static void spacemit_sdhci_set_control_reg(struct sdhci_host *host)
> >
> >     /*
> >      * Set TX_INT_CLK_SEL to guarantee hold time at default speed,
> > -    * HS, SDR12/SDR25/SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
> > +    * From MMC_LEGACY to SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
> >      */
> >     reg = sdhci_readl(host, SPACEMIT_SDHC_TX_CFG_REG);
> > -   if (mmc->selected_mode == MMC_LEGACY ||
> > -       mmc->selected_mode == MMC_HS ||
> > -       mmc->selected_mode == SD_HS ||
> > -       mmc->selected_mode == UHS_SDR12 ||
> > -       mmc->selected_mode == UHS_SDR25 ||
> > -       mmc->selected_mode == UHS_SDR50) {
> > +
> > +   if (mmc->selected_mode <= UHS_SDR50)
>
> Since `enum bus_mode` is not ordered by speed type, please avoid
> comparisons on `mmc->selected_mode` and instead add `MMC_HS_52`
> explicitly.
>
so patch of current version is actually working fine, but if you prefer an
explicit expression, I could think of writing a switch, something like
		switch (mmc->selected_mode) {
		case MMC_LEGACY:
		case MMC_HS:
		case SD_HS:
		case MMC_HS_52:
		case MMC_DDR_52:
		case UHS_SDR12:
		case UHS_SDR25:
		case UHS_SDR50:
			/* set bit 30 */
			break;
		default:
			/* clear bit 30 */
			break;
		}

or a more simple GNU C extension form

                switch (mmc->selected_mode) {
                case MMC_LEGACY ... UHS_SDR50:
                        /* set bit 30 */
                        break;
                default:
                        /* clear bit 30 */
                        break;
                }

What do you think?

-- 
Yixun Lan (dlan)
