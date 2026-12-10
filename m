Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5D5606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 08:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rhtYNwaV;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ySLqVMol
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F0AB40B45;
	Thu, 10 Dec 2026 08:16:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J2qa0ImynnEW; Thu, 10 Dec 2026 08:15:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 975F640B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796890559;
	b=P/PviZovsgNmEQ6WuBCTAqQ34n3udIeWo+Q21Br0Rb5T1A9C+JMu49fHLV5fW+Jhf2bd
	 l7MsRl8oZFRBOP8DolWPuhiposEQob3qzBHUAS+WjDYLV9mdyXNHpRI5mz0jM5KzfEY0i
	 vprqiTtvYF9y5jjr2GBNsYdzGWZmh7tsJcv2a+JSwAfEqH4wT+WAqiY8XeUTIlyZOU03W
	 MguVpYFT8qc1sByXMkdkqhKRVP+QI4dfwyRSb+aUWCiEk1a+tFLgeo2aO3NFuXEbohOrK
	 hFlyue0mN9uWGJiEEJ3JD0e1Z70JXu1xiUXShvdoB++GLsIzjl+xGvKXBFhlc8BgC9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796890559;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=KeKSc85bq/lPNgjmzdpytmWu3AgZXClAPdIqUmocnaI=;
	b=XiintB+bJ7+6x+ky7l68BNb8U0BBs2Tc7YUS8YW578Of4xRzBEv2nZvXHavlkIgJfhZ3
	 51nCMo2ISBF1+ziYE1KCAPhB270bm6d1ZsZUOOMGi4/BoAl3OGtYfUh6AdyWx1d9B0hC8
	 NqSdrgs9cvhstzkeAWPxXLa9pc7lY+Hw6WMAa/tm22et/dlMnb2TaaPxgrbgdPSj9e5WY
	 oqKtH+jMVG6lWyhQZLAqlRKN78lSDKBXUZW6kq1wDMa36Ul+03GOk9dy+5WWec9Dzmzez
	 KAnn5pstEEpaaH965Ldf7ea/peKea67VfKJpapLxSahiclCCSgERtUPn14WS+UnQlPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ySLqVMol;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796890559;
	bh=KeKSc85bq/lPNgjmzdpytmWu3AgZXClAPdIqUmocnaI=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rhtYNwaV6uXbj/TrItrMDZB2UTjwoFSbsjDhxw5uCgoL2eu57LFUU1whO4QUPalc1
	 qsAiISnOXItP6XnhtEAOXsN71ecur2ZsqcdLRkluEkRhIr5MGZiborOqVC9JpdWdUU
	 MZUVxSdQ5efCcgM3WFzGaHXeAdD76vsdjvXg4XCkzBIinU/NPC1RMgU/mjy2hqSaA4
	 n3NXNKUjBlKLed+zwaX0JDumas5Q7SPPKeDi02Bcvxf/agj7/YSoXm6P/efo7UVIca
	 uwq+lKgtOMskQOLBOLICMlMZUpjpvTg/ubu1qER+dq3VvGHk7r/maS8jNxIub5N6lQ
	 zrhwZiGphqzGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 975F640B38;
	Thu, 10 Dec 2026 08:15:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8BFF847A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:15:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 720DA40B38
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:15:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yObNAIZ8BX7D for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:15:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 66CD440B37
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=ySLqVMol
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 66CD440B37
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:15:56 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so14136725e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 00:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796890555; x=1797495355;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KeKSc85bq/lPNgjmzdpytmWu3AgZXClAPdIqUmocnaI=;
 b=ySLqVMolWotP0W/i2gx1o6BqkkBHHbUwS5ETKf31mMfDg/wAr7ivpypPcmB9NCGmV2
 VO6mHKa3UDwijIBrIG0dcqkE8ePrZcJSeCjZihusqsE9Do2OslMiEAmfF6EyYVvQXxR6
 7Jqu5XcXUMzd/uGaaeOd/T7DVR07hQLPRVyNAyTBCCr1kyhkup8YUwbcIk9ejZ8UaT3u
 1uzbSfQkWIxOJL3zMQMM0A63agZJrtuvSf++BDEwVxE3cjsD2QUyQOBMVbB0Dvdy7o0d
 6uLy+Eaq9iiRB1yvtyGd+HPF40trsbvimVghmulTf5iyLT0IYwYIS/e7JTIpAOoW24XW
 qB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796890555; x=1797495355;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KeKSc85bq/lPNgjmzdpytmWu3AgZXClAPdIqUmocnaI=;
 b=XXnyDGnX5pcrF3H/3fPDXTtHn7qkZFYUSx88yVTL0/OwPvZw8ppcVB2AjXUuTEczG8
 ZuUSTh/8VL8V1Hnjzw8Tgi6XES2oGeSwx9D9eVPKf9pd24N7d+668JP5IPjLKEdiPQxM
 tVmtCnxqiQKAlJLodBRh01DBBxwMuvGFuOrRuYMPrHuQWgzmwPqvR9sBUsRQ1KTFEvVs
 kji7JjIxpdtXWGurC5UigfKbmXTZ4ON6GXImRL0yLDQpCWaxTjmajbZlra+eNo8KF9yB
 X1iIeQydpcfhhTjywLDJwoANcxmefshAighz1izZhc4Y/QzC8jXiN1JhrOcw8TzpAQaj
 8/4A==
