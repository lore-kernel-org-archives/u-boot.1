Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A380D606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iSAMANsH;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KT0goidY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C83D8228C;
	Fri, 18 Dec 2026 13:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JhFrHDVuDIUa; Fri, 18 Dec 2026 13:54:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3F85682288
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602091;
	b=OGpmcZLUyYsNRIFF5aM7ksQnpmBm/nl5jTRnamG+GF5c2sGKj9yZsd/h9popYynWSzOp
	 lGIPPE6oFqSsnfLpRt/PkOkLagwjroZR4/aCd/7LrRsKiOCZDr79o76yrG0FbO1gmxGMO
	 uBKeqvw/UcqOHj/3mx3q4MyYqoeNsTs2y8lZLvW+jydg5Ci/MeuaPl3gwcPCR9sunVOIA
	 JxLpKRsnADoAN0jUrjVKeeno312UhmAN3b40Q+hroOIWv24aaJqj6LNwUgTPMPn8foToF
	 6QOmVpx8dxaRGgPvPOSl9Q2DjEoN82sSj+h5l6yvtZruewwndBQIm/i7vsF151awJZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Content-Type:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=c8NgEh5bcNGAEYEdFrmouy7nQMNxkJsuxMBrD2P9swY=;
	b=LfnQNqDqrDPZLU4tdRteITMC/8nHQXqNrjFuCimk2SoidtX+RaMPhxXsC/OINbZq+OYk
	 2QKNknnOi6Sp3dtwmeXlM6/iI+WnjjjAC6Mz6kiw9c7vglI2yQdPOtkuGmU3cNxO/p6Fy
	 x0ywn0rnDsDirFQKZfL5NGZxAuwqQ1eYKazVf+u9VBrhI3YiKc6a7x/8cE+iP27SzJUdv
	 We2agO5xgISiYbE/lnbWwHXNihGP2eT1nhihgr0Mi0whwxD9zAI4XedxE5h18/u0nRano
	 O8RdTH3dv2ZazFUwOMNRl5rT1C9FSaRBYbydN0Yzt1gamcbP4nb/9aMZD89wdBtT50A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797602091;
	bh=c8NgEh5bcNGAEYEdFrmouy7nQMNxkJsuxMBrD2P9swY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iSAMANsH/JyjR3KsPs+nfAKNB60ejVDze+HjCLKPxKKDpuiI79c2Tq9xZtGvrucbQ
	 vj5k05m0javaisKVrifPN2mpNDx0egnisi1L4arUTTLi/WDEi97oTI6F8MHRvcBbpp
	 7vLrfypYURhb+Zc6NikF4wPFa2NYR29ZVyDUReZ68J6H9oHSg6VDlaT1cNxrKPAnhW
	 a7S49TqxwwA85hy4wN1ygcevm+Upc5MM1+HbfuR8+HC+kWikSGlAoOMlSCtWs6vFNU
	 qRE5AcFgw3muzDdJSbfesUt02w3gNpRNGYS1/vIQ7nrWKJemwYzor5eTK45Y3NV3xs
	 OF68FfUXP5fsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F85682288;
	Fri, 18 Dec 2026 13:54:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B29A1A6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:54:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 106E4402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:54:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id va1nqaTXp-kw for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 171E340128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=KT0goidY
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 171E340128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797602084;
 bh=NT7l9uBvsmV9NDeAbvHJa0UYtxG2rSEdlyEFBbK7hJ8=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=KT0goidYsLrXbYhpIDkFP8ul4UnGgOkI2XgBg7/nsqlo4sWdSCMX6xwXlHrn9QpF3
 DZGibQ9iG+fPz9F5udldvC8Meemaj2djGgxG6U63FYw4ZbBAd9xg/azvZWLFLTQRM/
 IV05wbPs2Dg8ES18HJID+sCDMGLUqL+lJRVU+d4mkQNYNGDktpGUHJa22JatF/l3bL
 ZeOpVkUX2fTve+e1MYooZ1ZIwsW6rUMHwZCmOyjCf5QyVaopsKAvOF7qczFhafDX9r
 xONJ6f0p0o3SRBza341oMyex4GQvwa8A8dw5vDEnf63XsE8QmJvCpTcr3uqtNNAtlb
 5nR71Hnq45Dsw==
Received: from [100.64.1.83] (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 6EFEB17E036B;
 Fri, 18 Dec 2026 14:54:43 +0100 (CET)
Content-Type: multipart/mixed; boundary="------------0b0Exwczc6PiMEMJzsDEu5uC"
Message-ID: <36775694-be9c-4607-ae1c-8684b887f603@collabora.com>
Date: Fri, 18 Dec 2026 14:54:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] clk: mediatek: add support for the MT8196 SoC
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Ryder Lee <ryder.lee@mediatek.com>, 
 Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 David Lechner <dlechner@baylibre.com>, Julien Stephan
 <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 "irving.ch.lin" <irving-ch.lin@mediatek.com>
References: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
Content-Language: en-US, fr
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Autocrypt: addr=arnaud.ferraris@collabora.com; keydata=
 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
 L9jD4jU=
In-Reply-To: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------0b0Exwczc6PiMEMJzsDEu5uC
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 18/12/2026 à 14:48, Arnaud Ferraris a écrit :
> This series adds a clock driver for the MediaTek MT8196 SoC,
> implementing only a subset of the available clocks in order to avoid
> unneeded complexity: while this SoC has 2 APMIXEDSYS & TOPCKGEN blocks,
> the second ones are dedicated to managing clocks for the display and
> multimedia (camera, vcodecs...) subsystems.
> 
> Similarly, multiple clock blocks are dedicated to subsystems for which
> there isn't any driver in U-Boot (e.g. PCI Express) for this SoC family
> and were therefore ignored as well.
> 
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
> Changes in v2:
> - Added support for mux/gates controlled through the HW voter
> - Added support for muxes using the FENC status register
> - Converted relevant mux/gates so they use the HW voter and/or FENC
> - Added support for imp-iic-n clocks, which are HWV-controlled
> - Fixed unimplemented clock parents not being listed by declaring them
>    as VOID_PARENT
> - Link to v1: https://patch.msgid.link/20261214-mt8196-clk-v1-0-19feddab4129@collabora.com
> 
> ---
> Arnaud Ferraris (4):
>        clk: mediatek: add support for set/clear PLL enable registers
>        clk: mediatek: add support for mux with set/clr/upd and FENC
>        clk: mediatek: add support for mux/gates with HW voter and FENC
>        clk: mediatek: add support for the MT8196 SoC
> 
>   drivers/clk/mediatek/Makefile     |    1 +
>   drivers/clk/mediatek/clk-mt8196.c | 2037 +++++++++++++++++++++++++++++++++++++
>   drivers/clk/mediatek/clk-mtk.c    |   88 +-
>   drivers/clk/mediatek/clk-mtk.h    |   59 +-
>   4 files changed, 2164 insertions(+), 21 deletions(-)
> ---
> base-commit: 2b2a68fd2c84d9a75fa39025cb9168cf7f3def86
> change-id: 20261214-mt8196-clk-175e300e31b6
> 
> Best regards,
> --
> Arnaud Ferraris <arnaud.ferraris@collabora.com>
> 

Below is the output from "clk dump": there are 3 errors appearing due to 
the audio clocks (AUD_1, AUD_2 & ADSP) being parented to unimplemented 
clocks (and therefore hit VOID_PARENT), otherwise the output is consistent.


  Rate               Usecnt      Name
------------------------------------------
  32000                0        |-- oscillator-32k
  26000000             0        |-- oscillator-26m
  104000000            0        |-- oscillator-104m
  520000000            0        |-- oscillator-ulp-520m
  26000000             0        |-- oscillator-ulp-26m
  20000000             0        |-- can-clk

