Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6129606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TV/JEIEW;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XvVxIZ20
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B5451821C1;
	Wed, 16 Dec 2026 14:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9zOnt90TtjHC; Wed, 16 Dec 2026 14:49:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFEEA821A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432548;
	b=nsDPmnppcAVomQwDoj0jWodfgmreiHZBP5nodSryxdr/lHb0f7/sp77M0O6fOYZQhXvo
	 gld86NuCTGPi5iB3+NmWGq2RMxH0IYeGGldr2w74JXi/jifLStJ/oRmbDLs/rR+hIOHSP
	 LaQtFjcbcQG7VuLm3Vd4gFxXYdyISxPpRVXvHyoIAPYSMCq+v1bTmBl/UyZXjaj8wzqer
	 VSut0Ofb+c/TegF1N+iupxRb9R1eIhhaBu7rYM6ocEkccgo6VHupZUB/l+LMrcv9qe9vr
	 jP578m56IPQKjMiaIBnoEdVPCg6M9ZmOyg/6ddVHMBh1gr1r567W572HVrAPwyqUzyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Js0BM1FPyzWgK1Dlg99RcHXGYJUcsa7H5Ho+bN1Lv3U=;
	b=IHBmSbnk7zjOFMADnL1a6ZXW9z7cZCoEXohE1H9Lh+rm9h5uFOktM6puD8lruaz6uw8T
	 OICF7tgTIzrOXb74gyEhr0S9aiwowM7HPtGbyeURJLyY5lfjYcJKpPadR+1sudxZSFwPD
	 SA8qtVWQ+1uySuwqg84jBsQMNXbO+IWgnBx9prMgYrIbdLf+mHcS1S4uxK82zLusAecnr
	 W7w//5/SHGNb3IJoKG16XxIKbhmIqLNgULD5zxNqoXNIIju+9uxryQ7nHqBIL2kX37BDn
	 JrPaAzFoZgFyBJhd+NsywK0FQVPizOB6qkX2xsHt/5f9PtETiOX1XBaNCqcL7zjYcTQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432548;
	bh=Js0BM1FPyzWgK1Dlg99RcHXGYJUcsa7H5Ho+bN1Lv3U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TV/JEIEWI1iHTPJCHo+8qp74yBpe0512ix+cFmRvDpjjCUYj8pRmMqtUgyEVanYGD
	 ENhXJZl3twoRVgYNSebweOxkhArU6p6xvn9YpXUc8aeio1l+zAEKgn7hqZ+wHNcooS
	 IoUucMqDZUhwqLw1dEUDv4CVnLEavVGdSD0x1PPj1DHW+bkuHvr8t3eMmc1/haOvg2
	 4wzdhKi7LP7mjwdW/NYd/CUR0aKoE9WvJptsp54ph2flReVAL6tqL24pVLCIsSVFWe
	 gz5G4J7c0l8ZGIFuo3Tf++eoCoTYmGTca+03itucjhSJQQLQa29o2xzN95A07G5YEa
	 71wmiqMqQHb9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFEEA821A4;
	Wed, 16 Dec 2026 14:49:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D40B1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:49:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 27FDB40DE6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:48:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fvogktUj3phc for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:48:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D771B40D9E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=XvVxIZ20
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D771B40D9E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797432523;
 bh=1OA5m0Y4GvpIqNbf8932ejBLBS5IonEchPM1x+iuHBw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=XvVxIZ20hLOPc86MJIMxj3WisNYS3Ieq3JLY5ETPxhIbvYxlu9S8gOPLeBK70nuUD
 Vpn1X9dFrlBlRA0gcuTuBD0SixCohk7/QM20klCJQPIAF4hwxNwsULRtyg6zC4M1tM
 QEHlrNZEkhSP4El7EqTwNRFyQX3UsRsunKBflhnf+lwuDb7xH7P3sCGxcNo5FZkKdc
 IVerWUuQHCxdv+CpDFAasWleI1vTwKnKdxhVBJanKqIIqfWH5Tz0ZFEiK8vZyO7zcA
 Xmb6RWuCNoJsAyHOZLSI2HUuavqrYJ+wYl7NjGuR99Ky7rWQBeXUZH7P2XFfJnwjjH
 UYzJr7yqF3EVw==
Received: from [100.64.1.83] (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 0EBCD17E043C;
 Wed, 16 Dec 2026 15:48:43 +0100 (CET)
Message-ID: <ffaaac6b-fa55-41d4-b8c6-69f3bc16489d@collabora.com>
Date: Wed, 16 Dec 2026 15:48:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] clk: mediatek: add support for the MT8196 SoC
To: David Lechner <dlechner@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Ryder Lee <ryder.lee@mediatek.com>, 
 Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 "irving.ch.lin" <irving-ch.lin@mediatek.com>
References: <20261214-mt8196-clk-v1-0-19feddab4129@collabora.com>
 <20261214-mt8196-clk-v1-2-19feddab4129@collabora.com>
 <374970e4-5197-4322-a3ce-072016a7c9d2@baylibre.com>
Content-Language: en-US, fr
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Autocrypt: addr=arnaud.ferraris@collabora.com; keydata=
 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
 L9jD4jU=
