Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3747606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 08:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cOjzPzTv;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HKltI1Rp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83BA240557;
	Wed,  2 Dec 2026 08:09:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 19OzSiIhVYiY; Wed,  2 Dec 2026 08:09:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 980A3404F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796198982;
	b=Pw5Z4EFwPVlDf3n7cZU4/81vj7z7n9U6PDfqqfvmhnGDn4ZxStb8kEZ3ayw1lW0gS/mO
	 BeqX7OEwJmMRcnpP0MALGbjTLE9YTSdEiz+cINF4I76brk7H1RLDTncmb6666fXCi1jE+
	 26/FipTmyMBNr7LuRow1gIUsbgcXEaK2VwA4+GCxWzW6AatCMEkIsx3aCu0phn83hkVqZ
	 jcffToCSFJutuRhdz6j5T7R6+k3NzSCvkjA/yEB/We+tgtubn5OYMI+cuCrG0HWNDLgnb
	 Rm3UYKLujpm7sBMbhYCnHaFlcaRsrKLgRG/22pg4vDolGJDsX/999ab7jlUdga5gTjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796198982;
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
	bh=1cBgzM2WsGkeLBkOKmhdEhADSqiBHYXeecuzFZVUm+Q=;
	b=mhaU9GIGlhNmjQK2daW1fo3X9Y35Zq6rT785A7J+dGvgOHZQeVvsEdW5Zy4U9XUT5X35
	 zAtWlm1T2MF9gtRrE1+qwzEApKRlY6e2VrPkMcDovbKH2dP+cBe+fef1CDZ0aRuFbS6hc
	 mvVdDYtjFSCzMkgU7M4de91y4RF+s75PO5hzUAH01zSkD3Z/yWc0jt8BjC6A33SvF4d7L
	 2/L0uwZcekdHTSWeLEGrfRSBrliibRbxdhu0uIQamCtWoozh9VW2rTukvOsgY28UNaR72
	 W2ALkTU627nTZDiuoqXISd+AiEk1faGomUuSZ+GpUjvFfV0Cxgkdhtt86DAsHV1JV2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796198982;
	bh=1cBgzM2WsGkeLBkOKmhdEhADSqiBHYXeecuzFZVUm+Q=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=cOjzPzTv2bKwa32NvxPAXksZgI+u7KGcnT7tHiqlnyz16Jjp3eRkn1s6idnZPk/Tl
	 NVf0AIbJu8eQvr5KLQnENUC/iZH4Qc6hUumYYiaNxSgzXbXtw0C1/0OabuProdFIdZ
	 oalNVh+G7oRaIg2K46DROBCNV7H/6tDt21MjPv357mHuzicN54h298fHAlPoSEvfbE
	 S0KsgiMU/wAG+/Ext0yB4c0aFb9PImW2FTt0+l9nO448RGr89mnfq3pMpWHBMFf3z2
	 mAKv0drDaWXRqk/Osp+crDiSj7LiL7l9GfVlQZwCFk/LhfHurGijlI+cysJLP1jLbd
	 UrTkGtEbgQNiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 980A3404F8;
	Wed,  2 Dec 2026 08:09:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 384342BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:09:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1E15060678
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:09:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D3CyNYBD3jP5 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 08:09:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E024F60629
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=HKltI1Rp
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E024F60629
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:09:39 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo2371158f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 00:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796198977; x=1796803777;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1cBgzM2WsGkeLBkOKmhdEhADSqiBHYXeecuzFZVUm+Q=;
 b=HKltI1Rp8ww+2DVrcIVB9aeJu52zaQQclBfYZA/uk7bdeSSTwXh/07jjMxTrU2C+JB
 69uX6RVvHqjfZsVNTwZ7hBLVXPBBwA3kei5NJZXxHgPk4eBGDxqM0MYmSUc987Z6yDcD
 qtfayKrAhaiefF0BRz+UdISPnb31NhfBqBibIvnVT1vmxaULurvs0sn6QdgGzPXusIhZ
 T3mhlbtIeTxcpavW2JpbHO/v/yz0irhDSHDvfXuZyCM/3mUc0iDO2XnnAhkz5SSuVVSu
 l2KqKdGC8OrHRpMVGdLAzBptbTiDGE/Bbrwt2tHUvjTOv1plY8J2HUpYqykqu0vZZZLg
 Q/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198977; x=1796803777;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1cBgzM2WsGkeLBkOKmhdEhADSqiBHYXeecuzFZVUm+Q=;
 b=fdxXxP7o6eUzZMOh8xOAL6pqzTSV4ZrrQtWnFu9ctnHENNyLBL3AsC7DiD2ax2oaSE
 pverQkY89uN12jwgGOtjInHOUUKhmTXekmMpgdA69fV2HVzTsy8qU70zBePh2SzGFzOE
 2/tO0xpvXEeYHsm7bXs2/quKUK0jj7ltohOqie6Ckp03L3uSg/Rr7esQ2/X0yrvJGgC0
 0DbEQw1SLG5Flcr93FFBU5o5hEULLaxoHDy0em3euo4wDqVdKQer/EYzakIQrJd/8CJd
 Sdiu7ZvuGMqmX+Of0h2xlH2FpoCynjOhCeiX57tfsjktFFM0iNUpn3nooVHFYghpE51a
 7cFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGLW9Z1WJqJjcz4dcHee1uCcNes+LMoUGxETudg1j+qB5P9l8snkk9RFW+6TKavziGv0aZleAk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+E+IOtFcn3A8UdyJbiam5UW47DkiaQYDQ9HlrYXTf488y+rJTJ
 WTuzu28+LnMgJ/mCmxTVojDoTVrv5XvwMSy4+snf6efjrhP+U0KLQ+rS4mUWbQarl1I=
