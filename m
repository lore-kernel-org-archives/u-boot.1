Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5711606A32F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pZE7wkmx;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zesJutxH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89B58822ED;
	Fri, 18 Dec 2026 09:00:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s-gSlXAdop7z; Fri, 18 Dec 2026 09:00:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6C5A822E3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797584432;
	b=QhxTIjp6iOXDipIF32clg0SdhErv7BIlTRUaYzanXIa7ZCpG3/kEda5D7zVn8DMztAp3
	 1m4ztKyBo3XU0sNxFLlfPgnzjXWXwsXgkXJViWEOtaOPe24To/ZnQmLfkIbk28B8UL8yn
	 s9goyT9LmniWAnKQ7pZk+RCqqDQ/ZEZDM1AiExFpJmXgLvNusC092VEGQ56cJjClPACZF
	 YK2dWhP5PVZwCLPVwRpfNovfK6cNcgkOeW67cJ7+fuQC8AqRQ+X8jCn6ZmPChKF2Xayd5
	 tEdQl2Ch9PX5qqml9EiG3jHJwjl8ktIumK84Cyw/N0jZzu2CxYu2pFZBD8v3Vkp04Hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584432;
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
	bh=pLR3NnCUSP3A9SPEe6jsgljyazKy3f7NfGzooZ/XJ8A=;
	b=OKXheOlg7u0EoBDncgt6/LVuFSJ9K2h84/aRg14DZVnCnFu47JuC8APvHxjGl+4ZH85F
	 gUR7/TF2+Fq+LqqtP6hLWkaG1C84CIskDzE7DFIzOHx5ww1NE6QLwHFxeE4nmgTruT2+r
	 jBqr5DJjtv0D7iXc8LzWQmclEaa/ud5jpEhJzBoj1yttRMIeLi2E6NnDN6s9gNyOZyovt
	 dFZNye0GUq3B6pUfl16OtxDsXv9otJIe2SdwUEUY5x9VA2a9NbvNyzKKtcR/d8l6O0exn
	 mkNdotiETqNAXje/YeohRH3f6XIgKAWOy4GkuJD0K4+SFAcPsqqJCGGGK9WWf1FO9NA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zesJutxH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797584432;
	bh=pLR3NnCUSP3A9SPEe6jsgljyazKy3f7NfGzooZ/XJ8A=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=pZE7wkmxaVeM2fLHbTEUkCoyHXHAZQZnBtYUOx8t/lo1yvGOKlK0n+iervCYObRQQ
	 QJMQFYzjf5j0GTtppbHZ6wll91UcBBgMEg81tOslZ2wIfmk7n6QwMYGDm+/bDskInA
	 xuIxw0PnPAVIuMly7jnl5Psqs+amsyUa0H7G45wQKJIXvoYVvWnKrvIcHKjLgwbHnI
	 vpyzfTbL5tgXARKJwSRTRQXZ/8367jPBY+1AT+ZS902FsomjwRn2WK4nbeSsFgbZ4W
	 6U/PWKIJfG+uUynjrtOLXriJSvs2Jy0VNYajFa+qpWWWWKwKorFjWEUi9k5A6RFUws
	 S0U1skvMUR9rQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6C5A822E3;
	Fri, 18 Dec 2026 09:00:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A47501BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:00:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 89BEE822E3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:00:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z-mmxPHhoU47 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:00:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 80C1C822CD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=zesJutxH
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 80C1C822CD
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:00:28 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so16587485e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797584427; x=1798189227;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pLR3NnCUSP3A9SPEe6jsgljyazKy3f7NfGzooZ/XJ8A=;
 b=zesJutxHKR0Yf2O1m15V7bBW23gB1s6XsUm9HwPYBQCoxaoGBmaiIUIsUkTyRc558e
 w+RGBhRi2YgJ7rV4Y/V5xVyvSpdcYBXmOYXKWBGpu2Y6+KkdbLf/xWSVbrf0vpPK7o2e
 0TzG5B6uxUNFHY3igFf1ABczAoQ2Aut9rmHQV1CkPKWhvkf1edWsygl335ln6Ln42lUX
 F8H0O7pQW26YPBW/uFmjpuYmk1+sgPUWhaiq8Wugdq9U6JZnrlDcMY7ekEsRp2fPK4/0
 koviTOMNzxvGs5aO7W1LsgLiI2YmK03Ds9j3oUfk1Q+K8YMCtG4MqcVOO+I3tcf32d26
 2qMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584427; x=1798189227;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pLR3NnCUSP3A9SPEe6jsgljyazKy3f7NfGzooZ/XJ8A=;
 b=K9huKYdqgeGOCwCvf6rPEu7uxcKYaz4O6W3sOpnK/oj7A/OuhGsSC/CQe+s3BGqc8E
 iJASqS0ueEkPes3u7CSdmMx4wqW2o9qIkuK11RyP507TzjPad8T/2Knf4r4vxRJDsZks
 NdXlOitnT4yJPAMixH5tarFVmrAbcdozeXud4HL7GXewjlTzt0oK8juy59iWI9d1k69K
 q+Kv1sqUQw38CbrrEy21Jr+R1HcjvXILSWIjUmieSxzoVjUEdqrX8PtVG9D/S7jGG+ds
 i+GWTjbCC1gnaDIaV7yle0N//cmUsZ52gmC0o4/hg3pl1vZJqxMon6xlOFmyEG0iMstO
 1nWg==
