Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC7A606A332
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TYVTvVBP;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q+7J4hQm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 603FC81BB4;
	Fri, 18 Dec 2026 09:01:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pu4SMpOEZ5mL; Fri, 18 Dec 2026 09:01:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B044581E71
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797584514;
	b=ds6cv/544mZd4/RoOSlUVIWX1TJ+gPgDDFK5wd3pAeKScPbrtsg1beicxqVzwXF3fkCD
	 syibF3zmnWE8UwE//ggnKHAUJRKb03mJvRdzL58E8dp0vfYO8WAJcRGzFJ3B8ekv5Aere
	 fevP7d7CGi26KAINve32sb/WtJtQkxnPi3hWvdA9JDWikmYwiDXraA9Wn/pC11M+KV7Cf
	 DxSaqMwEkPR8z97zpPOz0PDzqI9Old2Y1WMn9smG6lCXuRGcHj3Ad+vmnIqRIMAgmWALg
	 dDCW7IOM+9oDhhk9cs+/T6GOTiVkW1vjl3Hl1+BmWT4yJh5Q8gTHCHkXQxemt0AX/Rw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Errors-To;
	bh=0IyUFFUwKijIroQSRVCKSgvKNl6KOT4uIWVzD+VMnrs=;
	b=ZjEB6o681K4fVjBKKwihhWdS49Z1keU1yG8ec+HNi6ju0HD2nQZwxZW9dgaBqwQUpK2P
	 X61Q2yfPSas5ao2Kp2EHiT5/vrcNKXg3Yzuvwio+1FQtYhcqrNvtIqulK9Q0mT0hvAgT2
	 Yc2bLQkiBhLfhQ0vW0+xuYR8qHgY/PT+iTSBYZQSLUDRuTqr9kbBhEyr56/bwOjenb20S
	 LrPiT1v8doIZU6jaq+rQEeBKuomAQ5BfTDzFZSx/hDvuVGuHODOjmHU0EoLo+sYMHRAns
	 zrHv8Qyk6waVBXt713htyL3FgP7pQuyEP9W2FseMN7oMpyudCZbY5fJLmhKnFvDGT/g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797584514;
	bh=0IyUFFUwKijIroQSRVCKSgvKNl6KOT4uIWVzD+VMnrs=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=TYVTvVBPWs4PW9IQ8Py8glJPhmGJygHwssKrShlrLf3lZHXUtptIxQZv+vMklhjkh
	 AC7SyqREPz/7+/25k5vo6iWl2SciaDLndz0QbMnHHWcKUfmzlBy/HlyykbAlvtv38G
	 5lohJDXe7T8YSph+XLmnC+aw7Ju5IBq2mvx7nmJTzOpyexnrUD5cnM/Kr7ypCEXhrt
	 Zn96ys9Xz8Ujpv888TGKTBzKHjVKcA2ZMdCyBGvh/4j2Rv15TNG53krQVRCz/xuPGU
	 96iu0iPdCwpjC1JuXMQhVjvgOFFcsESGsBRFVqkwBn6g8+XDJjFEFik6FGbxjrryrp
	 qCC1hYvCti75w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B044581E71;
	Fri, 18 Dec 2026 09:01:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A11BAF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:01:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9ED4E60FA4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:01:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W---vkcQAqgE for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93B9760F92
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=q+7J4hQm
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 93B9760F92
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:01:51 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c566eb60272so294773266b.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797584510; x=1798189310;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0IyUFFUwKijIroQSRVCKSgvKNl6KOT4uIWVzD+VMnrs=;
 b=q+7J4hQmf5z9HhHT/sSdg0S2GQ48yfbsmsiCXgF29Q2I4vyQCU+Vz/3gLKJcyD0FH1
 q9TcXjs0nZCUk7x/9EQQk/MH4HNsk+IU0l5L5x8Re1iHdazDhbVa4ZL1iiQrADTMWxm8
 2zyPNniQ1eph8IW6Uqvbo2v6+85h0/2FEjxaL68AJXAQKzdT3B8L0UkO021j5m8/gytz
 CnexBUXKe2V0CPIWxwt4mTTDYAryPIUbwMHZ+E/OSkt2v8xzOwb871W9yejGAjBmsbnh
 yQIH7ayS0cKXfJZf8cBUb7U7KrRcgG3RekaizddBq3YWeyCKIkYseO4mZPu1okwLa21z
 DdXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584510; x=1798189310;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0IyUFFUwKijIroQSRVCKSgvKNl6KOT4uIWVzD+VMnrs=;
 b=KavxdAlADTzWlxGtEmlve87RMvOWNsKRZtzcJk83jTlgV8/LHxyeOxMeUvF19kvRpr
 V4hUuygh4Qz2rtDeYju+rrQ5Jd/2h57NVbFHKfMaS8cdtOH+Jg3Hw+do9Aj4U/z20IUX
 fVRM0HbFkOi5mHoKRlGbxILSoEih6jXVd/1aJoToQDbOp8AHqM2s0QjA4iIpewNnaNAN
 kPWpdaAnx8mlZnS23aqOx6g5nOfh/QnJL+RTczg+cweeYUpdSDhUnz5dr4dLj9Xg+VBN
 rbI7xMWHGqsWNW3utpqxxOu8iFQCLwKsPK2XvsuR42RlEllwNCknvGtrU0VqwkeN9E0j
 xhVA==