mt8196-clk clock-controller@10000000:
[FDIV0] DT: 82, (mapped ID: 0), Rate: 728000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 3
[FDIV1] DT: 83, (mapped ID: 1), Rate: 546000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 4
[FDIV2] DT: 84, (mapped ID: 2), Rate: 273000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 8
[FDIV3] DT: 85, (mapped ID: 3), Rate: 136500000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 16
[FDIV4] DT: 86, (mapped ID: 4), Rate: 68250000 Hz, Parent: apmixedsys-0, 
Mult: 1, Div: 32
[FDIV5] DT: 87, (mapped ID: 5), Rate: 436800000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 5
[FDIV6] DT: 88, (mapped ID: 6), Rate: 218400000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 10
[FDIV7] DT: 89, (mapped ID: 7), Rate: 109200000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 20
[FDIV8] DT: 90, (mapped ID: 8), Rate: 54600000 Hz, Parent: apmixedsys-0, 
Mult: 1, Div: 40
[FDIV9] DT: 91, (mapped ID: 9), Rate: 364000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 6
[FDIV10] DT: 92, (mapped ID: 10), Rate: 182000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 12
[FDIV11] DT: 93, (mapped ID: 11), Rate: 312000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 7
[FDIV12] DT: 94, (mapped ID: 12), Rate: 156000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 14
[FDIV13] DT: 95, (mapped ID: 13), Rate: 78000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 28
[FDIV14] DT: 96, (mapped ID: 14), Rate: 39000000 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 56
[FDIV15] DT: 97, (mapped ID: 15), Rate: 242666666 Hz, Parent: 
apmixedsys-0, Mult: 1, Div: 9
[FDIV16] DT: 98, (mapped ID: 16), Rate: 624000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 4
[FDIV17] DT: 99, (mapped ID: 17), Rate: 312000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 8
[FDIV18] DT: 100, (mapped ID: 18), Rate: 156000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 16
[FDIV19] DT: 101, (mapped ID: 19), Rate: 78000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 32
[FDIV20] DT: 102, (mapped ID: 20), Rate: 499200000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 5
[FDIV21] DT: 103, (mapped ID: 21), Rate: 249600000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 10
[FDIV22] DT: 104, (mapped ID: 22), Rate: 124800000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 20
[FDIV23] DT: 105, (mapped ID: 23), Rate: 416000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 6
[FDIV24] DT: 106, (mapped ID: 24), Rate: 208000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 12
[FDIV25] DT: 107, (mapped ID: 25), Rate: 104000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 24
[FDIV26] DT: 108, (mapped ID: 26), Rate: 52000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 48
[FDIV27] DT: 109, (mapped ID: 27), Rate: 26000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 96
[FDIV28] DT: 110, (mapped ID: 28), Rate: 192000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 13
[FDIV29] DT: 111, (mapped ID: 29), Rate: 48000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 52
[FDIV30] DT: 112, (mapped ID: 30), Rate: 24000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 104
[FDIV31] DT: 113, (mapped ID: 31), Rate: 12000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 208
[FDIV32] DT: 114, (mapped ID: 32), Rate: 6000000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 416
[FDIV33] DT: 115, (mapped ID: 33), Rate: 19200000 Hz, Parent: 
apmixedsys-1, Mult: 1, Div: 130
[FDIV34] DT: 117, (mapped ID: 34), Rate: 191999939 Hz, Parent: 
apmixedsys-2, Mult: 1, Div: 2
[FDIV35] DT: 118, (mapped ID: 35), Rate: 260000000 Hz, Parent: ext-4, 
Mult: 1, Div: 2
[FDIV36] DT: 119, (mapped ID: 36), Rate: 173333333 Hz, Parent: ext-4, 
Mult: 1, Div: 3
[FDIV37] DT: 120, (mapped ID: 37), Rate: 130000000 Hz, Parent: ext-4, 
Mult: 1, Div: 4
[FDIV38] DT: 121, (mapped ID: 38), Rate: 104000000 Hz, Parent: ext-4, 
Mult: 1, Div: 5
[FDIV39] DT: 122, (mapped ID: 39), Rate: 74285714 Hz, Parent: ext-4, 
Mult: 1, Div: 7
[FDIV40] DT: 123, (mapped ID: 40), Rate: 65000000 Hz, Parent: ext-4, 
Mult: 1, Div: 8
[FDIV41] DT: 124, (mapped ID: 41), Rate: 52000000 Hz, Parent: ext-4, 
Mult: 1, Div: 10
[FDIV42] DT: 125, (mapped ID: 42), Rate: 37142857 Hz, Parent: ext-4, 
Mult: 1, Div: 14
[FDIV43] DT: 126, (mapped ID: 43), Rate: 26000000 Hz, Parent: ext-4, 
Mult: 1, Div: 20
[FDIV44] DT: 127, (mapped ID: 44), Rate: 16250000 Hz, Parent: ext-4, 
Mult: 1, Div: 32
[FDIV45] DT: 128, (mapped ID: 45), Rate: 13000000 Hz, Parent: ext-4, 
Mult: 1, Div: 40
[MUX0] DT: 0, (mapped ID: 46), Rate: 156000000 Hz, Parents: 
ext-2/topckgen-126/topckgen-123/topckgen-120/topckgen-85/*topckgen-94*
[MUX1] DT: 1, (mapped ID: 47), Rate: 546000000 Hz, Parents: 
ext-2/topckgen-126/topckgen-120/topckgen-100/topckgen-119/topckgen-88/topckgen-84/topckgen-91/topckgen-87/topckgen-102/*topckgen-83*/topckgen-82
[MUX2] DT: 2, (mapped ID: 48), Rate: 242666666 Hz, Parents: 
ext-2/topckgen-126/topckgen-123/topckgen-120/topckgen-92/*topckgen-97*
[MUX3] DT: 3, (mapped ID: 49), Rate: 156000000 Hz, Parents: 
ext-2/topckgen-96/topckgen-90/topckgen-123/topckgen-95/topckgen-89/topckgen-85/*topckgen-94*
[MUX4] DT: 4, (mapped ID: 50), Rate: 156000000 Hz, Parents: 
ext-2/topckgen-96/topckgen-90/topckgen-123/topckgen-95/topckgen-89/topckgen-85/*topckgen-94*
[MUX5] DT: 5, (mapped ID: 51), Rate: 156000000 Hz, Parents: 
ext-2/topckgen-96/topckgen-90/topckgen-123/topckgen-95/topckgen-89/topckgen-85/*topckgen-94*
[MUX6] DT: 6, (mapped ID: 52), Rate: 546000000 Hz, Parents: 
ext-2/topckgen-90/topckgen-89/topckgen-120/topckgen-100/topckgen-88/topckgen-84/topckgen-91/topckgen-87/topckgen-102/*topckgen-83*
[MUX7] DT: 7, (mapped ID: 53), Rate: 546000000 Hz, Parents: 
ext-2/topckgen-90/topckgen-89/topckgen-120/topckgen-100/topckgen-88/topckgen-84/topckgen-91/topckgen-87/topckgen-102/*topckgen-83*
[MUX8] DT: 8, (mapped ID: 54), Rate: 546000000 Hz, Parents: 
ext-2/topckgen-90/topckgen-89/topckgen-120/topckgen-100/topckgen-88/topckgen-84/topckgen-91/topckgen-87/topckgen-102/*topckgen-83*
[MUX9] DT: 9, (mapped ID: 55), Rate: 728000000 Hz, Parents: 
ext-2/topckgen-90/topckgen-89/topckgen-120/topckgen-100/topckgen-88/topckgen-84/topckgen-91/topckgen-87/topckgen-102/topckgen-83/*topckgen-82*
[MUX10] DT: 10, (mapped ID: 56), Rate: 799999878 Hz, Parents: 
ext-2/topckgen-120/topckgen-90/topckgen-89/topckgen-85/*apmixedsys-4*
[MUX11] DT: 11, (mapped ID: 57), Rate: 799999878 Hz, Parents: 
ext-2/topckgen-120/topckgen-90/topckgen-89/topckgen-85/*apmixedsys-4*
[MUX12] DT: 12, (mapped ID: 58), Rate: 78000000 Hz, Parents: 
ext-2/*topckgen-95*
[MUX13] DT: 13, (mapped ID: 59), Rate: 364000000 Hz, Parents: 
ext-2/topckgen-88/topckgen-84/*topckgen-91*
[MUX14] DT: 14, (mapped ID: 60), Rate: 78000000 Hz, Parents: 
ext-2/topckgen-126/*topckgen-95*
[MUX15] DT: 15, (mapped ID: 61), Rate: 312000000 Hz, Parents: 
ext-2/topckgen-94/topckgen-118/*topckgen-93*
[MUX16] DT: 16, (mapped ID: 62), Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-126
[MUX17] DT: 17, (mapped ID: 63), Rate: 156000000 Hz, Parents: 
ext-2/topckgen-123/topckgen-85/*topckgen-94*
[MUX18] DT: 18, (mapped ID: 64), Rate: 242666666 Hz, Parents: 
ext-2/topckgen-126/topckgen-94/topckgen-88/topckgen-84/*topckgen-97*/topckgen-91
[MUX19] DT: 19, (mapped ID: 65), Rate: 260000000 Hz, Parents: 
ext-2/topckgen-121/topckgen-120/topckgen-119/topckgen-106/*topckgen-118*/topckgen-102/ext-4
[MUX20] DT: 20, (mapped ID: 66), Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-94
[MUX21] DT: 21, (mapped ID: 67), Rate: 218400000 Hz, Parents: 
ext-2/topckgen-94/topckgen-92/*topckgen-88*
[MUX22] DT: 22, (mapped ID: 68), Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-108/topckgen-107/topckgen-106
[MUX23] DT: 23, (mapped ID: 69), Rate: 208000000 Hz, Parents: 
ext-2/topckgen-107/topckgen-104/topckgen-85/topckgen-100/topckgen-92/topckgen-110/*topckgen-106*
[MUX24] DT: 24, (mapped ID: 70), Rate: 208000000 Hz, Parents: 
ext-2/topckgen-107/topckgen-104/topckgen-85/topckgen-100/topckgen-92/topckgen-110/*topckgen-106*
[MUX25] DT: 25, (mapped ID: 71), Rate: 208000000 Hz, Parents: 
ext-2/topckgen-107/topckgen-104/topckgen-85/topckgen-100/topckgen-92/topckgen-110/*topckgen-106*
[MUX26] DT: 26, (mapped ID: 72), Rate: 208000000 Hz, Parents: 
ext-2/topckgen-107/topckgen-104/topckgen-85/topckgen-100/topckgen-92/topckgen-110/*topckgen-106*
[MUX27] DT: 27, (mapped ID: 73), Rate: 208000000 Hz, Parents: 
ext-2/topckgen-107/topckgen-104/topckgen-85/topckgen-100/topckgen-92/topckgen-110/*topckgen-106*
[MUX28] DT: 28, (mapped ID: 74), Rate: 208000000 Hz, Parents: 
ext-2/topckgen-107/topckgen-104/topckgen-85/topckgen-100/topckgen-92/topckgen-110/*topckgen-106*
[MUX29] DT: 29, (mapped ID: 75), Rate: 208000000 Hz, Parents: 
ext-2/topckgen-107/topckgen-104/topckgen-85/topckgen-100/topckgen-92/topckgen-110/*topckgen-106*
[MUX30] DT: 30, (mapped ID: 76), Rate: 208000000 Hz, Parents: 
ext-2/topckgen-107/topckgen-104/topckgen-85/topckgen-100/topckgen-92/topckgen-110/*topckgen-106*
[MUX31] DT: 31, (mapped ID: 77), Rate: 191999939 Hz, Parents: 
ext-2/topckgen-107/topckgen-92/topckgen-106/*topckgen-117*
[MUX32] DT: 32, (mapped ID: 78), Rate: 191999939 Hz, Parents: 
ext-2/topckgen-107/topckgen-92/topckgen-106/*topckgen-117*
[MUX33] DT: 33, (mapped ID: 79), Rate: 130000000 Hz, Parents: 
ext-2/topckgen-127/topckgen-123/topckgen-107/topckgen-104/*topckgen-120*/topckgen-85
[MUX34] DT: 34, (mapped ID: 80), Rate: 124800000 Hz, Parents: 
ext-2/*topckgen-104*
[MUX35] DT: 35, (mapped ID: 81), Rate: 124800000 Hz, Parents: 
ext-2/*topckgen-104*
[MUX36] DT: 36, (mapped ID: 82), Rate: 48000000 Hz, Parents: 
ext-2/*topckgen-111*
[MUX37] DT: 37, (mapped ID: 83), Rate: 124800000 Hz, Parents: 
ext-2/topckgen-86/*topckgen-104*/topckgen-85/topckgen-103
[MUX38] DT: 38, (mapped ID: 84), Rate: 124800000 Hz, Parents: 
ext-2/topckgen-86/*topckgen-104*/topckgen-85/topckgen-103
[MUX39] DT: 39, (mapped ID: 85), Rate: 124800000 Hz, Parents: 
ext-2/topckgen-86/*topckgen-104*/topckgen-85/topckgen-103
[MUX40] DT: 40, (mapped ID: 86), Rate: 124800000 Hz, Parents: 
ext-2/topckgen-86/*topckgen-104*/topckgen-85/topckgen-103
[MUX41] DT: 41, (mapped ID: 87), Rate: 546000000 Hz, Parents: 
ext-2/topckgen-85/topckgen-106/topckgen-84/topckgen-105/*topckgen-83*
[MUX42] DT: 42, (mapped ID: 88), Rate: 499200000 Hz, Parents: 
ext-2/topckgen-85/topckgen-106/topckgen-84/topckgen-105/topckgen-87/*topckgen-102*
[MUX43] DT: 43, (mapped ID: 89), error! clk_get_rate() failed: -2, 
Parents: ext-2/*default-4294967295*
[MUX44] DT: 44, (mapped ID: 90), error! clk_get_rate() failed: -2, 
Parents: ext-2/*default-4294967295*
[MUX45] DT: 45, (mapped ID: 91), error! clk_get_rate() failed: -2, 
Parents: ext-2/*default-4294967295*
[MUX46] DT: 46, (mapped ID: 92), Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-107/topckgen-106
[MUX47] DT: 47, (mapped ID: 93), Rate: 273000000 Hz, Parents: 
ext-2/topckgen-100/topckgen-103/*topckgen-84*/topckgen-99/topckgen-91/topckgen-105/topckgen-87/topckgen-102
[MUX48] DT: 48, (mapped ID: 94), Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-95/topckgen-101
[MUX49] DT: 49, (mapped ID: 95), Rate: 218400000 Hz, Parents: 
ext-2/topckgen-94/topckgen-92/topckgen-106/*topckgen-88*
[MUX50] DT: 129, (mapped ID: 96), Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-96/topckgen-108
[MUX51] DT: 50, (mapped ID: 97), Rate: 364000000 Hz, Parents: 
ext-2/*topckgen-91*/topckgen-87/topckgen-83/topckgen-82
[MUX52] DT: 51, (mapped ID: 98), Rate: 136500000 Hz, Parents: 
ext-2/topckgen-95/*topckgen-85*/topckgen-88
[MUX53] DT: 52, (mapped ID: 99), Rate: 218400000 Hz, Parents: 
ext-2/topckgen-95/topckgen-85/*topckgen-88*
[MUX54] DT: 53, (mapped ID: 100), Rate: 136500000 Hz, Parents: 
ext-2/topckgen-95/*topckgen-85*/topckgen-88
[MUX55] DT: 54, (mapped ID: 101), Rate: 546000000 Hz, Parents: 
ext-2/*topckgen-83*
[MUX56] DT: 55, (mapped ID: 102), Rate: 624000000 Hz, Parents: 
ext-2/topckgen-88/topckgen-84/topckgen-91/topckgen-83/*topckgen-98*
[MUX57] DT: 56, (mapped ID: 103), Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-107/topckgen-106
[MUX58] DT: 57, (mapped ID: 104), Rate: 26000000 Hz, Parents: 
ext-2/*topckgen-126*
[MUX59] DT: 58, (mapped ID: 105), Rate: 68250000 Hz, Parents: 
ext-2/*topckgen-86*
[MUX60] DT: 59, (mapped ID: 106), Rate: 436800000 Hz, Parents: 
ext-2/topckgen-85/topckgen-84/topckgen-93/topckgen-91/*topckgen-87*
[MUX61] DT: 60, (mapped ID: 107), Rate: 436800000 Hz, Parents: 
ext-2/topckgen-85/topckgen-84/topckgen-93/topckgen-91/*topckgen-87*
[MUX62] DT: 61, (mapped ID: 108), Rate: 312000000 Hz, Parents: 
ext-2/topckgen-85/topckgen-84/*topckgen-93*
[MUX63] DT: 62, (mapped ID: 109), Rate: 273000000 Hz, Parents: 
ext-2/topckgen-85/topckgen-88/*topckgen-84*
[MUX64] DT: 63, (mapped ID: 110), Rate: 136500000 Hz, Parents: 
ext-2/*topckgen-85*/topckgen-84/topckgen-93/topckgen-91/topckgen-87
[MUX65] DT: 64, (mapped ID: 111), Rate: 136500000 Hz, Parents: 
ext-2/*topckgen-85*/topckgen-84/topckgen-93/topckgen-91/topckgen-87
[MUX66] DT: 65, (mapped ID: 112), Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-86/topckgen-85/topckgen-84