In-Reply-To: <374970e4-5197-4322-a3ce-072016a7c9d2@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,UPPERCASE_50_75,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 14/12/2026 à 23:52, David Lechner a écrit :
> On 12/14/26 10:35 AM, Arnaud Ferraris wrote:
>> Add support for the following clock blocks for MT8196:
>> * apmixedsys (main PLL's)
>> * topckgen (needed for basic peripherals)
>> * vlpckgen (needed for USB controllers)
>> * imp-iic-wrap-{c,e,w} (gates, needed for I2C)
> 
> What about imp-iic-wrap-n?

This block was left out because it requires the HW voter for 
CLK_TOP_I2C_NORTH, so any attempt to make use of those would fail.

My plan is to handle the HW voter later on as the only target (for now) 
will be the Genio Pro 5100 EVK, which doesn't need those i2c busses.

> 
>> * pericfg-ao (gates, needed for UART and MMC)
>> * ufs-ao (gates, needed for UFS)
>>
>> This driver is a simplified version of the corresponding kernel drivers;
>> in particular, it doesn't handle the HW voter as clocks needing this
>> feature are mostly related to the display and multimedia subsystems.
> 
> Did you run `clk dump` to check for errors? Would be nice to see that output.

Sure, I'll append the output from this command in v2

[...]

>> +
>> +#define CLK_TOP_NR_CLK				(CLK_TOP_SFLASH + 7)
> 
> Why is this + 7? Maybe this was from downstream implementation that needed
> to add the 6 PAD clocks? I would expect + 1 here.

Indeed, this is a leftover from the initial version of this driver, will 
fix in v2.

> 
>> +
>> +static const struct mtk_fixed_factor top_fixed_divs[] = {
>> +	FACTOR(CLK_TOP_MAINPLL_D3, CLK_APMIXED_MAINPLL, 1, 3, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D4, CLK_APMIXED_MAINPLL, 1, 4, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D4_D2, CLK_APMIXED_MAINPLL, 1, 8, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D4_D4, CLK_APMIXED_MAINPLL, 1, 16, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D4_D8, CLK_APMIXED_MAINPLL, 1, 32, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D5, CLK_APMIXED_MAINPLL, 1, 5, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D5_D2, CLK_APMIXED_MAINPLL, 1, 10, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D5_D4, CLK_APMIXED_MAINPLL, 1, 20, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D5_D8, CLK_APMIXED_MAINPLL, 1, 40, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D6, CLK_APMIXED_MAINPLL, 1, 6, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D6_D2, CLK_APMIXED_MAINPLL, 1, 12, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D7, CLK_APMIXED_MAINPLL, 1, 7, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D7_D2, CLK_APMIXED_MAINPLL, 1, 14, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D7_D4, CLK_APMIXED_MAINPLL, 1, 28, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D7_D8, CLK_APMIXED_MAINPLL, 1, 56, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_MAINPLL_D9, CLK_APMIXED_MAINPLL, 1, 9, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D4, CLK_APMIXED_UNIVPLL, 1, 4, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D4_D2, CLK_APMIXED_UNIVPLL, 1, 8, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D4_D4, CLK_APMIXED_UNIVPLL, 1, 16, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D4_D8, CLK_APMIXED_UNIVPLL, 1, 32, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D5, CLK_APMIXED_UNIVPLL, 1, 5, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D5_D2, CLK_APMIXED_UNIVPLL, 1, 10, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D5_D4, CLK_APMIXED_UNIVPLL, 1, 20, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D6, CLK_APMIXED_UNIVPLL, 1, 6, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D6_D2, CLK_APMIXED_UNIVPLL, 1, 12, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D6_D4, CLK_APMIXED_UNIVPLL, 1, 24, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D6_D8, CLK_APMIXED_UNIVPLL, 1, 48, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_D6_D16, CLK_APMIXED_UNIVPLL, 1, 96, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_192M, CLK_APMIXED_UNIVPLL, 1, 13, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_192M_D4, CLK_APMIXED_UNIVPLL, 1, 52, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_192M_D8, CLK_APMIXED_UNIVPLL, 1, 104, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_192M_D16, CLK_APMIXED_UNIVPLL, 1, 208, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_192M_D32, CLK_APMIXED_UNIVPLL, 1, 416, CLK_PARENT_APMIXED),
>> +	FACTOR(CLK_TOP_UNIVPLL_192M_D10, CLK_APMIXED_UNIVPLL, 1, 130, CLK_PARENT_APMIXED),
>> +	/*
>> +	 * Linux also defines "tvdpll1_d2" here, which depends on an
>> +	 * APMIXEDSYS2 PLL; as this divider and all of the APMIXEDSYS2
>> +	 * PLL's aren't needed here, drop this entry.
>> +	 */
> 
> If this is the only reason to have the map, it would be nice to not have the
> map. But if we need the map for other reasons, then fine to skip it.

Sadly the clock indexes in the Linux driver aren't properly ordered, as 
some clocks and fixed dividers were added after the initial submission, 
so we need the map for this block.

[...]

>> +
>> +static const struct mtk_clk_tree mt8196_vlp_clk_tree = {
>> +	.ext_clk_rates = ext_clock_rates,
>> +	.num_ext_clks = ARRAY_SIZE(ext_clock_rates),
>> +	.muxes_offs = CLK_VLP_SCP,
>> +	.muxes = vlp_muxes,
>> +	.num_muxes = ARRAY_SIZE(vlp_muxes),
>> +	.type = MTK_CLK_TREE_INFRASYS,
> 
> It is still on my TODO list to add MTK_CLK_TREE_VLP_CK instead of using
> MTK_CLK_TREE_INFRASYS here and in mt8189. Could do that as precursor patch
> or leave a comment here to remind me when I get around to it.

I see you already have MTK_CLK_TREE_VLP_CK defined as an alias for 
MTK_CLK_TREE_INFRASYS, I'll change that for now.

Thanks for your helpful feedback,
Arnaud
