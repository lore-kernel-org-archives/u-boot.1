Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F86F606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 16:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F4OaZb5z;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=jhTNFkYW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17B88406ED;
	Fri, 25 Dec 2026 16:05:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QToi9ZaAUJqH; Fri, 25 Dec 2026 16:05:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4B8AD406B8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798214739;
	b=tUXw/fwVdTLznnY7FaHQZDzEos5dDZtOdXnImYOJw9Zm+DmT/nYBzLeK8Lcdf60JvuiK
	 y8uiK/bT4Yd8yV6TimZaB6fTlo3CvOcvehm85HMOSTmWfsPO8WzbBSyOlqN0gXSln2VD1
	 RUXrJ1BOmKMr4AKHfnhHJzQ8437RTerSoTGD+HrMf++D2mV66NZpKpSjJXL8qTQwzuttB
	 rbNj5FGu7bl6v65aeyOs4Twl/UiBenEVjPgFSjy26DczbqNkQL4H/9MOItIsra+gKq35n
	 hYSz2HQrDT83MKekNrDHoeEwVzbnXi62dFNLNpdiFfJl1D/8z4HSO/fFQDffuvIBQsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798214739;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YbJ4L3UGsrdKd6I15dMC/Jxx2zNckELKrWVzGKz+ALY=;
	b=ZRzNdr88mSF0XNQ/0mln2FdRlHCRZpLP/iT9RAuWXUH0GXmlZYfSpV7+GgZLg7MfGneN
	 8jdaatyidsrcc2jjzumSoJNIxWdmixWJ7fxXTseaY4HHzQ615dvGUPvQRAu80RTXttJlG
	 BdH3N/b7opfBum0AKaeGBlK25/Au7RyS22E9AbW1ChJMz01rDSvUeJvbvwfjqs376m/LV
	 pZShZ9/0IkzTBSBGFUhltRAQGGSGlQm7jxOjLsZ2z3FWgJHJrBDf/TRD86ID0wneyt0+i
	 e2bTixPDaek//W23bbPr7KSCb6ckzeLr5C6CUhi0YikG7375iD5d3+QaJCcdw5B+71A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798214739;
	bh=YbJ4L3UGsrdKd6I15dMC/Jxx2zNckELKrWVzGKz+ALY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F4OaZb5zKd4kEFwzOICc+Ok5OzgC4JHTrHwO039JgQO7rVHwkRtN1yHEFUgu4X8lr
	 C9tFo5HG23qv7OCz9yHW3CTdgqnh2efczL2fhOPab3UGvEyuZvBbS7DGHh+nlEbQxA
	 8KyLI9P0ifnFk4TjogUrOsi8lvM117TQQ7u2EQ6FwbL+lupwWOgqbkWZjoXxwaRJ4U
	 /LL7GJcvYzMm7KK8cUW9AunSIChx2xcejcpiEA8ERPWtGBqNsrRHFn6DuArVNX0FQh
	 EObrtNj42Bsn7vfMudNaO+WKT681VpJTlKR3B0QudDqOVgP8kh3bjj+H86MBFrX/+E
	 RqrfDtp3nMWaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B8AD406B8;
	Fri, 25 Dec 2026 16:05:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 295C16C
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:05:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0EDE9400A9
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:05:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1htw9ncTvR0E for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 16:05:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6E3AF40068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=116.202.128.144
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.202.128.144;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=jhTNFkYW
Received: from freeshell.de (freeshell.de [116.202.128.144])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E3AF40068
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1798214703;
 bh=YbJ4L3UGsrdKd6I15dMC/Jxx2zNckELKrWVzGKz+ALY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=jhTNFkYWMUOsBsE4ncbiwR2Ft0LbgrpBepZdNn6Lxw+KkKvlmE/4it6kcLZyr4fr4
 QURpeky7x5p+0+vUI9DDoVqqyOKJv+KjF+iPtFRzCvHp2hsBZE6tcAdleMVEx2BB1U
 xBZBr4QscGTm4opl4Stu6GlvwqlUuMjidG8kYGrMRK3xwtxbxL/FJi1T4BQhEaFKZy
 XyNF1QlX7t+klZ/fBJLJzUe04eDYGMtyViTOWQhTzCz+W4cZ0OiMmhNJkTmRnG7DGa
 sbnd2iEEkutkZip6+71MBg08qyXCoDRvTFVf6kmiBIaI8hSUZvM0cO5e92Kmp6sh27
 srKhAIR3dBlCw==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id 575F9B221330;
 Fri, 25 Dec 2026 17:05:01 +0100 (CET)
Message-ID: <663cb658-a1e5-4796-9f53-ac4e0f578d03@freeshell.de>
Date: Fri, 25 Dec 2026 08:04:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mmc: spacemit: configure tx clock
To: Yixun Lan <dlan@kernel.org>,
 "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org, Anand Moon <linux.amoon@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Dave Klotz <DaveWK225@protonmail.com>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
 <20261213-05-spacemit-sdhci-misc-fix-v1-1-2b5a5cf58389@kernel.org>
 <11f57a27-7527-4136-85ac-c03434352c77@altera.com>
 <20261225114958-GKB15197@kernel.org>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <20261225114958-GKB15197@kernel.org>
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

