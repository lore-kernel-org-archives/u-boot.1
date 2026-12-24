Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F7F606A33C
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 13:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yOKK1D94;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NL9+S+ow
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBF6F40B1E;
	Thu, 24 Dec 2026 13:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wxHpTKFU3An2; Thu, 24 Dec 2026 13:39:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 79E5F40B09
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798119547;
	b=lj68CzFVlLDLE/tV518wfGdjfi3DbBqE8E0Up9vySmtAkHtZXDX01a1VOQR5CJ6EnoBS
	 0AuDl+ruQQOqVFCIozU6aZqO0Jv8vUmrKN2tVJZT1Q5xZNQhL9LPfqsj/+0Kn2wLQI+WH
	 HgryAxW3luDu88l0+I8cJ0riI2o9nryzoKwaCdKsXbi1L5IfK9Ec4ztOHw+4CVc+0i6FT
	 +2tt1SlRm8EQeJeOrLd+g/iUSDeeOd4QrfH8cPSKc1FqJkJUscFbL2bGzK40walVgusFy
	 bopexnlVX0aUW+NKT0D3Vmw1B1Q5DrOxbfl/bPqv1XptERZ4b9jFVbI72sPQ3oemjfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798119547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BVwTX8hMRuAPE41GjmfBzU3ZvJWm3ACEwzE32tJ4+u8=;
	b=HlXyYLVfzFMmQjAp2sCvOHjHH0ggxNvJqI1MW2f4CD8CtbviYkqvpYWBI+f5RHy1MUet
	 iGHNPBpVERBDaer/YnEvbXASGwTiuOMlZ0ClpDldehEZFbrl81vrL0TCG0MBkU9Q5bi71
	 O4JzXTEwxyCLul3QcMrozk+sfYF4t0e+L68h1selsdihxAjNXAUxewUyhcz47Q6553bwj
	 +80bFOTSdtjh5stVtxICC8UkGWoK277MJLEkrKi/Fr6Z1MoMYsqrtdVRbPrgmSQMFhhGr
	 d7hnlC0iC4iifO2NBkqLn0E0R7Cq9x5wdEyoZTnyl+Soco+visYVAP5vtWfn+UXBmfQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798119547;
	bh=BVwTX8hMRuAPE41GjmfBzU3ZvJWm3ACEwzE32tJ4+u8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yOKK1D94Kf8PaX9NznxTzhg4fxpC4RIhTrYaJMq6TjBPlnddWfCJLp42MIaHrE79K
	 lskkaOpRZfVqnyG1StSoDxtCOrPgXmlqw6ZLLbepU+xBHkHr/Ym6zL4dZOPyynfIwV
	 LyQEwzIUtFZq8N+vImHnhPcjLsKrCv5V1k9ROCCP/Rebii9YaroAQC/UcjxsXaSZDM
	 CvUqBL8fMzL4yHcvjTpVzl67lixMzMpBpgiT5pvjXdd80g3UOvd+aF+8RpDqHaJ6YE
	 7+fn1auuRg0U4AjDTeClQ8raG6igzgFBHPOiWMD4OLKk7g3cJRnULXN032j3cwIjAj
	 Y7ipcqcacZhxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 79E5F40B09;
	Thu, 24 Dec 2026 13:39:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DA263A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 13:39:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8F8A7605D3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 13:39:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G5dU8vtGDsal for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 13:39:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 401FF60678
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=NL9+S+ow
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 401FF60678
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 13:39:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E35D7418B4;
 Thu, 24 Dec 2026 13:39:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51A681F000DA;
 Thu, 24 Dec 2026 13:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798119543;
 bh=BVwTX8hMRuAPE41GjmfBzU3ZvJWm3ACEwzE32tJ4+u8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=NL9+S+owOEBxmdqlJS7DfNm+KrGDZe9yQ7fffBtyc7uqCjSpd3RZrOl4EngnODxaB
 X3OFMLRngx7c2f4Y5py1NQ6doerlclq5znbJJ2BRDLiLsAx+hNE5orP/0ogKF+JB1g
 WqSzMRvpuK1IdnXWbpLPrUTxEFOgPZV725NG2OfI2YMC7QaDpbocR7HgRXNMpdLM4d
 x5ODkGxTVj9syEgGLvrpf387Whiqc2G+ZRgC51N8PLN3sIlf+EVijjHJxrqzxBmeMA
 bsr713Gn2GHzGDcIkHefmi4D19SCeOuKidlpPPC6o3kW7oMlN7hNDJQMHlA1dy8+rV
 Bx3SVQurbM8dQ==
