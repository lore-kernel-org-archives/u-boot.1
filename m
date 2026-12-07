Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00924606A698
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hWjiS7fF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCY87CgR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B56D7406F5;
	Mon,  7 Dec 2026 16:11:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FLSlrf8Rs4UZ; Mon,  7 Dec 2026 16:11:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B841540692
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796659913;
	b=Bd732txmp5HUA/lmzJqwtGWS8akq5SmeJY3DEqsrPmpkk8bkjqbMx/yahYTLVlszTU62
	 BwlWm69TXOTKhN4mphWjVSWNQCOKBlEfcyvWyYcshFpO07EVEpCaSHUkO20K0ZFWPIkpm
	 0jz88q0/dxQ7mAgIob4P33C53zLASE41rthXtUF1ce8uRDcIem8Ko/+kvqpWsySHXo/hL
	 6+auvk9WIxzOtiKzeza3n2m13w5AVYcBXBLoKGCWrsWRIRi0peukNKsKPQs1jer/Rwjpo
	 VFGBjMzb+UmTw8OaSQWy5BTQAepmQ/L0dMlWDMbO8gZvHnPbtPABH7LlpMh1h2IAyRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=y+sq8rGiKCzUyjiyNHhDtB5dwJ35jrRpOyYd+zhG1Ug=;
	b=gx9k1Q9Uf4w1dzd/SASVQUZ0EkyOu5jyg46pp95012HkE98+wO8gCxjWRUtrhdE+rhq9
	 RvmSCeA57EOEDtw7UYA/M8CEAbq4kTKDkK1F57NUlwtA8dCzcvzBvoNC0t85QrL9xG0xA
	 Q+/f6UVB6RvbiekyLvBKkEID5Ws3sBFyrNkbNnwdhrJKBSSCsyd+G1vCh1jDHLlz1tthV
	 81DCZS9wl1fFuvBCkpETFKM4mPJAcd94htKQWuA0i0AYov248r4F+rXd/8sxmC4ZRUfx8
	 sL9kDxNl/zk4PXzYNDjpqbfrxP60rOo+Vz1c+aoJqW9arEk50NxYGgNW5gQwMHOFrhQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796659913;
	bh=y+sq8rGiKCzUyjiyNHhDtB5dwJ35jrRpOyYd+zhG1Ug=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hWjiS7fFrtWdoFJu2FNrDOTFpwtwqSneOXJn04N/dUsr0QTExZTWNd//pQWCXiOvR
	 Z+rRMbiaBg7nVGXmPohOC1/7MUCqbsJJ/RQShdODlf9Y78gvzfNk1QUkQfkPu/O/Ii
	 hEisZk9CKpEdPwgORgjenDyXPYb3K2wOGqkwrOSl6xSvXDZeQxXQ4N8GP4TGGWB/3L
	 X+isHd0nIXTqoHsBKcK5vGdTOwMhT2c1CY8BOxle6QI6o5xHfVh2HtzJCgggybOOQa
	 XrGpoXmA6m2EhtRrT3qf2Tml5v/dPZw3h9dshNllWJwoJyW8qmRJPb9PK6DE4WEWE2
	 oLdHBToks/1UQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B841540692;
	Mon,  7 Dec 2026 16:11:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DAB62FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:11:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F7864016B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:11:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rifAVBcJb9wn for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 49E5540085
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DCY87CgR
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 49E5540085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:11:50 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c521de65d01so553615166b.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796659909; x=1797264709;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=y+sq8rGiKCzUyjiyNHhDtB5dwJ35jrRpOyYd+zhG1Ug=;
 b=DCY87CgRaxJIFC9XaS6YFGUOtpNgVhS02LzKjhneDNxVNL9oLnYSaKimxmSSEeocBS
 gnorNj+Ashpx2ugCEk+vUkoMiRZgGNMJsCYFU5UDgCkkBAi4b7FxXoeUT8U9dk7MiSly
 BVzmLMpRkmOEqYRqEIkxvcM/2UDTGT7bB0FaGzxqGXeSL3V1Dbj/bRJgP2zDif3TdS4H
 IDbbeADhhTrdppBqx9sfRKXMw4GXUrloFvV3SZRe9YZgeYckM/73bTo7he3iAkmTkjN/
 5GQbLR412O4lnUNp1e2mSW6aVhRiGk1BQb1ESrH51BX9dKRdUIKg82ks1T/dNvwZzS++
 1hIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659909; x=1797264709;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=y+sq8rGiKCzUyjiyNHhDtB5dwJ35jrRpOyYd+zhG1Ug=;
 b=x0qzt5v7QNRjJSWtl4aU8vH2aDAucg5iKqT9gkgRZHOoIhsiA8Apsczq0YRzWtHExP
 4OapT4VK5FDVVNq1ppG3VcEQ/c5J7EDfJ1wqgl4YDOJkOvNCweXpv2Z79sMylOlr5MnA
 Bj+fbl0gERkww/0eTfZfmre9H3bg0XYGERm+gg0qADe2xArELfVNZl8AgD31qyyQORFk
 iL3g2/rhJIu5n0Asuf5a0NsUJORKuMnxqIpLu4MN7a3Ku7mLYDJ7T7qOhy2EhJGIT7v6
 W+tgCI511UNemjUagKEGiZky/UXinK8w3/QBfMD6XGn6pwMG/X9o1lfKGeHaavuS0Eb2
 92Ig==
