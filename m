Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D14606A680
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 09:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oEoVt4e9;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=N66uxOtl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 113216068C;
	Fri, 11 Dec 2026 09:09:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 11sUbomKP0_3; Fri, 11 Dec 2026 09:09:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 880EA6064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796980168;
	b=OzcMYAU0p2rIBkgiR/kLeFd3YjRk5/aQLgkAoh4ljHz/Lm6Ai3tek9pmESPf7YHxO62/
	 9aWgu+8WkV724l+c8/9YOX7I1Dg2FisX+bfnMM0lMslOs+35chD0BhAa4NtEM7wmXK3fJ
	 qq6MFzBlPZB7cMOIw97RMbT1XP7Xt1Mjjmn3c9eBmvV8AEqIpslhwxXCTWx9sMykPimT/
	 BUldRVvg/BVwFGJy3iiTgOii7Vab9xsQtyrYuWIysijUv/EndXfGunaqxO9yMfGx6dkcd
	 5ZQKxdNGsIsxKOZc5FoKEShGCIq4v79J4amZSqbehBhurDGI62Uk9lKuQOOPROPQ1Wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796980168;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EAns2PdyOLZJKiPrn7ged3U6jPgKEC0lHxtGQY+EGbc=;
	b=I7n0AEMb0ALvoieXBZ7Q75ZTxFpMYMkes8xQ+XoLO7y6Iy57QeBgXOu+kLOKcqwF6KSN
	 zFvh84c8nlW7oCJl0+p6hr6VXEiXApRZoT9lGya1X8k9iORhhu91YuEgCvdM02aPi+DPs
	 PZFetjnJYjkGxqdY+/2m8d7gxh8I3LINPw4PVyzVwIX3JsroteetSvQWwyiG4wKsZfQpW
	 IvE7OO4ONGQwiL//LjxGATS2NjFymxOa2MB2Mun4zKtUOswit1pe4m7RsmBobhHRijpEc
	 uB6wnEzJMGhf84snIaKw8Aoalbn5U6bk9m5BJiTdewCNaqWvg2cf8+mBSqfgpMMjX+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796980168;
	bh=EAns2PdyOLZJKiPrn7ged3U6jPgKEC0lHxtGQY+EGbc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oEoVt4e93y2XstTZ7XEFWck0LdsRFRmTzeZbeHdY5xfC6qt4tpvckHL9lD0uUtFpA
	 /ovHEnrfaB4KXl2j3RK275Qm8DwiG3+x5IX6Znw7CzKWeeZ58PwoIGLF2HJ04AQPpX
	 8NM/xV0EUlS5DubrjRDPcMJ7h6CCDOJIHJAgtcKr2eR6gfJgpID7vnz5wS/0jxo0s2
	 tf1LkEPjsTocaWEhFEqKtF9cMiYRMPrKHweRxGEjf8zfdej04BmI8yjqw0yLDzcrnQ
	 fiXKYVQB2fViIuGSYP73sDeSirate15tVDL+DztAQgIiEMVKF6uo2oi+e5QDMhkVN5
	 j1EO/aDosT5FA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 880EA6064E;
	Fri, 11 Dec 2026 09:09:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BA7125E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:09:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 389E0810BA
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:09:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vdzA-o2MtA_I for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 09:09:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 690F880F70
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:231:482b::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:231:482b::2;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=N66uxOtl
Received: from freeshell.de (freeshell.de [IPv6:2a01:4f8:231:482b::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 690F880F70
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1796980128;
 bh=EAns2PdyOLZJKiPrn7ged3U6jPgKEC0lHxtGQY+EGbc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=N66uxOtlQOARKdaR8pQrhx9DdfhBtjpuo2il8D4l1SuBO+Trhi2m3p+xm5zt4ZF4l
 iYe/tV9F21SofJSGoTWCaeRBq+5WACI21bOTBDGyIbXAE7OgJd1Z8bCswig0glcNIS
 IIo2hDBuDhlG3VQx1pyTNNBlux0fcno6Om5Etl8xtEA9VLIvjRfW+MhxuLGGVjI2wT
 pf5cVq3Rqf42qmQu7VHFVEU7/PwV7g/z7vY+GVGPh6vYunLqHf5TQgU0IwyN0qDjiz
 lISK1XnQZXzi00oSd9OwD9+gSCKFoBAjZXYXRtvP8BOi5ZCN8nTG5hKD/TCOIQ0m7q
 YPKEQnxoT6M0Q==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id AF448B222092;
 Fri, 11 Dec 2026 10:08:45 +0100 (CET)
Message-ID: <4bc674b4-a589-48b9-bed0-e64b266aad77@freeshell.de>
Date: Fri, 11 Dec 2026 01:08:38 -0800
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
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <20261211081941-GKG94693@kernel.org>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

On 12/11/26 00:19, Yixun Lan wrote:
> hi E Shattow,
> 
> On 22:25 Thu 10 Dec     , E Shattow wrote:
>> Postscript,
>>
>> On 12/10/26 22:19, E Shattow wrote:
>>> Hi Junhui,
>>>
>>> On 12/10/26 22:01, Junhui Liu wrote:
>>>> Hi E,
>>>>
>>>> On Fri Dec 11, 2026 at 9:46 AM CST, E Shattow wrote:
>>>>> Hi all,
>>>>>
>>>>> On 12/10/26 16:59, Yixun Lan wrote:
>>>>>> Hi Junhui,
>>>>>>
>>>>>> On 19:31 Thu 10 Dec     , Junhui Liu wrote:
>>>>>>> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
>>>>>>> SoC.
>>>>>>>
>>>>>>> The DDR driver follows the vendor initialization sequence, selects a
>>>>>>> memory profile using the DDR part number read from the board's EEPROM,
>>>>>>> and configures both DDR controllers and PHYs to perform LPDDR5 training.
>>>>>>>
>>>>>>> Loading the next boot stage is not implemented yet. SPL currently
>>>>>>> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
>>>>>> I think above is obsolete, as we do implement SPL support now..
>>>>>>
>>>>>>> after successful DRAM initialization. No LPDDR4X boards are currently
>>>>>>> available for testing, so LPDDR4X support will be added in a separate
>>>>>>> series in the future.
>>>>>>>
>>>>>>> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
>>>>>>> entering BootROM USB download mode and running:
>>>>>>>
>>>>>>>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
>>>>>>>
>>>>>>> This series depends on:
>>>>>>> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
>>>>>>> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.com/
>>>>>>>
>>>>>>> ---
>>>>>>> Changes in v3:
>>>>>>> - Allow DDR profile fallback when reading the part number from EEPROM
>>>>>>>   fails.
>>>>>>> - Collect tags.
>>>>>>> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech
>>>>>>>
>>>>>>> Changes in v2:
>>>>>>> - Fall back to MT62F1G32D2DS for missing or unsupported part numbers
>>>>>>>   in the DDR driver.
>>>>>>> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
>>>>>>> - Rename the DDR controller node to memory-controller@cb000000.
>>>>>>> - Revise commit messages.
>>>>>>> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d78020@pigmoral.tech
>>>>>>>
>>>>>>> ---
>>>>>>> Junhui Liu (5):
>>>>>>>       ram: spacemit: Add DDR driver for K3 SoC
>>>>>>>       riscv: spacemit: k3: Add SPL initialization support
>>>>>>>       riscv: dts: spacemit: k3: Add SPL device and image descriptions
>>>>>>>       configs: spacemit: k3: Enable SPL support
>>>>>>>       doc: spacemit: k3: Add SPL build instructions
>>>>>>>
>>>>>> As all subsequent patches depend on this series, I would take it
>>>>>>
>>>>>> Reviewed-by: Yixun Lan <dlan@kernel.org>
>>>>>>
>>>>>
>>>>> The suggestion in U-Boot IRC discussions is to describe in documentation
>>>>> how to build from source any blob dependency when source is available,
>>>>> in particular the I-mem training blob that is described by this series.
>>>>>
>>>>> Is there a reason this I-mem training blob source code is not imported
>>>>> into U-Boot directly?
>>>>
>>>> The vendor tree also embeds the I-mem blob as a precompiled binary
>>>> array, without the blob source code or build rules to regenerate it.
>>>> Keeping such a large array of opaque binary data in the source tree
>>>> would make the code harder to read, so we extracted it into an external
>>>> file.
>>>
>>> That is a problem for U-Boot mainline if there is no instruction how to
>>> obtain the source or to compile it. Without regard to code readability
>>> for a large array of numerical values ***a pre-compiled blob from a
>>> vendor fork of U-Boot is to be avoided for the mainline U-Boot
>>> compilation process.***
>>>
>>> The preferable outcome would be to separate out this data to a header
>>> file (or files) and convince upstream to work with upstream firstly and
>>> sync with upstream for their fork.
>>
>> Correction, this should read "The preferable outcome would be to
>> separate out this data to a header file (or files) and convince
>> //VENDOR// to work with upstream firstly and sync with upstream for
>> their fork."
>>
> If I understand here correctly, are you suggesting vendor to do the
> same as the way we(upsteam) doing here - using binman to package imem.bin?
> I would agree with above and generally think it's a good idea to sync
> the work..
> 
> Btw, to clarify, imem.bin is a binary blob running inside DDR PHY's
> MCU to train DDR timing, which is neither a RISC-V executable image, so
> I think maintaining as firmware out of U-Boot is a proper way to go.
> 
> To make it clear, I'd strongly object to include it as a header file.

Assume that this will be reverse engineered into meaningful ARCv2
assembly code (as that is true, it already has been done by some "A.I."
experiment). Where would you place this non-RISC-V code in the tree?

I do suggest yet that as a step in compilation this should be processed
by a script into a header file or else made suitable for binman action.
The code size limitations of SPL on SpacemiT K3 SoC may favor one or the
other approach of a pre-processor directive to inline the compiled DDR
PHY MCU code or to load it from the multi-FIT (or however that is)

The required toolchain for ARCv2 is available in the most common Linux
distros and so that is not any obstacle to compilation.

> 
>> It makes no sense why would upstream depend on a vendor fork... I cannot
>> even write this out clearly without being confused by this thought.
>>
>>>
>>> If upstream is not cooperative, you also have the option to package a
>>
>> Again...  "If //VENDOR// is not cooperative, you also have the option to
>> package a..."
>>
>>> small tool script to generate this file from an input file and generate
>>> the include file(s) which shall in their header comment describe the
>>> file as a generated output and also name the tool that produced it.
>>>
> As above, if vendor is willing to cooperate, then would be even better!
> I would act as liaison to talk to them or persuade them ..
> 
> Also, having script and documentation for how to generate this file is
> nice.
> 
>>> As a last resort (least preferable) is to update the documentation how
>>> to obtain this vendor U-Boot fork source and build it out-of-tree. This
>>> is the minimum of effort and there is an expectation to improve on it as
>>> soon as is possible along with the continued development of support for
>>> SpacemiT K1/K3 SoC.
>>>
>>>>
>>>> And as explained in the commit message of patch 1, D-mem initialization
>>>> is kept in the driver because its parameters need to be adjusted for
>>>> the selected memory profile, and keeping it in source form makes it
>>>> easier to add profiles and incorporate future vendor updates.
>>>>
>>>> Best regards,
>>>> Junhui Liu
>>>>
>>>
>>> Please do the same (keep this in the driver as source) for all parts
>>> applicable, without regard to the need for parameterized features. We
>>> should not drive the user to a vendor fork of U-Boot for compilation of
>>> mainline U-Boot, that plainly does not make sense to have dependencies
>>> on downstream forks of the project which are said to be excluded from
>>> upstream.
>>>
>>> [...]
>>>
>>> -E
>>>
>>
> 
-E
