Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543DC606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vy/Z2h9E;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zj/JuNll
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 271878064C;
	Wed,  9 Dec 2026 09:19:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fJFaRVDZ1Y1U; Wed,  9 Dec 2026 09:19:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7EA1C80C53
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796807993;
	b=d6Iotgh/oi24WcElwknFMLAz4EXrK2mgWUcxPv5S31TPAip61Y514g66tiDUgxS7SJLr
	 wrafhVfnCE2xne88B9dSHwwV7UOAfxkD0Wj9XDxh0CUAqelKO9zlhqOrTAK00orILlTB6
	 6jCi5tkpqi1YKxnE873Wx8w8K2Y60T9hHoZq/73Wxr8AMxdKj09a1drTUd56EbFsBnfV/
	 lxDAqKCL8h++ZgJcz55X4+YT7aK6PN7lTHDZ4DgEBaLgcG+SXzVHPhs9cEyowgpxtyMxp
	 o+DWY1P3stU5xz/BgiwAZeGhuvEpeN5ufAAlIlmbU9TGOcXXP0V/dabykek8871pwDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796807993;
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
	bh=TayhE1YvwhpZN9sw++H9WtTqMcnI5EqIIRCfA5rM0QA=;
	b=RvYAA6m5t8Am2h9zZjkvqA45yfKZrqu5z5dE9lmqlND6RaRy5CWPOYG2x68Qi/1xYBQV
	 Xf0o+QM0uQS/oK3nACASzcXu0TJpZZwc7FCOfVg8bB6H/w4MyxEd6VUckGEYZFWLjLUoK
	 a7BwRaH9qaXI+seilxLGQslN/WLkHn+M76x5YCszZMgUUTliL2lwHQ60y+c97DD9knCwM
	 A7GczkrkgP8PXOXRPuH4qO6amFqK8AxIsgGiQBYACf0GXMw9/mlYCwB4vtP3dFUV9qsGm
	 0LHy3haVlLJr5JsZGqp0JSZmmPE9dKcKFYoO1z47uvIQ9saJb9V/2i7F7McnmY6B04A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="zj/JuNll";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796807993;
	bh=TayhE1YvwhpZN9sw++H9WtTqMcnI5EqIIRCfA5rM0QA=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=vy/Z2h9Ef7bmJ4bmHRMMqog0bvDyXHKWdbcJA6qHGr/mYvsAUzo2LyJVw/857pzU9
	 PAGAETbWYvfSZxJgcGp2wpBv/ZfT6loo7DSlA/IA+NsHddR1szUBnrNqvpO7FkRLY4
	 CTLaIRYv1UPiPGgXGWQrNWLcfjZz2FjSRZjAoNlimF2/RcESsc+5AK8i+932TRvm49
	 QoXB5NIjc2q4LM9DUdNDNB/JxSpHrxDIiXNTfJcVPuTWb/2d97ltMj3YSIijUp7xtA
	 tcwj/L/l/O3CQJ651sJyUVz2SBb5fiTzCv8ckRI6CPcPvUB2v+6gTRx9IJXNsbVuc2
	 eCSEjevN4os0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7EA1C80C53;
	Wed,  9 Dec 2026 09:19:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DE8C62FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:19:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C43BE80C53
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:19:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3dzwiC_cRmqm for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:19:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE01D8064C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=zj/JuNll
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DE01D8064C
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:19:50 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so4414435e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796807989; x=1797412789;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TayhE1YvwhpZN9sw++H9WtTqMcnI5EqIIRCfA5rM0QA=;
 b=zj/JuNllzW738sBsrlpQ9I9L5mNF2uOTkgTu1toAGsrF8P1rPTxBXWEaudrPCedfXi
 k3Jac2yYbpZJmN3Riq8KI1sZEK+U5VRa2bEtb5zBjFJMT15SzkpfIElC/gyhvUdZKx8+
 bIleJCMqZrzTpZ/QsNtWMFbt1WWxtXExZpjmnz0gMie3/A2sXu64c+sfga+uk/2TO3qB
 OhLXSu5yjjKsKyC7tcK1z1KfkbaYxJg8WQyDpBXw/BM4+wYbk0Ee8a03p01xFFgXOtz1
 Nr9AyAshQXykr2f2rgjENLOsVCICEvoaHFrhkw7dN+jVvDXwsmZWa9Xo0/+2ZFT77VGp
 rVMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796807989; x=1797412789;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TayhE1YvwhpZN9sw++H9WtTqMcnI5EqIIRCfA5rM0QA=;
 b=gezf5lNqcVyDjzYLtkRGmooloaT6VpATUrOwlDEglPxe+V7VE7WU0qZ44kT6hoTA20
 ep+rZWVCtCdHj9kDM8knv/KvayM8aOhU/tEMSMjRmG1Jz79ok00RXIylQ3JiIcUI6+Mu
 ABmPYdW9SSPTVdVFusbC2KJt+Om+Lmy2B4ofTDUPgMbk20BYG+xKEFRjfwIlY0/Yy6TK
 wq17SlCWP9kQFCtk5jnlbYGuU6Xm3JYsiwOS/Eym0xSx4wHjwONG5Loa6UDYhmnH4LGI
 qcCIR0OrhY7/oVTmkaQGUbbhFHTocbCM1m3o502nh2yD/swspWsXsuGgB8DtURRRwoLx
 dueQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHLh/XxePIfN0xedj7YGAb752Xr2pf1Qe6z24DDFoDsrxJTyPDoCLEeQy5mtSihWSZYXuCOXss=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/UfNB+aanLrMLlDkU6i8sDlSyVNUOz9whjslEd4oPG8gqQhVc3
 ipE6S6a+CJ1AMJTCDhO90SyKLmkC6CqcV9uGg2B4stbcK5AHv++AvckWRRxE1ticRl8=
