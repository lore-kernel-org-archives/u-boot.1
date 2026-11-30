Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380D8606A339
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 13:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jMe4AJia;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwQgmBSd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 10E40606A6;
	Mon, 30 Nov 2026 13:39:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rf7ODCnEVpdP; Mon, 30 Nov 2026 13:39:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58B7B6070A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796045969;
	b=Ey7g5vLOVppysbPB0yv70PYmWm9DFZ5Ir8GH/KifHrV9Hwkvr1b2MHf+WQHBMYzlhsaV
	 6VJeZKfn81P0xtYEH/3l8xqyhxAkHUnRyQhP4tISJFrBtLz4eFwkEwl30ay6W0LQlXTrd
	 e2KJUhptnvAM0L8C6pXLdL+2t+r7n2vXdMTcQZpg3UZPOD6p9YjS5qOYyajACRqv0KZpO
	 St62nhP+LBfE9O3yC7ptzmjaUKwwfanRTDhia2fqs1idJd5NPssDnuVb/RF+JmRDpfCuW
	 +eDm2VjusmfcMHBrzjntHOKtqrwHjo9tMRScSgJlRM53etH52p6A+og9Ispwr9SvYbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796045969;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qzaIc+c9kRI98+zzVglVfw8w40gGn2xZcDRGHFUKGKM=;
	b=DTjUF2hDMFKsCDo7gLCqyhp7VRHoSmzDOYwI+YTTEtW9DChCsCE98ZJO9Ppxke7KZsVU
	 Hmtu7YdGxAfaiTCVW8Ma9QrfAnj0kfbZBauaejBLl8k9dNzbdZpCjvineVTwnRWTMSNRT
	 7UTmmF1e53Fa5V4m53ET8RQ/9+zLOc0LhDMbtnD7V6nay4nDFUegFRNeU6Cc1mDxvu528
	 xv+shrWFFmRN+0PwKBTx6kMiSnWZ/d/av01DK+AKrQroyb9R3yzRjxSgoS9bkFlS3mZp9
	 Djsk4+A9QCGN0otCYkxmKvS6VzrKUR8bXaocnJ02U999bZS4ozx32JLySPhlZX5aaow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796045969;
	bh=qzaIc+c9kRI98+zzVglVfw8w40gGn2xZcDRGHFUKGKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jMe4AJiaacpeguWwz3mQg31+kG+FcN+Vlr/EZPXl26+hm27cWtpPxhrIjAFoZsJk7
	 gHBsq35aHqZN/BkLtBCfcJ6JbHeR7MvvYt6es8NcxK/3+gk/tJ9ffY4BIj+2rBdPLn
	 y1p++LyqM0TwFoO+AQfIkmafru5LbUAcsQdkHT+k7M2UYDcackk015sF725Df3MvFu
	 DKlW0RpigNKrVTX059qJRXPgFmKGI9pZ9QFFZMYYwtDbvlx7nrMjPTYXktN54/4ZAM
	 x6n1RfXPKS8rgCN0HHDoSxFB2kqdg4cNiQXzmPtZCm+KAdnLnqUZXVpGNefkkoBidQ
	 AT5BujHXmz/Hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58B7B6070A;
	Mon, 30 Nov 2026 13:39:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B35A472
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:38:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2C7FC405E0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:38:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MziM3TYvZ5Xz for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 09:38:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4FB0E405CD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1235; helo=mail-dl1-x1235.google.com;
 envelope-from=asai.6265@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XwQgmBSd
Received: from mail-dl1-x1235.google.com (mail-dl1-x1235.google.com
 [IPv6:2607:f8b0:4864:20::1235])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4FB0E405CD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:38:53 +0000 (UTC)