Date: Thu, 24 Dec 2026 13:39:00 +0000
From: Yixun Lan <dlan@kernel.org>
To: E Shattow <e@freeshell.de>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>,
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
Message-ID: <20261224133900-GKA15197@kernel.org>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
 <20261211005931-GKE92780@kernel.org>
 <0eab8a29-7ca3-4e6b-a5c0-24787df7ed58@freeshell.de>
 <DNHOB5FDPBCF.1NVXBO49W0D26@pigmoral.tech>
 <4fb41791-fd51-4bd0-b97b-c05d59692e35@freeshell.de>
 <9a9e6aa6-34d5-4867-a9c9-81b108aacf41@freeshell.de>
 <20261211081941-GKG94693@kernel.org>
 <4bc674b4-a589-48b9-bed0-e64b266aad77@freeshell.de>
 <20261211102601-GKA230918@kernel.org>
 <1f12e030-9b77-40ea-99bb-3daea5e834e3@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1f12e030-9b77-40ea-99bb-3daea5e834e3@freeshell.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi E Shattow,

On 22:38 Fri 18 Dec     , E Shattow wrote:
> Hi Yixun,
> 
> On 12/11/26 02:26, Yixun Lan wrote:
> > Hi E Shattow,
> > 
> > On 01:08 Fri 11 Dec     , E Shattow wrote:
> >> Hi Yixun,
> >>
> >> On 12/11/26 00:19, Yixun Lan wrote:
> >>> hi E Shattow,
> >>>
> >>> On 22:25 Thu 10 Dec     , E Shattow wrote:
> >>>> Postscript,
> >>>>
> >>>> On 12/10/26 22:19, E Shattow wrote:
> >>>>> Hi Junhui,
> >>>>>
> >>>>> On 12/10/26 22:01, Junhui Liu wrote:
> >>>>>> Hi E,
> >>>>>>
> >>>>>> On Fri Dec 11, 2026 at 9:46 AM CST, E Shattow wrote:
> >>>>>>> Hi all,
> >>>>>>>
> >>>>>>> On 12/10/26 16:59, Yixun Lan wrote:
> >>>>>>>> Hi Junhui,
> >>>>>>>>
> >>>>>>>> On 19:31 Thu 10 Dec     , Junhui Liu wrote:
> >>>>>>>>> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
> >>>>>>>>> SoC.
> >>>>>>>>>
> >>>>>>>>> The DDR driver follows the vendor initialization sequence, selects a
> >>>>>>>>> memory profile using the DDR part number read from the board's EEPROM,
> >>>>>>>>> and configures both DDR controllers and PHYs to perform LPDDR5 training.
> >>>>>>>>>
> >>>>>>>>> Loading the next boot stage is not implemented yet. SPL currently
> >>>>>>>>> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
> >>>>>>>> I think above is obsolete, as we do implement SPL support now..
> >>>>>>>>
> >>>>>>>>> after successful DRAM initialization. No LPDDR4X boards are currently
> >>>>>>>>> available for testing, so LPDDR4X support will be added in a separate
> >>>>>>>>> series in the future.
> >>>>>>>>>
> >>>>>>>>> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
> >>>>>>>>> entering BootROM USB download mode and running:
> >>>>>>>>>
> >>>>>>>>>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
> >>>>>>>>>
> >>>>>>>>> This series depends on:
> >>>>>>>>> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
> >>>>>>>>> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.com/
> >>>>>>>>>
> >>>>>>>>> ---
> >>>>>>>>> Changes in v3:
> >>>>>>>>> - Allow DDR profile fallback when reading the part number from EEPROM
> >>>>>>>>>   fails.
> >>>>>>>>> - Collect tags.
> >>>>>>>>> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech
> >>>>>>>>>
> >>>>>>>>> Changes in v2:
> >>>>>>>>> - Fall back to MT62F1G32D2DS for missing or unsupported part numbers
> >>>>>>>>>   in the DDR driver.
> >>>>>>>>> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
> >>>>>>>>> - Rename the DDR controller node to memory-controller@cb000000.
> >>>>>>>>> - Revise commit messages.
> >>>>>>>>> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d78020@pigmoral.tech
> >>>>>>>>>
> >>>>>>>>> ---
> >>>>>>>>> Junhui Liu (5):
> >>>>>>>>>       ram: spacemit: Add DDR driver for K3 SoC
> >>>>>>>>>       riscv: spacemit: k3: Add SPL initialization support
> >>>>>>>>>       riscv: dts: spacemit: k3: Add SPL device and image descriptions
> >>>>>>>>>       configs: spacemit: k3: Enable SPL support
> >>>>>>>>>       doc: spacemit: k3: Add SPL build instructions
> >>>>>>>>>
> >>>>>>>> As all subsequent patches depend on this series, I would take it
> >>>>>>>>
> >>>>>>>> Reviewed-by: Yixun Lan <dlan@kernel.org>
> >>>>>>>>
> >>>>>>>
> >>>>>>> The suggestion in U-Boot IRC discussions is to describe in documentation
> >>>>>>> how to build from source any blob dependency when source is available,
> >>>>>>> in particular the I-mem training blob that is described by this series.
> >>>>>>>
> >>>>>>> Is there a reason this I-mem training blob source code is not imported
> >>>>>>> into U-Boot directly?
> >>>>>>
> >>>>>> The vendor tree also embeds the I-mem blob as a precompiled binary
> >>>>>> array, without the blob source code or build rules to regenerate it.
> >>>>>> Keeping such a large array of opaque binary data in the source tree
> >>>>>> would make the code harder to read, so we extracted it into an external
> >>>>>> file.
> >>>>>
> >>>>> That is a problem for U-Boot mainline if there is no instruction how to
> >>>>> obtain the source or to compile it. Without regard to code readability
> >>>>> for a large array of numerical values ***a pre-compiled blob from a
> >>>>> vendor fork of U-Boot is to be avoided for the mainline U-Boot
> >>>>> compilation process.***
> >>>>>
> >>>>> The preferable outcome would be to separate out this data to a header
> >>>>> file (or files) and convince upstream to work with upstream firstly and
> >>>>> sync with upstream for their fork.
> >>>>
> >>>> Correction, this should read "The preferable outcome would be to
> >>>> separate out this data to a header file (or files) and convince
> >>>> //VENDOR// to work with upstream firstly and sync with upstream for
> >>>> their fork."
> >>>>
> >>> If I understand here correctly, are you suggesting vendor to do the
> >>> same as the way we(upsteam) doing here - using binman to package imem.bin?
> >>> I would agree with above and generally think it's a good idea to sync
> >>> the work..
> >>>
> >>> Btw, to clarify, imem.bin is a binary blob running inside DDR PHY's
> >>> MCU to train DDR timing, which is neither a RISC-V executable image, so
> >>> I think maintaining as firmware out of U-Boot is a proper way to go.
> >>>
> >>> To make it clear, I'd strongly object to include it as a header file.
> >>
> >> Assume that this will be reverse engineered into meaningful ARCv2
> >> assembly code (as that is true, it already has been done by some "A.I."
> >> experiment). Where would you place this non-RISC-V code in the tree?
> >>
> > Not saying decoding into assembly code in reverse engineering way is
> > out of scope of my interests. Even someone willing to pursue this way,
> > I'd still believe it's the right way to keep it maintained out
> > of U-Boot tree, as an independent repository - same way as opensbi.
> > 
> > For U-Boot, it should be compatible with either way, so no matter how
> > the final ddr imem binary is generated, U-Boot always deal with a blob,
> > 1) a prebuilt binary 2) or a binary built from source or assembly code..
> > 
> >> I do suggest yet that as a step in compilation this should be processed
> >> by a script into a header file or else made suitable for binman action.
> >> The code size limitations of SPL on SpacemiT K3 SoC may favor one or the
> >> other approach of a pre-processor directive to inline the compiled DDR
> >> PHY MCU code or to load it from the multi-FIT (or however that is)
> >>
> > The size isn't the problem we should concern, which either way it will
> > consume disk or memory space without much difference in size.
> > 
> >> The required toolchain for ARCv2 is available in the most common Linux
> >> distros and so that is not any obstacle to compilation.
> >>
> > I believe this is beyond goal of this patch series, which aim to bring
> > support for DDR initialization in U-Boot. If people willing to put
> > effort to have fully open source DDR firmware code, I have no objection,
> > Just don't put it into U-Boot source repository, maintain it separately.
> > 
> > 
>
> If the DDR imem executable binary data is to be processed at build time
> like 'OPENSBI=' and maintained separately as a dependency, there should
> be at least some make variable for the location of the DDR imem
> executable data. Does this exist now and is under-documented?
>
This is something could improve, I can think of using BINMAN_INDIRS
which already a mechanism provided by U-Boot, so the firmware can
be searched according to this variable.