X-Gm-Gg: AZFdTZd6Reb8y0Cwi/JJO+8tvmHHQe0Akhy4+2vUAYRgB9AuOY/fZnk+1O7mnhQUf/1
 I4KjVEL7W2Og9DktxvCQSNbKCfzXW5EWCT7cp2L4iv3orCdZDX3xdDoj/IDX9mXIrY3eTeDaAvD
 gCpL5vCCALES2lCOGspWFkpL+hTE+KrNR25DNQ2FljPuoDSpmnASl/hN5ouBH1ahcw8APbv9VC7
 Yd3KuYSUe5dN9V4aIFnTVAIkwU+LjKPYM1Hr7dIPIFwul3kMUax46tDj/j6zmijQRjQzjK60q9r
 vsO5Ii/CvxaDWo5SU56F/q0yZfOTAnoe3JHdEGqbfnyBeWR7ztTYfx1HDBJc8b0CY+5H8Q+ErHu
 mE5mlSVjweO+hYt2rgEGOSLY3WrZQvewMlRTj3wJV86mzNAtdyxfXTY2s/aqTWof3WOSdKh9OP5
 VYj87+hvxxujRrujrk0yzAfOMVenAU2XOoATxgqxWGW8wVNy+7WO70UeVLX37gQssaVlf4KdpVU
 LL/vg3YG5lCCs/Ydc9ehezOWgaXxtig2AS2sY/v/+a4O0OBEol3UGsegCszK9CSwsL2y53KFnP8
 JoH9O4KK4/lQdsXby3XZ53gDNadtPCY3s6oJMua1UCZ0212/mY9CZWw+rOvVE4fEg/Za0T9P++K
 pmF5ksSST
X-Received: by 2002:a05:600d:41c9:b0:4bb:e1f0:1fd6 with SMTP id
 5b1f17b1804b1-4bc0ecc433amr39274915e9.4.1796807988752; 
 Wed, 09 Dec 2026 01:19:48 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:c0dc:3650:11eb:d2ab?
 ([2a01:e0a:106d:1080:c0dc:3650:11eb:d2ab])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11c83ca8sm21045245e9.1.2026.12.09.01.19.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 01:19:48 -0800 (PST)
Message-ID: <ba1f8f13-88df-420d-bd13-25b49aff9a13@linaro.org>
Date: Wed, 9 Dec 2026 10:19:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 3/6] ufs: unipro: add HS gear sync length PHY adapter
 attributes
To: Julien Stephan <jstephan@baylibre.com>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>,
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Trevor Gamblin <tgamblin@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
 <20261209-k3-pico-itx-add-ufs-support-v2-3-e56f07aec547@baylibre.com>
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
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-3-e56f07aec547@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 10:03, Julien Stephan wrote:
> Add the PA_TXHSG1SYNCLENGTH, PA_TXHSG2SYNCLENGTH and
> PA_TXHSG3SYNCLENGTH attributes, as defined in the Linux unipro.h, for
> use by host controller drivers.
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>   drivers/ufs/unipro.h | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/ufs/unipro.h b/drivers/ufs/unipro.h
> index bde1490397c..6e6db972a10 100644
> --- a/drivers/ufs/unipro.h
> +++ b/drivers/ufs/unipro.h
> @@ -106,6 +106,9 @@
>   #define PA_TXLINKSTARTUPHS	0x1544
>   #define PA_AVAILRXDATALANES	0x1540
>   #define PA_MINRXTRAILINGCLOCKS	0x1543
> +#define PA_TXHSG1SYNCLENGTH	0x1552
> +#define PA_TXHSG2SYNCLENGTH	0x1554
> +#define PA_TXHSG3SYNCLENGTH	0x1556
>   #define PA_LOCAL_TX_LCC_ENABLE	0x155E
>   #define PA_ACTIVETXDATALANES	0x1560
>   #define PA_CONNECTEDTXDATALANES	0x1561
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
