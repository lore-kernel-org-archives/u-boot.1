Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6325C606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lQSGXEHZ;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=FqTUKG1L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D48F80D05;
	Tue, 29 Dec 2026 14:25:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q5jx8XYeqR1M; Tue, 29 Dec 2026 14:25:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BE26E80E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554339;
	b=HBqBYFdrvx5RxgfkAWb1sNjZejU2giczW5hZaAhycZOo2c0GIPkhxqy6y8MpzZOwiWSH
	 +/eI9JqByq3jSuFw/52ZR7CckMuvRFBLR341azMhaHnBOHQjkYCehFTF8dLcvfFq/Rncw
	 W34FSVih4NnEFCEWYnYt2KnNCiGpyUcWZnT/m12+d0KhrI9Klo8xi0qSh9ssow4HoYzDi
	 wJilNa3O7ayyZgbrKyPwY/fpYIUNAtJ8o1w4vIP7gCtQlckuoQOQCN4R1KTkgg5/2Jz7a
	 IwF9BXNxy0aPrn7Yp9o/Vnmvz088cOpoxPNyyePoNcpTHtAzvg7Upi0S/lCoDwxC39Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KkE0+QOgK0C9Gsq8BwUO39UaW8RkZCklBFh3u6eqK04=;
	b=NtTjXTCmorHsW+3gesaeyiFhxs4rXGK/oSd1xrDs8LEKYnIEFrjKNIwy+T06GapAJu8H
	 7EiqBrXyLJkJeVqtxJLACCbqCcVbqo+ubvwvtaraPA+Slb09HZcvBz1dMQz1bVEkQy0zJ
	 m/fWG1U1J0LXN4m4ddwjEoupkOjJO8RR3vrFEWDCcRYFEp0tBnvcCdv2iZAb7CqI9ybwf
	 Py/YOi8yQVxv+Ry5P7O4ZFCXjv9W6vWhCdRYofgco1QTJ4Np7ZfvmE6U2iUmwKsJbnkqW
	 KrsGNfRLZ4yhSpCCOAOgoJxavnsUAf20yCtcHQsruxOq7CUVxPpMQSUfNsDCPXUIRMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554339;
	bh=KkE0+QOgK0C9Gsq8BwUO39UaW8RkZCklBFh3u6eqK04=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lQSGXEHZjy69054+piIf2Sf4IYTlTtDwIa9X0SjHf+Kx19aspqyLlJr+JMQcaGmTo
	 o7tWZrALEXr8KuJjXWElFb7dSPDHDEN8cnDCaTnhqwvoj/wyINBBAueu4LIDcDVSJJ
	 ugXmjmXE9MPFzW/kj7vjMF/c70FuPHOMqBaJUKi7P8UGLaZHKjHPz5uIrkLCG3S3Na
	 /4Q3RfCoIt63MBVlmGOgv3YkV53hD3Qq1zY3amxGKtd+LggEvuH8zYjpjyV0028YNO
	 ASazwAKlOnOJD6M5haLxLmsvFugA7kK24/yPeHrOECLycubPupzwjNXYqzwILvAsu5
	 utg9oj+juzezg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE26E80E1C;
	Tue, 29 Dec 2026 14:25:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 494321A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:51:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3A7AC403BD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:51:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zFA6k9gBFHBj for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 12:51:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D02DA403A7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=ricardo@pardini.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256
 header.s=google header.b=FqTUKG1L
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D02DA403A7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:51:29 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1cbso10293281a12.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 04:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pardini.net; s=google; t=1798548687; x=1799153487;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KkE0+QOgK0C9Gsq8BwUO39UaW8RkZCklBFh3u6eqK04=;
 b=FqTUKG1L0JWsjNUBaLPhWJXgmpyZCvm2QSVDBPBLZcNHP31sq//kuBSDWM1URJbqPH
 XKQweLm496LWNwV7o1aRxbeg4uP/4fUwqDUEtdmv59x1Y284kC55oEStWEly8X+u0f7P
 eysjcqy784mvQ0klHzwtXaw+IMR4NcRV7ficyakJTDM0B5L+4nFuspyy9eQUVjpw2gkS
 vVoQfbLlSPkwfaDeWrN3VzGLiJ6TfJVUu3gu7cF8UI7UWjiImVhPKGIpAQ5jrY6/talm
 Ll+K3vE6uX8+MsgXQ3Tk3xx7Y7s0Iup1ANf1kOpZATDfb5C+P1b/+ORuZhntzAz+x1kD
 T7dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548687; x=1799153487;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KkE0+QOgK0C9Gsq8BwUO39UaW8RkZCklBFh3u6eqK04=;
 b=jwb3ae3UwufUl5djfb3Et2uZ/d7BLaoDyd4Ne6mDJx0s7tU7iKOZudVS3lJt5d39AT
 6qoQfdOzqPVwyd0Q+Za3aO3oR4vqDD2hKuVi838vond+WWjfM2cnrX5VEsh3kVi4eX3C
 JxwB9HsVkQZEIZ4dXyvW/AkYmOja8S/slcZMA6SgvTup5FcosZriNcSGgx24WCbm1P+o
 6xlPrTWrWfjMKudlG7VTtuXCb54BlOKikM6PWT7SU1cjJfNjX15Aeu3ZkomDhNb9oKdz
 jVs3gbURuXcMrnERhyolWRkmFrb9/wj+wYFSSVDggvOvwsDhSJPgPzlKaCmWWlCdJ6M5
 r5vw==
