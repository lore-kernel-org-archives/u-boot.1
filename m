Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F683606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 08:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qTPzyLsG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFMjNQlG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CB5F81116;
	Fri, 11 Dec 2026 08:19:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8NRC6I4S4A1U; Fri, 11 Dec 2026 08:19:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD3E480D47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977188;
	b=HQbb1mwQBAdw7u6b7fcVqL91lbhjkCv42mhako1xX7d23L+RYd47YG+r48uCha2bgcL6
	 +I46rri5sLw4ixIvoAJM3Q1Q6PE5ZrK808NRyJOfteMrdlzCdMUpAGL56g8tnuidzbkqg
	 rjX9YosLMoCNm5otF8uxFQS6T2d18xMqh9lcXpUj+FNQODGhCdugJLuCtHOmsaOLZk/Wl
	 HKVsqMLvLut92mjRzv2WWHEVD8H27TkdrFkTGkFOJkQAD8ZrUP7L+bIaOFFjZhZp+9jsi
	 BNUBdd22nndngQPqaZ7tejDKfIZJ3dxs9z3yfHugcr+9QN0shLepKxLeVx+0PQuyJOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977188;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hjeNvE/ATCQxK2F0H7jZPp59Acgf8VN0ppdj0zziLuI=;
	b=gECVBweJvgwjYYtgqQ4oLMRMpa8tMzXttokgW029RQuK9acwtCT/aPI6y4rbdiZjEHUr
	 rADIH6Bqik3+5MGxmeBUKz6MoxPhapKW8/LvQOoC0SwhrB7mPlZwuPcr0z1IbEE49jA+0
	 3ON0u3+mfoPrmlgSNtWCmKcV0aa9CKDI/y3ksegFzsAGYQ85I9jGm2VvJ45bzupg968uU
	 KB9zW9qOF8vzX7mma5FTJSlXZ7Lok4aZCkkpqAacenKvpj3S0uaWIbhQPFSE+usZstI/l
	 wq72iAgAodxquCnczGVQN5zWAudCdh6fgk9vGhuleASDHvdnOd7/resykany0S+GXLg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796977187;
	bh=hjeNvE/ATCQxK2F0H7jZPp59Acgf8VN0ppdj0zziLuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qTPzyLsGMboZeitabAt2v2D3RvLCO5K7MofAuO71f8GJ6fIWv4iUp2Yxdeiedob/8
	 bhdS7iaqKW/q4XmUF3GcDxnQWg/3dIrzzOxVc0WYSWgeWSdPKsDSNz/FJkutUJYEUB
	 +is6D+Om175lZECqqjbHIe3jFH7JyCe3YwuyQ72EGt11RmzQ8umnXXDd0ZU7YU5Uew
	 a0JjV/OWQaLcleXqmAIuMOrjVVNjZmO+qIm7IdqA+vJrcDyNpwsBvHGbByJgIQvtyt
	 w0Ed6GpMAas8hel8eCnQVnM2PUr6yacMQie1hOoRdebLFQzzlNCC2f0NzEdOh48HHo
	 /GMbrb/XyQ4qA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD3E480D47;
	Fri, 11 Dec 2026 08:19:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 232F5778
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:19:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 087D6401CB
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:19:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qzV15KQWP1vR for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 08:19:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EFF08401A1
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HFMjNQlG
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EFF08401A1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:19:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AF3994409A;
 Fri, 11 Dec 2026 08:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2C11F0092B;
 Fri, 11 Dec 2026 08:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796977183;
 bh=hjeNvE/ATCQxK2F0H7jZPp59Acgf8VN0ppdj0zziLuI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=HFMjNQlGdD4ffZ7AkicoSqpv00AENeIOjjHB8QhWUNLbURbnpV4OuPKzZSdppN/sf
 WM0SwWwP1fsue4wfpoD6kIxlHb9a4Lsd3eVtURPKiPObwa/4yHFAa5s2kcc9SdpC5r
 0jmEAJo3LwSABKr3HN8Ge7D2gKbPhsKxDyFNMnnlXINr4JRLk4RGVGQckhH1hAcNFf
 61wEF5fBSXQHAurD6PXSQ5sLuzFc4lB0IVh7QGb1wHi3uh9X7rswFQT3UzVsbg0GcE
 TTBtLOyXwDmEgpp5+1dRLkoqjh9Tco+4rGBYu4aO9MpHJtqoWTR78DWXlEQepGYDQ0
 bNYX++R8chM0w==
Date: Fri, 11 Dec 2026 08:19:41 +0000
From: Yixun Lan <dlan@kernel.org>
To: E Shattow <e@freeshell.de>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>,
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
Message-ID: <20261211081941-GKG94693@kernel.org>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
 <20261211005931-GKE92780@kernel.org>
 <0eab8a29-7ca3-4e6b-a5c0-24787df7ed58@freeshell.de>
 <DNHOB5FDPBCF.1NVXBO49W0D26@pigmoral.tech>
 <4fb41791-fd51-4bd0-b97b-c05d59692e35@freeshell.de>
 <9a9e6aa6-34d5-4867-a9c9-81b108aacf41@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <9a9e6aa6-34d5-4867-a9c9-81b108aacf41@freeshell.de>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hi E Shattow,