X-Gm-Gg: AZFdTZe/po35/ZsmtR5XTfESfIIp6J8+sy/Xy21Qes+9AEszWf0s+SeK/N25sCf/EZA
 ImzE8xJuwaWbnGUCyqr1x27z9cIlsQLofBdLkruNFiMoNwhWa+p3GZrjHfy8ZsMFM9tGS6F0fYU
 VL2jD6U9B/v3Omaffz6tg8Jlaj9jsfMKP9HySOrcExUigSQn30iyoxBnW0FiY6uOB8CGGmI+Vg5
 MzVYC+Y2lpLH0uhYRxFjsC+0La8/dpfT0OtecJm4XgKvOn3I3QQtY+HFTVQSGlRAW5R3EeFFpE3
 L8Oa2AYMOvbn4gUWIXT6KWGAJn2m+IMcF91Ja0bhJvTLQ4G8+Br9YrWDvziunKZEzTK69TtHVjk
 Z1fCXBP5ZLLJEJHAnPl52/mV6+etE0IsxCU0YbYfaDq93g0j1VKW9DXr53cDFNlE747IR5y/Hgg
 rLCqBl/q0a2dfKiz433fOao1Xw5QCMS4woFIJAtbx87jR8YnYpZBfeS3s0KKAbMKlFTpBfyUrRZ
 C/6zBZmuLOGkZNaL5BXAtk9BQnBf3r/SWQelZPoTH98aRD4ZI0/PU9jTmUW3i0H989garYJtgGT
 ISn/Pw+ytLd0SlZ8SuPxlsmA6H7bgc01SfFmE/NFMHf28Ypjt4zQGMpsGcohrTqQ6W7JK/XmvVi
 A2AGTUGg2QlPLDODfm2f9qmvMFvBE
X-Received: by 2002:a05:6000:1acb:b0:4bc:38c7:aad1 with SMTP id
 ffacd0b85a97d-4bc38d6eec8mr43862054f8f.23.1796198976980; 
 Wed, 02 Dec 2026 00:09:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156?
 ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb42absm74612192f8f.1.2026.12.02.00.09.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:09:36 -0800 (PST)