X-Forwarded-Encrypted: i=1;
 AL+hErE6ViDuAQYvgssX1yB+g87BuQ8Cw4bKC+YlWvOerDvK0fmDQjitHIluXOkPOzlhGFEk8WvrRZ4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHfn7xSNrrswuw4DWdjKaRG4xIEiKEdPcSJVIzyESwE+hQVwLTE
 HD/FSzpRaZ67mPL3yfJUvl35TRnFNXAk9vBiFoiRTsZ3nX1Umz//2ISrna6AA3p+wciW0eFnQvH
 a6vLW
X-Gm-Gg: AZFdTZdAtHxYFwVw6f/AtJPE6JaEMNnx9AwTW2R4iqZq47IjGfUTaCYMilUr4wx7Vny
 BhUs0YKxvC9qOK/BsKkv1Sp/1t15VhAEGc6RphslY8qtTHAlKM3nSIJVE+cnIMsOQqwP9PjHtsi
 o55ZxbgMQ4R5qYR0slECSoJ6sC6O4iBiP/OcEUOAWyQThJIyq1G0+DeVf3IuqNSfagU1B5hbtVn
 5fTAhny8cJUlUYAPwUxFKh3CzP/1zd3lEbJbNouCcVaenJ82Um003VrMJwFjVZEEUFAFEo/DHur
 uwJhDou0r767+Wa47hUKnE3ldCoe7bDrnpDSnKA2sDbhufkDni/tmSCU++V2DNtU45R9YTmPiFc
 tDuAB6IRfJNI5aGRDnA0dgbwk5yrOFURodWiH/c+fFHZB5pWkoRxH6u23Fv+ANsaXvzPnv/KRKw
 3g7FaMIXKVL68e4CyqtveZQ7R9mncSLpLt/ENxyOZ5iKYZaG4uxMvjIGTZepxAawprfY6TIy1x+
 Iz3iYxgDfP5ZaLy297837XsEuPG2cOS3+DjU3m5JnsQtqJ7hfCYB2+wS9GszU9lDIgtLfK3Zjjd
 aT2QNn88JrPoafUx8gDZAJorxMhZxarNBZLFoGlQpcEmfFoY6BFW07XWyDmz5N/g2EbhxIPMl9Z
 NPOoERaXh0JPlisqew5Lf4ayoGRDDmQ==
X-Received: by 2002:a17:907:d16:b0:c56:2689:a88f with SMTP id
 a640c23a62f3a-c56a3712426mr334478766b.36.1797584508754; 
 Fri, 18 Dec 2026 01:01:48 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a95b:9013:66ee:65dd?
 ([2a01:e0a:106d:1080:a95b:9013:66ee:65dd])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1e36sm7983651f8f.59.2026.12.18.01.01.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 01:01:48 -0800 (PST)
Message-ID: <72da55af-a96e-4add-b44a-45891eed850d@linaro.org>
Date: Fri, 18 Dec 2026 10:01:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH 0/2] ufs: Descriptor writes and logical unit configuration
To: Joshua Yeong <joshua.yeong@starfivetech.com>,
 u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, bhupesh.linux@gmail.com, n-francis@ti.com
References: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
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
In-Reply-To: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 19:52, Joshua Yeong wrote:
> Let a board see and change the logical unit layout of its UFS device
> from U-Boot:
> 
> - Patch 1 adds descriptor writes, and reads the geometry descriptor at
>    probe for the number of logical units and the raw capacity.
> - Patch 2 adds listing, creation and removal of logical units, by
>    reading and writing configuration descriptor 0.
> 
> Probe now also reads the geometry descriptor, and a device on which
> that fails no longer probes.
> 
> Depends on "scsi: ufs: Service cyclic tasks, and two cache fixes",
> whose patch 3 makes WRITE DESCRIPTOR work on hosts without coherent
> DMA. The ufs subcommands that call these functions are in "ufs: RPMB,
> write protection and the ufs subcommands".

Why not add the:
   ufs list                   show the logical units and RPMB regions
   ufs create / remove        configure a logical unit
subcommands in this patchset ?

Neil

> 
> Joshua Yeong (2):
>    ufs: Add descriptor writes and read the geometry descriptor
>    ufs: Add logical unit listing, creation and removal
> 
>   drivers/ufs/ufs-uclass.c | 272 +++++++++++++++++++++++++++++++++++++++
>   drivers/ufs/ufs.h        |  70 ++++++++++
>   include/ufs.h            |  37 ++++++
>   3 files changed, 379 insertions(+)
> 