mt8196-clk clock-controller@10000800:
[PLL0] DT: 0, Rate: 2184000000 Hz
[PLL1] DT: 1, Rate: 2496000000 Hz
[PLL2] DT: 2, Rate: 383999878 Hz
[PLL3] DT: 3, Rate: 799999878 Hz
[PLL4] DT: 4, Rate: 799999878 Hz
[PLL5] DT: 5, Rate: 1199999817 Hz
[PLL6] DT: 6, Rate: 1249999512 Hz
[PLL7] DT: 7, Rate: 325000000 Hz

mt8196-clk clock-controller@120c0000:
[GATE0] DT: 0, Rate: 124800000 Hz, Parent: topckgen-38

mt8196-clk clock-controller@131b0000:
[GATE0] DT: 0, Rate: 124800000 Hz, Parent: topckgen-39
[GATE1] DT: 1, Rate: 124800000 Hz, Parent: topckgen-39
[GATE2] DT: 2, Rate: 124800000 Hz, Parent: topckgen-39
[GATE3] DT: 3, Rate: 124800000 Hz, Parent: topckgen-39

mt8196-clk clock-controller@13c30000:
[GATE0] DT: 0, Rate: 124800000 Hz, Parent: topckgen-40
[GATE1] DT: 1, Rate: 124800000 Hz, Parent: topckgen-40
[GATE2] DT: 2, Rate: 124800000 Hz, Parent: topckgen-40
[GATE3] DT: 3, Rate: 124800000 Hz, Parent: topckgen-40
[GATE4] DT: 4, Rate: 124800000 Hz, Parent: topckgen-40
[GATE5] DT: 5, Rate: 124800000 Hz, Parent: topckgen-40

mt8196-clk clock-controller@16300000:
[GATE0] DT: 0, Rate: 124800000 Hz, Parent: topckgen-37
[GATE1] DT: 1, Rate: 124800000 Hz, Parent: topckgen-37
[GATE2] DT: 2, Rate: 124800000 Hz, Parent: topckgen-37
[GATE3] DT: 3, Rate: 124800000 Hz, Parent: topckgen-37

mt8196-clk clock-controller@16640000:
[GATE0] DT: 0, Rate: 26000000 Hz, Parent: topckgen-22
[GATE1] DT: 1, Rate: 26000000 Hz, Parent: topckgen-22
[GATE2] DT: 2, Rate: 26000000 Hz, Parent: topckgen-22
[GATE3] DT: 3, Rate: 26000000 Hz, Parent: topckgen-22
[GATE4] DT: 4, Rate: 26000000 Hz, Parent: topckgen-22
[GATE5] DT: 5, Rate: 26000000 Hz, Parent: topckgen-22
[GATE6] DT: 6, Rate: 156000000 Hz, Parent: topckgen-3
[GATE7] DT: 7, Rate: 26000000 Hz, Parent: topckgen-48
[GATE8] DT: 8, Rate: 26000000 Hz, Parent: topckgen-48
[GATE9] DT: 9, Rate: 26000000 Hz, Parent: topckgen-48
[GATE10] DT: 10, Rate: 26000000 Hz, Parent: topckgen-48
[GATE11] DT: 11, Rate: 26000000 Hz, Parent: topckgen-48
[GATE12] DT: 12, Rate: 208000000 Hz, Parent: topckgen-23
[GATE13] DT: 13, Rate: 208000000 Hz, Parent: topckgen-24
[GATE14] DT: 14, Rate: 208000000 Hz, Parent: topckgen-25
[GATE15] DT: 15, Rate: 208000000 Hz, Parent: topckgen-26
[GATE16] DT: 16, Rate: 208000000 Hz, Parent: topckgen-27
[GATE17] DT: 17, Rate: 208000000 Hz, Parent: topckgen-28
[GATE18] DT: 18, Rate: 208000000 Hz, Parent: topckgen-29
[GATE19] DT: 19, Rate: 208000000 Hz, Parent: topckgen-30
[GATE20] DT: 20, Rate: 156000000 Hz, Parent: topckgen-3
[GATE21] DT: 21, Rate: 191999939 Hz, Parent: topckgen-31
[GATE22] DT: 22, Rate: 156000000 Hz, Parent: default-23
[GATE23] DT: 23, Rate: 156000000 Hz, Parent: topckgen-3
[GATE24] DT: 24, Rate: 156000000 Hz, Parent: default-22
[GATE25] DT: 25, Rate: 191999939 Hz, Parent: topckgen-32
[GATE26] DT: 26, Rate: 156000000 Hz, Parent: default-27
[GATE27] DT: 27, Rate: 156000000 Hz, Parent: topckgen-3
[GATE28] DT: 28, Rate: 156000000 Hz, Parent: default-26
[GATE29] DT: 29, Rate: 26000000 Hz, Parent: default-30
[GATE30] DT: 30, Rate: 26000000 Hz, Parent: topckgen-129
[GATE31] DT: 31, Rate: 156000000 Hz, Parent: topckgen-3
[GATE32] DT: 32, Rate: 156000000 Hz, Parent: default-31
[GATE33] DT: 33, Rate: 156000000 Hz, Parent: topckgen-3

mt8196-clk clock-controller@168a0000:
[GATE0] DT: 0, Rate: 26000000 Hz, Parent: ext-2
[GATE1] DT: 1, Rate: 26000000 Hz, Parent: ext-2
[GATE2] DT: 2, Rate: 26000000 Hz, Parent: ext-2
[GATE3] DT: 3, Rate: 499200000 Hz, Parent: topckgen-42
[GATE4] DT: 4, Rate: 26000000 Hz, Parent: ext-2
[GATE5] DT: 5, Rate: 26000000 Hz, Parent: ext-2
[GATE6] DT: 6, Rate: 499200000 Hz, Parent: topckgen-42
[GATE7] DT: 7, Rate: 546000000 Hz, Parent: topckgen-41

