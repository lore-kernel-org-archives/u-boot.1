Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E44606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 08:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XimsBvHZ;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ktbS4kt3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F8B540556;
	Wed,  2 Dec 2026 08:02:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LW7fK491x6Hr; Wed,  2 Dec 2026 08:02:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 37794406C1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796198566;
	b=JEuItfwZN7+J+X/Q3BQ+FbyRwaZ24JtJuonjOjHMAewfqBn/WwWcGZXS7G/lpuUPlAPh
	 vkMnnLOrm8vGDpHPxHCemFjM8rAhepA6qfNwj7GI4wPUH+6rKfE6gLOHLhyVlU4rx76tQ
	 mZUaVwOw8S5oNMutegXDWI8s/F6XVj86a2BpKAZlb0aRbb8NpLzftNiPmpw7yrrBq72Pn
	 01hKeF8UHDMfyI96UqrYDPpFGPuu0zQrp/4NSxlYuEKRSto2BtZLs0udllTqtByxzt+7Y
	 jV1gYMIJMhNjaTjf1vJ53u24JZo4hN6dlw8NosJrSmTqwu+VxQ4DIb0B/txGvvvr6UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796198566;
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
	bh=+PY1L3S0M1UZ4DToZ58iD11lBrtptazruCVKqOBw2IQ=;
	b=MbHWkSNJWmC8aFJZ5BXOLL5sVjF7wJ+woWIBR030ZTVikzPVpw0m+ej1lroMDA9eqYpK
	 fJo7urLzbTFou3qDgMhHJpyry9BFqgnaFsp+BOFfF6RdfBz66mW/gnfhRxEaJNIcoSebw
	 RlNounrdcBlD/VGSFKI0LenvGnXh7thx6qjxokynzTUkUuiNxgmjNpHEXzlxCd858v5lO
	 3s9Qe3YLUZxFsnnGNTGwfb8t1IOXit2ea94SldQb9OIqqXWm+DI1po4sgV3hEj6oHOaML
	 4MlQWXj/LajxWLErw19hyzXk5D05V+gZ/OcRivwmqvp99A+s0nlaulW0Zdw0/peYdsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796198566;
	bh=+PY1L3S0M1UZ4DToZ58iD11lBrtptazruCVKqOBw2IQ=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=XimsBvHZ8qk/6jQj9zIGKXfThpVby/DgcZ7ULzseks4ZLG0ByZhIBMjKsHmVys+wz
	 FCFBj/WCooG0FQyhpFI/dbMcrWIPZfcJGBTMMThHkyXvtyoi9FZ3Ond06o8eML4/Fb
	 GrA+CtSI1PZhQmeHs/CZBXGFeR+rVkeIhFbOKgIKBZEngr8rIpwcZqRBcmdgAgn3WI
	 Ge6ZOlo4Q4JFrnm7SVDOFlRlTUn/gP1ho++HHkFqTsYSdtXU1YehlKiLWtojpS+g26
	 HDB5cdKrDiTAvy9Vnm+AsZTwiytj9xPFzvWvwiJUYPkIMaSY0CrRUMNBRuFsqh8LgD
	 1aLCcbn1r5mzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 37794406C1;
	Wed,  2 Dec 2026 08:02:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6928E427
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:02:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5ACB980E73
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jx0bzDUs1kpf for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 08:02:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 41BDF80E63
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=ktbS4kt3
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 41BDF80E63
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:02:42 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so11390050f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 00:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796198561; x=1796803361;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+PY1L3S0M1UZ4DToZ58iD11lBrtptazruCVKqOBw2IQ=;
 b=ktbS4kt3fBEKJ3Zf7thCw8N0Cj0BZLAq9X/v0BmvoJm6bTAO6y0Y5MXD8Vzqanlan0
 /+DUxQvNhwn/ykJDDmMv97v3Q3CDw1RXZ3xJ4AUxgU5TnXj2eyFGBDcKXsxxnXixhdwH
 ri9/iYiPGlEUHROGv/1P+McFgQmdre9qQ8MiyqkIuM8y4JSPnFUnssot8W5NmyedIrJF
 HqYLla6LJlAGmihqRyUDBbsFPUYDtvikx7cE67MzrJ/qBKZU0qNmcrzXZVUXF3mzngb/
 mIs8e4NCx+lD+2FjzkBHofXb6m0pxavg15knQcrhyo7vgG4p9NwrPpdgA063mB7hPSuX
 Gn9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198561; x=1796803361;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+PY1L3S0M1UZ4DToZ58iD11lBrtptazruCVKqOBw2IQ=;
 b=ofd3yllSjgZbVAvvcUp7XJ6XqsKpsd+87hWZDUVNwhnMeKIch5dbSqKyDLat+6td7H
 lrDCF9sIsK/vpx9xh/13dcRUrxUziL3o0isgP9bbgmLuOnDyrqxpBqFf4foE6vnBkYPj
 SmZUVlMrszXsx94btY1X3rcm5O2Qqdp82EfAepTRMRHyfW9mnDDStjiI27BM0wd03+Nz
 7CyytuvaQPTqluWwZBcuiouAIuaVlIY8Yv6BnBBi3/+KpkJA+n8zw7mRyAuUUDXIryay
 DTUqgIvJURj06VlNiKJUlGA0r5eCinJeR9cMTT1GZLFeGjQqnAIe4WnfuI0v4cRyvgby
 I0rg==
