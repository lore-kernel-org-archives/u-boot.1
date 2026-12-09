Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81ADC606F79D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 13:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZwLcYTzV;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=BcVD3ZOg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52E1E608AF;
	Wed,  9 Dec 2026 13:41:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l4HxB5e68GXr; Wed,  9 Dec 2026 13:41:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B502608BE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796823686;
	b=ALgEpjVmiGDtEqV1c4TE3XUWehKIAmQZ40GhTnzMNsK2qtVvTcfto1gN2ugQIAkxIzDK
	 q8w1/q0S9Qq5AP1ZvRJVu60F70jTMi6ukm5hJzwmU+7Dk468LWVw+IS1YcKu1uxGCd+8g
	 vbKvGA5/Q1WCJgrtFnqR4ntQo9PUZkiEzn9XEmPwctnfUrTrfRm8vbyO+KEfUSGIKyI/u
	 QMmmMqa0GYxm5dJLtvlj0kng7QSH4r7q578b4sOSU0gq/sNB2mnmZaeGjLCBotW3biuTm
	 DgeCk0v7H5dNeI+QVJ+EzsJFrtEDBa1uaJRH/6Y7bTb5Ls0nioch4J9oXKuTsBuovkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823686;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZxdbkphIoZ2dKyXZ1L+7srEYqdTz7AmXLrcVgjtgabc=;
	b=ZogmoP+pNr2Mn1E45rDQZfogszNJDgjvYZ7bamV31h0r+mTB46BHEfJbFuYQspQTnXOv
	 +JCI774UwsdU778jkc0KsM8eHyIvqmpCQpR3d6JPlHON2vkVY/LhoZZHNn8HEjEFLi4QL
	 e6u1ARmgJc5oiEjJMY6vcA7wbYIhvD0QfWOpulQUm47500ABfsbakZ5yxVRpCzCMiy8ZE
	 RtCfs4Cn/4vISv8D666uGzBYDVtLjJozBYLWk5sfYlgp2bApgU6xt7jgDEwq78gZINl80
	 Zg91/skHNQXSUXoep/8ySX2R8zKnvQOIejLFJc7aUKx3KpA50ZXeWjY04pMpaOGBcbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796823686;
	bh=ZxdbkphIoZ2dKyXZ1L+7srEYqdTz7AmXLrcVgjtgabc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZwLcYTzVKqWfTsvfSIFz5IGiP6jBNTCDqeQCiRBdqMxXucx8lqj8BIeMAtuDswLOb
	 ynl/2fxychHP3aC83Q8eAP8hPtA6kzmAbYIsvXJ5JkyHKuRj5aFCk4nkEsaMr+wxdw
	 i99QPk9qaTfx7iqMFwPWx3aLO4HUNJ0FhhrnVC3bbI1Z5CxL1ZFGYAntIT+q1lyQYr
	 mYMu7eHKbM+dF8762qlLYGGer7f5/uYoq57J9t2obXkkNXFeHlq0mzIf4HK2ePbqNo
	 Uk7nJwijuRaJqKqhOJvNf5PPxEwYuxFvmryQdIUAsVRoOQ6j4kMTfH+fgNRaZiljAI
	 SWo/ZIu0kwO9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B502608BE;
	Wed,  9 Dec 2026 13:41:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EA6F4DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:41:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6105940525
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:41:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id McA-J4pXgnpR for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 13:41:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A673940505
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=116.202.128.144
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.202.128.144;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=BcVD3ZOg
Received: from freeshell.de (freeshell.de [116.202.128.144])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A673940505
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1796823640;
 bh=ZxdbkphIoZ2dKyXZ1L+7srEYqdTz7AmXLrcVgjtgabc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=BcVD3ZOgT1eHFgJ61vnjtzpHtupVd8+ZzV/nUnwYa5GCx8rYjhYABP/nrsXU92vXJ
 Y3iZp83+rGdr+szfPLLGfHYM/4Cc/rQYJc/ULmWFcDwj7xFpD71uvXQltRub+z1SEk
 u3uqi+0KEIioH9UUygnDCeWkBMwYjTYuEO6hSrH71mz52ZVgvjd1fJ+0GqcSa1Kr5j
 pfhovEL9572M1GZ380Ov8rkWRpsjiZ5qZceg7yKqPgO/MSCqI1OhT4185GqXjahQRI
 KwhtkCCUIoRbzO4aywVXy+0J04kfmkD5013MOfcjnZgblnlAqh0YQzu1nuQ2BTT+Dd
 nbSvbPj7G0Sbw==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id 67D47B220197;
 Wed,  9 Dec 2026 14:40:37 +0100 (CET)