mt8196-clk clock-controller@1c016000:
[MUX0] DT: 2, Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-126/topckgen-91/topckgen-83/topckgen-82/default-4294967295
[MUX1] DT: 3, Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-126/topckgen-94/topckgen-88
[MUX2] DT: 4, Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-126/topckgen-89/topckgen-94
[MUX3] DT: 5, Rate: 26000000 Hz, Parents: 
*ext-2*/topckgen-126/topckgen-89/topckgen-94/topckgen-93
[MUX4] DT: 6, Rate: 26000000 Hz, Parents: 
ext-2/*topckgen-126*/topckgen-125/topckgen-124
[MUX5] DT: 7, Rate: 26000000 Hz, Parents: 
ext-2/ext-0/*topckgen-126*/topckgen-125/topckgen-124
[MUX6] DT: 8, Rate: 26000000 Hz, Parents: *ext-2*/topckgen-126
[MUX7] DT: 9, Rate: 74285714 Hz, Parents: 
ext-2/topckgen-124/*topckgen-122*/topckgen-95
[MUX8] DT: 10, Rate: 74285714 Hz, Parents: 
ext-2/topckgen-124/*topckgen-122*/topckgen-95
[MUX9] DT: 11, Rate: 26000000 Hz, Parents: 
ext-2/*topckgen-126*/topckgen-125/topckgen-124
[MUX10] DT: 12, Rate: 26000000 Hz, Parents: *ext-2*/topckgen-126
[MUX11] DT: 13, Rate: 26000000 Hz, Parents: 
*ext-2*/ext-0/topckgen-126/topckgen-123/topckgen-86
[MUX12] DT: 14, Rate: 156000000 Hz, Parents: 
ext-2/topckgen-126/topckgen-95/topckgen-120/*topckgen-94*
[MUX13] DT: 15, Rate: 26000000 Hz, Parents: *ext-2*/topckgen-126
[MUX14] DT: 16, Rate: 364000000 Hz, Parents: 
ext-2/topckgen-126/topckgen-88/topckgen-118/*topckgen-91*
[MUX15] DT: 17, Rate: 26000000 Hz, Parents: ext-2/*topckgen-126*
[MUX16] DT: 18, Rate: 24000000 Hz, Parents: 
ext-2/topckgen-114/topckgen-113/ext-1/topckgen-128/topckgen-127/topckgen-115/*topckgen-112*/topckgen-109/ext-5/topckgen-126/default-4294967295/topckgen-108
[MUX17] DT: 19, Rate: 24000000 Hz, Parents: 
ext-2/topckgen-114/topckgen-113/ext-1/topckgen-128/topckgen-127/topckgen-115/*topckgen-112*/topckgen-109/ext-5/topckgen-126/default-4294967295/topckgen-108
[MUX18] DT: 20, Rate: 24000000 Hz, Parents: 
ext-2/topckgen-114/topckgen-113/ext-1/topckgen-128/topckgen-127/topckgen-115/*topckgen-112*/topckgen-109/topckgen-126/default-4294967295/topckgen-108
[MUX19] DT: 21, Rate: 24000000 Hz, Parents: 
ext-2/topckgen-114/topckgen-113/ext-1/topckgen-128/topckgen-127/topckgen-115/*topckgen-112*/topckgen-109/topckgen-126/default-4294967295/topckgen-108
[MUX20] DT: 22, Rate: 24000000 Hz, Parents: 
ext-2/topckgen-114/topckgen-113/ext-1/topckgen-128/topckgen-127/topckgen-115/*topckgen-112*/topckgen-109/topckgen-126/default-4294967295/topckgen-108
[MUX21] DT: 23, Rate: 24000000 Hz, Parents: 
ext-2/topckgen-114/topckgen-113/ext-1/topckgen-128/topckgen-127/topckgen-115/*topckgen-112*/topckgen-109/topckgen-126/default-4294967295/topckgen-108
[MUX22] DT: 24, Rate: 24000000 Hz, Parents: 
ext-2/topckgen-114/topckgen-113/ext-1/topckgen-128/topckgen-127/topckgen-115/*topckgen-112*/topckgen-109/topckgen-126/default-4294967295/topckgen-108
[MUX23] DT: 25, Rate: 24000000 Hz, Parents: 
ext-2/topckgen-114/topckgen-113/ext-1/topckgen-128/topckgen-127/topckgen-115/*topckgen-112*/topckgen-109/topckgen-126/default-4294967295/topckgen-108
[MUX24] DT: 26, Rate: 26000000 Hz, Parents: *ext-2*/topckgen-126
[MUX25] DT: 27, Rate: 260000000 Hz, Parents: 
ext-2/*topckgen-118*/topckgen-84
[MUX26] DT: 28, Rate: 26000000 Hz, Parents: ext-2/*topckgen-126*
[MUX27] DT: 29, Rate: 26000000 Hz, Parents: *ext-2*/topckgen-126
[MUX28] DT: 30, Rate: 156000000 Hz, Parents: ext-2/*topckgen-94*
[MUX29] DT: 31, Rate: 312000000 Hz, Parents: 
ext-2/topckgen-118/topckgen-94/*topckgen-93*
[MUX30] DT: 32, Rate: 78000000 Hz, Parents: ext-2/*topckgen-95*
[MUX31] DT: 33, Rate: 728000000 Hz, Parents: 
ext-2/topckgen-120/*topckgen-82*
[MUX32] DT: 34, Rate: 242666666 Hz, Parents: ext-2/*topckgen-97*
[MUX33] DT: 35, Rate: 242666666 Hz, Parents: ext-2/*topckgen-97*
[MUX34] DT: 36, Rate: 242666666 Hz, Parents: 
ext-2/topckgen-126/*topckgen-97*
[MUX35] DT: 37, Rate: 26000000 Hz, Parents: 
ext-2/default-4294967295/default-4294967295
[MUX36] DT: 38, Rate: 26000000 Hz, Parents: 
ext-2/default-4294967295/default-4294967295
[MUX37] DT: 39, Rate: 26000000 Hz, Parents: 
ext-2/default-4294967295/default-4294967295
[MUX38] DT: 40, Rate: 26000000 Hz, Parents: ext-2/topckgen-95/topckgen-85
[MUX39] DT: 41, Rate: 26000000 Hz, Parents: *ext-2*/topckgen-126
[MUX40] DT: 42, Rate: 436800000 Hz, Parents: 
ext-2/topckgen-126/topckgen-85/topckgen-84/topckgen-93/topckgen-91/*topckgen-87*
[MUX41] DT: 43, Rate: 436800000 Hz, Parents: 
ext-2/topckgen-126/topckgen-85/topckgen-84/topckgen-93/topckgen-91/*topckgen-87*

--------------0b0Exwczc6PiMEMJzsDEu5uC
Content-Type: text/x-log; charset=UTF-8; name="clk-dump.log"
Content-Disposition: attachment; filename="clk-dump.log"
Content-Transfer-Encoding: base64

IFJhdGUgICAgICAgICAgICAgICBVc2VjbnQgICAgICBOYW1lCi0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMzIwMDAgICAgICAgICAgICAgICAgMCAgICAg
ICAgfC0tIG9zY2lsbGF0b3ItMzJrCiAyNjAwMDAwMCAgICAgICAgICAgICAwICAgICAgICB8
LS0gb3NjaWxsYXRvci0yNm0KIDEwNDAwMDAwMCAgICAgICAgICAgIDAgICAgICAgIHwtLSBv
c2NpbGxhdG9yLTEwNG0KIDUyMDAwMDAwMCAgICAgICAgICAgIDAgICAgICAgIHwtLSBvc2Np
bGxhdG9yLXVscC01MjBtCiAyNjAwMDAwMCAgICAgICAgICAgICAwICAgICAgICB8LS0gb3Nj
aWxsYXRvci11bHAtMjZtCiAyMDAwMDAwMCAgICAgICAgICAgICAwICAgICAgICB8LS0gY2Fu
LWNsawoKbXQ4MTk2LWNsayBjbG9jay1jb250cm9sbGVyQDEwMDAwMDAwOgpbRkRJVjBdIERU
OiA4MiwgKG1hcHBlZCBJRDogMCksIFJhdGU6IDcyODAwMDAwMCBIeiwgUGFyZW50OiBhcG1p
eGVkc3lzLTAsIE11bHQ6IDEsIERpdjogMwpbRkRJVjFdIERUOiA4MywgKG1hcHBlZCBJRDog
MSksIFJhdGU6IDU0NjAwMDAwMCBIeiwgUGFyZW50OiBhcG1peGVkc3lzLTAsIE11bHQ6IDEs
IERpdjogNApbRkRJVjJdIERUOiA4NCwgKG1hcHBlZCBJRDogMiksIFJhdGU6IDI3MzAwMDAw
MCBIeiwgUGFyZW50OiBhcG1peGVkc3lzLTAsIE11bHQ6IDEsIERpdjogOApbRkRJVjNdIERU
OiA4NSwgKG1hcHBlZCBJRDogMyksIFJhdGU6IDEzNjUwMDAwMCBIeiwgUGFyZW50OiBhcG1p
eGVkc3lzLTAsIE11bHQ6IDEsIERpdjogMTYKW0ZESVY0XSBEVDogODYsIChtYXBwZWQgSUQ6
IDQpLCBSYXRlOiA2ODI1MDAwMCBIeiwgUGFyZW50OiBhcG1peGVkc3lzLTAsIE11bHQ6IDEs
IERpdjogMzIKW0ZESVY1XSBEVDogODcsIChtYXBwZWQgSUQ6IDUpLCBSYXRlOiA0MzY4MDAw
MDAgSHosIFBhcmVudDogYXBtaXhlZHN5cy0wLCBNdWx0OiAxLCBEaXY6IDUKW0ZESVY2XSBE
VDogODgsIChtYXBwZWQgSUQ6IDYpLCBSYXRlOiAyMTg0MDAwMDAgSHosIFBhcmVudDogYXBt
aXhlZHN5cy0wLCBNdWx0OiAxLCBEaXY6IDEwCltGRElWN10gRFQ6IDg5LCAobWFwcGVkIElE
OiA3KSwgUmF0ZTogMTA5MjAwMDAwIEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMCwgTXVsdDog
MSwgRGl2OiAyMApbRkRJVjhdIERUOiA5MCwgKG1hcHBlZCBJRDogOCksIFJhdGU6IDU0NjAw
MDAwIEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMCwgTXVsdDogMSwgRGl2OiA0MApbRkRJVjld
IERUOiA5MSwgKG1hcHBlZCBJRDogOSksIFJhdGU6IDM2NDAwMDAwMCBIeiwgUGFyZW50OiBh
cG1peGVkc3lzLTAsIE11bHQ6IDEsIERpdjogNgpbRkRJVjEwXSBEVDogOTIsIChtYXBwZWQg
SUQ6IDEwKSwgUmF0ZTogMTgyMDAwMDAwIEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMCwgTXVs
dDogMSwgRGl2OiAxMgpbRkRJVjExXSBEVDogOTMsIChtYXBwZWQgSUQ6IDExKSwgUmF0ZTog
MzEyMDAwMDAwIEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMCwgTXVsdDogMSwgRGl2OiA3CltG
RElWMTJdIERUOiA5NCwgKG1hcHBlZCBJRDogMTIpLCBSYXRlOiAxNTYwMDAwMDAgSHosIFBh
cmVudDogYXBtaXhlZHN5cy0wLCBNdWx0OiAxLCBEaXY6IDE0CltGRElWMTNdIERUOiA5NSwg
KG1hcHBlZCBJRDogMTMpLCBSYXRlOiA3ODAwMDAwMCBIeiwgUGFyZW50OiBhcG1peGVkc3lz
LTAsIE11bHQ6IDEsIERpdjogMjgKW0ZESVYxNF0gRFQ6IDk2LCAobWFwcGVkIElEOiAxNCks
IFJhdGU6IDM5MDAwMDAwIEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMCwgTXVsdDogMSwgRGl2
OiA1NgpbRkRJVjE1XSBEVDogOTcsIChtYXBwZWQgSUQ6IDE1KSwgUmF0ZTogMjQyNjY2NjY2
IEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMCwgTXVsdDogMSwgRGl2OiA5CltGRElWMTZdIERU
OiA5OCwgKG1hcHBlZCBJRDogMTYpLCBSYXRlOiA2MjQwMDAwMDAgSHosIFBhcmVudDogYXBt
aXhlZHN5cy0xLCBNdWx0OiAxLCBEaXY6IDQKW0ZESVYxN10gRFQ6IDk5LCAobWFwcGVkIElE
OiAxNyksIFJhdGU6IDMxMjAwMDAwMCBIeiwgUGFyZW50OiBhcG1peGVkc3lzLTEsIE11bHQ6
IDEsIERpdjogOApbRkRJVjE4XSBEVDogMTAwLCAobWFwcGVkIElEOiAxOCksIFJhdGU6IDE1
NjAwMDAwMCBIeiwgUGFyZW50OiBhcG1peGVkc3lzLTEsIE11bHQ6IDEsIERpdjogMTYKW0ZE
SVYxOV0gRFQ6IDEwMSwgKG1hcHBlZCBJRDogMTkpLCBSYXRlOiA3ODAwMDAwMCBIeiwgUGFy
ZW50OiBhcG1peGVkc3lzLTEsIE11bHQ6IDEsIERpdjogMzIKW0ZESVYyMF0gRFQ6IDEwMiwg
KG1hcHBlZCBJRDogMjApLCBSYXRlOiA0OTkyMDAwMDAgSHosIFBhcmVudDogYXBtaXhlZHN5
cy0xLCBNdWx0OiAxLCBEaXY6IDUKW0ZESVYyMV0gRFQ6IDEwMywgKG1hcHBlZCBJRDogMjEp
LCBSYXRlOiAyNDk2MDAwMDAgSHosIFBhcmVudDogYXBtaXhlZHN5cy0xLCBNdWx0OiAxLCBE
aXY6IDEwCltGRElWMjJdIERUOiAxMDQsIChtYXBwZWQgSUQ6IDIyKSwgUmF0ZTogMTI0ODAw
MDAwIEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMSwgTXVsdDogMSwgRGl2OiAyMApbRkRJVjIz
XSBEVDogMTA1LCAobWFwcGVkIElEOiAyMyksIFJhdGU6IDQxNjAwMDAwMCBIeiwgUGFyZW50
OiBhcG1peGVkc3lzLTEsIE11bHQ6IDEsIERpdjogNgpbRkRJVjI0XSBEVDogMTA2LCAobWFw
cGVkIElEOiAyNCksIFJhdGU6IDIwODAwMDAwMCBIeiwgUGFyZW50OiBhcG1peGVkc3lzLTEs
IE11bHQ6IDEsIERpdjogMTIKW0ZESVYyNV0gRFQ6IDEwNywgKG1hcHBlZCBJRDogMjUpLCBS
YXRlOiAxMDQwMDAwMDAgSHosIFBhcmVudDogYXBtaXhlZHN5cy0xLCBNdWx0OiAxLCBEaXY6
IDI0CltGRElWMjZdIERUOiAxMDgsIChtYXBwZWQgSUQ6IDI2KSwgUmF0ZTogNTIwMDAwMDAg
SHosIFBhcmVudDogYXBtaXhlZHN5cy0xLCBNdWx0OiAxLCBEaXY6IDQ4CltGRElWMjddIERU
OiAxMDksIChtYXBwZWQgSUQ6IDI3KSwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudDogYXBt
aXhlZHN5cy0xLCBNdWx0OiAxLCBEaXY6IDk2CltGRElWMjhdIERUOiAxMTAsIChtYXBwZWQg
SUQ6IDI4KSwgUmF0ZTogMTkyMDAwMDAwIEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMSwgTXVs
dDogMSwgRGl2OiAxMwpbRkRJVjI5XSBEVDogMTExLCAobWFwcGVkIElEOiAyOSksIFJhdGU6
IDQ4MDAwMDAwIEh6LCBQYXJlbnQ6IGFwbWl4ZWRzeXMtMSwgTXVsdDogMSwgRGl2OiA1Mgpb
RkRJVjMwXSBEVDogMTEyLCAobWFwcGVkIElEOiAzMCksIFJhdGU6IDI0MDAwMDAwIEh6LCBQ
YXJlbnQ6IGFwbWl4ZWRzeXMtMSwgTXVsdDogMSwgRGl2OiAxMDQKW0ZESVYzMV0gRFQ6IDEx
MywgKG1hcHBlZCBJRDogMzEpLCBSYXRlOiAxMjAwMDAwMCBIeiwgUGFyZW50OiBhcG1peGVk
c3lzLTEsIE11bHQ6IDEsIERpdjogMjA4CltGRElWMzJdIERUOiAxMTQsIChtYXBwZWQgSUQ6
IDMyKSwgUmF0ZTogNjAwMDAwMCBIeiwgUGFyZW50OiBhcG1peGVkc3lzLTEsIE11bHQ6IDEs
IERpdjogNDE2CltGRElWMzNdIERUOiAxMTUsIChtYXBwZWQgSUQ6IDMzKSwgUmF0ZTogMTky
MDAwMDAgSHosIFBhcmVudDogYXBtaXhlZHN5cy0xLCBNdWx0OiAxLCBEaXY6IDEzMApbRkRJ
VjM0XSBEVDogMTE3LCAobWFwcGVkIElEOiAzNCksIFJhdGU6IDE5MTk5OTkzOSBIeiwgUGFy
ZW50OiBhcG1peGVkc3lzLTIsIE11bHQ6IDEsIERpdjogMgpbRkRJVjM1XSBEVDogMTE4LCAo
bWFwcGVkIElEOiAzNSksIFJhdGU6IDI2MDAwMDAwMCBIeiwgUGFyZW50OiBleHQtNCwgTXVs
dDogMSwgRGl2OiAyCltGRElWMzZdIERUOiAxMTksIChtYXBwZWQgSUQ6IDM2KSwgUmF0ZTog
MTczMzMzMzMzIEh6LCBQYXJlbnQ6IGV4dC00LCBNdWx0OiAxLCBEaXY6IDMKW0ZESVYzN10g
RFQ6IDEyMCwgKG1hcHBlZCBJRDogMzcpLCBSYXRlOiAxMzAwMDAwMDAgSHosIFBhcmVudDog
ZXh0LTQsIE11bHQ6IDEsIERpdjogNApbRkRJVjM4XSBEVDogMTIxLCAobWFwcGVkIElEOiAz
OCksIFJhdGU6IDEwNDAwMDAwMCBIeiwgUGFyZW50OiBleHQtNCwgTXVsdDogMSwgRGl2OiA1
CltGRElWMzldIERUOiAxMjIsIChtYXBwZWQgSUQ6IDM5KSwgUmF0ZTogNzQyODU3MTQgSHos
IFBhcmVudDogZXh0LTQsIE11bHQ6IDEsIERpdjogNwpbRkRJVjQwXSBEVDogMTIzLCAobWFw
cGVkIElEOiA0MCksIFJhdGU6IDY1MDAwMDAwIEh6LCBQYXJlbnQ6IGV4dC00LCBNdWx0OiAx
LCBEaXY6IDgKW0ZESVY0MV0gRFQ6IDEyNCwgKG1hcHBlZCBJRDogNDEpLCBSYXRlOiA1MjAw
MDAwMCBIeiwgUGFyZW50OiBleHQtNCwgTXVsdDogMSwgRGl2OiAxMApbRkRJVjQyXSBEVDog
MTI1LCAobWFwcGVkIElEOiA0MiksIFJhdGU6IDM3MTQyODU3IEh6LCBQYXJlbnQ6IGV4dC00
LCBNdWx0OiAxLCBEaXY6IDE0CltGRElWNDNdIERUOiAxMjYsIChtYXBwZWQgSUQ6IDQzKSwg
UmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudDogZXh0LTQsIE11bHQ6IDEsIERpdjogMjAKW0ZE
SVY0NF0gRFQ6IDEyNywgKG1hcHBlZCBJRDogNDQpLCBSYXRlOiAxNjI1MDAwMCBIeiwgUGFy
ZW50OiBleHQtNCwgTXVsdDogMSwgRGl2OiAzMgpbRkRJVjQ1XSBEVDogMTI4LCAobWFwcGVk
IElEOiA0NSksIFJhdGU6IDEzMDAwMDAwIEh6LCBQYXJlbnQ6IGV4dC00LCBNdWx0OiAxLCBE
aXY6IDQwCltNVVgwXSBEVDogMCwgKG1hcHBlZCBJRDogNDYpLCBSYXRlOiAxNTYwMDAwMDAg
SHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEyNi90b3Bja2dlbi0xMjMvdG9wY2tnZW4t
MTIwL3RvcGNrZ2VuLTg1Lyp0b3Bja2dlbi05NCoKW01VWDFdIERUOiAxLCAobWFwcGVkIElE
OiA0NyksIFJhdGU6IDU0NjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tMTI2
L3RvcGNrZ2VuLTEyMC90b3Bja2dlbi0xMDAvdG9wY2tnZW4tMTE5L3RvcGNrZ2VuLTg4L3Rv
cGNrZ2VuLTg0L3RvcGNrZ2VuLTkxL3RvcGNrZ2VuLTg3L3RvcGNrZ2VuLTEwMi8qdG9wY2tn
ZW4tODMqL3RvcGNrZ2VuLTgyCltNVVgyXSBEVDogMiwgKG1hcHBlZCBJRDogNDgpLCBSYXRl
OiAyNDI2NjY2NjYgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEyNi90b3Bja2dlbi0x
MjMvdG9wY2tnZW4tMTIwL3RvcGNrZ2VuLTkyLyp0b3Bja2dlbi05NyoKW01VWDNdIERUOiAz
LCAobWFwcGVkIElEOiA0OSksIFJhdGU6IDE1NjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIv
dG9wY2tnZW4tOTYvdG9wY2tnZW4tOTAvdG9wY2tnZW4tMTIzL3RvcGNrZ2VuLTk1L3RvcGNr
Z2VuLTg5L3RvcGNrZ2VuLTg1Lyp0b3Bja2dlbi05NCoKW01VWDRdIERUOiA0LCAobWFwcGVk
IElEOiA1MCksIFJhdGU6IDE1NjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4t
OTYvdG9wY2tnZW4tOTAvdG9wY2tnZW4tMTIzL3RvcGNrZ2VuLTk1L3RvcGNrZ2VuLTg5L3Rv
cGNrZ2VuLTg1Lyp0b3Bja2dlbi05NCoKW01VWDVdIERUOiA1LCAobWFwcGVkIElEOiA1MSks
IFJhdGU6IDE1NjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tOTYvdG9wY2tn
ZW4tOTAvdG9wY2tnZW4tMTIzL3RvcGNrZ2VuLTk1L3RvcGNrZ2VuLTg5L3RvcGNrZ2VuLTg1
Lyp0b3Bja2dlbi05NCoKW01VWDZdIERUOiA2LCAobWFwcGVkIElEOiA1MiksIFJhdGU6IDU0
NjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tOTAvdG9wY2tnZW4tODkvdG9w
Y2tnZW4tMTIwL3RvcGNrZ2VuLTEwMC90b3Bja2dlbi04OC90b3Bja2dlbi04NC90b3Bja2dl
bi05MS90b3Bja2dlbi04Ny90b3Bja2dlbi0xMDIvKnRvcGNrZ2VuLTgzKgpbTVVYN10gRFQ6
IDcsIChtYXBwZWQgSUQ6IDUzKSwgUmF0ZTogNTQ2MDAwMDAwIEh6LCBQYXJlbnRzOiBleHQt
Mi90b3Bja2dlbi05MC90b3Bja2dlbi04OS90b3Bja2dlbi0xMjAvdG9wY2tnZW4tMTAwL3Rv
cGNrZ2VuLTg4L3RvcGNrZ2VuLTg0L3RvcGNrZ2VuLTkxL3RvcGNrZ2VuLTg3L3RvcGNrZ2Vu
LTEwMi8qdG9wY2tnZW4tODMqCltNVVg4XSBEVDogOCwgKG1hcHBlZCBJRDogNTQpLCBSYXRl
OiA1NDYwMDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTkwL3RvcGNrZ2VuLTg5
L3RvcGNrZ2VuLTEyMC90b3Bja2dlbi0xMDAvdG9wY2tnZW4tODgvdG9wY2tnZW4tODQvdG9w
Y2tnZW4tOTEvdG9wY2tnZW4tODcvdG9wY2tnZW4tMTAyLyp0b3Bja2dlbi04MyoKW01VWDld
IERUOiA5LCAobWFwcGVkIElEOiA1NSksIFJhdGU6IDcyODAwMDAwMCBIeiwgUGFyZW50czog
ZXh0LTIvdG9wY2tnZW4tOTAvdG9wY2tnZW4tODkvdG9wY2tnZW4tMTIwL3RvcGNrZ2VuLTEw
MC90b3Bja2dlbi04OC90b3Bja2dlbi04NC90b3Bja2dlbi05MS90b3Bja2dlbi04Ny90b3Bj
a2dlbi0xMDIvdG9wY2tnZW4tODMvKnRvcGNrZ2VuLTgyKgpbTVVYMTBdIERUOiAxMCwgKG1h
cHBlZCBJRDogNTYpLCBSYXRlOiA3OTk5OTk4NzggSHosIFBhcmVudHM6IGV4dC0yL3RvcGNr
Z2VuLTEyMC90b3Bja2dlbi05MC90b3Bja2dlbi04OS90b3Bja2dlbi04NS8qYXBtaXhlZHN5
cy00KgpbTVVYMTFdIERUOiAxMSwgKG1hcHBlZCBJRDogNTcpLCBSYXRlOiA3OTk5OTk4Nzgg
SHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEyMC90b3Bja2dlbi05MC90b3Bja2dlbi04
OS90b3Bja2dlbi04NS8qYXBtaXhlZHN5cy00KgpbTVVYMTJdIERUOiAxMiwgKG1hcHBlZCBJ
RDogNTgpLCBSYXRlOiA3ODAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvKnRvcGNrZ2VuLTk1
KgpbTVVYMTNdIERUOiAxMywgKG1hcHBlZCBJRDogNTkpLCBSYXRlOiAzNjQwMDAwMDAgSHos
IFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTg4L3RvcGNrZ2VuLTg0Lyp0b3Bja2dlbi05MSoK
W01VWDE0XSBEVDogMTQsIChtYXBwZWQgSUQ6IDYwKSwgUmF0ZTogNzgwMDAwMDAgSHosIFBh
cmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEyNi8qdG9wY2tnZW4tOTUqCltNVVgxNV0gRFQ6IDE1
LCAobWFwcGVkIElEOiA2MSksIFJhdGU6IDMxMjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIv
dG9wY2tnZW4tOTQvdG9wY2tnZW4tMTE4Lyp0b3Bja2dlbi05MyoKW01VWDE2XSBEVDogMTYs
IChtYXBwZWQgSUQ6IDYyKSwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6ICpleHQtMiov
dG9wY2tnZW4tMTI2CltNVVgxN10gRFQ6IDE3LCAobWFwcGVkIElEOiA2MyksIFJhdGU6IDE1
NjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tMTIzL3RvcGNrZ2VuLTg1Lyp0
b3Bja2dlbi05NCoKW01VWDE4XSBEVDogMTgsIChtYXBwZWQgSUQ6IDY0KSwgUmF0ZTogMjQy
NjY2NjY2IEh6LCBQYXJlbnRzOiBleHQtMi90b3Bja2dlbi0xMjYvdG9wY2tnZW4tOTQvdG9w
Y2tnZW4tODgvdG9wY2tnZW4tODQvKnRvcGNrZ2VuLTk3Ki90b3Bja2dlbi05MQpbTVVYMTld
IERUOiAxOSwgKG1hcHBlZCBJRDogNjUpLCBSYXRlOiAyNjAwMDAwMDAgSHosIFBhcmVudHM6
IGV4dC0yL3RvcGNrZ2VuLTEyMS90b3Bja2dlbi0xMjAvdG9wY2tnZW4tMTE5L3RvcGNrZ2Vu
LTEwNi8qdG9wY2tnZW4tMTE4Ki90b3Bja2dlbi0xMDIvZXh0LTQKW01VWDIwXSBEVDogMjAs
IChtYXBwZWQgSUQ6IDY2KSwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6ICpleHQtMiov
dG9wY2tnZW4tOTQKW01VWDIxXSBEVDogMjEsIChtYXBwZWQgSUQ6IDY3KSwgUmF0ZTogMjE4
NDAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi90b3Bja2dlbi05NC90b3Bja2dlbi05Mi8qdG9w
Y2tnZW4tODgqCltNVVgyMl0gRFQ6IDIyLCAobWFwcGVkIElEOiA2OCksIFJhdGU6IDI2MDAw
MDAwIEh6LCBQYXJlbnRzOiAqZXh0LTIqL3RvcGNrZ2VuLTEwOC90b3Bja2dlbi0xMDcvdG9w
Y2tnZW4tMTA2CltNVVgyM10gRFQ6IDIzLCAobWFwcGVkIElEOiA2OSksIFJhdGU6IDIwODAw
MDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEwNC90b3Bj
a2dlbi04NS90b3Bja2dlbi0xMDAvdG9wY2tnZW4tOTIvdG9wY2tnZW4tMTEwLyp0b3Bja2dl
bi0xMDYqCltNVVgyNF0gRFQ6IDI0LCAobWFwcGVkIElEOiA3MCksIFJhdGU6IDIwODAwMDAw
MCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEwNC90b3Bja2dl
bi04NS90b3Bja2dlbi0xMDAvdG9wY2tnZW4tOTIvdG9wY2tnZW4tMTEwLyp0b3Bja2dlbi0x
MDYqCltNVVgyNV0gRFQ6IDI1LCAobWFwcGVkIElEOiA3MSksIFJhdGU6IDIwODAwMDAwMCBI
eiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEwNC90b3Bja2dlbi04
NS90b3Bja2dlbi0xMDAvdG9wY2tnZW4tOTIvdG9wY2tnZW4tMTEwLyp0b3Bja2dlbi0xMDYq
CltNVVgyNl0gRFQ6IDI2LCAobWFwcGVkIElEOiA3MiksIFJhdGU6IDIwODAwMDAwMCBIeiwg
UGFyZW50czogZXh0LTIvdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEwNC90b3Bja2dlbi04NS90
b3Bja2dlbi0xMDAvdG9wY2tnZW4tOTIvdG9wY2tnZW4tMTEwLyp0b3Bja2dlbi0xMDYqCltN
VVgyN10gRFQ6IDI3LCAobWFwcGVkIElEOiA3MyksIFJhdGU6IDIwODAwMDAwMCBIeiwgUGFy
ZW50czogZXh0LTIvdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEwNC90b3Bja2dlbi04NS90b3Bj
a2dlbi0xMDAvdG9wY2tnZW4tOTIvdG9wY2tnZW4tMTEwLyp0b3Bja2dlbi0xMDYqCltNVVgy
OF0gRFQ6IDI4LCAobWFwcGVkIElEOiA3NCksIFJhdGU6IDIwODAwMDAwMCBIeiwgUGFyZW50
czogZXh0LTIvdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEwNC90b3Bja2dlbi04NS90b3Bja2dl
bi0xMDAvdG9wY2tnZW4tOTIvdG9wY2tnZW4tMTEwLyp0b3Bja2dlbi0xMDYqCltNVVgyOV0g
RFQ6IDI5LCAobWFwcGVkIElEOiA3NSksIFJhdGU6IDIwODAwMDAwMCBIeiwgUGFyZW50czog
ZXh0LTIvdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEwNC90b3Bja2dlbi04NS90b3Bja2dlbi0x
MDAvdG9wY2tnZW4tOTIvdG9wY2tnZW4tMTEwLyp0b3Bja2dlbi0xMDYqCltNVVgzMF0gRFQ6
IDMwLCAobWFwcGVkIElEOiA3NiksIFJhdGU6IDIwODAwMDAwMCBIeiwgUGFyZW50czogZXh0
LTIvdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEwNC90b3Bja2dlbi04NS90b3Bja2dlbi0xMDAv
dG9wY2tnZW4tOTIvdG9wY2tnZW4tMTEwLyp0b3Bja2dlbi0xMDYqCltNVVgzMV0gRFQ6IDMx
LCAobWFwcGVkIElEOiA3NyksIFJhdGU6IDE5MTk5OTkzOSBIeiwgUGFyZW50czogZXh0LTIv
dG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTkyL3RvcGNrZ2VuLTEwNi8qdG9wY2tnZW4tMTE3Kgpb
TVVYMzJdIERUOiAzMiwgKG1hcHBlZCBJRDogNzgpLCBSYXRlOiAxOTE5OTk5MzkgSHosIFBh
cmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEwNy90b3Bja2dlbi05Mi90b3Bja2dlbi0xMDYvKnRv
cGNrZ2VuLTExNyoKW01VWDMzXSBEVDogMzMsIChtYXBwZWQgSUQ6IDc5KSwgUmF0ZTogMTMw
MDAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi90b3Bja2dlbi0xMjcvdG9wY2tnZW4tMTIzL3Rv
cGNrZ2VuLTEwNy90b3Bja2dlbi0xMDQvKnRvcGNrZ2VuLTEyMCovdG9wY2tnZW4tODUKW01V
WDM0XSBEVDogMzQsIChtYXBwZWQgSUQ6IDgwKSwgUmF0ZTogMTI0ODAwMDAwIEh6LCBQYXJl
bnRzOiBleHQtMi8qdG9wY2tnZW4tMTA0KgpbTVVYMzVdIERUOiAzNSwgKG1hcHBlZCBJRDog
ODEpLCBSYXRlOiAxMjQ4MDAwMDAgSHosIFBhcmVudHM6IGV4dC0yLyp0b3Bja2dlbi0xMDQq
CltNVVgzNl0gRFQ6IDM2LCAobWFwcGVkIElEOiA4MiksIFJhdGU6IDQ4MDAwMDAwIEh6LCBQ
YXJlbnRzOiBleHQtMi8qdG9wY2tnZW4tMTExKgpbTVVYMzddIERUOiAzNywgKG1hcHBlZCBJ
RDogODMpLCBSYXRlOiAxMjQ4MDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTg2
Lyp0b3Bja2dlbi0xMDQqL3RvcGNrZ2VuLTg1L3RvcGNrZ2VuLTEwMwpbTVVYMzhdIERUOiAz
OCwgKG1hcHBlZCBJRDogODQpLCBSYXRlOiAxMjQ4MDAwMDAgSHosIFBhcmVudHM6IGV4dC0y
L3RvcGNrZ2VuLTg2Lyp0b3Bja2dlbi0xMDQqL3RvcGNrZ2VuLTg1L3RvcGNrZ2VuLTEwMwpb
TVVYMzldIERUOiAzOSwgKG1hcHBlZCBJRDogODUpLCBSYXRlOiAxMjQ4MDAwMDAgSHosIFBh
cmVudHM6IGV4dC0yL3RvcGNrZ2VuLTg2Lyp0b3Bja2dlbi0xMDQqL3RvcGNrZ2VuLTg1L3Rv
cGNrZ2VuLTEwMwpbTVVYNDBdIERUOiA0MCwgKG1hcHBlZCBJRDogODYpLCBSYXRlOiAxMjQ4
MDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTg2Lyp0b3Bja2dlbi0xMDQqL3Rv
cGNrZ2VuLTg1L3RvcGNrZ2VuLTEwMwpbTVVYNDFdIERUOiA0MSwgKG1hcHBlZCBJRDogODcp
LCBSYXRlOiA1NDYwMDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTg1L3RvcGNr
Z2VuLTEwNi90b3Bja2dlbi04NC90b3Bja2dlbi0xMDUvKnRvcGNrZ2VuLTgzKgpbTVVYNDJd
IERUOiA0MiwgKG1hcHBlZCBJRDogODgpLCBSYXRlOiA0OTkyMDAwMDAgSHosIFBhcmVudHM6
IGV4dC0yL3RvcGNrZ2VuLTg1L3RvcGNrZ2VuLTEwNi90b3Bja2dlbi04NC90b3Bja2dlbi0x
MDUvdG9wY2tnZW4tODcvKnRvcGNrZ2VuLTEwMioKW01VWDQzXSBEVDogNDMsIChtYXBwZWQg
SUQ6IDg5KSwgZXJyb3IhIGNsa19nZXRfcmF0ZSgpIGZhaWxlZDogLTIsIFBhcmVudHM6IGV4
dC0yLypkZWZhdWx0LTQyOTQ5NjcyOTUqCltNVVg0NF0gRFQ6IDQ0LCAobWFwcGVkIElEOiA5
MCksIGVycm9yISBjbGtfZ2V0X3JhdGUoKSBmYWlsZWQ6IC0yLCBQYXJlbnRzOiBleHQtMi8q
ZGVmYXVsdC00Mjk0OTY3Mjk1KgpbTVVYNDVdIERUOiA0NSwgKG1hcHBlZCBJRDogOTEpLCBl
cnJvciEgY2xrX2dldF9yYXRlKCkgZmFpbGVkOiAtMiwgUGFyZW50czogZXh0LTIvKmRlZmF1
bHQtNDI5NDk2NzI5NSoKW01VWDQ2XSBEVDogNDYsIChtYXBwZWQgSUQ6IDkyKSwgUmF0ZTog
MjYwMDAwMDAgSHosIFBhcmVudHM6ICpleHQtMiovdG9wY2tnZW4tMTA3L3RvcGNrZ2VuLTEw
NgpbTVVYNDddIERUOiA0NywgKG1hcHBlZCBJRDogOTMpLCBSYXRlOiAyNzMwMDAwMDAgSHos
IFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEwMC90b3Bja2dlbi0xMDMvKnRvcGNrZ2VuLTg0
Ki90b3Bja2dlbi05OS90b3Bja2dlbi05MS90b3Bja2dlbi0xMDUvdG9wY2tnZW4tODcvdG9w
Y2tnZW4tMTAyCltNVVg0OF0gRFQ6IDQ4LCAobWFwcGVkIElEOiA5NCksIFJhdGU6IDI2MDAw
MDAwIEh6LCBQYXJlbnRzOiAqZXh0LTIqL3RvcGNrZ2VuLTk1L3RvcGNrZ2VuLTEwMQpbTVVY
NDldIERUOiA0OSwgKG1hcHBlZCBJRDogOTUpLCBSYXRlOiAyMTg0MDAwMDAgSHosIFBhcmVu
dHM6IGV4dC0yL3RvcGNrZ2VuLTk0L3RvcGNrZ2VuLTkyL3RvcGNrZ2VuLTEwNi8qdG9wY2tn
ZW4tODgqCltNVVg1MF0gRFQ6IDEyOSwgKG1hcHBlZCBJRDogOTYpLCBSYXRlOiAyNjAwMDAw
MCBIeiwgUGFyZW50czogKmV4dC0yKi90b3Bja2dlbi05Ni90b3Bja2dlbi0xMDgKW01VWDUx
XSBEVDogNTAsIChtYXBwZWQgSUQ6IDk3KSwgUmF0ZTogMzY0MDAwMDAwIEh6LCBQYXJlbnRz
OiBleHQtMi8qdG9wY2tnZW4tOTEqL3RvcGNrZ2VuLTg3L3RvcGNrZ2VuLTgzL3RvcGNrZ2Vu
LTgyCltNVVg1Ml0gRFQ6IDUxLCAobWFwcGVkIElEOiA5OCksIFJhdGU6IDEzNjUwMDAwMCBI
eiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tOTUvKnRvcGNrZ2VuLTg1Ki90b3Bja2dlbi04
OApbTVVYNTNdIERUOiA1MiwgKG1hcHBlZCBJRDogOTkpLCBSYXRlOiAyMTg0MDAwMDAgSHos
IFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTk1L3RvcGNrZ2VuLTg1Lyp0b3Bja2dlbi04OCoK
W01VWDU0XSBEVDogNTMsIChtYXBwZWQgSUQ6IDEwMCksIFJhdGU6IDEzNjUwMDAwMCBIeiwg
UGFyZW50czogZXh0LTIvdG9wY2tnZW4tOTUvKnRvcGNrZ2VuLTg1Ki90b3Bja2dlbi04OApb
TVVYNTVdIERUOiA1NCwgKG1hcHBlZCBJRDogMTAxKSwgUmF0ZTogNTQ2MDAwMDAwIEh6LCBQ
YXJlbnRzOiBleHQtMi8qdG9wY2tnZW4tODMqCltNVVg1Nl0gRFQ6IDU1LCAobWFwcGVkIElE
OiAxMDIpLCBSYXRlOiA2MjQwMDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTg4
L3RvcGNrZ2VuLTg0L3RvcGNrZ2VuLTkxL3RvcGNrZ2VuLTgzLyp0b3Bja2dlbi05OCoKW01V
WDU3XSBEVDogNTYsIChtYXBwZWQgSUQ6IDEwMyksIFJhdGU6IDI2MDAwMDAwIEh6LCBQYXJl
bnRzOiAqZXh0LTIqL3RvcGNrZ2VuLTEwNy90b3Bja2dlbi0xMDYKW01VWDU4XSBEVDogNTcs
IChtYXBwZWQgSUQ6IDEwNCksIFJhdGU6IDI2MDAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi8q
dG9wY2tnZW4tMTI2KgpbTVVYNTldIERUOiA1OCwgKG1hcHBlZCBJRDogMTA1KSwgUmF0ZTog
NjgyNTAwMDAgSHosIFBhcmVudHM6IGV4dC0yLyp0b3Bja2dlbi04NioKW01VWDYwXSBEVDog
NTksIChtYXBwZWQgSUQ6IDEwNiksIFJhdGU6IDQzNjgwMDAwMCBIeiwgUGFyZW50czogZXh0
LTIvdG9wY2tnZW4tODUvdG9wY2tnZW4tODQvdG9wY2tnZW4tOTMvdG9wY2tnZW4tOTEvKnRv
cGNrZ2VuLTg3KgpbTVVYNjFdIERUOiA2MCwgKG1hcHBlZCBJRDogMTA3KSwgUmF0ZTogNDM2
ODAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi90b3Bja2dlbi04NS90b3Bja2dlbi04NC90b3Bj
a2dlbi05My90b3Bja2dlbi05MS8qdG9wY2tnZW4tODcqCltNVVg2Ml0gRFQ6IDYxLCAobWFw
cGVkIElEOiAxMDgpLCBSYXRlOiAzMTIwMDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNr
Z2VuLTg1L3RvcGNrZ2VuLTg0Lyp0b3Bja2dlbi05MyoKW01VWDYzXSBEVDogNjIsIChtYXBw
ZWQgSUQ6IDEwOSksIFJhdGU6IDI3MzAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tn
ZW4tODUvdG9wY2tnZW4tODgvKnRvcGNrZ2VuLTg0KgpbTVVYNjRdIERUOiA2MywgKG1hcHBl
ZCBJRDogMTEwKSwgUmF0ZTogMTM2NTAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi8qdG9wY2tn
ZW4tODUqL3RvcGNrZ2VuLTg0L3RvcGNrZ2VuLTkzL3RvcGNrZ2VuLTkxL3RvcGNrZ2VuLTg3
CltNVVg2NV0gRFQ6IDY0LCAobWFwcGVkIElEOiAxMTEpLCBSYXRlOiAxMzY1MDAwMDAgSHos
IFBhcmVudHM6IGV4dC0yLyp0b3Bja2dlbi04NSovdG9wY2tnZW4tODQvdG9wY2tnZW4tOTMv
dG9wY2tnZW4tOTEvdG9wY2tnZW4tODcKW01VWDY2XSBEVDogNjUsIChtYXBwZWQgSUQ6IDEx
MiksIFJhdGU6IDI2MDAwMDAwIEh6LCBQYXJlbnRzOiAqZXh0LTIqL3RvcGNrZ2VuLTg2L3Rv
cGNrZ2VuLTg1L3RvcGNrZ2VuLTg0CgptdDgxOTYtY2xrIGNsb2NrLWNvbnRyb2xsZXJAMTAw
MDA4MDA6CltQTEwwXSBEVDogMCwgUmF0ZTogMjE4NDAwMDAwMCBIegpbUExMMV0gRFQ6IDEs
IFJhdGU6IDI0OTYwMDAwMDAgSHoKW1BMTDJdIERUOiAyLCBSYXRlOiAzODM5OTk4NzggSHoK
W1BMTDNdIERUOiAzLCBSYXRlOiA3OTk5OTk4NzggSHoKW1BMTDRdIERUOiA0LCBSYXRlOiA3
OTk5OTk4NzggSHoKW1BMTDVdIERUOiA1LCBSYXRlOiAxMTk5OTk5ODE3IEh6CltQTEw2XSBE
VDogNiwgUmF0ZTogMTI0OTk5OTUxMiBIegpbUExMN10gRFQ6IDcsIFJhdGU6IDMyNTAwMDAw
MCBIegoKbXQ4MTk2LWNsayBjbG9jay1jb250cm9sbGVyQDEyMGMwMDAwOgpbR0FURTBdIERU
OiAwLCBSYXRlOiAxMjQ4MDAwMDAgSHosIFBhcmVudDogdG9wY2tnZW4tMzgKCm10ODE5Ni1j
bGsgY2xvY2stY29udHJvbGxlckAxMzFiMDAwMDoKW0dBVEUwXSBEVDogMCwgUmF0ZTogMTI0
ODAwMDAwIEh6LCBQYXJlbnQ6IHRvcGNrZ2VuLTM5CltHQVRFMV0gRFQ6IDEsIFJhdGU6IDEy
NDgwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi0zOQpbR0FURTJdIERUOiAyLCBSYXRlOiAx
MjQ4MDAwMDAgSHosIFBhcmVudDogdG9wY2tnZW4tMzkKW0dBVEUzXSBEVDogMywgUmF0ZTog
MTI0ODAwMDAwIEh6LCBQYXJlbnQ6IHRvcGNrZ2VuLTM5CgptdDgxOTYtY2xrIGNsb2NrLWNv
bnRyb2xsZXJAMTNjMzAwMDA6CltHQVRFMF0gRFQ6IDAsIFJhdGU6IDEyNDgwMDAwMCBIeiwg
UGFyZW50OiB0b3Bja2dlbi00MApbR0FURTFdIERUOiAxLCBSYXRlOiAxMjQ4MDAwMDAgSHos
IFBhcmVudDogdG9wY2tnZW4tNDAKW0dBVEUyXSBEVDogMiwgUmF0ZTogMTI0ODAwMDAwIEh6
LCBQYXJlbnQ6IHRvcGNrZ2VuLTQwCltHQVRFM10gRFQ6IDMsIFJhdGU6IDEyNDgwMDAwMCBI
eiwgUGFyZW50OiB0b3Bja2dlbi00MApbR0FURTRdIERUOiA0LCBSYXRlOiAxMjQ4MDAwMDAg
SHosIFBhcmVudDogdG9wY2tnZW4tNDAKW0dBVEU1XSBEVDogNSwgUmF0ZTogMTI0ODAwMDAw
IEh6LCBQYXJlbnQ6IHRvcGNrZ2VuLTQwCgptdDgxOTYtY2xrIGNsb2NrLWNvbnRyb2xsZXJA
MTYzMDAwMDA6CltHQVRFMF0gRFQ6IDAsIFJhdGU6IDEyNDgwMDAwMCBIeiwgUGFyZW50OiB0
b3Bja2dlbi0zNwpbR0FURTFdIERUOiAxLCBSYXRlOiAxMjQ4MDAwMDAgSHosIFBhcmVudDog
dG9wY2tnZW4tMzcKW0dBVEUyXSBEVDogMiwgUmF0ZTogMTI0ODAwMDAwIEh6LCBQYXJlbnQ6
IHRvcGNrZ2VuLTM3CltHQVRFM10gRFQ6IDMsIFJhdGU6IDEyNDgwMDAwMCBIeiwgUGFyZW50
OiB0b3Bja2dlbi0zNwoKbXQ4MTk2LWNsayBjbG9jay1jb250cm9sbGVyQDE2NjQwMDAwOgpb
R0FURTBdIERUOiAwLCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi0yMgpb
R0FURTFdIERUOiAxLCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi0yMgpb
R0FURTJdIERUOiAyLCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi0yMgpb
R0FURTNdIERUOiAzLCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi0yMgpb
R0FURTRdIERUOiA0LCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi0yMgpb
R0FURTVdIERUOiA1LCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi0yMgpb
R0FURTZdIERUOiA2LCBSYXRlOiAxNTYwMDAwMDAgSHosIFBhcmVudDogdG9wY2tnZW4tMwpb
R0FURTddIERUOiA3LCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi00OApb
R0FURThdIERUOiA4LCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi00OApb
R0FURTldIERUOiA5LCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi00OApb
R0FURTEwXSBEVDogMTAsIFJhdGU6IDI2MDAwMDAwIEh6LCBQYXJlbnQ6IHRvcGNrZ2VuLTQ4
CltHQVRFMTFdIERUOiAxMSwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudDogdG9wY2tnZW4t
NDgKW0dBVEUxMl0gRFQ6IDEyLCBSYXRlOiAyMDgwMDAwMDAgSHosIFBhcmVudDogdG9wY2tn
ZW4tMjMKW0dBVEUxM10gRFQ6IDEzLCBSYXRlOiAyMDgwMDAwMDAgSHosIFBhcmVudDogdG9w
Y2tnZW4tMjQKW0dBVEUxNF0gRFQ6IDE0LCBSYXRlOiAyMDgwMDAwMDAgSHosIFBhcmVudDog
dG9wY2tnZW4tMjUKW0dBVEUxNV0gRFQ6IDE1LCBSYXRlOiAyMDgwMDAwMDAgSHosIFBhcmVu
dDogdG9wY2tnZW4tMjYKW0dBVEUxNl0gRFQ6IDE2LCBSYXRlOiAyMDgwMDAwMDAgSHosIFBh
cmVudDogdG9wY2tnZW4tMjcKW0dBVEUxN10gRFQ6IDE3LCBSYXRlOiAyMDgwMDAwMDAgSHos
IFBhcmVudDogdG9wY2tnZW4tMjgKW0dBVEUxOF0gRFQ6IDE4LCBSYXRlOiAyMDgwMDAwMDAg
SHosIFBhcmVudDogdG9wY2tnZW4tMjkKW0dBVEUxOV0gRFQ6IDE5LCBSYXRlOiAyMDgwMDAw
MDAgSHosIFBhcmVudDogdG9wY2tnZW4tMzAKW0dBVEUyMF0gRFQ6IDIwLCBSYXRlOiAxNTYw
MDAwMDAgSHosIFBhcmVudDogdG9wY2tnZW4tMwpbR0FURTIxXSBEVDogMjEsIFJhdGU6IDE5
MTk5OTkzOSBIeiwgUGFyZW50OiB0b3Bja2dlbi0zMQpbR0FURTIyXSBEVDogMjIsIFJhdGU6
IDE1NjAwMDAwMCBIeiwgUGFyZW50OiBkZWZhdWx0LTIzCltHQVRFMjNdIERUOiAyMywgUmF0
ZTogMTU2MDAwMDAwIEh6LCBQYXJlbnQ6IHRvcGNrZ2VuLTMKW0dBVEUyNF0gRFQ6IDI0LCBS
YXRlOiAxNTYwMDAwMDAgSHosIFBhcmVudDogZGVmYXVsdC0yMgpbR0FURTI1XSBEVDogMjUs
IFJhdGU6IDE5MTk5OTkzOSBIeiwgUGFyZW50OiB0b3Bja2dlbi0zMgpbR0FURTI2XSBEVDog
MjYsIFJhdGU6IDE1NjAwMDAwMCBIeiwgUGFyZW50OiBkZWZhdWx0LTI3CltHQVRFMjddIERU
OiAyNywgUmF0ZTogMTU2MDAwMDAwIEh6LCBQYXJlbnQ6IHRvcGNrZ2VuLTMKW0dBVEUyOF0g
RFQ6IDI4LCBSYXRlOiAxNTYwMDAwMDAgSHosIFBhcmVudDogZGVmYXVsdC0yNgpbR0FURTI5
XSBEVDogMjksIFJhdGU6IDI2MDAwMDAwIEh6LCBQYXJlbnQ6IGRlZmF1bHQtMzAKW0dBVEUz
MF0gRFQ6IDMwLCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50OiB0b3Bja2dlbi0xMjkKW0dB
VEUzMV0gRFQ6IDMxLCBSYXRlOiAxNTYwMDAwMDAgSHosIFBhcmVudDogdG9wY2tnZW4tMwpb
R0FURTMyXSBEVDogMzIsIFJhdGU6IDE1NjAwMDAwMCBIeiwgUGFyZW50OiBkZWZhdWx0LTMx
CltHQVRFMzNdIERUOiAzMywgUmF0ZTogMTU2MDAwMDAwIEh6LCBQYXJlbnQ6IHRvcGNrZ2Vu
LTMKCm10ODE5Ni1jbGsgY2xvY2stY29udHJvbGxlckAxNjhhMDAwMDoKW0dBVEUwXSBEVDog
MCwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudDogZXh0LTIKW0dBVEUxXSBEVDogMSwgUmF0
ZTogMjYwMDAwMDAgSHosIFBhcmVudDogZXh0LTIKW0dBVEUyXSBEVDogMiwgUmF0ZTogMjYw
MDAwMDAgSHosIFBhcmVudDogZXh0LTIKW0dBVEUzXSBEVDogMywgUmF0ZTogNDk5MjAwMDAw
IEh6LCBQYXJlbnQ6IHRvcGNrZ2VuLTQyCltHQVRFNF0gRFQ6IDQsIFJhdGU6IDI2MDAwMDAw
IEh6LCBQYXJlbnQ6IGV4dC0yCltHQVRFNV0gRFQ6IDUsIFJhdGU6IDI2MDAwMDAwIEh6LCBQ
YXJlbnQ6IGV4dC0yCltHQVRFNl0gRFQ6IDYsIFJhdGU6IDQ5OTIwMDAwMCBIeiwgUGFyZW50
OiB0b3Bja2dlbi00MgpbR0FURTddIERUOiA3LCBSYXRlOiA1NDYwMDAwMDAgSHosIFBhcmVu
dDogdG9wY2tnZW4tNDEKCm10ODE5Ni1jbGsgY2xvY2stY29udHJvbGxlckAxYzAxNjAwMDoK
W01VWDBdIERUOiAyLCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50czogKmV4dC0yKi90b3Bj
a2dlbi0xMjYvdG9wY2tnZW4tOTEvdG9wY2tnZW4tODMvdG9wY2tnZW4tODIvZGVmYXVsdC00
Mjk0OTY3Mjk1CltNVVgxXSBEVDogMywgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6ICpl
eHQtMiovdG9wY2tnZW4tMTI2L3RvcGNrZ2VuLTk0L3RvcGNrZ2VuLTg4CltNVVgyXSBEVDog
NCwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6ICpleHQtMiovdG9wY2tnZW4tMTI2L3Rv
cGNrZ2VuLTg5L3RvcGNrZ2VuLTk0CltNVVgzXSBEVDogNSwgUmF0ZTogMjYwMDAwMDAgSHos
IFBhcmVudHM6ICpleHQtMiovdG9wY2tnZW4tMTI2L3RvcGNrZ2VuLTg5L3RvcGNrZ2VuLTk0
L3RvcGNrZ2VuLTkzCltNVVg0XSBEVDogNiwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6
IGV4dC0yLyp0b3Bja2dlbi0xMjYqL3RvcGNrZ2VuLTEyNS90b3Bja2dlbi0xMjQKW01VWDVd
IERUOiA3LCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvZXh0LTAvKnRvcGNr
Z2VuLTEyNiovdG9wY2tnZW4tMTI1L3RvcGNrZ2VuLTEyNApbTVVYNl0gRFQ6IDgsIFJhdGU6
IDI2MDAwMDAwIEh6LCBQYXJlbnRzOiAqZXh0LTIqL3RvcGNrZ2VuLTEyNgpbTVVYN10gRFQ6
IDksIFJhdGU6IDc0Mjg1NzE0IEh6LCBQYXJlbnRzOiBleHQtMi90b3Bja2dlbi0xMjQvKnRv
cGNrZ2VuLTEyMiovdG9wY2tnZW4tOTUKW01VWDhdIERUOiAxMCwgUmF0ZTogNzQyODU3MTQg
SHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEyNC8qdG9wY2tnZW4tMTIyKi90b3Bja2dl
bi05NQpbTVVYOV0gRFQ6IDExLCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIv
KnRvcGNrZ2VuLTEyNiovdG9wY2tnZW4tMTI1L3RvcGNrZ2VuLTEyNApbTVVYMTBdIERUOiAx
MiwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6ICpleHQtMiovdG9wY2tnZW4tMTI2CltN
VVgxMV0gRFQ6IDEzLCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50czogKmV4dC0yKi9leHQt
MC90b3Bja2dlbi0xMjYvdG9wY2tnZW4tMTIzL3RvcGNrZ2VuLTg2CltNVVgxMl0gRFQ6IDE0
LCBSYXRlOiAxNTYwMDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEyNi90b3Bj
a2dlbi05NS90b3Bja2dlbi0xMjAvKnRvcGNrZ2VuLTk0KgpbTVVYMTNdIERUOiAxNSwgUmF0
ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6ICpleHQtMiovdG9wY2tnZW4tMTI2CltNVVgxNF0g
RFQ6IDE2LCBSYXRlOiAzNjQwMDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEy
Ni90b3Bja2dlbi04OC90b3Bja2dlbi0xMTgvKnRvcGNrZ2VuLTkxKgpbTVVYMTVdIERUOiAx
NywgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6IGV4dC0yLyp0b3Bja2dlbi0xMjYqCltN
VVgxNl0gRFQ6IDE4LCBSYXRlOiAyNDAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tn
ZW4tMTE0L3RvcGNrZ2VuLTExMy9leHQtMS90b3Bja2dlbi0xMjgvdG9wY2tnZW4tMTI3L3Rv
cGNrZ2VuLTExNS8qdG9wY2tnZW4tMTEyKi90b3Bja2dlbi0xMDkvZXh0LTUvdG9wY2tnZW4t
MTI2L2RlZmF1bHQtNDI5NDk2NzI5NS90b3Bja2dlbi0xMDgKW01VWDE3XSBEVDogMTksIFJh
dGU6IDI0MDAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi90b3Bja2dlbi0xMTQvdG9wY2tnZW4t
MTEzL2V4dC0xL3RvcGNrZ2VuLTEyOC90b3Bja2dlbi0xMjcvdG9wY2tnZW4tMTE1Lyp0b3Bj
a2dlbi0xMTIqL3RvcGNrZ2VuLTEwOS9leHQtNS90b3Bja2dlbi0xMjYvZGVmYXVsdC00Mjk0
OTY3Mjk1L3RvcGNrZ2VuLTEwOApbTVVYMThdIERUOiAyMCwgUmF0ZTogMjQwMDAwMDAgSHos
IFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTExNC90b3Bja2dlbi0xMTMvZXh0LTEvdG9wY2tn
ZW4tMTI4L3RvcGNrZ2VuLTEyNy90b3Bja2dlbi0xMTUvKnRvcGNrZ2VuLTExMiovdG9wY2tn
ZW4tMTA5L3RvcGNrZ2VuLTEyNi9kZWZhdWx0LTQyOTQ5NjcyOTUvdG9wY2tnZW4tMTA4CltN
VVgxOV0gRFQ6IDIxLCBSYXRlOiAyNDAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tn
ZW4tMTE0L3RvcGNrZ2VuLTExMy9leHQtMS90b3Bja2dlbi0xMjgvdG9wY2tnZW4tMTI3L3Rv
cGNrZ2VuLTExNS8qdG9wY2tnZW4tMTEyKi90b3Bja2dlbi0xMDkvdG9wY2tnZW4tMTI2L2Rl
ZmF1bHQtNDI5NDk2NzI5NS90b3Bja2dlbi0xMDgKW01VWDIwXSBEVDogMjIsIFJhdGU6IDI0
MDAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi90b3Bja2dlbi0xMTQvdG9wY2tnZW4tMTEzL2V4
dC0xL3RvcGNrZ2VuLTEyOC90b3Bja2dlbi0xMjcvdG9wY2tnZW4tMTE1Lyp0b3Bja2dlbi0x
MTIqL3RvcGNrZ2VuLTEwOS90b3Bja2dlbi0xMjYvZGVmYXVsdC00Mjk0OTY3Mjk1L3RvcGNr
Z2VuLTEwOApbTVVYMjFdIERUOiAyMywgUmF0ZTogMjQwMDAwMDAgSHosIFBhcmVudHM6IGV4
dC0yL3RvcGNrZ2VuLTExNC90b3Bja2dlbi0xMTMvZXh0LTEvdG9wY2tnZW4tMTI4L3RvcGNr
Z2VuLTEyNy90b3Bja2dlbi0xMTUvKnRvcGNrZ2VuLTExMiovdG9wY2tnZW4tMTA5L3RvcGNr
Z2VuLTEyNi9kZWZhdWx0LTQyOTQ5NjcyOTUvdG9wY2tnZW4tMTA4CltNVVgyMl0gRFQ6IDI0
LCBSYXRlOiAyNDAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4tMTE0L3RvcGNr
Z2VuLTExMy9leHQtMS90b3Bja2dlbi0xMjgvdG9wY2tnZW4tMTI3L3RvcGNrZ2VuLTExNS8q
dG9wY2tnZW4tMTEyKi90b3Bja2dlbi0xMDkvdG9wY2tnZW4tMTI2L2RlZmF1bHQtNDI5NDk2
NzI5NS90b3Bja2dlbi0xMDgKW01VWDIzXSBEVDogMjUsIFJhdGU6IDI0MDAwMDAwIEh6LCBQ
YXJlbnRzOiBleHQtMi90b3Bja2dlbi0xMTQvdG9wY2tnZW4tMTEzL2V4dC0xL3RvcGNrZ2Vu
LTEyOC90b3Bja2dlbi0xMjcvdG9wY2tnZW4tMTE1Lyp0b3Bja2dlbi0xMTIqL3RvcGNrZ2Vu
LTEwOS90b3Bja2dlbi0xMjYvZGVmYXVsdC00Mjk0OTY3Mjk1L3RvcGNrZ2VuLTEwOApbTVVY
MjRdIERUOiAyNiwgUmF0ZTogMjYwMDAwMDAgSHosIFBhcmVudHM6ICpleHQtMiovdG9wY2tn
ZW4tMTI2CltNVVgyNV0gRFQ6IDI3LCBSYXRlOiAyNjAwMDAwMDAgSHosIFBhcmVudHM6IGV4
dC0yLyp0b3Bja2dlbi0xMTgqL3RvcGNrZ2VuLTg0CltNVVgyNl0gRFQ6IDI4LCBSYXRlOiAy
NjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvKnRvcGNrZ2VuLTEyNioKW01VWDI3XSBEVDog
MjksIFJhdGU6IDI2MDAwMDAwIEh6LCBQYXJlbnRzOiAqZXh0LTIqL3RvcGNrZ2VuLTEyNgpb
TVVYMjhdIERUOiAzMCwgUmF0ZTogMTU2MDAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi8qdG9w
Y2tnZW4tOTQqCltNVVgyOV0gRFQ6IDMxLCBSYXRlOiAzMTIwMDAwMDAgSHosIFBhcmVudHM6
IGV4dC0yL3RvcGNrZ2VuLTExOC90b3Bja2dlbi05NC8qdG9wY2tnZW4tOTMqCltNVVgzMF0g
RFQ6IDMyLCBSYXRlOiA3ODAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvKnRvcGNrZ2VuLTk1
KgpbTVVYMzFdIERUOiAzMywgUmF0ZTogNzI4MDAwMDAwIEh6LCBQYXJlbnRzOiBleHQtMi90
b3Bja2dlbi0xMjAvKnRvcGNrZ2VuLTgyKgpbTVVYMzJdIERUOiAzNCwgUmF0ZTogMjQyNjY2
NjY2IEh6LCBQYXJlbnRzOiBleHQtMi8qdG9wY2tnZW4tOTcqCltNVVgzM10gRFQ6IDM1LCBS
YXRlOiAyNDI2NjY2NjYgSHosIFBhcmVudHM6IGV4dC0yLyp0b3Bja2dlbi05NyoKW01VWDM0
XSBEVDogMzYsIFJhdGU6IDI0MjY2NjY2NiBIeiwgUGFyZW50czogZXh0LTIvdG9wY2tnZW4t
MTI2Lyp0b3Bja2dlbi05NyoKW01VWDM1XSBEVDogMzcsIFJhdGU6IDI2MDAwMDAwIEh6LCBQ
YXJlbnRzOiBleHQtMi9kZWZhdWx0LTQyOTQ5NjcyOTUvZGVmYXVsdC00Mjk0OTY3Mjk1CltN
VVgzNl0gRFQ6IDM4LCBSYXRlOiAyNjAwMDAwMCBIeiwgUGFyZW50czogZXh0LTIvZGVmYXVs
dC00Mjk0OTY3Mjk1L2RlZmF1bHQtNDI5NDk2NzI5NQpbTVVYMzddIERUOiAzOSwgUmF0ZTog
MjYwMDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL2RlZmF1bHQtNDI5NDk2NzI5NS9kZWZhdWx0
LTQyOTQ5NjcyOTUKW01VWDM4XSBEVDogNDAsIFJhdGU6IDI2MDAwMDAwIEh6LCBQYXJlbnRz
OiBleHQtMi90b3Bja2dlbi05NS90b3Bja2dlbi04NQpbTVVYMzldIERUOiA0MSwgUmF0ZTog
MjYwMDAwMDAgSHosIFBhcmVudHM6ICpleHQtMiovdG9wY2tnZW4tMTI2CltNVVg0MF0gRFQ6
IDQyLCBSYXRlOiA0MzY4MDAwMDAgSHosIFBhcmVudHM6IGV4dC0yL3RvcGNrZ2VuLTEyNi90
b3Bja2dlbi04NS90b3Bja2dlbi04NC90b3Bja2dlbi05My90b3Bja2dlbi05MS8qdG9wY2tn
ZW4tODcqCltNVVg0MV0gRFQ6IDQzLCBSYXRlOiA0MzY4MDAwMDAgSHosIFBhcmVudHM6IGV4
dC0yL3RvcGNrZ2VuLTEyNi90b3Bja2dlbi04NS90b3Bja2dlbi04NC90b3Bja2dlbi05My90
b3Bja2dlbi05MS8qdG9wY2tnZW4tODcqCgo=

--------------0b0Exwczc6PiMEMJzsDEu5uC--