X-Forwarded-Encrypted: i=1;
 AL+hErEpHpwBDg39oSILwekJdk+u4AQNrUiiSxXIRyuZXXymkMDndETuZD8A8VT7kDtRGfVNjLbj2sk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z89MxWSYOsG/+h5M31sWoc+8CAcgBtSIX2cPSS4IJDgYPX+6Dpp
 tFwTMVcBc5jotptGKilpIgQMCQNCAKiWBOVs7SMX5nzkTbhr142Bi/kDL9M5xs22lv4=
X-Gm-Gg: AZFdTZd3suonBKirTe1rvB+WNDia1LCdOfYaIkyoAEdIKWS3ei1J9vfIV3IZUO0We7B
 u2Cr15GBcZpi6p69bwgrXANJ1iFS/u/ELsdtZBViOZ7mLsss/vCZlAUIXDbw7hvY/nTS8FWgKZB
 PPWUKetyj76eGVPIDVOnMfUw1qljleKhbQjfoajvIF+hybDNHJ/OkMNyaTOPj2UBh/SDUMzpGnS
 DuES7ekaaptXdowXbxbVC2P9eDnetrO0VH/4qqvuucEdSygvb1rYt2zh1F/C4kMjAVVFVSfs3fo
 6a//cUqdHHkaoUhS6YQHlqKqwhSa1luoLoGIDo8qCOgaGqknXdQ8bmI4umJP6hMWso5kGhpVea5
 LoOTag2PGt2RpJsxIZDWPbVEohf8kVXpSut/gJdf9TSdAbMa0sIRAElHgbQFmbzeE2HwwTxJkfX
 ydGjdDRfpY7u4LQLhk5cmpzq4BsOdaiQfztuRHgfBqXp/FBHRP/cuQhDhQTCQ+vr7f1A4SXa5Os
 K7W9DIKqlB6W7xXCO4p8//21Sin/UYWctd7h4mRXXKDB5KhHFaGCohG7hg8OTlrLNkL8SCkZBzq
 YWdEO1gSkqhozRr5rOk9PG18dL8GZ6LQYGg57L3E2U8PzIvX3c+Kap09TwZPGK1Nn9gyQjcxRf+
 mBZ+LruI=
X-Received: by 2002:a05:600c:c168:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bb889238f1mr768841605e9.20.1796198560554; 
 Wed, 02 Dec 2026 00:02:40 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156?
 ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8526cbd0sm1431945495e9.0.2026.12.02.00.02.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:02:40 -0800 (PST)
Message-ID: <96f311ec-b1ba-427d-a1f0-88dbb69e8c32@linaro.org>
Date: Wed, 2 Dec 2026 09:02:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 2/5] ufs: core: add MCQ state to struct ufs_hba and
 vendor hook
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
References: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
 <20261202-ufs-mcq-v2-2-f46da4733bcb@oss.qualcomm.com>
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
In-Reply-To: <20261202-ufs-mcq-v2-2-f46da4733bcb@oss.qualcomm.com>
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

