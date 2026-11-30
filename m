Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F7F606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zYol22M6;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fuVGULyh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7903B40599;
	Mon, 30 Nov 2026 16:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N5-0sGXxZrt2; Mon, 30 Nov 2026 16:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 75DC840560
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796056795;
	b=VzY+jXugEuLPfP4M0CZmN1DkegIuIDgZNBOx4JsuKnFT+AaB/q+de74oyxPKMbkWhPcX
	 BZZFgC9kqP4EoprMxHBCbQJCwLpA6Q4EifEyb6ZBL64NbqtHl7VJ2bWeS1wqNjXLIU0ch
	 FDZCRQ9hunSc4ikQq+Er6dhoTKgY80+K+0jmU1uvVNLziUsrZI9s0WNUsXpD8wkKmf8z0
	 7G8CGzzeAoj5i1pPVfYELh57HVQ+G/e7V20CdONItaoI8T81Ck0LjgmdrRA9ydNzeVSu8
	 gSyX4SyrtKmHvjKtVtdriye2DDiRT8BgWkJ1BDiBsxAp/7HP866uUm++0NdC8V9WHeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796056795;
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
	bh=r+SPrij5IbbdQ3IJicwXJalfsKWkY+6jOJkGFBlsB84=;
	b=dSvQBU7cRAvvb2p5/X/XLhptXy1PD6RBjLfVWRVbrnX6lAAuT2CeIaJ12QtXFo6szWrZ
	 /z+Y8wAqszp7I9sM+SBdWeHiKWlDcW1LgJnr9VkeiDpf1kAOK3bwAGUOV95Q2NTeiKspy
	 ahO7CTP1mjj0/8XG2ecY7mPJA3DZc0lBR30oNaZKR3R1cwaj/khOvgTIsvWiym1KjDiDM
	 scN1kew0rE944ux+WddGnjDlEWfUbuHqjeVOHO4uqcKRX0uJT+RV/nv7EQ8ainm3dgutq
	 AXgGhnBJpr7CFkz/piGwS0NvL4F1GX9Z7CxmXW46P4DCkvQfHkO7Hpj102DmCdKXSqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796056795;
	bh=r+SPrij5IbbdQ3IJicwXJalfsKWkY+6jOJkGFBlsB84=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=zYol22M6eqvGzYry3paAq9GNF+FFNxoovevBATWCUT8YZfboa/LRG5yDXxksUYB42
	 YS4XLQJqbg4BHioWDc+UT2qUOyOISkYGhwn5mDv4WQhOLMjIiZu+zsbSJe05GnSaQ3
	 YSdCAqF8cPFQjT/1TO8II9MDQVc0wqlMGYyHXWUtg6fnNrEmJCg36/JUJeF8EoIjIQ
	 4yB2lNQaPceOsAfjsEzcSgzCQqmDMdy24JHBV0WJqBr9F5RAjA7TI2ITIOXIvQ9Jen
	 4ia5n9Y12xXcD9qHqMNwZMTntMfffIE0rXhE37WpCmMYJkuOWc8zoypJ7yYd3nMBu0
	 FdLefVwhnkH1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 75DC840560;
	Mon, 30 Nov 2026 16:39:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 42C99373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:39:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 28A6240281
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A80545grXnNK for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:39:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B63D44016D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=fuVGULyh
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B63D44016D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:39:50 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so48612615e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796056789; x=1796661589;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r+SPrij5IbbdQ3IJicwXJalfsKWkY+6jOJkGFBlsB84=;
 b=fuVGULyhSPOpMg+eE6dXlCFyxE/5FttbvKZ0Qog9Ovn/TfXTsSth1bmpCgPEQD3tgO
 OE7au6kv9LCDSCBT2Z9mxbXOUmFrXOP8QP3UYqBTXHkydjxZkmvlrXZPZIfdJpsdU6A1
 TIoLL4JWlzJXn4MIKEcVqfxlrlxIBqc8r5xzcYPjKQICkuU65QreoQtmG/i3KehKoT7+
 p9908oWcU2gLt/di0wxoVPiu1RKrFxryDYqKLpu15uhSFd+1rEFa6VRXJesgiFNimurH
 EpbC7Yep3nxRfVKYPPjfTv1gXmnVqo5dlCxLBKPgbutZkvHMR0WuYXo60GfGCqsmddZK
 bGRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796056789; x=1796661589;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=r+SPrij5IbbdQ3IJicwXJalfsKWkY+6jOJkGFBlsB84=;
 b=tPgA0+pl5qu9sLzC03W4aQfhUh77CEIAZs91IH2ShjAYUF6l+ScfSVQnzBgBmNsvDy
 0Hn5fHdqj4HPNGf8SX4+XkAunPTX7dpqWI1nxmKwHf3sr4XnxZPbE5R/yPYKyCdExnuX
 9bs5yWvba2x0QflQMPxFTjIl5J5lVUjiQaDYM7e2kQyqp/paIbozwLRp15kAWQGmTUVr
 c005g7cgR3kpD3CU9LRvredeJZc01nU976cyvqKkLh97uz5l3j+KHU75lrVMVC5wdxo7
 g9zc2HeDroiqQI3ZejmVHSm9SGmME5pSesxOGioXgAXfCGpXC4Jjjh2hPjuB1XTAz9zP
 otHg==