Message-ID: <d24c031d-3f88-4038-96ba-61c30d21bb07@freeshell.de>
Date: Wed, 9 Dec 2026 05:40:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] riscv: dts: spacemit: k3: add UFS host controller to
 Pico-ITX
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>,
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-5-d806b6d2db00@baylibre.com>
 <0bf02a94-41c4-4b7e-b029-2ec3ac07cd2d@freeshell.de>
 <CAEHHSvZbGkDvrZGCV8dxrDE8QNvWHXfKZXJTgSxiJKgZrvC=VQ@mail.gmail.com>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <CAEHHSvZbGkDvrZGCV8dxrDE8QNvWHXfKZXJTgSxiJKgZrvC=VQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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

Hi Julien,

On 12/9/26 01:12, Julien Stephan wrote:
> Le lun. 7 déc. 2026 à 18:05, E Shattow <e@freeshell.de> a écrit :
>>
>> Hi Julien,
>>
>> On 12/7/26 08:18, Julien Stephan wrote:
>>> The UFS host controller node is not in the upstream k3.dtsi yet. Copy
>>> it verbatim from the pending Linux DT patch [1] into a U-Boot specific
>>> dtsi, and enable it on the Pico-ITX board.
>>>
>>> The dtsi is included from the board -u-boot.dtsi as those are pulled
>>> in before CONFIG_DEVICE_TREE_INCLUDES. Drop it once the node lands in
>>> dts/upstream.
>>>
>>> [1]: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org
>>>
>>> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
>>> ---
>>>  arch/riscv/dts/k3-pico-itx-u-boot.dtsi |  6 ++++++
>>>  arch/riscv/dts/spacemit-k3-ufshc.dtsi  | 34 ++++++++++++++++++++++++++++++++++
>>>  board/spacemit/k3/MAINTAINERS          |  1 +
>>>  3 files changed, 41 insertions(+)
>>>
>>> diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
>>> index 8995d5e137e..615ab4fc326 100644
>>> --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
>>> +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
>>> @@ -3,7 +3,13 @@
>>>   * Copyright (c) 2026 E Shattow <e@freeshell.de>
>>>   */
>>>
>>
>>> +#include "spacemit-k3-ufshc.dtsi"
>>
>> Delete, follow instead the example:
> 
> Hi E,
> 
> Sure, done in v2.
> 
>>
>>> +
>>>  /* https://lore.kernel.org/linux-riscv/20261115195112.32120-3-e@freeshell.de/
>>>   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
>>>   */
>>>  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
>>
>> There should be a comment with the upstream series or patch description
>> and link to that LKML discussion. In this situation it would be as:
>>
>> /*
>> https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
>> *  riscv: dts: spacemit: k3: Add UFS support
>> */
>> &soc {
>>         ufshc: ufshc@c0e00000 {
>>                 compatible = "spacemit,k3-ufshc";
>>                 reg = <0x0 0xc0e00000 0x0 0x40000>;
>>                 clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
>>                          <&syscon_apmu CLK_APMU_UFS_REFCLK>;
>>                 clock-names = "axi", "ref_clk";
>>                 resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
>>                 interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
>>                 lanes-per-direction = <2>;
>>                 operating-points-v2 = <&ufs_opp_table>;
>>                 status = "disabled";
>>
>>                 ufs_opp_table: opp-table {
>>                         compatible = "operating-points-v2";
>>
>>                         opp-1 {
>>                                 opp-hz = /bits/ 64 <491520000>,
>>                                          /bits/ 64 <19200000>;
>>                         };
>>                 };
>>         };
>> };
>>
>>> +
>>> +&ufshc {
>>> +     status = "okay";
>>> +};
>>
>> Delete, this instead goes in each of board-specific -u-boot.dtsi files
>> k3-com260-u-boot.dtsi and k3-pico-itx-u-boot.dtsi each again with an
>> upstream series description and link to the LKML discussion. The order
>> of precedence is intentionally such that spacemit-k3-u-boot.dtsi is
>> explicitly included before the automatic inclusion of upstream
>> dts-specific board files, so that this order of operations functions
>> correctly.
> 
> I tried putting the node in spacemit-k3-u-boot.dtsi with only the
> status override in the board files, but it does not build: cmd_dtc in
> scripts/Makefile.lib appends the automatic board -u-boot.dtsi first
> and
> CONFIG_DEVICE_TREE_INCLUDES after it, so dtc hits &ufshc before the
> label is defined.