Message-ID: <0461b00a-f648-4a80-9b31-3f6654480c00@linaro.org>
Date: Wed, 2 Dec 2026 09:09:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 5/5] ufs: qcom: implement MCQ resource configuration
 for UFSHCI 4.0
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
 <20261202-ufs-mcq-v2-5-f46da4733bcb@oss.qualcomm.com>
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
In-Reply-To: <20261202-ufs-mcq-v2-5-f46da4733bcb@oss.qualcomm.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 06:30, Bhaskar Valaboju wrote:
> Implement ufs_qcom_mcq_config_resource(), wired into
> ufs_qcom_hba_ops.mcq_config_resource, to locate the queue-0 config
> bank and its doorbell/interrupt-status register banks on Qualcomm
> UFSHCI 4.0 controllers.
> 
> The queue config bank is found through MCQCAP.QCFGPTR, as the UFSHCI
> spec defines, rather than being hardcoded per SoC; add the QCFGPTR
> field to ufshci.h for that. The Operation/Runtime bank offsets are
> vendor-specific placement within the controller's "mcq" reg region,
> which the qcom,sm8650-ufshc binding allows for eliza, kaanapali,
> sm8650 and sm8750 (and requires for eliza). A node without an "mcq"
> region returns -EOPNOTSUPP, so older Qualcomm controllers, and
> UFSHCI 4.0 ones whose DT does not describe the region, keep using
> SDB.
> 
> Let UFS_QCOM imply UFS_MCQ so Qualcomm builds get the MCQ path by
> default.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
>   drivers/ufs/Kconfig    |  1 +
>   drivers/ufs/ufs-qcom.c | 31 +++++++++++++++++++++++++++++++
>   drivers/ufs/ufs-qcom.h | 10 ++++++++++
>   drivers/ufs/ufshci.h   |  4 ++++
>   4 files changed, 46 insertions(+)
> 
> diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
> index c7aa1b9984c..2c0f8f5c662 100644
> --- a/drivers/ufs/Kconfig
> +++ b/drivers/ufs/Kconfig
> @@ -61,6 +61,7 @@ config UFS_PCI
>   config UFS_QCOM
>   	bool "Qualcomm Host Controller driver for UFS"
>   	depends on UFS && ARCH_SNAPDRAGON
> +	imply UFS_MCQ
>   	help
>   	  This selects the platform driver for the UFS host
>   	  controller present on Qualcomm Snapdragon SoCs.
> diff --git a/drivers/ufs/ufs-qcom.c b/drivers/ufs/ufs-qcom.c
> index 6357fd82e12..584033ece4f 100644
> --- a/drivers/ufs/ufs-qcom.c
> +++ b/drivers/ufs/ufs-qcom.c
> @@ -18,6 +18,7 @@
>   #include <interconnect.h>
>   #include <power/regulator.h>
>   
> +#include <linux/bitfield.h>
>   #include <linux/bitops.h>
>   #include <linux/delay.h>
>   #include <linux/err.h>
> @@ -649,12 +650,42 @@ static int ufs_qcom_device_reset(struct ufs_hba *hba)
>   	return 0;
>   }
>   
> +/**
> + * ufs_qcom_mcq_config_resource() - locate the MCQ register banks
> + *
> + * The queue config bank is found through MCQCAP.QCFGPTR, as the UFSHCI
> + * spec defines. The Operation/Runtime banks are vendor-placed inside
> + * the "mcq" reg region; without that region, MCQ is not available and
> + * the core falls back to SDB.
> + */
> +static int ufs_qcom_mcq_config_resource(struct ufs_hba *hba)
> +{
> +	void __iomem *mcq_base;
> +	u32 mcqcap;
> +
> +	mcq_base = dev_read_addr_name_ptr(hba->dev, "mcq");
> +	if (!mcq_base) {
> +		dev_dbg(hba->dev, "no \"mcq\" reg region\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	mcqcap = ufshcd_readl(hba, REG_MCQCAP);
> +	hba->mcq_cfg_base = hba->mmio_base + MCQ_QCFG_OFFSET(mcqcap);
> +	hba->mcq_sqd_base = mcq_base + UFS_QCOM_MCQ_SQD_OFFSET;
> +	hba->mcq_sqis_base = mcq_base + UFS_QCOM_MCQ_SQIS_OFFSET;
> +	hba->mcq_cqd_base = mcq_base + UFS_QCOM_MCQ_CQD_OFFSET;
> +	hba->mcq_cqis_base = mcq_base + UFS_QCOM_MCQ_CQIS_OFFSET;
> +
> +	return 0;
> +}
> +
>   static struct ufs_hba_ops ufs_qcom_hba_ops = {
>   	.init			= ufs_qcom_init,
>   	.get_max_pwr_mode	= ufs_get_max_pwr_mode,
>   	.hce_enable_notify	= ufs_qcom_hce_enable_notify,
>   	.link_startup_notify	= ufs_qcom_link_startup_notify,
>   	.device_reset		= ufs_qcom_device_reset,
> +	.mcq_config_resource	= ufs_qcom_mcq_config_resource,
>   };
>   
>   static int ufs_qcom_probe(struct udevice *dev)
> diff --git a/drivers/ufs/ufs-qcom.h b/drivers/ufs/ufs-qcom.h
> index 115565db7e9..70f39a8dc9d 100644
> --- a/drivers/ufs/ufs-qcom.h
> +++ b/drivers/ufs/ufs-qcom.h
> @@ -107,6 +107,16 @@ enum {
>   #define UNIPRO_CORE_CLK_FREQ_201_5_MHZ         202
>   #define UNIPRO_CORE_CLK_FREQ_403_MHZ           403
>   
> +/*
> + * MCQ Operation/Runtime (doorbell + interrupt-status) bank offsets
> + * within the "mcq" reg region - vendor-specific placement, not fixed
> + * by the UFSHCI spec.
> + */
> +#define UFS_QCOM_MCQ_SQD_OFFSET		0x5000
> +#define UFS_QCOM_MCQ_SQIS_OFFSET	0x5040
> +#define UFS_QCOM_MCQ_CQD_OFFSET		0x5080
> +#define UFS_QCOM_MCQ_CQIS_OFFSET	0x50C0
> +
>   static inline void
>   ufs_qcom_get_controller_revision(struct ufs_hba *hba,
>   				 u8 *major, u16 *minor, u16 *step)
> diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
> index 6453464b043..ea3340b7886 100644
> --- a/drivers/ufs/ufshci.h
> +++ b/drivers/ufs/ufshci.h
> @@ -75,6 +75,10 @@ enum {
>   	MASK_EXT_IID_SUPPORT = 0x00000400,
>   };
>   
> +/* MCQCAP - Queue Configuration Pointer, in units of 0x200 bytes */
> +#define MCQ_QCFGPTR_MASK	GENMASK(23, 16)
> +#define MCQ_QCFG_OFFSET(c)	(FIELD_GET(MCQ_QCFGPTR_MASK, (c)) * 0x200)
> +
>   enum {
>   	REG_SQATTR		= 0x0,
>   	REG_SQLBA		= 0x4,
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
