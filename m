Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AEF606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tXMoenZv;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UlE6Tfg+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9CCA60766;
	Mon, 30 Nov 2026 16:40:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lh3eZ_k-O6ne; Mon, 30 Nov 2026 16:40:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E93560708
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796056827;
	b=Y9YcNafE46b8FBlScAljQ+B2EYA1lSdThwcWGTDnihftWgGJULGhtovsZRI/CqjAh6/I
	 whBkunvS3S163K/JlkzSOrG8zjlKlj0CVGgToIVdlYntjR7CqxvRTlwyA4p2SPi7zmWBM
	 Z+7RKWni81yIRtKiQFuEvFCE4g6X+eD27VxfcSf6uBIXXXamyfba7+QRB+psUReiFpmLc
	 +veMnuhXKR5tJA8kOQlck8uPJ7bzHerkhwu3uEz6mjbLNLkWbYDrvrACInxPq/Mxzkd3p
	 8UvhdVdBbtoTrwoL3Tkz55RqkiKIOJpAk2QLJWS73ZAzMX1do3BS2fpPNkapK9woQ2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796056827;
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
	bh=+5hY7mQmUwtb6EkBSR01fyXgEl+T05MxM+g81i5oT9M=;
	b=fbYeD1E17Fiou/ZCq5rhEfbZPkYrfJ5Pyph54sAXvG0sFGet38VBfr0v7ofzo+h9cZxJ
	 7x9S1XU/3kBhn+/B3bo2eAejwbZ51RtbxZn/eJJXhRgZH+Coh06Eat6udcu9pK8RCdKTR
	 /9vAfRWDp3l9ZZVjArAUi9+HqKeW3ZzeBJcN/3sT7L8Lmes8MvILol19yvACLFx4HbZvU
	 N7Wlppa3Il3jL/JPKSvXlYirn3ZjjPs/PwLiho7tXtOiWOPClLcLxGLjI/AMR2gx+CRw2
	 z+aLHLi08jBvUj9FXa76wzQel5CBXR0WZ3IncPux5xfR6pec9py/WVJ1tQxo6QMhlAQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796056827;
	bh=+5hY7mQmUwtb6EkBSR01fyXgEl+T05MxM+g81i5oT9M=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=tXMoenZvMIavw5PR/txjbLVoz5KKwgI++VNQ34T+2UKlF1yvdqqfeJLOJLDrAhh7K
	 IpyC1T5bm1OzymNj9ui5J+lHnpeTMySavIY/0A54k4/FAmZMcLeIAj5zJUSokO6vHg
	 7SykIsN8zqNus+4cuvWjYehCO2agPCgkwBbvyiygz4Z91TyAUmMvNCa0V8W2E+Zuyw
	 088tDkEUBf60cacwgkwcan3oYmb+8/8k8xx6V2ZcGKCKWeghSEuYYX1JnlenxD6+JF
	 YEKiiLSd3vFIR4RFO8jBrHU9hUMxU9Pv5D10IoaGZYDzAycqEFehQe8Mcgga1bY8qQ
	 SjEMQG4p2yTwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E93560708;
	Mon, 30 Nov 2026 16:40:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 09452373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:40:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E2615405A2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:40:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x9cv9TRlv1Wy for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:40:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C54D40599
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=UlE6Tfg+
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C54D40599
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:40:23 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so6816872f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796056821; x=1796661621;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+5hY7mQmUwtb6EkBSR01fyXgEl+T05MxM+g81i5oT9M=;
 b=UlE6Tfg+7P+8xKLlej2L76mEdrv7jSMMsEa756EqgJy4wfrNTpiA7fdEMTnMKBlEzY
 jp5BaLJ1zkpbIdLXlh4dbN0MWwJWP9+kIcP+KTwq2y8AEpXoLfW3fkZUnTKYAFWJa5zB
 8A8/I7aYqe+qwk53gzTDw/+5MOM0hP1Uk96xXUyKTeGbDyJqnkYyTDywOFCfQ1NDVlYi
 3uAhBG7r5c5PEIRbZW8h6hVk7nbPymQHVWZQe6D4iOPVf2mNAJq0BhKIfk+/Z2g4Kjev
 SBTOCvgreFr2bw3Xl9HIMjxW/SU3nn7SjKphyw3sW3dSL8CFDm74/OwqfXsvZf1E3CNi
 /49Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796056821; x=1796661621;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+5hY7mQmUwtb6EkBSR01fyXgEl+T05MxM+g81i5oT9M=;
 b=QlXuUhp3pwRQCAvskxh8TvzXKclQnvlOybEmQZaZS2I/LPVspY+BSZEKrHxRwAk2Jq
 //TpJoP2PW2Swry0NGXa1sWDuJ3jPPUZNVRlepk8e4v6o0UejQ2JsYxrPipOEOZnbNGb
 hD06tuYv6KNs4SmAAPV8f1HR4gM98tI+Nb+Yn//4OLDgU8lZMqWjZ071hCUpzpI//7dU
 YViy6tkVIAw62AZF6aqeUU2u/TtcJwA0C4ibTWHIof1drTaqqfdxGEkw0TPa7iZBjW5s
 yauY+eV5Ze00u7FQbdiwRV9SkUNfBi3pPEuOa/AL3HD4A6AZl4RNwqcXkKDfDCfYU4Ev
 q0Hw==