On 12/2/26 06:30, Bhaskar Valaboju wrote:
> Add the mcq_enabled flag, the per-queue config/doorbell/interrupt-
> status register bank pointers, the SQ/CQ ring pointers, the
> head/tail slot tracking and the mcq_failed flag needed to run
> UFSHCI 4.0 MCQ. Also add a new hba_ops.mcq_config_resource vendor
> hook (and its ufshcd_vops_mcq_config_resource() wrapper) that a
> controller driver implements to locate those register banks, since
> their placement is left implementation-defined by the UFSHCI spec.
> 
> The hook is called at probe time. A controller that advertises
> MASK_MCQ_SUPPORT but has no vendor glue for this hook, or whose hook
> fails, never gets hba->mcq_enabled set and falls back to the
> existing SDB path.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
>   drivers/ufs/ufs.h | 37 +++++++++++++++++++++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
> index 9f55735602b..8f95b88ccdf 100644
> --- a/drivers/ufs/ufs.h
> +++ b/drivers/ufs/ufs.h
> @@ -531,6 +531,15 @@ struct ufs_hba_ops {
>   				   enum ufs_notify_change_status);
>   	int (*phy_initialization)(struct ufs_hba *hba);
>   	int (*device_reset)(struct ufs_hba *hba);
> +	/*
> +	 * Locate the MCQ Operation/Runtime register banks, which the
> +	 * UFSHCI spec leaves implementation-defined. Called at probe
> +	 * time, before memory allocation. Required for hba->mcq_enabled
> +	 * to ever be set: a controller that advertises MASK_MCQ_SUPPORT
> +	 * but has no vendor glue implementing this, or whose hook returns
> +	 * an error, falls back to SDB.
> +	 */
> +	int (*mcq_config_resource)(struct ufs_hba *hba);
>   };
>   
>   enum ufshcd_quirks {
> @@ -722,6 +731,26 @@ struct ufs_hba {
>   	struct ufs_pwr_mode_info max_pwr_info;
>   
>   	struct ufs_dev_cmd dev_cmd;
> +
> +	/*
> +	 * MCQ (Multi-Circular Queue) support. Only ever used for queue
> +	 * index 0 - this driver has at most one command outstanding at a
> +	 * time, so a single small SQ/CQ ring is all that's needed.
> +	 */
> +	bool mcq_enabled;
> +	void __iomem *mcq_cfg_base;	/* queue-0 SQ/CQ config bank */
> +	void __iomem *mcq_sqd_base;	/* SQ doorbell/runtime registers */
> +	void __iomem *mcq_sqis_base;	/* SQ interrupt-status registers */
> +	void __iomem *mcq_cqd_base;	/* CQ doorbell/runtime registers */
> +	void __iomem *mcq_cqis_base;	/* CQ interrupt-status registers */
> +	struct utp_transfer_req_desc *mcq_sqe_base;
> +	struct cq_entry *mcq_cqe_base;

cq_entry is defined in the next patch.

Neil

> +	u32 mcq_depth;
> +	u32 mcq_sq_tail_slot;
> +	u32 mcq_cq_head_slot;
> +	u8 mcq_last_ocs;
> +	/* Set after a timeout or fatal error; the queue is no longer used */
> +	bool mcq_failed;
>   };
>   
>   static inline int ufshcd_ops_init(struct ufs_hba *hba)
> @@ -775,6 +804,14 @@ static inline int ufshcd_vops_device_reset(struct ufs_hba *hba)
>   	return 0;
>   }
>   
> +static inline int ufshcd_vops_mcq_config_resource(struct ufs_hba *hba)
> +{
> +	if (hba->ops && hba->ops->mcq_config_resource)
> +		return hba->ops->mcq_config_resource(hba);
> +
> +	return -EOPNOTSUPP;
> +}
> +
>   /* Interrupt disable masks */
>   enum {
>   	/* Interrupt disable mask for UFSHCI v1.0 */
> 

