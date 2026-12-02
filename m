Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CD1606A32C
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 23:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aooW2RGg;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AZNV/ke+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30BA4509B5;
	Wed,  2 Dec 2026 23:07:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qCZIkbhyQQGb; Wed,  2 Dec 2026 23:07:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 886BF509B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796252852;
	b=YjCl7Ms+2qD5gnL4wjlIApi55nOK6xJMOc4Ck6E0N8e+cSrlG1mCahcSixBOc1CmuSKx
	 iEvziiaLnR8bu45CgfeIRy3Ca05HFXXKVUQ3QTZ6vZqZ//EufKIh1AzNu2qW86po+5GcV
	 ARXT54xSV2Uhqz4C0Eovn+C1QN7ewpglfcE7nNRuvr/p2pVb0pxlqdQOZ+zy6WDoj5/60
	 02I2xdftYBqxw95mV+oCTgew5uIxQZIbU+V8Udt4wD6QTg7qonD4xFkfsCGW3cA5iOIaY
	 bulPye2UlDnsK73Oo8KiYmh2YeHSE/sObgKgaCWCBHWBp0sxgq8P0cCAR6VnAUHwMuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796252852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zID4xX/nVgCz/9W2HWpfsMW8wmn7Szzb+Bcfrr0d+DM=;
	b=NYvMR6MvQ+k0Olk6pcLmmTHEe3TeHs3IKbF/jstfqAQt25CmYU1eMYuG3uqn01BYnfRP
	 BwLRjuWyhthFy2/YBSpcPNaCWYxQiih7lHO+G2H8qOZGHhYzdVz/OZlNMw4uYc/EXiT1d
	 8YMjkid/SUAIgBukXA08VFk70J04U9gq5gi6WIF1rO8SBTBvZj3IlRZFLRH0OmDzQrK02
	 MFhWaZoKcLEjMlOWeW4Na1jd7jdxo2kK26xuLuKTkXmbVcZfDkbSNBmwWa5S0H3a+N3LN
	 YcbzeUAsTFDLJrrMUMHNKbTcM9OGj332AU31HXGqdhYwj38Vwn8Qgif0jIJST78M1OQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796252852;
	bh=zID4xX/nVgCz/9W2HWpfsMW8wmn7Szzb+Bcfrr0d+DM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aooW2RGgTdlHFoDRSg0lvoL3UwXmZmRCNAjrKE6K3qzE8uub+b+sfb3pdBhsOlxMQ
	 /1K/fmhHm0PVdkzXQLcZ38bmoMOGNfkBo+j/WlV/ygSgYhpbhBLeuQh8w62Ozy4jw2
	 WL+sqKrhsrUshDjP42BkQ9Y46vwuQdks6ME8i1KIT/amxZAbPs/y06kMVoFcQ0Lm4o
	 LEaS6Vid+mkeN70fl2e+lkJOSDBmDRLMhu/LSOY/zPFhFcNh5bsX7Xl/AWDuGEJ5bH
	 XFdNV75tdowf2Qv8VfrtxiEj82sBd2DKBnFftO0bfuzoE3gdW/SaacTYMQf1ukRKRc
	 CJlpUZ5aqKN2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 886BF509B3;
	Wed,  2 Dec 2026 23:07:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E0912B1
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:07:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 23E6B401D2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:07:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HGlixUUqclnT for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 23:07:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 155F6400BB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=AZNV/ke+
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 155F6400BB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:07:29 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-48e2d5a69c4so6734880fac.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 15:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796252848; x=1796857648;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zID4xX/nVgCz/9W2HWpfsMW8wmn7Szzb+Bcfrr0d+DM=;
 b=AZNV/ke+C4oHCMGjKB1vKTvLvwaaeXXHMvw/bWxaHIWv5rQL/iKRRH/EqfLim/iyVp
 K+rAiToaFdMEE/GQaUqe9xpNl9ibBjMb/fSvhjPvwHKPJEVFWn6fbgfHAmLSXSbJhPim
 zwTayNkGTJk4FeztgYd91jpX4TbqLt0bTtfpACsLfs5HM1Fr/tGJrs6oVgCHnXiL4KTQ
 kk/rpNC+pxVrLYTjg/nHL/ANuuGK855Py9uDk1xL3cWL+n4Z8aVGQTgUlLnqMGWxKok1
 2r/YcTnlLRd7wXhV39AyWCxZIKtBSyj+nmkgYwd3zzNKQ0J9k9/QJVIpeorOQk2d76aQ
 O/ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796252848; x=1796857648;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zID4xX/nVgCz/9W2HWpfsMW8wmn7Szzb+Bcfrr0d+DM=;
 b=MjJkiRkroIQlxKE4LF5MUiRj5ssXcSA1uTanJwoLqlEbScnJPfAyTDv2fPEh2ESDr5
 xCvirinntYdA8r9u9HnN5IMpLSnBAEIBCwjWQRWASxUEnO+8CCzl29RbMDpUlL/KxjFG
 FCv24SKS9F9euXDMPrAnbwVMOV2d4v6occWgC8GulGSgJeC1uLIqXH9Ts5tTzU6RpM+2
 1pHXc3RYb+IKqEnHdVc7UkQh2tsDt+33jHYWxic4okkS09s2Bj0//dzqWNI2/ozublks
 7TevSBZHUZgfKK9pSganyIRWVcOiSrZxQwwNFifYCuneGH9qDiEPcy674dBkgHsv5KWR
 UK0w==