X-Forwarded-Encrypted: i=1;
 AL+hErEH/AlE1Bjzxk54nzW8gYEw02ilz8fmYNCKnCr+3FOikbt79c1NpuELdzgmGqG8RccLhuaEDi4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9dsoyAv7RCgyLocFKgH7QKs2/uXnNrHncdbHXS7QAtxhdwDzto
 q55kUtKd6ybNAl+siGZ2bnf3sU6Jqe1ieMOU2kc2MeGQCd4owWV8ta3DKGxymGWS2PI=
X-Gm-Gg: AZFdTZdYUl55S0OXrXUI9MSCPbZoI1FTxgnd+SQhFJVvFqidjLvVXwqHgmgpO9NJ0f4
 NvHaXCWJWYux/caf2ya1Dl3IoL01UKZevC5et0jB3w9qSKkrbFrgvtSJJ+M4+ZX7EnYkUngqX8H
 HAYRkm+TZAUtNBIyKqDGQgLalAgbc7bhTwc0wMpH04R7LZzTiTuWn2CWhvg+rEYHEZqI8jiMDND
 b134ejDrKsJbcjSUXFl99yO4v40EHxJifntgf6fQc996CEf8sqT9iIEgsN5GBRbY3y7TYtFAdUh
 T/txv2FmElVbBcJ715klY1ErZ09fwnMImYwFiWctJMNZG5bEiMEg8O21dI4l2Ud7U6gYVzEo822
 uk3kf6s9Oes+finA/4KRnttfOBI+vlQjEvjzcOYyZCwiJt2wNkzDurjnVqeffDKeSkV4P2bs1X2
 ss5mKi7Xk6pN4fjxZomU2sDidnO07ZzcaDyYGKBICTVdxPC+gSy+hQlvJBgO6PUAYRzFnQ4frRi
 YFzvI7stCUCuTo3yhZecwts/mHPAEhCI8E3S8pOYldvlWkCV2nftRK6tqFe8YewasTjsR+Exk30
 I5rDfnbE3CYqOBe8iX1+UeeopzDOlZ6nOrOhZbG5zeDkF0TA1rYrM2F54O8vEW5erA+cnvIKzYy
 3EXUeeM4=
