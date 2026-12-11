Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB83606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 01:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EZ/6HAtv;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=YYlTle5g
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECA3F6064E;
	Fri, 11 Dec 2026 01:47:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j9b-5z-ZHG_W; Fri, 11 Dec 2026 01:47:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7215960670
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796953633;
	b=sjPxmMmXRbl0Y5uGlIpml+D+2Cshnw8tl+0fqBFdefU5K26cjzBXiXGoPCY9LaCqlI5W
	 sya2zJTDxmFdQr+TiSHI3FkFzxLppXAmaA0xuS+STWAZWhegSitnUAg/ngG+YcTY2lJ3O
	 h56jhG8m7pqL6o0BK/0V6l1KRt+7oXwWZcO+t1mMqk4a5bGKYHFLz9Kwq0PIPtiUJhMoM
	 bmRO51eYEULWvQQxuy5JomA5w83SyPKnbJbJwICPBzwLEFsmWNeuyIT6IfG5pfMtVMQfp
	 FLM9jISOglFQWZmXpuWrrn6h39LOFICNoLtsM7AWc57MnFRC4PO71NZyw/+QGAL4I+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796953633;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dGfdPXDtyl6lr7tOvU/fc1iNYM5KWBFcihUBRgN/rPI=;
	b=HFQtQKzOZx7ZTBebjB+L6qvyXag17X5kZkhPWpQCn1MSbEAgrk4zGZG28REJ6yND9U1x
	 L0NWTYn0CLCPQTHR2zY8+ZhQn+sE1Q/FtkIznDR/bbjr8bbMSwYUuqNNY4DiyOEptyve4
	 yiRCeduzaKEIYtpQlh2p3MoGZa+vI+RFlr41MNCqcfLEHEL74Cl36uUuNmqeqK9OjtljP
	 nA+8lkD5fSYTTDQMYTu6Kaq9MMADrpLz9g870YXmUmxheq0vj4Zbe0NHVlOMvSGNOo4oF
	 G3Kx5vVAMBpZg0P3MZf2Ug02S6jdnixrmpawi8CByJYqQvIp2OtzLyt/KpVDmy9Yk4A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796953633;
	bh=dGfdPXDtyl6lr7tOvU/fc1iNYM5KWBFcihUBRgN/rPI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EZ/6HAtvgE0zfo7Y8knqYqitCjTefUK6lkZmWAAiol9ZRaPi1DSzeSY/BFpXf23VC
	 8q0SkkhMekqwKz3GwSArH2rZzySBEtnvqCWfLMLKKrLCKgD3vSSil53R3KntBErlTL
	 UHOpISjesTycIoKjNU3ZDjLVFtDiUomF8YJ6AA/Augomue0Mprme4PlXY1wYR/2+7E
	 6GM/JIlZItuhQjj4hNaWpcY6k8c+b70jkwkLxa7Ui3cBANzso8Q59c+e8yt9+v9A8/
	 dCZJO02OrP86iPM5ROE/4m2JKlLHM8MLBVttc/dHCvbEF3tg+8JJPqBhP6v2ugroUi
	 MbJjCDMJk3+DA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7215960670;
	Fri, 11 Dec 2026 01:47:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A2AA325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 01:47:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4B95D40149
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 01:47:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9tq6DAVLoTsm for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 01:47:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7839440074
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=116.202.128.144
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.202.128.144;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=YYlTle5g
Received: from freeshell.de (freeshell.de [116.202.128.144])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7839440074
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 01:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1796953587;
 bh=dGfdPXDtyl6lr7tOvU/fc1iNYM5KWBFcihUBRgN/rPI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=YYlTle5gUCj3GAWpRAleczoX6DdxM7qy+mv8vyvI3iMlXohx4zphAtG7m2nUhr34N
 w51Fiah6sakeWM86d6TAH+VAou4T23rELw7aLc5ir5E/k+we8ffeYiJhTPVsFB2g8F
 UF3gW6bPFef04rqyC05zsAbNkhe6IC3CqdSesMMwMBP7+HBJidx9FI21Ph+3AjqfkJ
 MFhOgH7tONDagwi/Y7g0R+RuZkui9SWAHMwi/2a6M2N5fRazxylgdw+BfgxXV0tfsJ
 REw/4r1lO7tKAZYDHdi2cENGhwYNgzrBVOeqTIY9wz0nG7R74Pmzx44acezrYDC1UF
 Gh9aB61fCCj1g==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id BC121B22253B;
 Fri, 11 Dec 2026 02:46:24 +0100 (CET)