X-Forwarded-Encrypted: i=1;
 AL+hErHRbtShhiK9367i0/7+X9W02TA7gTnjMyQEIHMO14WqFcWMvntI9pXke5oRiiDMhbLh84tbPtE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/MBmRCqbXlVJw7xeAvBEaFCbawBuROCKhMwLxIxA3Xw5tHv9+K
 b/1cKCHUu65dlOgF/DC8pXkIr49i2fmgfMu3n5U30aiY6fIbIhAmVKkBttxsCOY+jRo=
X-Gm-Gg: AZFdTZdE+Ml4G0L94jTjYnmx9u3Iu1MwQKf37tx9Kp4zbjq7zxk/qag9i5lOu2QsxFt
 bK5y7O9z7371FaL4sf0weLNpIaYkRQefItL+jY2AZXEgAQRutAxtRD5wStDzDzP0xhefc4BNGrY
 1myRweP8BNVnZUf9aYoWsn3QHt5jTk/AZ5cObEZFyqXmYLJJsTVEpeE6zDkybXksBMzSuGytuGN
 y6KmaFbOHHQ+TjKRbfr+6fAXD6UBEKPNOXsHShXM9ItW1KZzIU+qxt0d75ttgEgeg6lvF5rRbmB
 PNCWWU+Mh/K85gUPnt1HzBJjTxTTijEZ97aBPgNdE7/eBnyJ5VziM7MBk7ng2eDRP9AA0GrUfAL
 IdtSlvqI94hGLx3n4CPoeCNTuvz3wg5EAabpsGF6bRR+PV5mMSgvFCvG5PPFXWkcUZ8upQPjQk4
 u9JH3lNUEYcaeJm6WMw+WDX1OhXe/Xiplt+En1ZX1A6HXBHtoyIPeKHtB/UtC86dxeU1WbLQxri
 TvRUh24Ei6Wk3xVLFsXrkXoqGXBr+lmW0ba3HHp1odW4Q7PMT9etYt67bAQpsNZUPn8McnZ/WON
 cY+aFYomDVxhDtV+nIrLNmmUHsgA7SodzTQQaiU38LY7Z+vpJVF1oXwEdgh2QajoX+FoN128xxF
 Vig==
X-Received: by 2002:a05:6870:d149:b0:494:7af4:9551 with SMTP id
 586e51a60fabf-4bc863f2d71mr37705148fac.47.1796252848527; 
 Wed, 02 Dec 2026 15:07:28 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:9b38:c71b:5132:7e3d?
 ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5edc52aasm39052902fac.4.2026.12.02.15.07.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 15:07:27 -0800 (PST)
Message-ID: <11e1b955-437f-4739-866b-26a599d303b6@baylibre.com>
Date: Wed, 2 Dec 2026 17:07:26 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/8] Enable I2C on the MediaTek Genio 520 and 720 EVKs
To: Heiko Schocher <hs@nabladev.com>, Carlo Caione <ccaione@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org, Chris Chen <chris-qj.chen@mediatek.com>,
 Simon Glass <sjg@chromium.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>,
 Lukasz Majewski <lukma@nabladev.com>, Macpaul Lin
 <macpaul.lin@mediatek.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261123-ccaione-upstream-mtk-g720-i2c-v2-0-7d3f843db7ef@baylibre.com>
 <0ad12d83-83d2-102e-4bf2-df4a504cc30d@nabladev.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <0ad12d83-83d2-102e-4bf2-df4a504cc30d@nabladev.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 1:19 AM, Heiko Schocher wrote:
> Hi mediatek maintainers,
> 
> On 23.11.26 11:22, Carlo Caione wrote:
>> The Genio 520 and 720 EVKs share the same I2C wiring: an MT6375 on
>> I2C4 and an RT1715 on I2C5. Add support for the MT8188 I2C controller
>> and enable both buses. The series also fixes clock gating, pin pull-ups
>> and DMA buffer handling.
>>

...

> This patchseries is assigned to me...
> 
> I have reviewed the series and given my Reviewed-by on 1-4, the i2c
> driver changes.
> 
> 5-8 touch drivers/clk/mediatek/, drivers/pinctrl/mediatek/ and the
> mt8189 dts/board files, which are not my area...
> 
> Can I pick up the whole series for u-boot-i2c next, or do you have any
> issues with one of patches 5-8 ?
> 
> If okay, I can pick up them, or may you want to pick up patches 5-8
> on your own? Or you may want to pick up the whole series, all works fine
> for me...

If it is all the same to you, I can pick up the whole series.

> 
> Thanks!
> 
> bye,
> Heiko

