Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A0B606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 14:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=i2wep26r;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G+ntFfzd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A237660717;
	Mon,  7 Dec 2026 14:35:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EWxToAjtwc8A; Mon,  7 Dec 2026 14:35:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF253606F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796654148;
	b=RmzqCVpYy/cYn/mQ9PPL0KrgcY5d5Obf7xMk6ezU1lb1cuvs8Dv2h+kypeoSpKjMRaf9
	 30+sTExSDwpBLNfpbGsSALtCc50yV9JtERanKkgeNSsXwflXD1iRezBzez3aeXAoqB7YN
	 5qS9zLXds/gXlWBQIANwDzIuNchdRIuMpLBSiBjkrd6nSbggxFgGKSAIvw4Hse2XTac5J
	 DXW8TYc0CNh8en7vcWQKd7I2SKGweXz3TnzAAVI6FT23WkPCZ2fuYNGrv0UMx9jm/mTO3
	 oirKtBD42zp/p/SDG9VcFmB9DkF9bOaHJgOEwzVfCndZT2ymvpdXiCDyx77EWlIzZhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cz902pDFec82TYpzhDCXkKq4YPjw93Fca8psTVMI1QU=;
	b=quq277HHRnzdwJc2mEFYxfjoCXZwjMr5khgZCVeqYpI9mQoOQbo+l8wCwH1gMTIQ8dke
	 b08YY0bwNcX3lIcUhbht0oZuMRoixiBkhcPeEinx16weM6wBKZSfboPaJHfKGdQYAVWWN
	 tni0QDphAdcuP+y50dzKLMi+/m48/i/BXBngJ2TiB2DRajjNlF6z2ymbN/g2CX9gq4gjE
	 gA+5h3EapvpOmLOmjgTwe28h/jEA5rZWGCzv3veu55wB9MtE27tgd2vTlVNYXBJrDbgIv
	 smCw0IjbcdZaAcUAYC7aGiGyJYEIaaoWHlcUsU22gMUR1zmKySpRCeNqH6xbwUUQzDw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796654148;
	bh=cz902pDFec82TYpzhDCXkKq4YPjw93Fca8psTVMI1QU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i2wep26r8OEhEFi3xG5B6ZszQu/eIwY+iqbjWULgWJ7mJdjcEG1qN4QS3Z/6agS3a
	 pM3UbjgZuTc2dnoylm2AQYhtwJspWCnynIUtIqcOSUVtgXZvEZAl67Fa61rZr0ktTd
	 KL2LB1cZ9RbIWyCCQNlnbHJNZ1gK357R2+jCyN6JU7BHRVHriwOg9BeY2kW+t3mBXp
	 Zj8VFsgNOoZkIfkSC2xNi/QkI1/zgZixETFykYGpM5BpgneU3LaJieg5XdvfGX7+yl
	 WFWRm1Ohgh2+Zdn269g1RuiMqhMHv8NtLdjhLddPMXyVoKbevWM+8scmrsN0nPtw4i
	 l0gulHWJ3WTCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF253606F2;
	Mon,  7 Dec 2026 14:35:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C9F1E2A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:35:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AF9A880F86
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:35:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gfb_nIRAvJzm for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 14:35:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3BB1E810E9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=G+ntFfzd
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3BB1E810E9
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:35:43 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so25457045e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 06:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796654142; x=1797258942;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cz902pDFec82TYpzhDCXkKq4YPjw93Fca8psTVMI1QU=;
 b=G+ntFfzdamAo2ip0J5Isajf3616D55rpJjC4698vz9Ru4wEJ5y9CIaHlmZQFqU4eEG
 72RxVkdNk3F+MwvKyKpEuDh43/2v6LdfGVzdVzGvTrL/OEiQcd/mCUwryrRB4hZnB7lo
 aodsR3bBTu+Ay9eQ0vo2gfbGxw79qrm2Tign5/poI+2qoCpopz1qqxzf6DtS1+Nbp85j
 qzp6uWAt9wTbtush0V2/GOC0AJ4MxuUUJHSuhFD8K7udMS705NBFGzwxR+9J7/Kwmi4H
 /8YjhkL3TmO4VIVs/clnvEfkFL20yUwTQp+09EZdDejfawkYgbVbcZEwE5o5Uzwa6hsY
 NtsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796654142; x=1797258942;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cz902pDFec82TYpzhDCXkKq4YPjw93Fca8psTVMI1QU=;
 b=f6YU+ecYkQtR2dzQgvNsha4gY69g9dpLpSO02zBZ0ZConEsM8Sj92Gw+sZFhGN7cB/
 N9zRR1Ql1REo9gPAqzX789b6FPKuM+7CIzornnFyO4HMY5tCeKe7yFKTh/fu4Yq3TZL2
 aRnOCaUgk7CCac+4aaLj1XFvOh6SFM+ll26fW5ASpYrDOFq5NH3wrtoKRxHdVwjD2XxS
 NvN37Wm3bYYusgHt5H8Yx1Hn3QhM2ufp6YsoGB9jtzQ6/hWl3dTUPb5OiLKtVQcvjypR
 cQFxYFILkSzGHgL1DBNfwu9N5E6C7P++sCybZxmIW/rtTlt2KUVmXWNZthFNRltkBKEA
 +1KA==