X-Received: by 2002:a05:6000:4283:b0:492:ea10:b073 with SMTP id
 ffacd0b85a97d-4abaf74016emr68344727f8f.18.1796056820804; 
 Mon, 30 Nov 2026 08:40:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:f889:c93:19f8:886d?
 ([2a01:e0a:106d:1080:f889:c93:19f8:886d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3882sm64419322f8f.49.2026.11.30.08.40.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:40:20 -0800 (PST)
Message-ID: <64281e1b-411e-4ff0-9b2b-6ed9566440c9@linaro.org>
Date: Mon, 30 Nov 2026 17:40:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/4] ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
To: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>, =?UTF-8?Q?=C5=81ukasz_Majewski?=
 <lukma@nabladev.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>
References: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
 <20261129-ufs-mcq-v1-2-1a9552f4993e@oss.qualcomm.com>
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
In-Reply-To: <20261129-ufs-mcq-v1-2-1a9552f4993e@oss.qualcomm.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 10:09, Bhaskar Valaboju wrote:
> Add ufshcd-mcq.c/.h implementing the generic MCQ submit/poll/complete
> path: ring allocation (ufshcd_mcq_alloc), programming the queue-0
> SQ/CQ config and enabling it (ufshcd_mcq_make_operational), submitting
> a command and polling the hardware tail/head pointers for completion
> (ufshcd_mcq_send_command), and reading back the OCS of the completed
> entry (ufshcd_mcq_get_tr_ocs).
> 
> Add the struct cq_entry Completion Queue Entry layout and the
> SQATTR/CQATTR/MCQCAP register fields this driver programs, and export
> ufshcd_cache_flush()/ufshcd_cache_invalidate() so this driver can reuse
> the existing cache-maintenance logic for its own SQ/CQ rings instead
> of duplicating it.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> Reviewed-by: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
> ---
>   drivers/ufs/Makefile     |   2 +-
>   drivers/ufs/ufs-uclass.c |   4 +-
>   drivers/ufs/ufs.h        |   2 +
>   drivers/ufs/ufshcd-mcq.c | 178 +++++++++++++++++++++++++++++++++++++++++++++++
>   drivers/ufs/ufshcd-mcq.h |  22 ++++++
>   drivers/ufs/ufshci.h     |  49 +++++++++++++
>   6 files changed, 254 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
> index d60440ca119..0aae378f918 100644
> --- a/drivers/ufs/Makefile
> +++ b/drivers/ufs/Makefile
> @@ -3,7 +3,7 @@
>   # Copyright (C) 2019 Texas Instruments Incorporated - https://www.ti.com
>   #
>   
> -obj-$(CONFIG_UFS) += ufs-uclass.o
> +obj-$(CONFIG_UFS) += ufs-uclass.o ufshcd-mcq.o
>   obj-$(CONFIG_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
>   obj-$(CONFIG_UFS_CADENCE) += cdns-platform.o
>   obj-$(CONFIG_UFS_MEDIATEK) += ufs-mediatek.o
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index 2ca4fb2a020..d1c9129dadc 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -757,7 +757,7 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
>    *
>    * Flush cache in aligned address..address+size range.
>    */
> -static void ufshcd_cache_flush(void *addr, unsigned long size)
> +void ufshcd_cache_flush(void *addr, unsigned long size)
>   {
>   	uintptr_t start_addr = (uintptr_t)addr & ~(ARCH_DMA_MINALIGN - 1);
>   	uintptr_t end_addr = ALIGN((uintptr_t)addr + size, ARCH_DMA_MINALIGN);
> @@ -770,7 +770,7 @@ static void ufshcd_cache_flush(void *addr, unsigned long size)
>    *
>    * Invalidate cache in aligned address..address+size range.
>    */
> -static void ufshcd_cache_invalidate(void *addr, unsigned long size)
> +void ufshcd_cache_invalidate(void *addr, unsigned long size)
>   {
>   	uintptr_t start_addr = (uintptr_t)addr & ~(ARCH_DMA_MINALIGN - 1);
>   	uintptr_t end_addr = ALIGN((uintptr_t)addr + size, ARCH_DMA_MINALIGN);
> diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
> index dca12b9cdf7..754b42b0d15 100644
> --- a/drivers/ufs/ufs.h
> +++ b/drivers/ufs/ufs.h
> @@ -845,6 +845,8 @@ static inline void ufshcd_rmwl(struct ufs_hba *hba, u32 mask, u32 val, u32 reg)
>   }
>   
>   int ufshcd_probe(struct udevice *dev, struct ufs_hba_ops *hba_ops);
> +void ufshcd_cache_flush(void *addr, unsigned long size);
> +void ufshcd_cache_invalidate(void *addr, unsigned long size);
>   
>   int ufshcd_read_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
>   			   int desc_index, u8 param_offset, u8 *param_read_buf,
> diff --git a/drivers/ufs/ufshcd-mcq.c b/drivers/ufs/ufshcd-mcq.c
> new file mode 100644
> index 00000000000..3e12783cd02
> --- /dev/null
> +++ b/drivers/ufs/ufshcd-mcq.c
> @@ -0,0 +1,178 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * ufshcd-mcq.c - UFSHCI 4.0 Multi-Circular Queue (MCQ) support
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + *
> + * Allocates a single SQ/CQ pair (queue index 0) and drives it with a
> + * strict submit-then-poll sequence: at most one command is ever
> + * outstanding, so there is no need to track multiple in-flight
> + * requests or use interrupts - the hardware tail/head pointers are
> + * polled directly, the same way the legacy SDB path does.
> + */
> +
> +#include <dm.h>
> +#include <log.h>
> +#include <malloc.h>
> +#include <memalign.h>
> +#include <phys2bus.h>
> +#include <time.h>
> +#include <dm/device_compat.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +
> +#include "ufs.h"
> +#include "ufshcd-mcq.h"
> +
> +/* Submission/completion poll timeout, ms */
> +#define MCQ_POLL_TIMEOUT_MS	1500
> +
> +bool ufshcd_mcq_capable(struct ufs_hba *hba)
> +{
> +	return (hba->capabilities & MASK_MCQ_SUPPORT) &&
> +	       hba->ops && hba->ops->mcq_config_resource;
> +}
> +
> +int ufshcd_mcq_alloc(struct ufs_hba *hba)
> +{
> +	hba->mcq_depth = UFSHCD_MCQ_DEPTH;
> +
> +	hba->mcq_sqe_base = memalign(1024,
> +				     ALIGN(sizeof(struct utp_transfer_req_desc) * hba->mcq_depth,
> +					   ARCH_DMA_MINALIGN));
> +	if (!hba->mcq_sqe_base) {
> +		dev_err(hba->dev, "MCQ SQ ring allocation failed\n");
> +		return -ENOMEM;
> +	}
> +
> +	hba->mcq_cqe_base = memalign(1024,
> +				     ALIGN(sizeof(struct cq_entry) * hba->mcq_depth,
> +					   ARCH_DMA_MINALIGN));
> +	if (!hba->mcq_cqe_base) {
> +		dev_err(hba->dev, "MCQ CQ ring allocation failed\n");

Free mcq_sqe_base here.

> +		return -ENOMEM;
> +	}
> +
> +	memset(hba->mcq_sqe_base, 0,
> +	       sizeof(struct utp_transfer_req_desc) * hba->mcq_depth);
> +	memset(hba->mcq_cqe_base, 0,
> +	       sizeof(struct cq_entry) * hba->mcq_depth);
> +	ufshcd_cache_flush(hba->mcq_sqe_base,
> +			   sizeof(struct utp_transfer_req_desc) * hba->mcq_depth);
> +	ufshcd_cache_flush(hba->mcq_cqe_base,
> +			   sizeof(struct cq_entry) * hba->mcq_depth);
> +
> +	return 0;
> +}
> +
> +int ufshcd_mcq_make_operational(struct ufs_hba *hba)
> +{
> +	dma_addr_t sqe_dma_addr, cqe_dma_addr;
> +	u32 qsize;
> +	int err;
> +
> +	err = ufshcd_vops_mcq_config_resource(hba);
> +	if (err) {
> +		dev_err(hba->dev, "MCQ resource config failed: %d\n", err);
> +		return err;
> +	}
> +
> +	sqe_dma_addr = dev_phys_to_bus(hba->dev,
> +				       (phys_addr_t)(uintptr_t)hba->mcq_sqe_base);
> +	cqe_dma_addr = dev_phys_to_bus(hba->dev,
> +				       (phys_addr_t)(uintptr_t)hba->mcq_cqe_base);
> +
> +	qsize = hba->mcq_depth * MCQ_ENTRY_SIZE_IN_DWORD - 1;
> +
> +	/* Submission Queue base address + doorbell/interrupt-status offsets */
> +	writel(lower_32_bits(sqe_dma_addr), hba->mcq_cfg_base + REG_SQLBA);
> +	writel(upper_32_bits(sqe_dma_addr), hba->mcq_cfg_base + REG_SQUBA);
> +	writel((u32)((u8 *)hba->mcq_sqd_base - (u8 *)hba->mmio_base),
> +	       hba->mcq_cfg_base + REG_SQDAO);
> +	writel((u32)((u8 *)hba->mcq_sqis_base - (u8 *)hba->mmio_base),
> +	       hba->mcq_cfg_base + REG_SQISAO);
> +
> +	/* Completion Queue base address + doorbell/interrupt-status offsets */
> +	writel(lower_32_bits(cqe_dma_addr), hba->mcq_cfg_base + REG_CQLBA);
> +	writel(upper_32_bits(cqe_dma_addr), hba->mcq_cfg_base + REG_CQUBA);
> +	writel((u32)((u8 *)hba->mcq_cqd_base - (u8 *)hba->mmio_base),
> +	       hba->mcq_cfg_base + REG_CQDAO);
> +	writel((u32)((u8 *)hba->mcq_cqis_base - (u8 *)hba->mmio_base),
> +	       hba->mcq_cfg_base + REG_CQISAO);
> +
> +	hba->mcq_sq_tail_slot = 0;
> +	hba->mcq_cq_head_slot = 0;
> +
> +	/* Enable Completion Queue, then Submission Queue (queue id 0) */
> +	writel(MCQ_QUEUE_ENABLE | qsize, hba->mcq_cfg_base + REG_CQATTR);
> +	writel(MCQ_QUEUE_ENABLE | qsize, hba->mcq_cfg_base + REG_SQATTR);
> +
> +	/* Throttle max active commands to the depth we actually allocated */
> +	ufshcd_rmwl(hba, MCQ_CFG_MAC_MASK,
> +		    FIELD_PREP(MCQ_CFG_MAC_MASK, hba->mcq_depth - 1),
> +		    REG_UFS_MCQ_CFG);
> +
> +	/* Switch the controller's data-command path over to MCQ */
> +	ufshcd_rmwl(hba, MCQ_MODE_SELECT, MCQ_MODE_SELECT, REG_UFS_MEM_CFG);
> +
> +	dev_warn(hba->dev, "ufs: MCQ operational, depth=%d\n", hba->mcq_depth);
> +
> +	return 0;
> +}
> +
> +int ufshcd_mcq_send_command(struct ufs_hba *hba, unsigned int task_tag)
> +{
> +	struct utp_transfer_req_desc *sqe =
> +		&hba->mcq_sqe_base[hba->mcq_sq_tail_slot];
> +	unsigned long start;
> +	u32 cq_tail_slot;
> +	u32 sq_slot_used = hba->mcq_sq_tail_slot;
> +	static bool traced;
> +
> +	memcpy(sqe, hba->utrdl, sizeof(*sqe));
> +	ufshcd_cache_flush(sqe, sizeof(*sqe));
> +
> +	hba->mcq_sq_tail_slot++;
> +	if (hba->mcq_sq_tail_slot == hba->mcq_depth)
> +		hba->mcq_sq_tail_slot = 0;
> +
> +	/* Make sure the SQE write lands before the controller is told to fetch it */
> +	wmb();
> +	writel(hba->mcq_sq_tail_slot * sizeof(struct utp_transfer_req_desc),
> +	       hba->mcq_sqd_base + REG_SQTP);
> +
> +	start = get_timer(0);
> +	do {
> +		if (get_timer(start) > MCQ_POLL_TIMEOUT_MS) {
> +			dev_err(hba->dev, "MCQ: timed out waiting for completion\n");
> +			return -ETIMEDOUT;
> +		}
> +		cq_tail_slot = readl(hba->mcq_cqd_base + REG_CQTP) /
> +				sizeof(struct cq_entry);
> +	} while (cq_tail_slot == hba->mcq_cq_head_slot);
> +
> +	ufshcd_cache_invalidate(&hba->mcq_cqe_base[hba->mcq_cq_head_slot],
> +				sizeof(struct cq_entry));
> +	hba->mcq_last_ocs = hba->mcq_cqe_base[hba->mcq_cq_head_slot].overall_status;
> +
> +	/* Log the first completed command once, for bring-up visibility */
> +	if (!traced) {
> +		dev_warn(hba->dev,
> +			 "ufs: MCQ live I/O confirmed: sq_slot=%u -> cq_slot=%u, ocs=0x%x\n",
> +			 sq_slot_used, hba->mcq_cq_head_slot, hba->mcq_last_ocs);
> +		traced = true;
> +	}
> +
> +	hba->mcq_cq_head_slot++;
> +	if (hba->mcq_cq_head_slot == hba->mcq_depth)
> +		hba->mcq_cq_head_slot = 0;
> +	writel(hba->mcq_cq_head_slot * sizeof(struct cq_entry),
> +	       hba->mcq_cqd_base + REG_CQHP);
> +
> +	return 0;
> +}
> +
> +int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba)
> +{
> +	return hba->mcq_last_ocs & MASK_OCS;
> +}
> diff --git a/drivers/ufs/ufshcd-mcq.h b/drivers/ufs/ufshcd-mcq.h
> new file mode 100644
> index 00000000000..fd1472739d0
> --- /dev/null
> +++ b/drivers/ufs/ufshcd-mcq.h
> @@ -0,0 +1,22 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * ufshcd-mcq.h - UFSHCI 4.0 Multi-Circular Queue (MCQ) support
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#ifndef __UFSHCD_MCQ_H
> +#define __UFSHCD_MCQ_H
> +
> +struct ufs_hba;
> +
> +/* Minimum ring depth needed to let the SQ/CQ pointers advance */
> +#define UFSHCD_MCQ_DEPTH	2
> +
> +bool ufshcd_mcq_capable(struct ufs_hba *hba);
> +int ufshcd_mcq_alloc(struct ufs_hba *hba);
> +int ufshcd_mcq_make_operational(struct ufs_hba *hba);
> +int ufshcd_mcq_send_command(struct ufs_hba *hba, unsigned int task_tag);
> +int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba);
> +
> +#endif /* __UFSHCD_MCQ_H */
> diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
> index 90cbf87a3a4..da5ac7aa7ed 100644
> --- a/drivers/ufs/ufshci.h
> +++ b/drivers/ufs/ufshci.h
> @@ -119,6 +119,19 @@ enum {
>   };
>   
>   #define SQ_ICU_ERR_CODE_MASK		GENMASK(7, 4)
> +
> +/* MCQ per-queue config bank: REG_SQATTR/REG_CQATTR/etc. above repeat every
> + * MCQ_QCFG_SIZE bytes, one entry per hardware queue.
> + */
> +#define MCQ_QCFG_SIZE		0x40
> +
> +/* SQATTR/CQATTR bit fields */
> +#define MCQ_QUEUE_ENABLE	BIT(31)
> +#define MCQ_QUEUE_ID_OFFSET	16
> +#define MCQ_ENTRY_SIZE_IN_DWORD	8
> +
> +/* REG_UFS_MCQ_CFG - MCQ global config 380h */
> +#define MCQ_CFG_MAC_MASK	GENMASK(16, 8)
>   #define UFS_MASK(mask, offset)		((mask) << (offset))
>   
>   /* UFS Version 08h */
> @@ -445,6 +458,42 @@ struct utp_upiu_header {
>   	__be32 dword_2;
>   };
>   
> +/**
> + * struct cq_entry - MCQ Completion Queue Entry
> + * @command_desc_base_addr: UCD base address DW 0-1
> + * @response_upiu_length: response UPIU length DW-2
> + * @response_upiu_offset: response UPIU offset DW-2
> + * @prd_table_length: Physical region descriptor length DW-3
> + * @prd_table_offset: Physical region descriptor offset DW-3
> + * @overall_status: Overall Command Status DW-4
> + */
> +struct cq_entry {
> +	/* DW 0-1 */
> +	__le64 command_desc_base_addr;
> +
> +	/* DW 2 */
> +	__le16  response_upiu_length;
> +	__le16  response_upiu_offset;
> +
> +	/* DW 3 */
> +	__le16  prd_table_length;
> +	__le16  prd_table_offset;
> +
> +	/* DW 4 */
> +	u8 overall_status;
> +	u8 extended_error_code;
> +	__le16 reserved_1;
> +
> +	/* DW 5 */
> +	u8 task_tag;
> +	u8 lun;
> +	u8 iid_ext_iid;
> +	u8 reserved_2;
> +
> +	/* DW 6-7 */
> +	__le32 reserved_3[2];
> +};
> +
>   /*
>    * UTMRD structure.
>    */
> 

