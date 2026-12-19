Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D83F606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 06:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j50FT3jf;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=AmvYGqk+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB694410CA;
	Sat, 19 Dec 2026 06:39:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ta4GDOaDGM-y; Sat, 19 Dec 2026 06:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB3EC40D9E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797662395;
	b=euVqeikTRKGwzDoPB5bUTdFkJlY3gQiTuymfYbgFmMOKBhvxYrJyLs434StgBCHJ0Clz
	 lPNGkIs5qUu5KOE4u0gEBvcF1sWgEv++5AF+Z+Dp1yrDIgLTxs8H41rdrpueMBx94TrYx
	 QpXXRKB/6Shf1YhhesocsQmi5uoYkROpLLnAhbrlILtj6Vf+GWtvtUBdqsThut9dF2Yo1
	 wiJy1LK8rjrc5VeOdX7v7GSs6exypxfcjHA8eA9cjE1Wht2w1gf0uaas6bfYSwQadmNpP
	 pdFt8tWCnPX+G0Y1Wr1p+wkoAAU50+JtaH/3GHSb8OZK2VVeNQSk4eb4SGieHfD53Ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797662395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jm9QA8J9T4HXdruqVglo2ZUvJaf7ib29waCqhYK1xn0=;
	b=KF71tgYSfnzv2tkCNsoAhPbQ5REEieITwg13QyvcS9AEgj/I2IR7pQdOvEDCfBFwCXYr
	 LrNcZx8YMNKAzJHzf7zTzmSReoMW8CRPu1oYqxcf37UOoApD73mk5e00brGga65mr4KX6
	 Zt98mwrwLbJD3m/IVMk6ecXTieWJKejFgtRddigOSm0SEosodIrh+knQofLfaLqeW5bBC
	 zhSNY3R37xIq38zLvqh6sP51utFLCc6jg2Y4KGrY25ncvk/Xh6Nz8t6XhMdTFCE9bdTX8
	 4Tl3Ce1XhoJj1jVofxpGpsuwgS5qB9RjbKEKKvYTwG7E2tecyd16x5d5JKCCIW29YPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797662395;
	bh=jm9QA8J9T4HXdruqVglo2ZUvJaf7ib29waCqhYK1xn0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j50FT3jfMTbisiS3+DTnFoLC3+9FLWP2F9o6JbgRvwTMs2y+ka9TRbdjXqj1upUBP
	 ySv0pHjbpTtBfM/nQ+qmvG0wnYafs9mmTQoagoGFC6xPsw/d5e9qX9jCee/SAQbUiX
	 uO0FjzN8Ka33cXULqE4UyoUvnbUfs/OQQWJrgyOGG1IyZOBtX9kkUOAMNEwdgD08+X
	 euRKhGcaM9CbnjRfYhTKoRt//yrWD3/UidWPUDHSBklp+20+h9Ybb54dKo0A1aHCze
	 lJNagH7+CfMl6noRP+4Jvx+I2Tn9bqAGchak1dnhJ1LsRcxXa9Tt85MM6yqMz4gv37
	 iDTkL8GQgqkAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB3EC40D9E;
	Sat, 19 Dec 2026 06:39:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3307B6C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:39:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 17EDE8234B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RPBwrhDWPIxY for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 06:39:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DDBA282342
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:231:482b::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:231:482b::2;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=AmvYGqk+
Received: from freeshell.de (freeshell.de [IPv6:2a01:4f8:231:482b::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DDBA282342
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1797662343;
 bh=jm9QA8J9T4HXdruqVglo2ZUvJaf7ib29waCqhYK1xn0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=AmvYGqk+jv77x86CnyfO01qKzvLiv5K5GS1iuWjY0J1HFJ2ouv7G6F2AxV8ipgffk
 r1FiAT1Hff7o85uR7U8okuOJHDYKWCFxCvnCdHYm7g+vZafWC6+6TK7x9G2dfArLn/
 ntP/ebyjBcvp2bz+3c2Rueuk+LMegIHdEGoC1/2WKIVL6YS8DWKcqvNqPWDXQz0NZ/
 EieR97y6Oj+/FMHnCAm1TeTbC/zCUdLH0PQM1kcy/5TQewNwfiKNvUXIIdUWP2RkOR
 6G/YWfih72dsigiaJOimScybshfDwS6L6lao9dJBfbCtp4HoCLmzPOsuL9suXq4SXv
 93nC3uNfq/Zmg==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id 42081B221387;
 Sat, 19 Dec 2026 07:39:01 +0100 (CET)
Message-ID: <1f12e030-9b77-40ea-99bb-3daea5e834e3@freeshell.de>
Date: Fri, 18 Dec 2026 22:38:43 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
To: Yixun Lan <dlan@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>,
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Eric Chung <eric.chung@riscstar.com>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
 <20261211005931-GKE92780@kernel.org>
 <0eab8a29-7ca3-4e6b-a5c0-24787df7ed58@freeshell.de>
 <DNHOB5FDPBCF.1NVXBO49W0D26@pigmoral.tech>
 <4fb41791-fd51-4bd0-b97b-c05d59692e35@freeshell.de>
 <9a9e6aa6-34d5-4867-a9c9-81b108aacf41@freeshell.de>
 <20261211081941-GKG94693@kernel.org>
 <4bc674b4-a589-48b9-bed0-e64b266aad77@freeshell.de>
 <20261211102601-GKA230918@kernel.org>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <20261211102601-GKA230918@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

On 12/11/26 02:26, Yixun Lan wrote:
> Hi E Shattow,
> 
> On 01:08 Fri 11 Dec     , E Shattow wrote:
>> Hi Yixun,
>>
>> On 12/11/26 00:19, Yixun Lan wrote:
>>> hi E Shattow,
>>>
>>> On 22:25 Thu 10 Dec     , E Shattow wrote:
>>>> Postscript,
>>>>
>>>> On 12/10/26 22:19, E Shattow wrote:
>>>>> Hi Junhui,
>>>>>
>>>>> On 12/10/26 22:01, Junhui Liu wrote:
>>>>>> Hi E,
>>>>>>
>>>>>> On Fri Dec 11, 2026 at 9:46 AM CST, E Shattow wrote:
>>>>>>> Hi all,
>>>>>>>
>>>>>>> On 12/10/26 16:59, Yixun Lan wrote:
>>>>>>>> Hi Junhui,
>>>>>>>>
>>>>>>>> On 19:31 Thu 10 Dec     , Junhui Liu wrote:
>>>>>>>>> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
>>>>>>>>> SoC.
>>>>>>>>>
>>>>>>>>> The DDR driver follows the vendor initialization sequence, selects a
>>>>>>>>> memory profile using the DDR part number read from the board's EEPROM,
>>>>>>>>> and configures both DDR controllers and PHYs to perform LPDDR5 training.
>>>>>>>>>
>>>>>>>>> Loading the next boot stage is not implemented yet. SPL currently
>>>>>>>>> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
>>>>>>>> I think above is obsolete, as we do implement SPL support now..
>>>>>>>>
>>>>>>>>> after successful DRAM initialization. No LPDDR4X boards are currently
>>>>>>>>> available for testing, so LPDDR4X support will be added in a separate
>>>>>>>>> series in the future.
>>>>>>>>>
>>>>>>>>> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
>>>>>>>>> entering BootROM USB download mode and running:
>>>>>>>>>
>>>>>>>>>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
>>>>>>>>>
>>>>>>>>> This series depends on:
>>>>>>>>> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
>>>>>>>>> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.com/
>>>>>>>>>
>>>>>>>>> ---
>>>>>>>>> Changes in v3:
>>>>>>>>> - Allow DDR profile fallback when reading the part number from EEPROM
>>>>>>>>>   fails.
>>>>>>>>> - Collect tags.
>>>>>>>>> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech
>>>>>>>>>
>>>>>>>>> Changes in v2:
>>>>>>>>> - Fall back to MT62F1G32D2DS for missing or unsupported part numbers
>>>>>>>>>   in the DDR driver.
>>>>>>>>> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
>>>>>>>>> - Rename the DDR controller node to memory-controller@cb000000.
>>>>>>>>> - Revise commit messages.
>>>>>>>>> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d78020@pigmoral.tech
>>>>>>>>>
>>>>>>>>> ---
>>>>>>>>> Junhui Liu (5):
>>>>>>>>>       ram: spacemit: Add DDR driver for K3 SoC
>>>>>>>>>       riscv: spacemit: k3: Add SPL initialization support
>>>>>>>>>       riscv: dts: spacemit: k3: Add SPL device and image descriptions
>>>>>>>>>       configs: spacemit: k3: Enable SPL support
>>>>>>>>>       doc: spacemit: k3: Add SPL build instructions
>>>>>>>>>
>>>>>>>> As all subsequent patches depend on this series, I would take it
>>>>>>>>
>>>>>>>> Reviewed-by: Yixun Lan <dlan@kernel.org>
>>>>>>>>
>>>>>>>
>>>>>>> The suggestion in U-Boot IRC discussions is to describe in documentation
>>>>>>> how to build from source any blob dependency when source is available,
>>>>>>> in particular the I-mem training blob that is described by this series.
>>>>>>>
>>>>>>> Is there a reason this I-mem training blob source code is not imported
>>>>>>> into U-Boot directly?
>>>>>>
>>>>>> The vendor tree also embeds the I-mem blob as a precompiled binary
>>>>>> array, without the blob source code or build rules to regenerate it.
>>>>>> Keeping such a large array of opaque binary data in the source tree
>>>>>> would make the code harder to read, so we extracted it into an external
>>>>>> file.
>>>>>
>>>>> That is a problem for U-Boot mainline if there is no instruction how to
>>>>> obtain the source or to compile it. Without regard to code readability
>>>>> for a large array of numerical values ***a pre-compiled blob from a
>>>>> vendor fork of U-Boot is to be avoided for the mainline U-Boot
>>>>> compilation process.***
>>>>>
>>>>> The preferable outcome would be to separate out this data to a header
>>>>> file (or files) and convince upstream to work with upstream firstly and
>>>>> sync with upstream for their fork.
>>>>
>>>> Correction, this should read "The preferable outcome would be to
>>>> separate out this data to a header file (or files) and convince
>>>> //VENDOR// to work with upstream firstly and sync with upstream for
>>>> their fork."
>>>>
>>> If I understand here correctly, are you suggesting vendor to do the
>>> same as the way we(upsteam) doing here - using binman to package imem.bin?
>>> I would agree with above and generally think it's a good idea to sync
>>> the work..
>>>
>>> Btw, to clarify, imem.bin is a binary blob running inside DDR PHY's
>>> MCU to train DDR timing, which is neither a RISC-V executable image, so
>>> I think maintaining as firmware out of U-Boot is a proper way to go.
>>>
>>> To make it clear, I'd strongly object to include it as a header file.
>>
>> Assume that this will be reverse engineered into meaningful ARCv2
>> assembly code (as that is true, it already has been done by some "A.I."
>> experiment). Where would you place this non-RISC-V code in the tree?
>>
> Not saying decoding into assembly code in reverse engineering way is
> out of scope of my interests. Even someone willing to pursue this way,
> I'd still believe it's the right way to keep it maintained out
> of U-Boot tree, as an independent repository - same way as opensbi.
> 
> For U-Boot, it should be compatible with either way, so no matter how
> the final ddr imem binary is generated, U-Boot always deal with a blob,
> 1) a prebuilt binary 2) or a binary built from source or assembly code..
> 
>> I do suggest yet that as a step in compilation this should be processed
>> by a script into a header file or else made suitable for binman action.
>> The code size limitations of SPL on SpacemiT K3 SoC may favor one or the
>> other approach of a pre-processor directive to inline the compiled DDR
>> PHY MCU code or to load it from the multi-FIT (or however that is)
>>
> The size isn't the problem we should concern, which either way it will
> consume disk or memory space without much difference in size.
> 
>> The required toolchain for ARCv2 is available in the most common Linux
>> distros and so that is not any obstacle to compilation.
>>
> I believe this is beyond goal of this patch series, which aim to bring
> support for DDR initialization in U-Boot. If people willing to put
> effort to have fully open source DDR firmware code, I have no objection,
> Just don't put it into U-Boot source repository, maintain it separately.
> 
> 