X-Forwarded-Encrypted: i=1;
 AL+hErH0lKQ0dG0dlzfrOwAWD1hI1nSML9qjb9AcuNsoKpS7N1NpG77KFRy9AD0A+5mvevTigvuKhds=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/H302rFSzA48MFXf73aNMliQ0NpBVFIC6XhrB5TiTV7Y3n90t8
 Aym20eb7qqRAEQYkWK8HHDwE0brhJYKj/VCm5lUvL8stKJtVXw3/Gv1a1H1LFMyHZug=
X-Gm-Gg: AZFdTZf4E7iUFljApbMbk9GM9PMKKy18R1x3Uz1olfQk/FaDgoHmsNeg5ISxIY3VKiA
 8LplG8OoEjt4TnZosQhmbKZBS5ytx8/A1tHcJQBfJfgA/nleEjz8EP7mDxGRTXuI3hzt4I1qwJ5
 l1sMYvKJen37sqcKOm4E+eLpA7YwFXojTqtcqqew6DCZLPxevyK7y5P2/bpItgA/DEoGC4g750i
 W7ZJhXTeIxb/hlKPD3n1YGyP+yB4gSeHN191lt7v3r8zzJEgRyA2c2bw1IYf8Fx0/X1c9RN5nV0
 W/ryxvXIA6Zo/Ceb4/zY6iSi7WEgCbwl+yibyol9xYCAU94Fwp9eKOBfrZ7rVBmz0eRlEgmI8Xi
 mWNDzEYlXo8LDDJlaeacoL+4BOxUbuFAUk97xnMXSsLOJfV+6owI9uBDV19TDQF1bWJGf0xKncM
 h5D4tVhiZdvyIVfTGHSn6lrSI24DuqurCb/Wxo0aG/pYL2YEA5HDIbgBUmYprj7KsuvJcAy7a8d
 OnSsZC/pUhHq75cin1GfpqY0dbRe8szclZ5CdCerUfqbO8QUEpmDco7QonIHnSUSIPhHqgA5lZC
 U7+LExKLLmmXdX0K/UbD8sgqKJb+eISUiHquYVfIG3WbmB99cnmgJxLzX3FPIqbBb4dg8SQDZOA
 z1TN48mw=
X-Received: by 2002:a05:600c:4f50:b0:4a2:1612:637a with SMTP id
 5b1f17b1804b1-4bb888063f3mr857032925e9.16.1796056788550; 
 Mon, 30 Nov 2026 08:39:48 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:f889:c93:19f8:886d?
 ([2a01:e0a:106d:1080:f889:c93:19f8:886d])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba3d3679bsm214391655e9.2.2026.11.30.08.39.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:39:48 -0800 (PST)
