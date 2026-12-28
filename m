Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DAF606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 09:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SmUz4zi/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=On4VZ1tt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2B8B80B2E;
	Mon, 28 Dec 2026 09:35:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JDi2A_pUnHa2; Mon, 28 Dec 2026 09:35:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F120380B08
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450518;
	b=WxtxqLfQkJ+Nrb9n1Sc1h+rJ2ozsuJOBbs92Z6WHTdl95s4iPk/ObIvDM3jlzuc/SMN5
	 kAElpmbyCF12sETZ6fjhh40R5nx4r+X+m65sDyivB5a1k4QY3tcHr/NokAVpcfN5XS7h/
	 j86kGagcc/ISxb/i5qIS0CjeA8ntwadbr7vgQruEBQwpUbThYITt8p9LKf6DHpEz28B9o
	 vW6U6M600Ydr5oLxzBl2MPPbmSQlmQgLpxiZ3WYLE2w/DvhPW2gNqdCSERqLGsHyrrJh1
	 Tc475fiGnX7fWGWji1szCD5YMTOGZpllDBwNwQ6rOEApUz93MdU194vwkOYVz+Nu4jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450518;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=57dj+ywBfTUVF3lvSXNcwVXwWie3tzHcUsPI1IcqV/M=;
	b=qASuTmW9APj3vczitF1Ni0ftr/vS1J3l+Phe/UFYkoepyWqDQQlDfF23Rj5j4dQSVRp5
	 q+dxo8tWmCev5MD99Y3hwKzA9AW1cpTKc0MyNqPyQL70X49bbTuwWAC0FhLWHLvwUW2M5
	 n48KkxOkfoMgW6UJGQJFlUJQkswnj/GGXVL3lgNAJNCUvDOBts+RfhLfNnCWyKiOxT8qm
	 DLU8qzE88NSkguo0IHi4BygY2d2DjlKsGdvsGQAmneX+6P3jxdhr1sj11JR38Cq987wM/
	 qrgBEXn4IUmcOoqb9e0lUHMSaQOlYX56gFkD0JxjmtBS9yLL2EBNpOmTPpNHMgmSiMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798450518;
	bh=57dj+ywBfTUVF3lvSXNcwVXwWie3tzHcUsPI1IcqV/M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SmUz4zi//Q/WB3heb9R3YNMcJO+2q9g0aUTt44uuV8eT07fIBIjWudNbFk3RnUww+
	 gOfHLOosl+Ia89Gj7RW1BN3mMGKVRV/WCtGXu8pJ3pkf876Vrjn9AZANDpS+nJcI8T
	 5Nvy+gCOlPIwDA5AZkWd5i4e6bWDgGeYDRgkSZbrzKMBQCPcZ6GH0mws9dG6W1DT10
	 vuu3bmPrArBCT09FUmSjNyVzXX2R8T+hYQ6YlIflXJb5JTaB8Xjswav3uOxgUG3ykp
	 jtbsKfGk/SE3uwmR0QlrTFiQO7XDs/F4WwMX8lgO3hdEV0AnTjLbDttH5O2E4uA1SA
	 t9LrwC7Va566w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F120380B08;
	Mon, 28 Dec 2026 09:35:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 38DD72A8
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:35:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2A789405C8
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rJEN0z898ijx for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 09:35:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 22797405C0
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=On4VZ1tt
Received: from mail-dy1-x132d.google.com (mail-dy1-x132d.google.com
 [IPv6:2607:f8b0:4864:20::132d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 22797405C0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:35:14 +0000 (UTC)
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-33fb4680717so9127910eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 01:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798450514; x=1799055314;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=57dj+ywBfTUVF3lvSXNcwVXwWie3tzHcUsPI1IcqV/M=;
 b=On4VZ1ttmPD5G9zOLum7ZBS0k9t5hvh1BdvDRl8JNvHC/M4pceUIncbBUn3BZqFAA8
 eUi+87j3m5XZ3SYblnl1GWu6SLgV49ruIZRLpBVsxyPI3iQ0sdF/piQ8Qc3gDvpBc22u
 NftfZrr6uVHx7BA7fh67fLsH4S4eU8hNSI5lYQK4q15XF5kYVm8jfbn8TRj+QOHRda85
 ILb0PicYA2ivyP8l3WFaCxaPBCZL8QOneHyI2g6TiL78xOouiHTBXlWEYjdACwnCVwsV
 JZD12d2oVU89bkohPmhhKQhK07uHZ7YjaHgP7c0Nme4vk6dAXWx+X9CKv1p6lOZoEeLH
 1CAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798450514; x=1799055314;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=57dj+ywBfTUVF3lvSXNcwVXwWie3tzHcUsPI1IcqV/M=;
 b=inY1/lMUEMT6ks536xYfhB/D/N4ZhCfa66dL3H1a6C6/xMC/OXVPASVtiOYpU+niCH
 qLHmk5bjAgXw36vH+fndq44QjhHw45FAoealirMYvTQ/ejzuZEE8KGsI5mocm9LaIBIM
 7oeGg7o/2Ztib2ChGpPm7NVLfpe3sVBwXF5Y6MFBJjlurdIlgIc+vWThPCO3y5Z7ZZJn
 MyRfa73d4VBa1FRU5MAfWnkkXDzee/TJfJVP3z5q4ZjWHYlV0/9jigx3g7xz0fPMdhzl
 vkQYZvPDH8nzTAyohfKAsIUqPOBGWcOhNf1BNKRHx4GANPEMfF97lsLNoMHv2nWxDQEi
 0dtg==
X-Forwarded-Encrypted: i=1;
 AL+hErEARbYAWOhzNDESy3IIEfJ0sKmtF4vbkfov4EAcB7H/iUnvpk5gGuOrnnuD+dtNL3fcemUHHOk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFgNXkBrzvemlLWUhisfizlIXW6Z34SAM0ch8hz1jV1ffMl6JqF
 3HNHxb9t31Kmzz+ae5DGmVBheAijuil+3PAZMWSdutsU55rZU5nIhB55F2WjTo99maxAhKlA+5Y
 9oswwrqdPXC1JvoNKTHrc74DPZCPMelw=
X-Gm-Gg: AZFdTZcfuHkfMiCSXrTkXU97maqUI4xO6oyfsgMAmQEOPigV1TDIlpvZfah7Mckwdjm
 j59MEbGk0r9YBX6t48aasAn+CBthejyGRs920YBqGWPosTDmpZj/7fBWtnLnp5UltZI9cBHdk7c
 V0ef3UWmRa7UKCJgCZtLs1IcXwCnja9/68S0BgM0BUez56POTiiHP7k083I8XUbFF78rtgRq20t
 C0MoQx4mHEkGleZEN55HknR2f05Mdvv6owYUfGl/tUbktpS449GkzHsCXO3pJJJKW3v8zpsFsH8
 cggYfJbiIbASsxyQeON8ZUW7mOwc+Mp4hgwBJLl8mMK/0qGPlzqkv7qShwhV5woXanGQ/XLfJH/
 DaNBHfdfy2KiaIoc8cCesRQRZY6sCigJkTRvk7dIBrH8S4JyX6+uFy92F2zh5ul4iJosZiboFn4
 E2z0Ue2wpCYACHz67rF4m13W6umKUFdVBTFa/KI1qnYWE+0KufFPo=
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id
 5a478bee46e88-38b27a88b26mr29045128eec.23.1798450513856; Mon, 28 Dec 2026
 01:35:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207043253.254780-1-pranav.vinaytilak@amd.com>
 <20261223205708.GA1601131@bill-the-cat>
 <FT1PR12MB180078388B4284EDAF50988329FB22A@FT1PR12MB180078.namprd12.prod.outlook.com>
In-Reply-To: <FT1PR12MB180078388B4284EDAF50988329FB22A@FT1PR12MB180078.namprd12.prod.outlook.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 28 Dec 2026 11:35:02 +0200
X-Gm-Features: Aa3M54rilbjUQ6hv3FBK8AIi30BZmeBG-aLUfxBXkRBANv2dZF9gxReZapcl-nc
Message-ID: <CAPVz0n2nUR1uW6xc=50eDmOTd5Yzyh4oyVp3xLsw0OLyn=3R4A@mail.gmail.com>
Subject: Re: [PATCH] boot: image-fdt: Skip FDT regions that are already
 reserved
To: "Vinay Tilak, Pranav" <Pranav.VinayTilak@amd.com>
Cc: Tom Rini <trini@konsulko.com>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>, "Simek,
 Michal" <michal.simek@amd.com>, 
 "git (AMD-Xilinx)" <git@amd.com>, "Begari, Padmarao" <Padmarao.Begari@amd.com>,
 Randolph Sapp <rs@ti.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 David Lechner <dlechner@baylibre.com>, Jonas Karlman <jonas@kwiboo.se>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BF=D0=BD, 28 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09:0=
1 Vinay Tilak, Pranav
<Pranav.VinayTilak@amd.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Public
>
> Hi Tom,
>
> > From: Tom Rini <trini@konsulko.com>
> > Sent: Thursday, December 24, 2026 2:27 AM
> > To: Vinay Tilak, Pranav <Pranav.VinayTilak@amd.com>
> > Cc: u-boot@lists.u-boot-project.org; Simek, Michal
> > <michal.simek@amd.com>; git (AMD-Xilinx) <git@amd.com>; Begari,
> > Padmarao <Padmarao.Begari@amd.com>; Randolph Sapp <rs@ti.com>; Ilias
> > Apalodimas <ilias.apalodimas@linaro.org>; David Lechner
> > <dlechner@baylibre.com>; Jonas Karlman <jonas@kwiboo.se>; Svyatoslav
> > Ryhel <clamor95@gmail.com>
> > Subject: Re: [PATCH] boot: image-fdt: Skip FDT regions that are already
> > reserved
> >
> > On Mon, Dec 07, 2026 at 10:02:31AM +0530, Pranav Tilak wrote:
> >
> > > lmb_init() already reserves the memory regions described by the
> > > control FDT. When booti or bootm is invoked with $fdtcontroladdr, the
> > > same FDT is processed again and its regions are reserved a second
> > > time. This causes lmb_alloc_mem() to return -EEXIST, and an error is
> > > printed for every region.
> > >
> > > Add lmb_is_range_fully_reserved(), which returns true when one
> > > reserved region covers the whole range and has exactly the given
> > > flags, and use it to skip a region that is already reserved.
> > > A different FDT still replaces the previous reservations, while
> > > genuine reservation conflicts continue to be reported as errors.
> > >
> > > Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
> > > Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
> >
> > Solving the problem like this leads to test failures which also need to=
 be
> > addressed:
> > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/185407
>
> Sure, I will update test_boot_fdt_add_mem_rsv_regions() to reflect the ne=
w behaviour in v2.
>

CC me into v2, I would like to test it

> >
> > --
> > Tom
>
> Thanks,
> Pranav Tilak
