Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF2D606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xqRoFLxD;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sR/A678k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E31AD405FB;
	Mon, 30 Nov 2026 16:54:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xWV6slg1AdTQ; Mon, 30 Nov 2026 16:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F3E6640649
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796057670;
	b=GoJbGI2ZCo7Qh5GJsJwrRi5TvgNatRPTp/vPPTNzApKyZLYm93a4Q7ULZzfo1VxxOlQm
	 YK1uT7NKIfBDAt2KRXpy+FVch1BcaqDgLqylJnVHMRXK8QgerH1O5WjuGv2Z4y5m5EPRa
	 h7EUIzbQKgNk8YiwE+aFBdyTlXjOgvQAaToF1k/OLaQZTmgM+/UTbB08g2cfmIXaoH3vt
	 ocbv1J7jPdx1xZ1tK/7GlO90O0hk87jvcNBOJf6KO1r1t/I4VGAwM6F3KjcsU4DxlBcyz
	 3W+8Yg6BtYbQM7yYyOAuyNX2OcqCb38X5RT1zlfvqO27mn4TgSwYAsTTbTSl/4dvloA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796057670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rUHG5+NkZZzDCgKwAAsmjEDCkU6SLRmkoh6iZ5VP5y8=;
	b=fzr7vY2Ba+FKEt7ez24yvBYI80sEYD/ALcSxw3AD0ZUVGShHfc2IVYloBsDA/nCuD+c2
	 zA72rlMtl2X/7bY3Rd3g1GNE3ecSPQKHdEcbQwYyDYDBwu+GIEg65jtgiXQFzG0oMIV6Y
	 T0zDjPKtzheu+WzzTkF0qC5l0ulr67x5z3V4epBK/71NiXR9e+nsQf2bVMP/3+vYzT12Q
	 ct8jovU5c7zRsxGWanb347YB4UkwasqiENTXtbWQW0/XL9bg6oCdVTtSvC4Y+7QVa+kpu
	 XLCxTBuhIPTN9fyatisfKbH9xB3sZDDZ7FJvUdTexGcJVwBXQvlNIZ37nmXFp2vLGGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796057670;
	bh=rUHG5+NkZZzDCgKwAAsmjEDCkU6SLRmkoh6iZ5VP5y8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xqRoFLxD0BreTXMKRbwxgUC+eFD05DUTbEGRfEZGW371m2GAV0Pr4lFZfXy6Tjoiq
	 ODbMd/L1K/lAJINeVp82f3ZP50g63x7rmgLwo2SB+XtJ+LHQYM7185FFtVj78ZoG3m
	 jWEp8ddOLOsI/zWKEjXVld3g94e7zdgBbqoYphNz1FGkJrzEFFqM5UrelruLj28lp5
	 GSATm5tBuuaVhGIdf6j0hJjLz/2gqwOI92t58xoUPf199KdhzQSlONrp2ubaPKum2t
	 xZFanlDSL3ykF4BgVQxGqVIBm+FuaIr91gAaQMHrtbQtWcWpc/TSOSTIG/EHA1Wou/
	 RYQnbgbk8qvqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3E6640649;
	Mon, 30 Nov 2026 16:54:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 75D45D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:54:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5BED340284
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:54:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JDXdGWzxHllO for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:54:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 313F54016D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12d; helo=mail-yx1-xb12d.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=sR/A678k
Received: from mail-yx1-xb12d.google.com (mail-yx1-xb12d.google.com
 [IPv6:2607:f8b0:4864:20::b12d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 313F54016D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:54:26 +0000 (UTC)
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso12006846d50.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796057666; x=1796662466;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rUHG5+NkZZzDCgKwAAsmjEDCkU6SLRmkoh6iZ5VP5y8=;
 b=sR/A678kVsraP2LP3+yOiaIM/erdqtbIWW1wzxx8WvpAjpc7trHi07jQijyLFMYhtI
 YrjtMqoY7gCDmpFLARAy47GL+d1Tcq/oOYJ8j9YEGty+1CTVhHmb5eSz3Oh6A8hbelI/
 ms1Z2q+Iun6SQayNB7/3zHhniY9fmAeV2yjDoanSq/oY2SK0h9M3aU8TVATJjCtCamYU
 BihhETy9BvJd5oPnQguAAwNB/0Uf3wvy0Qn7jEGmcs/W4SQrTf2JyEh/dcBdmgt+DUhN
 Tgu/8U5pt93/ygVS0gKSQRQ0WIjZPrHRFRf7b2ft48+96q3HHccry7dIcozsHTgUiDpy
 mu/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057666; x=1796662466;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rUHG5+NkZZzDCgKwAAsmjEDCkU6SLRmkoh6iZ5VP5y8=;
 b=s98Qcz34ktXOfBbkzsvG2hx3TnVKH8GOKNnxfE7HBA/4m2nu2DTTtYJ4pt20kf1mLF
 WLise+djzqJhIVLpkNyFDJRZmR6PVn5J7bQhSGBYm8GHfXQLzuqpIVPkMRbFagQr9wsv
 eSEQhKSG7zQ9UvSNQ/ZaItUMeWIS84E62JJ1tcaob5dwpOiOnRbR+bTthvoP96ttwsfp
 A5r4rS14t5sNuWKfuolrCQOmMZC6JPmG/xIJujhWLxxP8KATQ+97yz3AEeU+DlZsY2xv
 zWxo7b5TE45I09shttZisPbi/+W8anJ9pBPX2IqkMFXYC2bWCKEchKBFw8KZWv9NF8Nj
 q45Q==
X-Gm-Message-State: APuU4Z9BbU7QcdkJdiOGcZcE2cC3rLh9H30tQkMbGpSIhO9EDiDH1vMZ
 XJEndkbpRO3MSzV+6zKRGXdGVFYgP5sWdLyGqBlOrjIaXdwvWB3am0P6kNs3n9JUWPI6cey7BX4
 XO6ZLf3BqunDy/nTP1oODBRakL4NtGmpUFEnCKaGGtA==
X-Gm-Gg: AZFdTZdpt5tjKeXF23GC/uYT4ptm+25fF2pNIPuToOq59BLp/t/zSb68VNXxOxvSWRC
 8HrjHe7cntSI+niW/1HakiKdUMCvTSVcfiw02mcSII7WFmF6dON3Gznk5U/uBK01eFbrpI4J+ax
 P0qvlG4ju5rEfZmksWXFtBopYu4ocmM/JyMZ93jSpZDPlnGIY20VJXWAtafRCRTBGD4dGC4Q4wC
 8kiQIXHSE/0A2eCYvfsZQ1srZ0WtjoxCaT29ex8BD14eo2OKkcNCTl4ItoKPHtfIgaA+ixrKhNG
 QuNlGKPZ/fbppJ3pexedr8Po05VBbJxlI5c4roDely2kbl3iVWxR1vTFX4e7ht8Y/bKXTHMZVpS
 l0vwJ6mPUr0wAaHT3frHl/OE4unevNP/Lf7/HSTjZHC85oSMMzhvMF4gQyb+eGZHYCU4Mzb4X+k
 gul5LwMKo6xlEeag5VfqIUpkw0gdvFkdTjsWi0If10n+/DMVzBc+c80qSeB3fN8tD9xRdm/wdtX
 Yr5n+w4xWzpToyVkMfNEGUo8tEf7vYRysQtirk3MfRMdY31uVJOLjmUENRNuJryQmLeAYb6RISq
 IiaPd0JjzVYjftcHIkQ9PsgIDFVtqheQdUDhYpvAZUGJfdlptduDlKyD2w7evh/fF0cYWfLH2On
 yc5h6uHRBaNQtxBBvbC2pQmwrUayBEaBLljHyE9jPYfB2ceJsnpFdg/7YE/QEncb1KT1NGcg87C
 QXlg4j9jNLRTtI7OcV9VYWz60FBVa0kVhO/BgU9zKeq+8RTaQpgnCozPZZUPCVk8/M5aLC
X-Received: by 2002:a05:690e:4850:b0:679:8c43:a13d with SMTP id
 956f58d0204a3-67df42c4112mr9320282d50.4.1796057665598; Mon, 30 Nov 2026
 08:54:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CALK-3m+C2d93zkDZmv6cMKKRmtusmFv5rS_E4x-=RJB1u7XrXg@mail.gmail.com>
 <CAC_iWjJov1Xtntiazygt6OcQ3nnzamDgMpKG4b70=7UmKKZgWQ@mail.gmail.com>
 <CALK-3mJzyvT1Mk0Wc2wCfQ4-74Byipssoo73609BKEvP0m7B1w@mail.gmail.com>
In-Reply-To: <CALK-3mJzyvT1Mk0Wc2wCfQ4-74Byipssoo73609BKEvP0m7B1w@mail.gmail.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Mon, 30 Nov 2026 18:53:49 +0200
X-Gm-Features: Aa3M54q7Iz10fbbvaXEkVDmIbPRR0uTZi7M72EaFuE6d1ZpLtnUqcew3aChR0CM
Message-ID: <CAC_iWj+wLOzB-BXv+FDptX81nkRyJq9zhrhvKQTZhorwF+yOiQ@mail.gmail.com>
Subject: Re: EFI runtime services fail in Qualcomm SM6125 SoC
To: Biswapriyo Nath <nathbappai@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 sumit.garg@kernel.org, xypron.glpk@gmx.de, trini@konsulko.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So the kernel faults when trying to access 0x13fda50a0. That address
exists in the u-boot memory map marked as 'RT' but lost its executable
flag by the time the kernel prints it (marked as
0x00013fc00000-0x00013fffffff WB and reserved). Is there any board
specific code changing the memory permissions?


On Mon, 30 Nov 2026 at 18:16, Biswapriyo Nath <nathbappai@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 9:34=E2=80=AFPM Ilias Apalodimas
> <ilias.apalodimas@linaro.org> wrote:
> >
> > Hi Biswapriyo,
> >
> > Can you include the output of the kernel boot with efi=3Ddebug as well?
> > It will print a map of the services that ended up on the kernel.
>
> Here is the memory map with efi=3Ddebug.
>
> [    0.000000] efi: Getting UEFI parameters from /chosen in DT:
> [    0.000000] efi:   System Table         : 0x000000013fda5000
> [    0.000000] efi:   MemMap Address       : 0x000000013e442068
> [    0.000000] efi:   MemMap Size          : 0x00000000000008e8
> [    0.000000] efi:   MemMap Desc. Size    : 0x0000000000000028
> [    0.000000] efi:   MemMap Desc. Version : 0x0000000000000001
> [    0.000000] efi: EFI v2.11 by Das U-Boot
> [    0.000000] efi: ESRT=3D0x13e49a040 RTPROP=3D0x13e49c040 SMBIOS
> 3.0=3D0x13f5cf000 RNG=3D0x13e443040 INITRD=3D0x13e444040
> MEMRESERVE=3D0x13e450040
> [    0.000000] random: crng init done
> [    0.000000] efi: Processing EFI memory map:
> [    0.000000] efi:   0x000040000000-0x0000456fffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000045700000-0x000045cfffff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000045d00000-0x000045dfffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000045e00000-0x000045f3ffff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000045f40000-0x000045ffefff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000045fff000-0x000057516fff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000057517000-0x00005bffffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00005c000000-0x00005c9a3fff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00005c9a4000-0x00005cefffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00005cf00000-0x00005cffffff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00005d000000-0x00005e3fffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00005e400000-0x0000615fffff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000061600000-0x0000619fffff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000061a00000-0x00007dcfffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000080000000-0x0000b28affff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x0000b28b0000-0x0000b45dffff [Loader Code |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x0000b45e0000-0x0000f2ffffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x0000f3000000-0x0000f3bfffff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x0000f3c00000-0x0000f4100fff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x0000f4101000-0x0000f4300fff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x0000f4301000-0x00011f8dffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00011f8e0000-0x0001204fffff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000120500000-0x000120505fff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000120506000-0x00012111bfff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00012111c000-0x000121c8dfff [Loader Code |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000121c8e000-0x0001225fffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000122600000-0x0001227fffff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000122800000-0x000122800fff [Runtime Data|RUN|
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000122801000-0x0001229fffff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x000122a00000-0x00013e3fffff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e400000-0x00013e441fff [Conventional|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e442000-0x00013e443fff [ACPI Reclaim|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e444000-0x00013e444fff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e445000-0x00013e445fff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e446000-0x00013e446fff [ACPI Reclaim|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e447000-0x00013e448fff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e449000-0x00013e449fff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e44a000-0x00013e44bfff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e44c000-0x00013e44ffff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e450000-0x00013e450fff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e451000-0x00013e451fff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e452000-0x00013e45bfff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e45c000-0x00013e45cfff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e45d000-0x00013e45dfff [Loader Data |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e45e000-0x00013e461fff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e462000-0x00013e486fff [Loader Code |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e487000-0x00013e489fff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e48a000-0x00013e496fff [ACPI Reclaim|   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e497000-0x00013e49bfff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e49c000-0x00013e49cfff [Runtime Data|RUN|
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e49d000-0x00013e49ffff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e4a0000-0x00013e4c1fff [Runtime Data|RUN|
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e4c2000-0x00013e57afff [Boot Data   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013e57b000-0x00013f5cefff [Boot Code   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013f5cf000-0x00013f5cffff [Runtime Data|RUN|
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013f5d0000-0x00013fbfffff [Boot Code   |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] efi:   0x00013fc00000-0x00013fffffff [Reserved    |   |
>  |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
> [    0.000000] esrt: Reserving ESRT space from 0x000000013e49a040 to
> 0x000000013e49a078.
