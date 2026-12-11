Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A907606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BC2xyEa4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWGtvSLy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DCA060665;
	Fri, 11 Dec 2026 10:26:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dmO6u49DaiP9; Fri, 11 Dec 2026 10:26:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED8A66066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796984769;
	b=WleDGitT6X3oCz49J34K4KkZmPJUjprmZsNAd7kknwcSiK0ktCYTKA/jwbRmyq6KJreF
	 IWCkfFmobTQonEsbv5tFmClhCkOzhvwAGAZmj/35KXH1LXJWmyyOxObhmMRwSksYYl9U+
	 9evOdcsiwG56rlhCA4jgYhKzWuQPRigjWWamx92Ep1zznw3zGX0zU/Oj02kupkJm7POER
	 ylFjVh58PJrVdWK4ZChfBs2aP7jQlIr1PofFYkwukNHzW/Sb40TgEQI2lP3Ul1FcAPr/M
	 8qf8hba+AZAsiby7yQDSOoXZWf1hdB7ujiZ580I3xZ06PQt4e7tH2zlOxosxXqaRI4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796984769;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KKgsOrNFtXECGpEY2jgzKs0aYbVo0s+axZRp8wsEu4k=;
	b=f01T+rOC7ywYDtrpxvk+3lx09/VZ83WvON9T9Cc8vtC1R/gaIrlkpfQm3AIGjDKbRCb/
	 0h2l4LvQYhetFOkiEYnNZx7yz/HB9MbEMAE2nhFQtqO97AuTyIIMV444A3kIGuRX/LYCv
	 Wj1R5q1WKVxbk8hVfh0QufUGcNW4TzXwh37Hb8EUkuda9nA9w4z0j5jkSh7Xkgs9xuX2i
	 g4ZY/hwjjSDmS5bNJw3JMEYYczBzlLafCD6L8Bwae+2QNGteFjuXv/fISPkqttfstb0SQ
	 dw0ApYIXGwRD0ZtCsVkIndQWzwHAZTy2h2sDvCVMYUjA2SEplBgsXXCttoO+nnfm9oA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796984769;
	bh=KKgsOrNFtXECGpEY2jgzKs0aYbVo0s+axZRp8wsEu4k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BC2xyEa4/gLhmSFVo9yngexkNVeBuMvcCzR7ZMlOfJumtn53aMdjSAUWamdyQ7CKG
	 JWMYbuX+eo/l6BzLoIX4ojIPThiXykzt/98IelTrtqbTdtxFqpcJb+Tz6KXk6CErZr
	 U+ys8kEc5kB0sH2jdcY1kij9YljGDmG8z/h30dtUzuGMN4W7FiN6djYzmlkcC+eSRx
	 PHAcs95LP+KOJOJjhCQH9z8XGn+lUheIO8nHApXYZLtWAXvRqlKU4L25N0Op8/YjUr
	 pvpwzFaPh2ztBGQZ1VHdOGyIqd3FzMPHom8OW3mS/ZM2Avkzto86Ld5xo0cpZuA5KN
	 wQ4QzQg+5F+8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED8A66066C;
	Fri, 11 Dec 2026 10:26:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 706FA325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:26:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 562354018E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:26:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RfEQjGMhF0Qd for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:26:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4D129400BD
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VWGtvSLy
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4D129400BD
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:26:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AC774438DF;
 Fri, 11 Dec 2026 10:26:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FF21F0092B;
 Fri, 11 Dec 2026 10:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796984765;
 bh=KKgsOrNFtXECGpEY2jgzKs0aYbVo0s+axZRp8wsEu4k=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=VWGtvSLyPcOMQQYO3lRd8HdhGqTAIT1WdCAc+2FwZeRTXEy3Y3VbiO9Ecl3cvLk4q
 vlfyczBW7g1uLWFqjYfV9eyTqPdwd3dPZqnimvXslmKyYIyiQkR2lGOMk86p+nUOar
 x819QTia4EiTLmSMRlKbWohxz3K0PYbXAY9TreTzFi55bMkNTjUu10kFE7Z0ggdEld
 gY0GQZpArMQEg5l+ibKV/HctvBywAanboDF7T8exzW/CCQuzw1gURLLdAz3oMim4Kk
 kv2F0CxikmGazzMcvIRdaj6HUJQMp0xIp9W1XY7xtru9NP3V/WTq/9CU58viiak71o
 MT3yA5mO6h0Bw==