On 22:25 Thu 10 Dec     , E Shattow wrote:
> Postscript,
> 
> On 12/10/26 22:19, E Shattow wrote:
> > Hi Junhui,
> > 
> > On 12/10/26 22:01, Junhui Liu wrote:
> >> Hi E,
> >>
> >> On Fri Dec 11, 2026 at 9:46 AM CST, E Shattow wrote:
> >>> Hi all,
> >>>
> >>> On 12/10/26 16:59, Yixun Lan wrote:
> >>>> Hi Junhui,
> >>>>
> >>>> On 19:31 Thu 10 Dec     , Junhui Liu wrote:
> >>>>> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
> >>>>> SoC.
> >>>>>
> >>>>> The DDR driver follows the vendor initialization sequence, selects a
> >>>>> memory profile using the DDR part number read from the board's EEPROM,
> >>>>> and configures both DDR controllers and PHYs to perform LPDDR5 training.
> >>>>>
> >>>>> Loading the next boot stage is not implemented yet. SPL currently
> >>>>> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
> >>>> I think above is obsolete, as we do implement SPL support now..
> >>>>
> >>>>> after successful DRAM initialization. No LPDDR4X boards are currently
> >>>>> available for testing, so LPDDR4X support will be added in a separate
> >>>>> series in the future.
> >>>>>
> >>>>> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
> >>>>> entering BootROM USB download mode and running:
> >>>>>
> >>>>>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
> >>>>>
> >>>>> This series depends on:
> >>>>> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
> >>>>> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.com/
> >>>>>
> >>>>> ---
> >>>>> Changes in v3:
> >>>>> - Allow DDR profile fallback when reading the part number from EEPROM
> >>>>>   fails.
> >>>>> - Collect tags.
> >>>>> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech
> >>>>>
> >>>>> Changes in v2:
> >>>>> - Fall back to MT62F1G32D2DS for missing or unsupported part numbers
> >>>>>   in the DDR driver.
> >>>>> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
> >>>>> - Rename the DDR controller node to memory-controller@cb000000.
> >>>>> - Revise commit messages.
> >>>>> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d78020@pigmoral.tech
> >>>>>
> >>>>> ---
> >>>>> Junhui Liu (5):
> >>>>>       ram: spacemit: Add DDR driver for K3 SoC
> >>>>>       riscv: spacemit: k3: Add SPL initialization support
> >>>>>       riscv: dts: spacemit: k3: Add SPL device and image descriptions
> >>>>>       configs: spacemit: k3: Enable SPL support
> >>>>>       doc: spacemit: k3: Add SPL build instructions
> >>>>>
> >>>> As all subsequent patches depend on this series, I would take it
> >>>>
> >>>> Reviewed-by: Yixun Lan <dlan@kernel.org>
> >>>>
> >>>
> >>> The suggestion in U-Boot IRC discussions is to describe in documentation
> >>> how to build from source any blob dependency when source is available,
> >>> in particular the I-mem training blob that is described by this series.
> >>>
> >>> Is there a reason this I-mem training blob source code is not imported
> >>> into U-Boot directly?
> >>
> >> The vendor tree also embeds the I-mem blob as a precompiled binary
> >> array, without the blob source code or build rules to regenerate it.
> >> Keeping such a large array of opaque binary data in the source tree
> >> would make the code harder to read, so we extracted it into an external
> >> file.
> > 
> > That is a problem for U-Boot mainline if there is no instruction how to
> > obtain the source or to compile it. Without regard to code readability
> > for a large array of numerical values ***a pre-compiled blob from a
> > vendor fork of U-Boot is to be avoided for the mainline U-Boot
> > compilation process.***
> > 
> > The preferable outcome would be to separate out this data to a header
> > file (or files) and convince upstream to work with upstream firstly and
> > sync with upstream for their fork.
> 
> Correction, this should read "The preferable outcome would be to
> separate out this data to a header file (or files) and convince
> //VENDOR// to work with upstream firstly and sync with upstream for
> their fork."
> 
If I understand here correctly, are you suggesting vendor to do the
same as the way we(upsteam) doing here - using binman to package imem.bin?
I would agree with above and generally think it's a good idea to sync
the work..

Btw, to clarify, imem.bin is a binary blob running inside DDR PHY's
MCU to train DDR timing, which is neither a RISC-V executable image, so
I think maintaining as firmware out of U-Boot is a proper way to go.

To make it clear, I'd strongly object to include it as a header file.

> It makes no sense why would upstream depend on a vendor fork... I cannot
> even write this out clearly without being confused by this thought.
> 
> > 
> > If upstream is not cooperative, you also have the option to package a
> 
> Again...  "If //VENDOR// is not cooperative, you also have the option to
> package a..."
> 
> > small tool script to generate this file from an input file and generate
> > the include file(s) which shall in their header comment describe the
> > file as a generated output and also name the tool that produced it.
> > 
As above, if vendor is willing to cooperate, then would be even better!
I would act as liaison to talk to them or persuade them ..

Also, having script and documentation for how to generate this file is
nice.

> > As a last resort (least preferable) is to update the documentation how
> > to obtain this vendor U-Boot fork source and build it out-of-tree. This
> > is the minimum of effort and there is an expectation to improve on it as
> > soon as is possible along with the continued development of support for
> > SpacemiT K1/K3 SoC.
> > 
> >>
> >> And as explained in the commit message of patch 1, D-mem initialization
> >> is kept in the driver because its parameters need to be adjusted for
> >> the selected memory profile, and keeping it in source form makes it
> >> easier to add profiles and incorporate future vendor updates.
> >>
> >> Best regards,
> >> Junhui Liu
> >>
> > 
> > Please do the same (keep this in the driver as source) for all parts
> > applicable, without regard to the need for parameterized features. We
> > should not drive the user to a vendor fork of U-Boot for compilation of
> > mainline U-Boot, that plainly does not make sense to have dependencies
> > on downstream forks of the project which are said to be excluded from
> > upstream.
> > 
> > [...]
> > 
> > -E
> > 
> 

-- 
Yixun Lan (dlan)
