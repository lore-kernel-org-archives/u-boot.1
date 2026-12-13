Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17ED9606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 03:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aKv0smmt;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=hw08GWyo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCD016065E;
	Sun, 13 Dec 2026 03:21:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JzFrbzyAc9gA; Sun, 13 Dec 2026 03:21:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8320060634
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797132096;
	b=E4Gxl8XZI2bIe92xFePmP49oS0TMAHGO0PTH25svJexGTGCAOyddI2TtQ17hTNUjtxhu
	 /yGWiHFoK2zGKihijo2FSBeF29HI2SrtH5373I2mIfrobJeksoBeupD9X/G4RwhkRmGdA
	 tz7Fu1U7PHUezgyrNc97b7ctI4M+xUza5G2gSzU9Aat/SiLURbtrQjGbsoWbwDUgvwMM9
	 RfXvepUyTdxgjfQeaUFQI1BzOwqsKXWivNHI40tVKFR/tK/Y0LWGR9cDyMBIjg8i4BiUe
	 G+uw4uKjtcUQJyn/4Uju1yV6XKxN0jOSBUqml9sU1O5N2toDTN7BCjXxemmsjFk9Xog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797132096;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nsPdH7BXfm1gXfHXSOx9x93UE68l3Ss1QeaKpiqtW0c=;
	b=rTQIFTcOpcnFGf+OXWcWIFFXsTYfOhqPGwRciXOcHGMFA9UaxMNaanUuVo973h+TkwU4
	 hnc9SzuHCS/kzIgOhWPgeHK3UZgKlStiF10hVEqfLGcM73AVCxunfnqLHZqwdArLhHMv1
	 jl/3U2Paw1idrj5wwZ+MToQamrxcyyycHOqb7i/yZsySUyaQwjxQWGQWW8ymWj8+7GGaO
	 CYBaKXSsJvGR9gDzU07eDb6sAM0/3zNAZQsZJexYFmLi5jeg3muNxMhibnOFIlUT7CgDf
	 oFWzhtYIisxT/XOI4e1DRWEUV/Xowz6IgB/L/XhvIkZ3hxMCo9bni2AW5N2l9d9ITmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797132096;
	bh=nsPdH7BXfm1gXfHXSOx9x93UE68l3Ss1QeaKpiqtW0c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aKv0smmtrZoXgze/7F/VF7wIH10yphotQudFvW+vKK+1OkU4MKUd4OeqyJKETBX5M
	 bn00rTYb87GENjL6kI7SVWlaHOOIZ7PiT0wD8oy4lrnnGLJGVP96aTWctTJ2rMWB34
	 z/xd/lUAid/vreENPfcVC7eXJ90cmCpkvERyWeopKIrTAHJ9eGGpYO5a8J3y1sg8wI
	 o5TqgXbLz7gAfEsPChFuJp3UcL28fOfzoFbuBh0+uBaxAGTqZRMhxzkQbNi8ra3Cha
	 m3IMT/0fbAzNAE13wqq1ayMgA5w5DwY18zLSB1XdBvITOA3L3FkMMlKLDpIUOoo5Bw
	 rHkHri66FQMDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8320060634;
	Sun, 13 Dec 2026 03:21:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FCBB92E
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 03:21:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2112B40A80
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 03:21:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5xOTJjCbblQ6 for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 03:21:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 98E2840A4D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=116.202.128.144
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.202.128.144;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=hw08GWyo
Received: from freeshell.de (freeshell.de [116.202.128.144])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 98E2840A4D
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 03:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1797132050;
 bh=nsPdH7BXfm1gXfHXSOx9x93UE68l3Ss1QeaKpiqtW0c=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=hw08GWyoEsjnKC2jZSuiMUOT+xfom3n5hKjZHDgHf+8/Kq7VaGDwzYuuWEb2ipJTc
 ZMjilc4xtAhdIAk3Q8m2mgOIejr2JKoP7Wxoz+W/cu9IoHqRzSp/xntTDFB/0D1dYY
 mttogzCnPTYM7x+fGKakQHNfqt4dAv08VvzPu1d/jtUPE3eZVWD4TyZ9KuNgx7ASa/
 Htdc7/m9yVu/Zav3Q9/JX9+UVwUh4UJjf+ABoSftQMV5L75uISEUiY1tn+Gz5p52tM
 RQnJo0A/ba7zHZ3ZkzhGftidfIJWt7ubQ/IsAcjHKuwcLRzmOJclxPJh6BtL4aflFI
 e/DGNgwII8e7w==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id 9E4E6B2203D9;
 Sun, 13 Dec 2026 04:20:47 +0100 (CET)