Date: Fri, 11 Dec 2026 10:26:01 +0000
From: Yixun Lan <dlan@kernel.org>
To: E Shattow <e@freeshell.de>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>,
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
Message-ID: <20261211102601-GKA230918@kernel.org>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
 <20261211005931-GKE92780@kernel.org>
 <0eab8a29-7ca3-4e6b-a5c0-24787df7ed58@freeshell.de>
 <DNHOB5FDPBCF.1NVXBO49W0D26@pigmoral.tech>
 <4fb41791-fd51-4bd0-b97b-c05d59692e35@freeshell.de>
 <9a9e6aa6-34d5-4867-a9c9-81b108aacf41@freeshell.de>
 <20261211081941-GKG94693@kernel.org>
 <4bc674b4-a589-48b9-bed0-e64b266aad77@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4bc674b4-a589-48b9-bed0-e64b266aad77@freeshell.de>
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

Hi E Shattow,

On 01:08 Fri 11 Dec     , E Shattow wrote:
> Hi Yixun,
> 
> On 12/11/26 00:19, Yixun Lan wrote:
> > hi E Shattow,
> > 
> > On 22:25 Thu 10 Dec     , E Shattow wrote:
> >> Postscript,
> >>
> >> On 12/10/26 22:19, E Shattow wrote:
> >>> Hi Junhui,
> >>>
> >>> On 12/10/26 22:01, Junhui Liu wrote:
> >>>> Hi E,
> >>>>
> >>>> On Fri Dec 11, 2026 at 9:46 AM CST, E Shattow wrote:
> >>>>> Hi all,
> >>>>>
> >>>>> On 12/10/26 16:59, Yixun Lan wrote:
> >>>>>> Hi Junhui,
> >>>>>>
> >>>>>> On 19:31 Thu 10 Dec     , Junhui Liu wrote:
> >>>>>>> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
> >>>>>>> SoC.
> >>>>>>>
> >>>>>>> The DDR driver follows the vendor initialization sequence, selects a
> >>>>>>> memory profile using the DDR part number read from the board's EEPROM,
> >>>>>>> and configures both DDR controllers and PHYs to perform LPDDR5 training.
> >>>>>>>
> >>>>>>> Loading the next boot stage is not implemented yet. SPL currently
> >>>>>>> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
> >>>>>> I think above is obsolete, as we do implement SPL support now..
> >>>>>>
> >>>>>>> after successful DRAM initialization. No LPDDR4X boards are currently
> >>>>>>> available for testing, so LPDDR4X support will be added in a separate
> >>>>>>> series in the future.
> >>>>>>>
> >>>>>>> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
> >>>>>>> entering BootROM USB download mode and running:
> >>>>>>>
> >>>>>>>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
> >>>>>>>
> >>>>>>> This series depends on:
> >>>>>>> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
> >>>>>>> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.com/
> >>>>>>>
> >>>>>>> ---
> >>>>>>> Changes in v3:
> >>>>>>> - Allow DDR profile fallback when reading the part number from EEPROM
> >>>>>>>   fails.
> >>>>>>> - Collect tags.
> >>>>>>> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech
> >>>>>>>
> >>>>>>> Changes in v2:
> >>>>>>> - Fall back to MT62F1G32D2DS for missing or unsupported part numbers
> >>>>>>>   in the DDR driver.
> >>>>>>> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
> >>>>>>> - Rename the DDR controller node to memory-controller@cb000000.
> >>>>>>> - Revise commit messages.
> >>>>>>> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d78020@pigmoral.tech
> >>>>>>>
> >>>>>>> ---
> >>>>>>> Junhui Liu (5):
> >>>>>>>       ram: spacemit: Add DDR driver for K3 SoC
> >>>>>>>       riscv: spacemit: k3: Add SPL initialization support
> >>>>>>>       riscv: dts: spacemit: k3: Add SPL device and image descriptions
> >>>>>>>       configs: spacemit: k3: Enable SPL support
> >>>>>>>       doc: spacemit: k3: Add SPL build instructions
> >>>>>>>
> >>>>>> As all subsequent patches depend on this series, I would take it
> >>>>>>
> >>>>>> Reviewed-by: Yixun Lan <dlan@kernel.org>
> >>>>>>
> >>>>>
> >>>>> The suggestion in U-Boot IRC discussions is to describe in documentation
> >>>>> how to build from source any blob dependency when source is available,
> >>>>> in particular the I-mem training blob that is described by this series.
> >>>>>
> >>>>> Is there a reason this I-mem training blob source code is not imported
> >>>>> into U-Boot directly?
> >>>>
> >>>> The vendor tree also embeds the I-mem blob as a precompiled binary
> >>>> array, without the blob source code or build rules to regenerate it.
> >>>> Keeping such a large array of opaque binary data in the source tree
> >>>> would make the code harder to read, so we extracted it into an external
> >>>> file.
> >>>
> >>> That is a problem for U-Boot mainline if there is no instruction how to
> >>> obtain the source or to compile it. Without regard to code readability
> >>> for a large array of numerical values ***a pre-compiled blob from a
> >>> vendor fork of U-Boot is to be avoided for the mainline U-Boot
> >>> compilation process.***
> >>>
> >>> The preferable outcome would be to separate out this data to a header
> >>> file (or files) and convince upstream to work with upstream firstly and
> >>> sync with upstream for their fork.
> >>
> >> Correction, this should read "The preferable outcome would be to
> >> separate out this data to a header file (or files) and convince
> >> //VENDOR// to work with upstream firstly and sync with upstream for
> >> their fork."
> >>
> > If I understand here correctly, are you suggesting vendor to do the
> > same as the way we(upsteam) doing here - using binman to package imem.bin?
> > I would agree with above and generally think it's a good idea to sync
> > the work..
> > 
> > Btw, to clarify, imem.bin is a binary blob running inside DDR PHY's
> > MCU to train DDR timing, which is neither a RISC-V executable image, so
> > I think maintaining as firmware out of U-Boot is a proper way to go.
> > 
> > To make it clear, I'd strongly object to include it as a header file.
> 
> Assume that this will be reverse engineered into meaningful ARCv2
> assembly code (as that is true, it already has been done by some "A.I."
> experiment). Where would you place this non-RISC-V code in the tree?
> 
Not saying decoding into assembly code in reverse engineering way is
out of scope of my interests. Even someone willing to pursue this way,
I'd still believe it's the right way to keep it maintained out
of U-Boot tree, as an independent repository - same way as opensbi.

For U-Boot, it should be compatible with either way, so no matter how
the final ddr imem binary is generated, U-Boot always deal with a blob,
1) a prebuilt binary 2) or a binary built from source or assembly code..

> I do suggest yet that as a step in compilation this should be processed
> by a script into a header file or else made suitable for binman action.
> The code size limitations of SPL on SpacemiT K3 SoC may favor one or the
> other approach of a pre-processor directive to inline the compiled DDR
> PHY MCU code or to load it from the multi-FIT (or however that is)
> 
The size isn't the problem we should concern, which either way it will
consume disk or memory space without much difference in size.

> The required toolchain for ARCv2 is available in the most common Linux
> distros and so that is not any obstacle to compilation.
> 
I believe this is beyond goal of this patch series, which aim to bring
support for DDR initialization in U-Boot. If people willing to put
effort to have fully open source DDR firmware code, I have no objection,
Just don't put it into U-Boot source repository, maintain it separately.


-- 
Yixun Lan (dlan)