X-Gm-Message-State: AB4q+uH0s3RxrkRpTncLx4FRBoeyeqtMg+CvR7OEWPUwNlMjeiHMfAKR
 rFjXOnDyrVywgfjysFuFjcnmUWj+RuFBVZOFS1GLXwpITjSNrm02dRxLjXEsT3onBw==
X-Gm-Gg: AZFdTZfnwpztH+TW+GAtdHfmoZBvwS8GyjU0dNVqVc9SFwFtJfV4nGcof9gxNAaBnrD
 4Ei0JivayaFudITiyvcWLyUYxcmiLFlVupUp6xN/UCzK/bDTncbaMZs4pbbEP4K1ZJbNLmX8dh7
 G3cntzn8BFhiVLf5Dyd6J7kK70ekFGKfAVHRsBPj4I7S9OXZI1Nxp6022KeWKVqyDMum49NzXCD
 YTKq3cog7OHiF25DWqORl6MpXNlU3xAV+Dd9OI9mp5qmMzFc5q647X5qtTeCpHYmylrQgfmTDhb
 TVRa1KM9vFoPD3rl/MfndnSS8izw5XV9kL7U141vdYkdEYiqPuQsglRxtXanqq+xkQ4G4sBo9vX
 WxaSJohUP17BwiL4jsuBWRl4zqdCKBOExJV1UvKrkx4LXkWZDT8CBPGzXPzt4xNjL7d+d2brddg
 +qiDyTPxZFiQGU0PwDGHBf1QkL2mwqQpxwT9TqvNtXf7/I7FljcUIWXpJeFSaWCmuSMzL/qg02g
 S3EPUT+/aeSJEm99llSpEyAYzFs3eeVQwaJlcYQSEqjxcJiqPA6nUdy3TGJvlujwdPtTNvMiNlU
 qf8Afhw7TuvxJlTNdMfY18UXAf0MGQuzErT3II5YoBH/09460rk3Wu4A7L2iLBqv5KKPKy5IWxp
 WUHPJB0F/ofcfZaKt8z535JakRkN9jz/0owUcBVbKQrY5ZrGbnRmyD7/1euQaei6gfkKIpvnbb3
 HZu4cVr/HOMXJVSQwB5bPzOA==
X-Received: by 2002:a17:907:c1b:b0:c55:4eec:57e4 with SMTP id
 a640c23a62f3a-c59ea92f74fmr1297788766b.24.1798548687000; 
 Tue, 29 Dec 2026 04:51:27 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:9df9:9867:bb92:ae64?
 (2a02-a466-4d7a-0-9df9-9867-bb92-ae64.fixed6.kpn.net.
 [2a02:a466:4d7a:0:9df9:9867:bb92:ae64])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5cb4a6sm880926666b.14.2026.12.29.04.51.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 04:51:26 -0800 (PST)
Message-ID: <ee40ad9b-885b-4b61-9d1e-fbcd57477340@pardini.net>
Date: Tue, 29 Dec 2026 13:51:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 1/6] rockchip: Keep boot mode register across the
 download mode reset
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>,
 Johan Jonker <jbx6244@gmail.com>, Tianling Shen <cnsztl@gmail.com>
References: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
 <20261226-rockchip-download-key-v1-1-8820397a9455@pardini.net>
 <CAC928HbQHNDMq0cB4WySLMg3qpWSww5BqAaJrtJm5CkomqNUUA@mail.gmail.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <CAC928HbQHNDMq0cB4WySLMg3qpWSww5BqAaJrtJm5CkomqNUUA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

Thanks for the review.

On Mon, 28 Dec 2026 13:33:44 +0100, Massimo Pegorer wrote:
>> On RK3568 and RK3588 BOOT_MODE_REG is reset to 0 when the board is
>> reset after TF-A has been loaded, so the flag is lost and the board
>
> It would be useful to specify which version of TF-A you are referring to.

On RK3588 both mainline (v2.13.0 on my board, v2.16.0 does the same) and the
vendor blobs set it. On RK3568 only the vendor blobs do.

>> just boots again. To fix this the SOC_CON1 reg value is reset prior to
>> issuing a global reset.
>
> Can you add more details on this? The code in the patch does two different
> things for the RK3568 and RK3588, and the TRMs do not help clarify this.
> For the RK3568, it clears the 'enable reset hold' bit related to PMUGRF,
> where the BOOT_MODE_REG is located. For the RK3588, it clears the entire
> PMU1GRF_SOC_CON1 register, setting to 0 the "chip output reset width, equals
> to [register value]*256" (description from the TRM): what does this mean and
> imply?