X-Forwarded-Encrypted: i=1;
 AL+hErGRCmuoFhagjs9hlsGiCf3aL13P5lNrcbs2tPR4DwwM8t/beQtaG1TxiWFrY+a6B9Co/A8jS9s=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+daXuH+fDh6QATfehtu1nEdUXqowMlWxLa42+oW1kL1b4Sjxmp
 dwYyyI/6HrfAdxyVPaO23Xd89tSlE/2I2SPUCw7SatthbV92IHvG5P/sc+cw0NWuLx9oodvPE5k
 Sk8qaZ4ZH7w==
X-Gm-Gg: AZFdTZf9pW+yxj2cpnzVmW08n8Ovq3a/nq8zVAwq8Q+KDaQS0vN8Cp+3F+611/I7xjs
 X1qp5UjwkstuX/k4zpI96+haEDFkDd8QajoobLkzo3augZ6zYGtxlsmEEOFVD0d7sH+8AP1Wsqp
 GGjefHd3jiFILztd0V4vhWRcvKuvv8MxtTW2umOvBgSrgyFBkzQ3hZ8ugOrTEr3UPRyIUNewKyF
 EP8xEHsUloAQvQLDmPGZFYXzWSXB7AcWoO4wfjoBOS+VyU9PlKo4RG2c7YoUrGYBhN36BvqPGba
 MDuoRzSND7zXacIEiV13tBzFjkfNxqY8P6UMZwvRhvsJXnrqPWeHxSiIAotbUPzp/C74hoGvTQA
 jK9Vr4KAiYFm+c3VXnkEf2u11YmRiRf/JfN8Ij+QLRxBbbzHo1efMtMrds3Sdr0jlIzXI15FQvM
 cjjR8bYpVETCWxagDilqyaHglDBvy19Y9Jj8NxO4tN6/G8GTHksy/R2IIZ0+FxySXA5xfMdAGKY
 FT2F0+dw72A0zMVu1gpBFDavHU2ulS/gJlM95+tG0ijhC/F2OIQ8DbXbufqoLZs+CmqtfywLxn1
 p5/SLplvMW/BSCzXcFj4GGCGTidQCSwXWiWJ5m8iLcFKEHnqnxbe0qMtc7lwcdxHrZ8ikfiXfwJ
 uIw==
X-Received: by 2002:a05:600c:2307:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bbeb8eb2a0mr159441985e9.26.1796654141729; 
 Mon, 07 Dec 2026 06:35:41 -0800 (PST)