X-Gm-Message-State: APuU4Z+Wc//cIxqHtdFjX06bIaNGbEVOYmSlIhZCST17KhnYeHnCoMvP
 Z42RfDsYj0or050Nj0DsM30lSaVKQdjRKxLjl1/W9C3I3811fki2I9d7uQMYqq/0+k4=
X-Gm-Gg: AZFdTZecUSHrS9ZWjQ0z/5UgNWIdHh2mLMc/uNd6cB4hUhaHJetNZw6RnQimmnlBs41
 HJzA8AIlHG2kNxJeORwC7sDdH5amZRzmPwTIw5AKzbJIgVQ3B09F7h+n4KnmTHWGJ4xpDvHE07d
 POryjxMZQkaeVx35O4dBvMS913GR0hDm2EW/iGwo7wmzT5mYqVLorJl60+M5PQFdWdGk9LZYGow
 lAneHKeR0cG8sMw/qlrbw+7uv6ZrERaAewD5outYg7sDh11KUYbHXHcJhVpk3UF4fAwqBWF81zQ
 w9Q1D/QRAphHtEgg8gBiR8tL52OvFm8IV5o+KWnring5/8ZG0mT26uvPIMJre3C7d6rbeboT2A1
 ok1TeHWT4SlkUiaY7GvYG9TWz+PpQWanlHf7KVzHlGvCGk/Nz56ygLKL5IvvYc9xVZZu8fI7dCC
 uasr3L7JGU8gkBE9efcYOPWJP820SKT63+LLS3LzrXHjAKNhkDU7r2Rm732Yw4CkZ+aqgUcqLrg
 JY8jqpCTXqFlvgZ3wBvqacqcHpAgsTnhSgwr/yJrpaECC1yZiwIauCn/XNiEeNW+KRQ58XqyNoa
 P4A9hA1J2XS9EkwY3mCNq86QrtkiZzNwW9d140cneHcQUPrMqZeUZHMmEl7HbOT9BV6IRJdPCCQ
 sOBKX5LhI
X-Received: by 2002:a05:600c:e556:20b0:4bc:1e57:f884 with SMTP id
 5b1f17b1804b1-4bc1e57fa1amr7940835e9.8.1796890554580; 
 Thu, 10 Dec 2026 00:15:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:c4bc:cea9:87d2:c548?
 ([2a01:e0a:106d:1080:c4bc:cea9:87d2:c548])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298aa4cfsm11551550f8f.44.2026.12.10.00.15.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:15:54 -0800 (PST)
Message-ID: <fb8b2803-7b99-4805-8cab-884612da02b7@linaro.org>
Date: Thu, 10 Dec 2026 09:15:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 0/5] ufs: Add UFSHCI 4.0 Multi-Circular Queue (MCQ)
 support
To: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>, =?UTF-8?Q?=C5=81ukasz_Majewski?=
 <lukma@nabladev.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
 <9a2956e4-3820-4c36-ab16-6782ed9ad1db@linaro.org>
 <179670946232.946949.12540608064009500109@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <179670946232.946949.12540608064009500109@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 07:54, Bhaskar Valaboju wrote:
> On Thu, 3 Dec 2026 09:19:10 +0100, Neil Armstrong wrote:
>> Before merging, could you test it on older non-MCQ platforms and older MCQ
>> capable platforms ?
> 
> Tested v3 with CONFIG_UFS_MCQ=y on:
> 
> - Lemans (SA8775P, no MCQ), qcom-next with the series applied:
>    SDB path. SPL loads U-Boot proper from UFS, and U-Boot boots Linux
>    from UFS.
> - SM8650 (MCQ capable), upstream main:
>    - upstream DT, no "mcq" reg region: falls back to SDB.
>    - "mcq" reg region added to the DT locally: MCQ path.
> - Nord (MCQ capable), upstream main with the Nord v4 series:
>    MCQ path, and SDB with CONFIG_UFS_MCQ disabled.
> 
> In each case: ufs init, scsi scan, scsi read, scsi write and boot to
> Linux from UFS all work.
> 
> I'll add these results to the cover letter of v4.

Very good, thanks !

Neil

> 
> Thanks,
> Bhaskar