Message-ID: <796b5212-bc8a-4216-9d76-ebfb2739d832@freeshell.de>
Date: Sat, 12 Dec 2026 19:20:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
To: Yixun Lan <dlan@kernel.org>, Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
 <20261211111231-GKD230918@kernel.org>
 <CAEHHSvZVzubDsWmJKQThS2N03coXKaGDtzGfuxRfpp6=JQUUsA@mail.gmail.com>
 <20261211215628-GKB233071@kernel.org>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <20261211215628-GKB233071@kernel.org>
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien and Yixun,

On 12/11/26 13:56, Yixun Lan wrote:
> Hi Julien,
> 
> On 14:28 Fri 11 Dec     , Julien Stephan wrote:
>> Hi Yixun,
>>
>>
>> Le ven. 11 déc. 2026 à 12:12, Yixun Lan <dlan@kernel.org> a écrit :
>>>
>>> Hi Julien,
>>>
>>> On 11:11 Fri 11 Dec     , Julien Stephan wrote:
>>>> Adopt [1] "riscv: dts: spacemit: k3: Add UFS support" until it lands in
>>>> dts/upstream, and enable it on the CoM260 and Pico-ITX boards.
>>>>
>>>> Only tested on the Pico-ITX.
>>>>
>>>> Link: https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/ [1]
>>>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
>>>> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
>>>> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
>>>
>>> I'd be fine to accept device tree info into U-Boot specific DTSI file,
>>> we could clean up once it lands into dts/upstream. Although I have some
>>> minor comments, but with or without fixed, you can add
>>>
>>> Reviewed-by: Yixun Lan <dlan@kernel.org>
>>>
>>>> ---
>>>>  arch/riscv/dts/k3-com260-ifx-u-boot.dtsi | 29 +++++++++++++++++++++++++++++
>>>>  arch/riscv/dts/k3-pico-itx-u-boot.dtsi   | 29 +++++++++++++++++++++++++++++
>>>>  2 files changed, 58 insertions(+)
>>>>
>>>> diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
>>>> index cce42122a01..a456f367589 100644
>>>> --- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
>>>> +++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
>>>> @@ -7,3 +7,32 @@
>>>>   * riscv: dts: spacemit: k3: use com260 8gb memory configuration
>>>>   */
>>>>  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
>>>> +
>>> ..
>>>> +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
>>>> + * riscv: dts: spacemit: k3: Add UFS support
>>>> + */
>>> I would drop above comment, already mentioned in commit message, quite redundant
>>>
>>
>> I prefer to keep it, to be consistent with the node just above. Anyway, it will
>> go away when upstream is merged and sync
> Yes, it will go away, not really a big problem..
> 
>>>> +&soc {
>>>> +     ufshc: ufshc@c0e00000 {
>>>> +             compatible = "spacemit,k3-ufshc";
>>>> +             reg = <0x0 0xc0e00000 0x0 0x40000>;
>>>> +             clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
>>>> +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
>>>> +             clock-names = "axi", "ref_clk";
>>>> +             resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
>>>> +             interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
>>>> +             lanes-per-direction = <2>;
>>>> +             operating-points-v2 = <&ufs_opp_table>;
>>>> +             status = "disabled";
>>>> +
>>>> +             ufs_opp_table: opp-table {
>>>> +                     compatible = "operating-points-v2";
>>>> +
>>>> +                     opp-1 {
>>>> +                             opp-hz = /bits/ 64 <491520000>,
>>>> +                                      /bits/ 64 <19200000>;
>>>> +                     };
>>>> +             };
>>>> +     };
>>>> +};
>>>> +
>>> ..
>>>> +&ufshc { status = "okay"; };
>>> why not merged into original "ufshc@c0e00000" section?
>>> it's kind of tedious to override in same dts file
>>
>> When the original "ufshc@c0e00000" will be merged upstream,
>> it should be deleted from this file, but we do want to keep the status = "okay"
>> override. That's the reason why I keep it outside.
> No worth to keep "status = okay" outside, it will be merged into
> dts/upstream too, once the sync is done, it will also go away..
> 
>>
>>>
>>>> diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
>>>> index 8995d5e137e..7924699b74f 100644
>>>> --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
>>>> +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
>>>> @@ -7,3 +7,32 @@
>>>>   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
>>>>   */
>>>>  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
>>>> +
>>>> +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
>>>> + * riscv: dts: spacemit: k3: Add UFS support
>>>> + */
>>>> +&soc {
>>>> +     ufshc: ufshc@c0e00000 {
>>>> +             compatible = "spacemit,k3-ufshc";
>>>> +             reg = <0x0 0xc0e00000 0x0 0x40000>;
>>>> +             clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
>>>> +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
>>>> +             clock-names = "axi", "ref_clk";
>>>> +             resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
>>>> +             interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
>>>> +             lanes-per-direction = <2>;
>>>> +             operating-points-v2 = <&ufs_opp_table>;
>>>> +             status = "disabled";
>>>> +
>>>> +             ufs_opp_table: opp-table {
>>>> +                     compatible = "operating-points-v2";
>>>> +
>>>> +                     opp-1 {
>>>> +                             opp-hz = /bits/ 64 <491520000>,
>>>> +                                      /bits/ 64 <19200000>;
>>>> +                     };
>>>> +             };
>>>> +     };
>>>> +};
>>>> +
>>>> +&ufshc { status = "okay"; };
>>> There are some duplications, does it work if putting the ufshc node into
>>> arch/riscv/dts/spacemit-k3-u-boot.dtsi ?
>>>
>>
>> As explained in a reply to E Shattow (v1),  I tried putting the node in
>> spacemit-k3-u-boot.dtsi with only the status override in the board files, but
>> it does not build: cmd_dtc in scripts/Makefile.lib appends the automatic board
>> -u-boot.dtsi first and CONFIG_DEVICE_TREE_INCLUDES after it, so dtc hits &ufshc
>> before the label is defined.
>>
> Indeed, I saw the error too.. One solution or workaround I can think of, to
> reduce the duplication, simply put the node in spacemit-k3-u-boot.dtsi but
> configure it with status enabled, you can just drop the line of "status = ..",
> as no status property means implicitly enabled..
> 
>> Having the status override in the board files, seems the correct place
>> to me IMHO
>> (and a request from E Shattow).
>>
> 