If the DDR imem executable binary data is to be processed at build time
like 'OPENSBI=' and maintained separately as a dependency, there should
be at least some make variable for the location of the DDR imem
executable data. Does this exist now and is under-documented?

I successfully tested this as in u-boot -next today 18th Dec and it
works on a Sipeed K3 Pico-ITX 32GB that has boot selection for BootROM
UART SPL loader mode. The confusion is that the documentation says to
"wget" the imem firmware binary data as a file into the U-Boot
directory;  this is not accurate, it is in fact the build directory (and
not the U-Boot source directory). Also this should be more configurable
or if it is already configurable to explain this in the documentation.

The distinction between OpenSBI and this here DDR imem blob is that
OpenSBI is a fully relocatable and intentionally portable implementation
for multiple boards without modification;  the imem firmware of K3
boards is too narrow in scope to be considered the same in any way shape
or form. This external dependency is not acceptable for a stable U-Boot
release and would block acceptance in e.g. Debian packaging unless we
get clarity on redistribution permission to have this as whatever its
source form (or portable C data array form of compiled bytes) is in the
U-Boot source tree, and compiled or processed otherwise at build time.

There is time yet to do this until the next merge window, but I would
object to a merge of SpacemiT K3 SPL (DDR) code at the next merge window
into main if any successful build of U-Boot requires additional
board-specific external executable code blobs for a successful build. At
a minimum this should be optional and have included to u-boot source
tree a fully signed-off re-distribution so users do not have to go on a
fishing expedition for external dependencies.

-E