I ran some tests on both, and both need the change, for different reasons.

On RK3588 (R58X-Pro, mainline TF-A) I wrote a marker to the OS_REG next to
BOOT_MODE_REG, reset, and read it back:

  reset           reset_width   marker     CRU_GLBRST_ST
  first global    0xffff        lost       0x0
  second global   0xffff        lost       0x0
  first global    0x1           survived   0x1
  first global    0x0           survived   0x1

So with the 0xffff set by TF-A, the global reset ends up looking like a
power-on reset: the reset status is empty and the OS_REG content is gone. It
also takes about 0.3 s longer. With 0 or 1 it's a plain warm reset and the
register is kept.

My guess is that the pulse goes out on the tsadc_shut pin, which TF-A also
enables as reset output in system_reset_init(), and comes back as NPOR. The
RK3576 code in TF-A describes this, and disables that output when a BootROM
mode is requested [2]. The RK3588 code doesn't. I haven't confirmed it, and
it may depend on the board.

On RK3568 (vendor BL31 v1.44) the reset is a warm one in both cases, and a
marker in PMU_GRF_OS_REG11 always survives. BOOT_MODE_REG (OS_REG0) doesn't:

  value written          reset hold bit    result
  BOOT_BROM_DOWNLOAD     set by BL31       normal boot
  BOOT_BROM_DOWNLOAD     cleared           MaskROM
  BOOT_UMS               set by BL31       normal boot
  BOOT_UMS               cleared           U-Boot starts ums

U-Boot itself checks for BOOT_UMS, so with the bit set the value is already
gone when U-Boot reads it. I don't know why OS_REG0 is lost and OS_REG11
isn't. CRU_GLB_RST_ST also differs: 0x0 with the bit set, 0x1 with it
cleared.

I also tried RK3576 (vendor BL31 v1.24): U-Boot resets through PSCI there,
and the download flag works as is.

I'll put this in the commit message for v2.

> BTW, I did not find - in the current TF-A sources for RK3568 - where the
> 'enable reset hold' bit is set. I also noted that Jonas stated in his RFC
> that "the RK356x TF-A blobs will clear SOC_CON1 as part of a PSCI reset",
> but I did not find that either. While, for RK3588, the system_reset_init() sets
> the reset_width to 0xffff in [1].
>
> [1] https://elixir.bootlin.com/arm-trusted-firmware/v2.16.0/source/plat/rockchip/rk3588/drivers/soc/soc.c#L76

Right, for RK3568 it's only in the vendor blobs: they set the bit, and clear
it again on a PSCI reset. U-Boot's CRU reset doesn't go through that code, so
the bit is still set there.

>> +__weak void rockchip_boot_mode_prepare_dnl_reset(void)
>> +{
>> +}
>
> Suggestion: rockchip_dnl_flag_retain_on_reset()

Ack.

>>  void set_back_to_bootrom_dnl_flag(void)
>>  {
>> +       rockchip_boot_mode_prepare_dnl_reset();
>>         writel(BOOT_BROM_DOWNLOAD, CONFIG_ROCKCHIP_BOOT_MODE_REG);
>>  }
>
> As this single-line-body function has file scope only and is called just once,
> I would drop it and move the line into rockchip_dnl_mode_check(), along with
> the call to the new function. I do not see a reason for the new function to
> come before the BOOT_MODE_REG setting: I would call it just before do_reset(),
> as it is related to reset issuing.

Agreed on both, for v2.

>> +#define PMUGRF_SOC_CON1                        0x0104
>
> I would use the same notation of the TRM (PMU_GRF_SOC_CON1)
> or maybe the same definition used by TF-A code:
>
> #define PMU_GRF_SOC_CON(i) (0x0100 + i * 4)

I'll use PMU_GRF_SOC_CON1, and name the bits, too.

>> +/*
>> + * TF-A sets PMUGRF_SOC_CON1, which makes the global reset also clear the
>> + * boot mode register: the BOOT_BROM_DOWNLOAD flag is lost and the board
>> + * boots normally instead of entering download (MaskROM) mode. Clear it
>> + * before the download mode reset.
>> + */
>
> Good names for functions, variables, and constants are enough in most cases.
> If they are not, I would keep the comment focused on the function code and not
> on the wider context. Something like: ensure the dnl flag is preserved through
> reset, avoiding the PMUGRF registers (where the dnl flag is stored) being reset
> on system reset.

Ack. The comments will be one line, the details go to the commit message. The
same for the rest of the series.

[2] rockchip_soc_soft_reset_check_rstout() in
    plat/rockchip/rk3576/drivers/pmu/pmu.c

Regards,
Ricardo