Message-ID: <0eab8a29-7ca3-4e6b-a5c0-24787df7ed58@freeshell.de>
Date: Thu, 10 Dec 2026 17:46:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
To: Yixun Lan <dlan@kernel.org>, Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 Tom Rini <trini@konsulko.com>, Guillaume La Roque <glaroque@baylibre.com>,
 Bin Liu <b-liu@ti.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Eric Chung <eric.chung@riscstar.com>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
 <20261211005931-GKE92780@kernel.org>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <20261211005931-GKE92780@kernel.org>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 12/10/26 16:59, Yixun Lan wrote:
> Hi Junhui,
> 
> On 19:31 Thu 10 Dec     , Junhui Liu wrote:
>> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
>> SoC.
>>
>> The DDR driver follows the vendor initialization sequence, selects a
>> memory profile using the DDR part number read from the board's EEPROM,
>> and configures both DDR controllers and PHYs to perform LPDDR5 training.
>>
>> Loading the next boot stage is not implemented yet. SPL currently
>> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
> I think above is obsolete, as we do implement SPL support now..
> 
>> after successful DRAM initialization. No LPDDR4X boards are currently
>> available for testing, so LPDDR4X support will be added in a separate
>> series in the future.
>>
>> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
>> entering BootROM USB download mode and running:
>>
>>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
>>
>> This series depends on:
>> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
>> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.com/
>>
>> ---
>> Changes in v3:
>> - Allow DDR profile fallback when reading the part number from EEPROM
>>   fails.
>> - Collect tags.
>> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech
>>
>> Changes in v2:
>> - Fall back to MT62F1G32D2DS for missing or unsupported part numbers
>>   in the DDR driver.
>> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
>> - Rename the DDR controller node to memory-controller@cb000000.
>> - Revise commit messages.
>> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d78020@pigmoral.tech
>>
>> ---
>> Junhui Liu (5):
>>       ram: spacemit: Add DDR driver for K3 SoC
>>       riscv: spacemit: k3: Add SPL initialization support
>>       riscv: dts: spacemit: k3: Add SPL device and image descriptions
>>       configs: spacemit: k3: Enable SPL support
>>       doc: spacemit: k3: Add SPL build instructions
>>
> As all subsequent patches depend on this series, I would take it
> 
> Reviewed-by: Yixun Lan <dlan@kernel.org>
> 

The suggestion in U-Boot IRC discussions is to describe in documentation
how to build from source any blob dependency when source is available,
in particular the I-mem training blob that is described by this series.

Is there a reason this I-mem training blob source code is not imported
into U-Boot directly?

>>  arch/riscv/cpu/k3/Kconfig                      |    6 +-
>>  arch/riscv/cpu/k3/Makefile                     |    1 +
>>  arch/riscv/cpu/k3/spl.c                        |   52 +
>>  arch/riscv/dts/spacemit-k3-binman.dtsi         |   24 +
>>  arch/riscv/dts/spacemit-k3-u-boot.dtsi         |   66 +
>>  arch/riscv/include/asm/arch-k3/csr.h           |   20 +
>>  arch/riscv/include/asm/arch-k3/spl.h           |   11 +
>>  board/spacemit/k3/Makefile                     |    5 +
>>  board/spacemit/k3/spl.c                        |  100 ++
>>  configs/spacemit_k3_defconfig                  |   25 +-
>>  doc/board/spacemit/spacemit-pico-itx.rst       |   12 +-
>>  drivers/ram/Kconfig                            |    1 +
>>  drivers/ram/Makefile                           |    1 +
>>  drivers/ram/spacemit/Kconfig                   |    6 +
>>  drivers/ram/spacemit/Makefile                  |    3 +
>>  drivers/ram/spacemit/k3/Makefile               |    9 +
>>  drivers/ram/spacemit/k3/k3_ddr.c               |  125 ++
>>  drivers/ram/spacemit/k3/k3_ddr.h               |  169 +++
>>  drivers/ram/spacemit/k3/k3_ddr_ctrl.c          |   73 ++
>>  drivers/ram/spacemit/k3/k3_ddr_lpddr5.c        |  538 ++++++++
>>  drivers/ram/spacemit/k3/k3_ddr_lpddr5_tables.c | 1668 ++++++++++++++++++++++++
>>  drivers/ram/spacemit/k3/k3_ddr_phy.c           |  149 +++
>>  drivers/ram/spacemit/k3/k3_ddr_profile.c       |   57 +
>>  include/configs/spacemit-k3.h                  |    3 +
>>  include/soc/spacemit/k3-ddr.h                  |   13 +
>>  25 files changed, 3131 insertions(+), 6 deletions(-)
> 

-E