X-Forwarded-Encrypted: i=1;
 AL+hErHSU0Bt1XFBcXPsXnD7u2BSgAA2JO84z2DnXCq7UIiChiOV0lq/bv+bExzpArgvPSWy2gR2RTU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEa0LmzkRG+hVBHaC9nFq7yHEqv/eu731Qq5IiS9eCbPBjZo3RI
 1IciCVYvLrxxm9DadEVP9zjgeWmSJh+J8aLTdnPnEGbk+j9jK8ti/1Awt9tcVd1BMxk=
X-Gm-Gg: AZFdTZfqsmGVikOcpcEjgpNblgyZh7nL227ZfGiNvXao7vrv3WIjOSp3Op38GFqVqwr
 i7JpPzUGybfeez9BjQbFR/bOXY7lMb2mQ2Uh5PA+kGNc7ftoexMx0UJt+VpzeoYy8n4KZ3r3ly0
 U2X/A1JfyYzP+JOoerd9pr2dbh/IDoLWQeE8n4dcrAriX9g6wEHhgq9nFolu39ZbJOW20JUbUie
 jEx8/IayN/Zstmypi6vpZ2lT2fumkJBcDtrW/Kr/GqzkO3dCOYYtENQx5My43qG0Wq5j1V+EfRf
 cfvrcVNb2c3sVTBLeh+f7542Snw2doEYZ0lkW6WyM/rO7lQWxiM9oIANg/PtgVhgBo8uqjyK176
 U4BCi9stT6zTItZHPyzGxLZ1fBzJMj/FPyufLrGBHv8BSEcHaCceTJbgwtHVhPnyR0+ujvMr8C2
 4+sPQ25OLStBolUEPCjnNSBGZQg2cd5cZK0uP7lLr7sBk6OpUhnpM1rT6oRUmwRlKpku7587opa
 NDV52KJ9XGGQhFqgW2eISl269tF3TqYKDQdwBluxLnbifYiuG/Cocmic8mfwZhl/5wzFIrmkKbt
 uIkbYH4tgIjGBsG4sMb5S9PXsGqYE6U7JuJWuRmqDoY/q5o3y28we9JSijpMomzy4GY8NV0a87Y
 71UZJbuf4OTL4PG1HZ2XAxdvDA4Pk7w==
X-Received: by 2002:a05:600c:848a:b0:4bd:98bf:d9b3 with SMTP id
 5b1f17b1804b1-4bd9e0de1f4mr89472635e9.26.1797584426702; 
 Fri, 18 Dec 2026 01:00:26 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a95b:9013:66ee:65dd?
 ([2a01:e0a:106d:1080:a95b:9013:66ee:65dd])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8a50d642sm252895515e9.5.2026.12.18.01.00.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 01:00:26 -0800 (PST)
Message-ID: <749a8218-4bb9-43bf-83cb-c7ea5a31dc29@linaro.org>
Date: Fri, 18 Dec 2026 10:00:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH 3/3] ufs: Flush the whole descriptor of a WRITE DESCRIPTOR
 request
To: Joshua Yeong <joshua.yeong@starfivetech.com>,
 u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, bhupesh.linux@gmail.com, n-francis@ti.com
References: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
 <20261217185153.973929-4-joshua.yeong@starfivetech.com>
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
In-Reply-To: <20261217185153.973929-4-joshua.yeong@starfivetech.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 19:51, Joshua Yeong wrote:
> ufshcd_prepare_utp_query_req_upiu() copies the descriptor of a WRITE
> DESCRIPTOR request behind the request UPIU, but flushes only 64 bytes,
> which cover just its first 32 bytes. Without coherent DMA, the
> controller then reads the rest of it from stale memory. Flush the
> whole descriptor.
> 
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> ---
>   drivers/ufs/ufs-uclass.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index fce7a050f47..4745283b259 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -854,7 +854,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
>   	/* Copy the Descriptor */
>   	if (query->request.upiu_req.opcode == UPIU_QUERY_OPCODE_WRITE_DESC) {
>   		memcpy(ucd_req_ptr + 1, query->descriptor, len);
> -		ufshcd_cache_flush(ucd_req_ptr, 2 * sizeof(*ucd_req_ptr));
> +		ufshcd_cache_flush(ucd_req_ptr, sizeof(*ucd_req_ptr) + len);
>   	} else {
>   		ufshcd_cache_flush(ucd_req_ptr, sizeof(*ucd_req_ptr));
>   	}

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