Acknowledged.

> 
> So for v2 both k3-pico-itx-u-boot.dtsi and k3-com260-ifx-u-boot.dtsi
> carry the full node from followed by the status override, each with
> the same comment. I only have a Pico-ITX, so CoM260 is build tested
> only.
> 
> Cheers
> Julien
>>
>>> diff --git a/arch/riscv/dts/spacemit-k3-ufshc.dtsi b/arch/riscv/dts/spacemit-k3-ufshc.dtsi
>>> new file mode 100644
>>> index 00000000000..3576876b372
>>> --- /dev/null
>>> +++ b/arch/riscv/dts/spacemit-k3-ufshc.dtsi
>>> @@ -0,0 +1,34 @@
>>> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
>>> +/*
>>> + * SpacemiT K3 UFS host controller.
>>> + *
>>> + * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
>>> + *
>>> + * Not part of the upstream k3.dtsi yet. Copied verbatim from the Linux patch
>>> + * "riscv: dts: spacemit: k3: Add UFS support" (v6), drop this file once the
>>> + * node lands in dts/upstream.
>>> + */
>>> +
>>> +&soc {
>>> +     ufshc: ufshc@c0e00000 {
>>> +             compatible = "spacemit,k3-ufshc";
>>> +             reg = <0x0 0xc0e00000 0x0 0x40000>;
>>> +             clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
>>> +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
>>> +             clock-names = "axi", "ref_clk";
>>> +             resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
>>> +             interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
>>> +             lanes-per-direction = <2>;
>>> +             operating-points-v2 = <&ufs_opp_table>;
>>> +             status = "disabled";
>>> +
>>> +             ufs_opp_table: opp-table {
>>> +                     compatible = "operating-points-v2";
>>> +
>>> +                     opp-1 {
>>> +                             opp-hz = /bits/ 64 <491520000>,
>>> +                                      /bits/ 64 <19200000>;
>>> +                     };
>>> +             };
>>> +     };
>>> +};
>>> diff --git a/board/spacemit/k3/MAINTAINERS b/board/spacemit/k3/MAINTAINERS
>>> index c37ca985b46..f144d73edf2 100644
>>> --- a/board/spacemit/k3/MAINTAINERS
>>> +++ b/board/spacemit/k3/MAINTAINERS
>>> @@ -7,3 +7,4 @@ F:    configs/spacemit_k3_defconfig
>>>  F:   include/configs/spacemit-k3.h
>>>  F:   arch/riscv/dts/spacemit-k3-binman.dtsi
>>>  F:   arch/riscv/dts/spacemit-k3-u-boot.dtsi
>>> +F:   arch/riscv/dts/spacemit-k3-ufshc.dtsi
>>>
>>
>> Delete above, arbitrary dtsi file and MAINTAINERS entry are not needed.
>>
>> We would know from the context of the comment with description and
>> mailing list link what this is, giving us both permission and context of
>> when to drop this in the future. See for example U-Boot commit
>> ffdf122644c9 ("riscv: dts: spacemit: k3: adopt com260/pico-itx 8gb
>> memory override") which also expands in the commit log body to a link to
>> the upstream LKML discussion for its purpose.
>>
>> -E

This is troublesome, let me have a think about this and test some more. -E