Received: by mail-dl1-x1235.google.com with SMTP id
 a92af1059eb24-1ae58d17cd9so11724947c88.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 01:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796031533; x=1796636333;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qzaIc+c9kRI98+zzVglVfw8w40gGn2xZcDRGHFUKGKM=;
 b=XwQgmBSdfnWKgLKLrCqNf/ryv4lWD3X311YDod/karhAug9/NM7c4JjIeiX1o9ejve
 tTKELzreGNlsZkY3oIYM6gBxH16g430L0yqSRNJF/IYDZqUXLMKBI4Wuo0bzdwjYyKa7
 4Aistn5qZsDTCz+ZQWqkxnMGMgVwVo5+vQ5MOk17Q79AGbJtA61LCYtbD72oVEue/5/n
 2Sf4a6jZKVAAbfh3PDG7EqpWLBWXpvhV5ErRTD3k+yr5ssTXhSzF2zKrh/8QZkIYNcSq
 nkKc4HDSqn4yes2QQn38sTnHjmG0aWE6a3/cmw2U35ILRDNDDlQCxOtta3UpWvjtWw0W
 wLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796031533; x=1796636333;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qzaIc+c9kRI98+zzVglVfw8w40gGn2xZcDRGHFUKGKM=;
 b=CvZTcJInlQxrVcBTY04gGnyeGVlaUoY4csf0HxoMPXGA9dNZseu4qcDK0QIQHDhyhC
 +L1Z03wKpAOk5lhQSlS8LH5sLgyUjA5n4RtIzxyFo82fSTdq4XXap2GfCCNbEirKTLOq
 gjf7dkEtIK3t+4AizMq/kY+2VsiUOFICitxKPsvx2X58ZRLe/fpiCuUrOc97Y9udJ1Bg
 thNNH+jD7/blWqbb7VAj0YNHjaDh1Y3ryYmB9XbvtP32+1MA1+ZmmLWxMScoRYFoM3zA
 gyNzg3sy33tVEOv7lk7Bd7lHZAr3OKbCAuHoTVe/ZaHDirQfm1kVN1APf7GMFG19VMPV
 VNNw==
X-Forwarded-Encrypted: i=1;
 AL+hErHaR1P36rsvOlL+xbqU5rYGYtw8nRoVoFri6+9vvHN61aUSRTc4fDWTk+0IqXmAS9cIRZZqkGw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+7/2qe4So2CME0YjYsxHORVO0//MveIF3qabK6pOtNyHFCbKKP
 fDahDFxghZ6CMED6qvGAxtj1Vi0MMUoc4zsKPIiEir2nD/7gid6qvYUTvI3o9KCI
X-Gm-Gg: AZFdTZff0AEgLXVIBCD8TFuKqrKteR52b5na+kKPcjhKTxivaWD9C9cvDomI1vYWcw4
 ZCMOVU+HbuRJSPE6TZs+hq9mm6MO6EG/hw+4wCDqwtOqc8YOJTL+o39L0Ivgcm5LDK/xKSwbocd
 Gvqm3D8BE2CKyDc5ZhNPFUBmenNBKRPiiZbTkiXOg44MUzFLedo5fjJrOm4NZceMyf7YLVOfDxn
 YD3t8wjEpCt+1Ozcma4Y0/qKIDUcG16SbXdzs/45aezvdeqCtY2hBtgfDvzjDuf/PkzEAu5TP39
 3NCrpX2nVEcwCAjWf0Prg2VBnYU4Ofnxi9H7/+RwQDj0RoPi6AxNRIlAgri2EV4I6cdKsOlC8nu
 +ZYkpNTfDIcwf1QfxIcF9nBxBgDwuVlIXjNZd4fZcbPprJCkZrhTeno06fyd0j+TZkiAyYXlA1+
 NqtnlqmNyFMYMv9zf5DTqgonyqz4G6xYuP/KEufKCgmjDiiQEWDZFcjsNdcdgu/7EDF58O1oy22
 KnSm/bQi9mQhPz2Y607jsrsekQdS/YER9oW5mS5wvblnwuJICV8NfpwWDPwKkmnp+2edbizTuEf
 z8TrN/LmOHAnh1idpWi4Q27lTKeRo9lMKCy7Us+1Ir9AMW2vW601CadhpO1t
X-Received: by 2002:a05:7023:a5b:20b0:191:a5b2:ef4a with SMTP id
 a92af1059eb24-1b5568b9f5dmr29304677c88.28.1796031532844; 
 Mon, 30 Nov 2026 01:38:52 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com
 ([2400:4053:d960:1a00:89e5:54aa:8188:83a2])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5567e2bd1sm74105414c88.3.2026.11.30.01.38.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:38:52 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>, FUKAUMI Naoki <naoki@radxa.com>,
 Kever Yang <kever.yang@rock-chips.com>