Received: from [192.168.1.62] (140.30.66.37.rev.sfr.net. [37.66.30.140])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8b6fsm25891316f8f.10.2026.12.07.06.35.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 06:35:41 -0800 (PST)
Message-ID: <0e93d02f-c708-434f-8f9f-4cac16e393e5@baylibre.com>
Date: Mon, 7 Dec 2026 15:35:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] configs: rcar-gen5: Enable env erase on the Ironhide
 Cortex-A U-Boot
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>
References: <20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com>
 <20261026-clegoffic-env-flash-erase-v1-3-18777abd1bde@baylibre.com>
 <976abcd3-f947-4273-ac2a-97f7eb10f367@mailbox.org>
Content-Language: en-US, fr
From: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Autocrypt: addr=clegoffic@baylibre.com; keydata=
 xjMEafx9bxYJKwYBBAHaRw8BAQdAtc85GIwDXLz0rh9thWXC80Lji0otVDVncXT4qaS4j1fN
 K0Nsw6ltZW50IExlIEdvZmZpYyA8Y2xlZ29mZmljQGJheWxpYnJlLmNvbT7ClgQTFgoAPhYh
 BJjMiHuM4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsDBQkJZgGABQsJCAcCBhUKCQgLAgQWAgMB
 Ah4BAheAAAoJEH6EW4KtCh6Tt+sA/jVC35rY1npFlOy7YnncTdrID8Qf855JA78IzXgvzpGp
 AP9FkuuT80m66PP3DvgYX9kVnG17mSDKO0+v2W18v6ZgCM44BGn8fW8SCisGAQQBl1UBBQEB
 B0DMwF4u//aQyzsFlO8rPJ/cqsAuPH80IeIA3HOEo5mlVgMBCAfCfgQYFgoAJhYhBJjMiHuM
 4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsMBQkJZgGAAAoJEH6EW4KtCh6TdSgBAMDS0MiWCivt
 LjzZc9bs+P/xdXywUjDKq3lpQGJ6vZ0GAP9vI6DnN7vwVK6jt6/+0aBGkog5Ura9+WwRFEdM
 vLfPDQ==
In-Reply-To: <976abcd3-f947-4273-ac2a-97f7eb10f367@mailbox.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 11/4/26 6:08 AM, Marek Vasut wrote:
> On 10/26/26 3:41 PM, Clément Le Goffic wrote:
>> Enable CONFIG_CMD_ERASEENV so that env erase drops the environment saved
>> in the eMMC boot partition.
>>
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>> ---
>>   configs/r8a78000_ironhide_defconfig | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/configs/r8a78000_ironhide_defconfig b/configs/r8a78000_ironhide_defconfig
>> index 527d338a663a..bb11166092e1 100644
>> --- a/configs/r8a78000_ironhide_defconfig
>> +++ b/configs/r8a78000_ironhide_defconfig
>> @@ -16,6 +16,7 @@ CONFIG_CLK_COMPOSITE_CCF=y
>>   CONFIG_CLK_SCMI=y
>>   CONFIG_CMD_CLK=y
>>   CONFIG_CMD_ARMFFA=y
>> +CONFIG_CMD_ERASEENV=y
>>   CONFIG_CMD_MEMTEST=y
>>   CONFIG_CMD_SCMI=y
>>   CONFIG_CMD_UFS=y
> This should be enabled in configs/renesas_rcar.config once , not for every board separately, that only leads to inconsistency.

I did that in v2 [1], but rcar3_salvator-x then fail to build in U-Boot CI with "u-boot.img exceeds file size limit" [2].

In v3, I will disable it in rcar3_salvator-x_defconfig only.

[1] https://lore.kernel.org/u-boot/20261125-clegoffic-env-flash-erase-v2-9-8d31a33a54d2@baylibre.com/
[2] https://dev.azure.com/u-boot/a1096300-2999-4ec4-a21a-4c22075e3771/_build/results?buildId=13811&view=logs&jobId=5999bdd5-54a0-5a16-613f-e50223f219db

Best regards,
Clément