X-Forwarded-Encrypted: i=1;
 AL+hErGJylnDE+VU1I5ph8qDdxIZo3kcOwzTF7pxE3I6m8/CoE1KkIMzEskiulWBEDb1cv4kvRjD6to=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uErj/Ze+Kcn/83He6BpR97T++lpo6rJ8x+akVMbU9Wzzq1RYtLe
 OUT2Moa6YWwcrvoWfNL/V0ZiSqmLnkXwf0L6UQUC55xfi+uQJykcCe4cyhYt4OENrDl/86fN+9/
 99cYcCvEgzkjMmFT1KMRojCNk3rfayJ0=
X-Gm-Gg: AZFdTZdFFnAkpr/16z2QTa8Ftsgt9vRSCGL8HJIa6gyXnClEtZWpLz+OTLtZ35phXac
 K1/Jgqc1Pnt/4IT+xiAy4T5AFlYRxdo3cGFeQ2NlrVAj2kQ4FP+mgV3Xvu2rknrDo3AR/zUSBKM
 oDWn+nH67Zw+C7yxE5TvQQ6wXxDr906kjSOMe0j9t5kpXQOs0GWQ90WyXimbcF/tfMHG3ZxWJ8z
 FqwbgMPcOwCnMMCAODeUBwNAa7JGoa6lZu+ekjtIMciwUdB9lObYX/A4oiaznfL9TRflEdnfT1u
 QttjSNtHbGR/ASTQoCzDI4pgSp4F6MSINPd9zUUwgmORaDXNhwR4OPN53KonwRpY3t8oF7X1G3z
 hkSENN+8bEy5Ii7KuaDYyRg9YKzjROLRMSHWv
X-Received: by 2002:a17:907:3fa6:b0:c54:b32f:4710 with SMTP id
 a640c23a62f3a-c54b32f49afmr449956666b.29.1796659908778; Mon, 07 Dec 2026
 08:11:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-rk3568-sdmmc-clk-v3-0-8dc993f6078f@iav.lv>
 <20261203-rk3568-sdmmc-clk-v3-2-8dc993f6078f@iav.lv>
 <CAC928HZ7-0c3TLw+X=U2MY2SZFNpVnnWq+8qM0jA9G2fVmFuMQ@mail.gmail.com>
In-Reply-To: <CAC928HZ7-0c3TLw+X=U2MY2SZFNpVnnWq+8qM0jA9G2fVmFuMQ@mail.gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Mon, 7 Dec 2026 17:11:37 +0100
X-Gm-Features: Aa3M54o7wuBBU1sZk5eoeDvfn36VMQxjq8Pn4gf_eLXxgAMi03UQ-QY2fCsq5jA
Message-ID: <CAC928Hbe3ne6JyyUGPKpNxS-CE2Oeo8aOcOgvcX4SG+upFFDMg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rockchip: Move the dw_mmc clock doubling into the
 mmc driver
To: iav@iav.lv, Quentin Schulz <u-boot@0leil.net>,
 Jonas Karlman <jonas@kwiboo.se>
Cc: Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Lukasz Majewski <lukma@nabladev.com>, 
 Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>, 
 Elaine Zhang <zhangqing@rock-chips.com>, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Il giorno lun 7 dic 2026 alle ore 16:54 Massimo Pegorer ha scritto:
> Hi,
>
> Il giorno gio 3 dic 2026 alle ore 23:59 Igor Velkov ha scritto:
> >
> > From: Igor Velkov <iav@iav.lv>
> >
> > The CLKGEN unit of the Rockchip dw_mmc controllers divides the input
> > clock cclkin by 2 to make the CIU clock, which the card clock comes
> > from. Thirteen clock drivers make up for it by setting twice the
> > requested rate. Those of RK3506, RK3528, RK3568, RK3576 and RK3588 do
> > not, so there the card runs at half the requested clock: 25 MHz instead
> > of 50 MHz in high speed mode.
> >
> > Request twice the card clock in rockchip_dw_mmc, as the Linux driver
> > does, and let the clock drivers set and report the rate of cclkin
> > itself. The thirteen drivers write the same CRU values as before.
> >
> > Linux does not double for rockchip,rk2928-dw-mshc, which RK3066 and
> > RK3188 use. Their clock drivers did, so keep doubling for them.
>
> Looking at the code, I have some doubts about this point. I do not know
> how Linux initializes the clocks for "rockchip,rk2928-dw-mshc" compatible,
> but for sure it does not use any code in dw_mmc-rockchip.c relying on
> RK3288_CLKGEN_DIV for this specific compatible.
>
> In U-Boot, instead, all the compatibles in rockchip_dw_mmc.c seem
> managed in the same way: the rockchip_dwmmc_probe(), as the driver's
> .probe, calls dwmci_probe() -> dwmci_init() -> dwmci_setup_bus() ->
> rockchip_dwmmc_get_mmc_clk() (as host->get_mmc_clk). Therefore, I am
> worried that doubling the frequency in rockchip_dwmmc_get_mmc_clk()
> and again in RK3066 and RK3188 clock drivers would cause MMC/SD/SDIO
> clocks not to be set properly for the boards equipped with these SoCs.
>
> Unfortunately, I have no board to test on.

Please, ignore my comment. I had misunderstood yours and did not notice
you had aligned the RK3066 and RK3188 clock drivers too. Thanks.

Regards,
Massimo