Message-ID: <b6b0089b-4fc1-439e-81c1-0c9480302cfb@linaro.org>
Date: Mon, 30 Nov 2026 17:39:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 3/4] ufs: core: wire MCQ into probe, operational setup,
 and command path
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
 <20261129-ufs-mcq-v1-3-1a9552f4993e@oss.qualcomm.com>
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
In-Reply-To: <20261129-ufs-mcq-v1-3-1a9552f4993e@oss.qualcomm.com>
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
> Detect MCQ capability at probe time (MASK_MCQ_SUPPORT plus a vendor
> mcq_config_resource hook) and gate it behind a new "enable-mcq"
> devicetree property, documented in
> doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt as a U-Boot-only
> property. MCQ is opt-in rather than opt-out: a board must request it
> explicitly even on an MCQ-capable controller, so that existing
> boards/DTs that have never exercised the MCQ path don't regress just
> by picking up this driver change on rebuild. A later board DT change
> can add "enable-mcq" once that board's MCQ path has been bring-up
> tested.
> 
> When hba->mcq_enabled, route the transfer-request list base
> programming, run-stop enable, memory allocation, command submission,
> and OCS readback through the new ufshcd_mcq_*() calls instead of the
> legacy SDB doorbell path; task management (UTMRL) is unaffected
> either way, since MCQ only replaces the transfer-request path.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> Reviewed-by: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
> ---
>   doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt | 12 +++++
>   drivers/ufs/ufs-uclass.c                        | 68 ++++++++++++++++++++++---
>   2 files changed, 73 insertions(+), 7 deletions(-)
> 
> diff --git a/doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt b/doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt
> new file mode 100644
> index 00000000000..1e1152ae0e4
> --- /dev/null
> +++ b/doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt
> @@ -0,0 +1,12 @@
> +U-Boot UFS Multi-Circular Queue (MCQ) opt-in property
> +
> +"enable-mcq" is a boolean property on a UFS host controller node,
> +read with dev_read_bool() in drivers/ufs/ufs-uclass.c.
> +
> +This is a U-Boot-only property.
> +
> +When present on a controller that also advertises MASK_MCQ_SUPPORT
> +and has vendor glue for the mcq_config_resource hba_ops hook, the UFS
> +core driver uses UFSHCI 4.0 Multi-Circular Queue mode instead of the
> +legacy Single Doorbell (SDB) path. Omit the property, or leave it on
> +a controller without MCQ support, to keep using SDB.
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index d1c9129dadc..8544d106b9b 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -29,6 +29,7 @@
>   #include <linux/dma-mapping.h>
>   
>   #include "ufs.h"
> +#include "ufshcd-mcq.h"
>   
>   #define UFSHCD_ENABLE_INTRS	(UTP_TRANSFER_REQ_COMPL |\
>   				 UTP_TASK_REQ_COMPL |\
> @@ -416,13 +417,21 @@ static inline int ufshcd_get_lists_status(u32 reg)
>    * ufshcd_enable_run_stop_reg - Enable run-stop registers,
>    *			When run-stop registers are set to 1, it indicates the
>    *			host controller that it can process the requests
> + *
> + *			Task management is independent of SDB vs. MCQ
> + *			selection (MCQ only replaces the transfer-request
> + *			path), so its run-stop bit is always set. The
> + *			transfer-request run-stop bit only applies to the
> + *			legacy SDB path - in MCQ mode the queue itself was
> + *			already enabled by ufshcd_mcq_make_operational().
>    */
>   static void ufshcd_enable_run_stop_reg(struct ufs_hba *hba)
>   {
>   	ufshcd_writel(hba, UTP_TASK_REQ_LIST_RUN_STOP_BIT,
>   		      REG_UTP_TASK_REQ_LIST_RUN_STOP);
> -	ufshcd_writel(hba, UTP_TRANSFER_REQ_LIST_RUN_STOP_BIT,
> -		      REG_UTP_TRANSFER_REQ_LIST_RUN_STOP);
> +	if (!hba->mcq_enabled)
> +		ufshcd_writel(hba, UTP_TRANSFER_REQ_LIST_RUN_STOP_BIT,
> +			      REG_UTP_TRANSFER_REQ_LIST_RUN_STOP);
>   }
>   
>   /**
> @@ -466,16 +475,30 @@ static int ufshcd_make_hba_operational(struct ufs_hba *hba)
>   	/* Disable interrupt aggregation */
>   	ufshcd_disable_intr_aggr(hba);
>   
> -	/* Configure UTRL and UTMRL base address registers */
> -	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
> -		      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
> -	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
> -		      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
> +	/*
> +	 * Configure UTMRL base address register. Task management is
> +	 * independent of SDB vs. MCQ selection, so this is always needed.
> +	 */
>   	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
>   		      REG_UTP_TASK_REQ_LIST_BASE_L);
>   	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
>   		      REG_UTP_TASK_REQ_LIST_BASE_H);
>   
> +	if (hba->mcq_enabled) {
> +		err = ufshcd_mcq_make_operational(hba);
> +		if (err)
> +			goto out;
> +	} else {
> +		dma_addr_t utrdl_dma_addr =
> +			dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl));
> +
> +		/* Configure UTRL base address register */
> +		ufshcd_writel(hba, lower_32_bits(utrdl_dma_addr),
> +			      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
> +		ufshcd_writel(hba, upper_32_bits(utrdl_dma_addr),
> +			      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
> +	}
> +
>   	/*
>   	 * Make sure base address and interrupt setup are updated before
>   	 * enabling the run/stop registers below.
> @@ -709,6 +732,13 @@ static int ufshcd_memory_alloc(struct ufs_hba *hba)
>   		return -ENOMEM;
>   	}
>   
> +	if (hba->mcq_enabled) {
> +		int err = ufshcd_mcq_alloc(hba);
> +
> +		if (err)
> +			return err;
> +	}
> +
>   	return 0;
>   }
>   
> @@ -915,6 +945,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
>   	u32 intr_status;
>   	u32 enabled_intr_status;
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_send_command(hba, task_tag);
> +
>   	ufshcd_writel(hba, 1 << task_tag, REG_UTP_TRANSFER_REQ_DOOR_BELL);
>   
>   	/* Make sure doorbell reg is updated before reading interrupt status */
> @@ -964,6 +997,9 @@ static inline int ufshcd_get_tr_ocs(struct ufs_hba *hba)
>   {
>   	struct utp_transfer_req_desc *req_desc = hba->utrdl;
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_get_tr_ocs(hba);
> +
>   	ufshcd_cache_invalidate(req_desc, sizeof(*req_desc));
>   
>   	return le32_to_cpu(req_desc->header.dword_2) & MASK_OCS;
> @@ -2240,6 +2276,24 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
>   	if (hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS)
>   		hba->capabilities &= ~MASK_64_ADDRESSING_SUPPORT;
>   
> +	/*
> +	 * MCQ is opt-in via "enable-mcq", not opt-out: a board must ask
> +	 * for it explicitly even on an MCQ-capable controller, so that
> +	 * existing boards/DTs that have never exercised the MCQ path
> +	 * don't change behavior out from under them just by rebuilding
> +	 * with this driver.
> +	 */
> +	bool mcq_capable = ufshcd_mcq_capable(hba);
> +	bool mcq_enabled_dt = dev_read_bool(ufs_dev, "enable-mcq");

Please detect it like Linux does, do not add a U-Boot specific property
and follow the linux bindings.

> +
> +	hba->mcq_enabled = mcq_capable && mcq_enabled_dt;
> +
> +	dev_warn(hba->dev, "ufs: MCQ %ssupported%s, using %s\n",
> +		 mcq_capable ? "" : "not ",
> +		 mcq_capable && !mcq_enabled_dt ?
> +			" but not enabled via devicetree" : "",
> +		 hba->mcq_enabled ? "MCQ" : "SDB");
> +
>   	/* Get UFS version supported by the controller */
>   	hba->version = ufshcd_get_ufs_version(hba);
>   	if (hba->version != UFSHCI_VERSION_10 &&
> 