Hi Yixun,

On 12/25/26 03:49, Yixun Lan wrote:
> Hi Kathpalia,
> 
>   Sorry, I missed your email while sending out v2, I will
> address it in v3
> 
> On 01:10 Tue 22 Dec     , Kathpalia, Tanmay wrote:
>>
>> On 13-12-2026 12:21, Yixun Lan wrote:
>>> The two MMC modes - MMC_HS_52 and MMC_DDR_52, which also need to
>>> configure TX config register.
>>>
>>> Signed-off-by: Yixun Lan <dlan@kernel.org>
>>>
>>> ---
>>> I wasn't able to test on real MMC device due to limited availability
>>> of hardware. But in theory, it matches the controller's capability,
>>> it also align with kernel side code.
>>
>> This doesn't actually match the Linux kernel driver for MMC_DDR_52.
>>
> Indeed, there is a mismatch
> 
>> In Linux (include/linux/mmc/host.h), MMC_TIMING_UHS_SDR50 is 5 while
>> MMC_TIMING_UHS_DDR50 is 7 and MMC_TIMING_MMC_DDR52 is 8, so:
>>      if (mmc->ios.timing <= MMC_TIMING_UHS_SDR50)
>> evaluates to false for MMC_TIMING_MMC_DDR52 and clears
>> SDHC_TX_INT_CLK_SEL (same as UHS_DDR50).
>>
>> In U-Boot (include/mmc.h), enum bus_mode is ordered differently:
>> MMC_DDR_52 (4) comes before UHS_SDR50 (7), while UHS_DDR50 (8) comes
>> after it. Using `mmc->selected_mode <= UHS_SDR50` therefore sets
>> SDHC_TX_INT_CLK_SEL for MMC_DDR_52 while clearing it for UHS_DDR50,
>> which diverges from both Linux's sdhci-of-k1.c and the K1 TRM (where
>> TX_INT_CLK_SEL is for default-speed / SDR HS hold time).
>>
> got confirmed from SoC vendor, for MMC_DDR_52, it also need to set bit30 - 
> the SDHC_TX_INT_CLK_SEL, so logic here of this patch in U-Boot is correct,
> while the kernel side needs a fix
> 
>>> ---
>>>   drivers/mmc/spacemit_sdhci.c | 14 +++++---------
>>>   1 file changed, 5 insertions(+), 9 deletions(-)
>>>
>>> diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
>>> index fdedb9a301a..089f7c1919d 100644
>>> --- a/drivers/mmc/spacemit_sdhci.c
>>> +++ b/drivers/mmc/spacemit_sdhci.c
>>> @@ -336,19 +336,15 @@ static void spacemit_sdhci_set_control_reg(struct sdhci_host *host)
>>>
>>>     /*
>>>      * Set TX_INT_CLK_SEL to guarantee hold time at default speed,
>>> -    * HS, SDR12/SDR25/SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
>>> +    * From MMC_LEGACY to SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
>>>      */
>>>     reg = sdhci_readl(host, SPACEMIT_SDHC_TX_CFG_REG);
>>> -   if (mmc->selected_mode == MMC_LEGACY ||
>>> -       mmc->selected_mode == MMC_HS ||
>>> -       mmc->selected_mode == SD_HS ||
>>> -       mmc->selected_mode == UHS_SDR12 ||
>>> -       mmc->selected_mode == UHS_SDR25 ||
>>> -       mmc->selected_mode == UHS_SDR50) {
>>> +
>>> +   if (mmc->selected_mode <= UHS_SDR50)
>>
>> Since `enum bus_mode` is not ordered by speed type, please avoid
>> comparisons on `mmc->selected_mode` and instead add `MMC_HS_52`
>> explicitly.
>>
> so patch of current version is actually working fine, but if you prefer an
> explicit expression, I could think of writing a switch, something like
> 		switch (mmc->selected_mode) {
> 		case MMC_LEGACY:
> 		case MMC_HS:
> 		case SD_HS:
> 		case MMC_HS_52:
> 		case MMC_DDR_52:
> 		case UHS_SDR12:
> 		case UHS_SDR25:
> 		case UHS_SDR50:
> 			/* set bit 30 */
> 			break;
> 		default:
> 			/* clear bit 30 */
> 			break;
> 		}
> 
> or a more simple GNU C extension form
> 
>                 switch (mmc->selected_mode) {
>                 case MMC_LEGACY ... UHS_SDR50:
>                         /* set bit 30 */
>                         break;
>                 default:
>                         /* clear bit 30 */
>                         break;
>                 }
> 
> What do you think?
> 

All of less-than or greater-than or ranged expressions are without any
meaning for 'enum' type as an R-value.

I think the form of switch statement is clearer to understand. If you
want the classical form of this without a jump table generated by switch
statement then it would be to build a bitmask (or flag) temporary local
variable which is modified within any other logical stanzas as needed,
and finally perform a bitwise operation to prepare the result after the
closure of logic stanza(s).

-E