You are correct in regard to the order is not as what I remembered. The
way to preserve the order compared to the series proposed to LKML is a
device tree keyword for "if this does not exist yet" to set status=
<whatever status is in proposed LKML patch for k3.dtsi; i.e. "disabled">
to spacemit-k3-u-boot.dtsi and then in each board file set this node
fully qualified and not as a label reference "status=okay". In the point
of view with U-Boot build process the per-board dts doesn't know this
label yet and we don't want any "status=disabled" in the later-processed
override spacemit-k3-u-boot.dtsi to override the per-board override
-u-boot.dtsi file(s)' status property.

There is an alternative which is to collect testing and such, and then
wait for a proper cherry-picked commit from devicetree-rebasing. I
intend that we can get experience of not having to wait for
devicetree-rebasing so development turnaround time is faster and less
annoying, however, but the U-Boot build process (concerning device tree
build ordering) is not simple to extend. I consider the external DTS
compilation series proposed by Vincent Jardin [2] as one possible lever
that can be useful. The overall issue I see is to gain experience from
these situations and then to write documentation for the benefit of the
next person that would like to be guided and provided with examples of
common situations and the steps for forward progress; of course
elsewhere as a future topic of documentation referring to what we learn
here now.

2: https://lore.kernel.org/u-boot/20261121120445.3795725-1-vjardin@free.fr/

I am not sure what will be the schedule of the SpacemiT K3 UFS series in
Linux, or the dts additions that would follow it.

The core of my "changes requested" ask is to align with the upstream
series which has not broadly set "status = okay" for the UFS peripheral
and it is instead acting on per-board dts enablement. You've
acknowledged as much, and so I trust you'll figure out which way to go
forward with this that the intent in U-Boot matches that of upstream.
Thanks very much for your patience and attention to that ask from me.

-E