> I successfully tested this as in u-boot -next today 18th Dec and it
> works on a Sipeed K3 Pico-ITX 32GB that has boot selection for BootROM
> UART SPL loader mode. The confusion is that the documentation says to
> "wget" the imem firmware binary data as a file into the U-Boot
> directory;  this is not accurate, it is in fact the build directory (and
> not the U-Boot source directory). Also this should be more configurable
> or if it is already configurable to explain this in the documentation.
>
...
> The distinction between OpenSBI and this here DDR imem blob is that
> OpenSBI is a fully relocatable and intentionally portable implementation
> for multiple boards without modification;  the imem firmware of K3
> boards is too narrow in scope to be considered the same in any way shape
> or form. This external dependency is not acceptable for a stable U-Boot
> release and would block acceptance in e.g. Debian packaging unless we
> get clarity on redistribution permission to have this as whatever its
> source form (or portable C data array form of compiled bytes) is in the
> U-Boot source tree, and compiled or processed otherwise at build time.
>
Got some information from SpacemiT that the DDR imem firmware is
distributed in binary from DDR IP vendor, which means no source code
at SpacemiT side, and the firmware has been already granted to redistribute,
see license file
https://github.com/spacemit-com/spacemit-firmware/blob/master/LICENSE

> There is time yet to do this until the next merge window, but I would
> object to a merge of SpacemiT K3 SPL (DDR) code at the next merge window
> into main if any successful build of U-Boot requires additional
> board-specific external executable code blobs for a successful build. At
>
I could think of mitigating the issue, to allow U-Boot built without DDR
imem firmware but give a warning at compile-time, or DDR initialization
failure at run-time, but this essentially won't change things - the
DDR firmware is a must-to-have part if need fully functional DDR..

> a minimum this should be optional and have included to u-boot source
> tree a fully signed-off re-distribution so users do not have to go on a
> fishing expedition for external dependencies.
>
I understand your concern, the DDR imem firmware is already in redistribution
form, while user still need to grab it.

But I want to state once more clearly that I object to put a binary firmware
into U-Boot repository, even convert it into C code - in header file form, it's
not productive or able to audit or to maintain, it's only mix things together.
If the firmware ever need to upgrade, it cost a lot painful efforts.

Yixun