Cc: Jonas Karlman <jonas@kwiboo.se>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
Subject: Re: [PATCH] rockchip: rock-4c-plus: Configure IO domains in SPL
Date: Mon, 30 Nov 2026 18:38:42 +0900
Message-ID: <20261130093842.2330714-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1a9f27ab-d1d3-4454-8852-f6a9ae171e83@0leil.net>
References: <1a9f27ab-d1d3-4454-8852-f6a9ae171e83@0leil.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:39:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 6:10 PM, Quentin Schulz wrote:
> Hi Shigeaki Asai,
>
> On 11/6/26 1:08 AM, Shigeaki Asai wrote:
> > The IO domains of UART2 (APIO4) and PMUIO2 are supplied by
> > vcc_3v0_s0, which is LDO7 of the RK809. This LDO comes up at 1.8V
> > at power-on (measured on the UART TX pin). U-Boot proper later sets
>
> That's odd, the datasheet says 2.8V (but also that the reset value
> depends on the OTP value so who knows). It also seems it's off by default.
>
> Can you check as early as possible the value of LDO7_EN, LDO7_SLP_EN,
> LDO7_ON_VSEL and LDO7_SLP_VSEL bitfields to triple check? Not sure how
> to do that though, as the easiest way would be to print the values, but
> oh well...

Thank you very much for reviewing. I read the LDO7 registers in TPL,
in the probe of the RK8xx PMIC driver, before anything else writes
to the PMIC. LDO7 was already enabled at 3.0V at power-on:

  LDO7_EN       (0xb3 bit2) = 1
  LDO7_SLP_EN   (0xb6 bit6) = 1
  LDO7_ON_VSEL  (0xd8)      = 0x60 (3.0V)
  LDO7_SLP_VSEL (0xd9)      = 0x60 (3.0V)

So my description was wrong. The actual cause was that PMUIO2 is in
1.8V mode after reset. Its voltage mode is set by the strap on the
GPIO0_B1/PMUIO2_VOLSEL pin, which is pulled down on this board (as
noted in the schematic).

The IO domain driver sets bit 8 of PMUGRF_SOC_CON0, so that the
PMUIO2 voltage mode is taken from bit 9 instead of the strap, and
sets it to 3.0V to match pmu1830-supply in the DT. This is what
makes the output visible. I confirmed it in TPL: writing only bit 8
of PMUGRF_SOC_CON0 made the output visible, but writing only
GRF_IO_VSEL did not.

I am not sure why, but fixing the PMUIO2 mode also makes the debug
UART on APIO4 work. Do you happen to know anything about this?

I will fix the description in v2.

[...]

> > +&i2c0 {
> > +	bootph-pre-ram;
> > +};
> > +
> > +&i2c0_xfer {
> > +	bootph-pre-ram;
> > +};
> > +
> > +&pcfg_pull_none {
> > +	bootph-pre-ram;
> > +};
> > +
>
> issue: redundant
>
> Already in arch/arm/dts/rk3399-u-boot.dtsi.

I will remove this in v2.

> > +&rk809 {
> > +	bootph-pre-ram;
> > +
> > +	regulators {
> > +		bootph-pre-ram;
> > +	};
> > +};
> > +
>
> issue: unneeded
>
> bootph- properties are propagated to all parent nodes, so bootph-pre-ram
> added to vcc_3v0_s0 should be enough.

I will fix this in v2.

> > +&vcc_3v0_s0 {
> > +	bootph-pre-ram;
> > +};
> > +
> > +&io_domains {
> > +	bootph-pre-ram;
> > +};
> > +
> > +&pmu_io_domains {
> > +	bootph-pre-ram;
> > +};
>
> issue: please reorder the phandles alphabetically

I will fix this in v2.

BTW, while investigating this, I also made the TPL output visible on
a cold boot, by enabling the PMIC, regulator and IO domain drivers in
TPL as well. I plan to send it as a separate series. Please let me
know if you would prefer it to be included in v2.

Thanks,
Shigeaki
