Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C8D606A339
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sE4Qi3mZ;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R+MNifmY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4125D608CD;
	Wed,  9 Dec 2026 09:21:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SjECTUu1ZZxO; Wed,  9 Dec 2026 09:21:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8C62260883
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796808085;
	b=rS0W8JksqqQRfjRw7YN2gvUjP2Sh+3Lc1uAtact5+zC8PFYURf4D7i099VSsD8RGLxXW
	 GKCKkdIuOuIktmIF4aiRqWYuEK5mIKrBlXsgje4Cg7SbCHlAr+XjfNnu5bR5upG9GhkcN
	 6iSzaSkHs167RYPfBqvz3WlRu8WGB6/K/Oi3KN3X+5sgmLEt4kiLtAzWMQWSYKutNNZHA
	 miq0NSSQartPsV/Sy00EswydkabIW4vahUt0VT/XMIac8cfv4rTiFetguXIX1MGz8/FZb
	 dhg2nBuaYndXl034yaiKgZ9yuXucNg30F7rfyFEvMjtUQPAKotmV6Cqpp5g5NoID84Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796808085;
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
	bh=kCl/uVk1zUUSHSUIo6JDUv51920xpRnE2P7gCq2MXEk=;
	b=Z0Cvk++LIgHj4jFRIIRPXNQGzKiNvG5xJiQUbEFAr4xwVQNQEgQfmOaP9zkVwmSoB578
	 EWUtFFupVJS8CyZymvTIncSw5GX7WzfL79Lim9psdsf+IkGYc8E4RPD13ib4C6vNWAypz
	 wjnTRtxYwz1m0/fD1KF8Sx6h5RkXrZSpV81RYWfigm0dvxWm4FPyvAHCdTDJ4iCHZddTz
	 APopNif2nFDgA0YRLkmHeEUyxCr6e1TqNG7x7BSq6apJGE0ZwKGKLGoTkpoi6bt6Zcq89
	 8Cfc9pP75xZ1c2p+Q8uPC9KEZTfbWu85DPSddu9igH6uGDtJ0tQasKlkiipJ41LcUew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796808085;
	bh=kCl/uVk1zUUSHSUIo6JDUv51920xpRnE2P7gCq2MXEk=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=sE4Qi3mZh8sk369sGkiZ2zsRG1lEVdIEHpY1NSIwqv5+G5Gr6e/tAJeHtZRrZ1/QN
	 lJgtVfauVngNlkQ7jv3TIH+jYx+Uaer+IAXNN9Zj5YWcJ4JRZRie/3i5awEdQz1zpA
	 bwyegySsHnYyWiXt8vDir62OPPdeK9Bl1GK8D/JefcmyLo8qr0hfpBM5b5ugx5jAwx
	 H23/kTUvUwloh/29aToyzRt5Kw4nS4sQ4x++p56KGkmULTiItXcWxsLgCce0gNVh3Q
	 liH8ExVrJiKgy3HNHySWdIxhlEAYvjSKq8uD0CGUhF27FF+0IrQ9ejCNY1fwOmq3hh
	 nabvOOehXc0EQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C62260883;
	Wed,  9 Dec 2026 09:21:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE4DE1C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:21:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B3DB2400EA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:21:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KCLLkWjRX0Xc for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:21:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C583A40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=R+MNifmY
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C583A40076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:21:21 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-491846221ffso685232f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796808080; x=1797412880;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kCl/uVk1zUUSHSUIo6JDUv51920xpRnE2P7gCq2MXEk=;
 b=R+MNifmYfTztBmZ2zObzWpjMMNLJRQO2jtbkHPCnmXJXBNX+6Wml4hb4kXe10/llMP
 5lQLXNGBrWlke9tj8B+oBT4JXB5ruLlmNzw65bD8Q+BO7uxGKflP6i9GGU0lJw1+srcw
 xL+s5C18cioS6quK40r2Nm2PgkoEA9+UDAJxQepKmK3f1ES7sikzezepTI/xwA08KAxb
 nhCOCy4DustKEL8GSREsJWIs123pfkoDtleYUCpk7AbUN9cCIgwVfRflhT3sx71W4VVg
 wPyB9PQaezrkPRXVH3MplmGkeeHCE7VMBtRDnETFatgEH0YfKw4JfwuPZKti9/OpSC7j
 Pb4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796808080; x=1797412880;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kCl/uVk1zUUSHSUIo6JDUv51920xpRnE2P7gCq2MXEk=;
 b=oji/qDkdYbmWaVZ1HVRQrkD8xnvKBK3BWMBhNGwMZi3vMEFKU0o3mT2MgIpVLzIBIs
 R1uMFg96ZScE9NvuXRqSiMNuRdgbb6bGU3RrFLAdoJJmeskwdHoIJffE7bzmtEyuAOCF
 kkAnACUENaTYKbkwF2ZjG7VdnyxkpKMH/aXX7xCLNzZkaTD9bTm/fxcnMGgjPpbFFN6C
 x4npTIPaFiXqDxjbReRbNSz09SB+eqgO2k8s6g1CNIsjTzFl5Fbf9sYYHXfH1FLwLsxH
 V0QAo4ybQ8B56jSF1gRENK8J51spqLekiJ5xpuMvQVKx4mJ5qv3O1Sb73cj9R+t1r84N
 BfCg==
X-Forwarded-Encrypted: i=1;
 AL+hErExCW6qY83C0l5zdzF8ANcuddXFYe4vNuQ5l2s8KxMUo4AGKnIzjyP+NLhoF3Kjl7NreEZqorw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uETkSeEdQ1uZrr7PuVEztPoLHKobfzfakhvz07PxQ/6b/ihDRf+
 ncRE9Br9N+WFne5Lq+9jTXqmnb8KnLdXp2iO4vg35xMjUQ3p4aa6TjceL8hq8/cNdmE=
X-Gm-Gg: AZFdTZfhSLutzglZQ9t4150o4p0hhFIqIVFBDYipDsIB5+BFhgvra5M5aYGpcD4IPRT
 oobmoEKnVLZyTDhN0E1IYymIqWiql96LofMMmFO4iBNY31niUoR3vkf2Fka/HnPn0ybIuTpjk4P
 FXbRVV6CBO2OWmqT4IODGvdOiki8HQsGjveP/AdTCpQNoZSOoij34dzPaXvOODO71INfSkqk8rs
 KgplnywrvETsjGZdwV2CUiI2cKwQlJGRx/Y8MliSKDhL9OOdvYQjy4/hf1w8dgyC25BCz71B0yR
 5uw5OhMiQR7Pvd2I5JOkF4rOqjUMmik2LR1Iioy/8Nnjytsj45ex4J+pS1QCePjOcXL6DkpHr7+
 UgvT46RYrpffg71TrZTo5X6QUofM5eZCs/MRsldQtETAxHKB9rUBNjfJ7Srww4UZXEcsmv1Cx6u
 2d3rnU3rruyh+0iQwSwZAPu4LmpvbuinnumEaxbTqB8usPAZv0FwAxC4vWzMlYYsDVl1bo/MTJY
 ftri2pwLPlTyLwRdMxGb3BDKN2ydWL0JJ2nUKiuC236pPWAe8hWkMrz917tO4ZnIaKxo1bH4NaN
 XbqxTJUF3TXkyY4zyQLIRIHHYC9e6cMJiBmuZEJwyKi80BT7JN7bqbWvVhlsH1/S11n8S2f1naF
 aTj3le8c=
X-Received: by 2002:a05:6000:4513:b0:4aa:f8a3:3cf6 with SMTP id
 ffacd0b85a97d-4e04ba5fcdfmr2432074f8f.30.1796808079434; 
 Wed, 09 Dec 2026 01:21:19 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:c0dc:3650:11eb:d2ab?
 ([2a01:e0a:106d:1080:c0dc:3650:11eb:d2ab])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5b8bsm5003577f8f.9.2026.12.09.01.21.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 01:21:18 -0800 (PST)
Message-ID: <b7f53850-1b03-46df-b5b2-686d561bfa5e@linaro.org>
Date: Wed, 9 Dec 2026 10:21:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 4/6] ufs: add SpacemiT K3 UFS host controller driver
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
 Guillaume La Roque <glaroque@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
 <20261209-k3-pico-itx-add-ufs-support-v2-4-e56f07aec547@baylibre.com>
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
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-4-e56f07aec547@baylibre.com>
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

On 12/9/26 10:03, Julien Stephan wrote:
> Add support for the UFS host controller found on the SpacemiT K3
> SoC. The controller needs vendor specific M-PHY bring-up, UniPro
> attribute tuning before link startup and analog tuning around the
> power mode change. The M-PHY supports up to HS-G3 on two lanes.
> 
> Ported from the Linux driver posted by Yixun Lan [1], keeping its naming
> and structure to ease comparison; the hibernate, event and PM hooks are
> left out as U-Boot does not use them.
> 
> Link: https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org [1]
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>   drivers/ufs/Kconfig        |  11 ++
>   drivers/ufs/Makefile       |   1 +
>   drivers/ufs/ufs-spacemit.c | 443 +++++++++++++++++++++++++++++++++++++++++++++
>   drivers/ufs/ufs-spacemit.h |  64 +++++++
>   4 files changed, 519 insertions(+)
> 
> diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
> index f174ca0841d..910b9ec6110 100644
> --- a/drivers/ufs/Kconfig
> +++ b/drivers/ufs/Kconfig
> @@ -86,6 +86,17 @@ config UFS_ROCKCHIP
>   	  Select this if you have UFS controller on Rockchip chipset.
>   	  If unsure, say N.
>   
> +config UFS_SPACEMIT
> +	bool "SpacemiT K3 UFS Host Controller Driver"
> +	depends on UFS && TARGET_SPACEMIT_K3
> +	depends on CLK && DM_RESET
> +	help
> +	  This selects the SpacemiT specific additions to the UFSHCD platform
> +	  driver. The UFS host on the SpacemiT K3 SoC needs vendor specific
> +	  M-PHY and UniPro configuration before the link can be brought up.
> +
> +	  Select this if you have a UFS controller on a SpacemiT K3 SoC.
> +
>   config UFS_TI_J721E
>   	bool "Glue Layer driver for UFS on TI J721E devices"
>   	help
> diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
> index d60440ca119..f747184c9e9 100644
> --- a/drivers/ufs/Makefile
> +++ b/drivers/ufs/Makefile
> @@ -12,5 +12,6 @@ obj-$(CONFIG_UFS_QCOM) += ufs-qcom.o
>   obj-$(CONFIG_UFS_RENESAS) += ufs-renesas.o
>   obj-$(CONFIG_UFS_RENESAS_GEN5) += ufs-renesas-rcar-gen5.o
>   obj-$(CONFIG_UFS_ROCKCHIP) += ufs-rockchip.o
> +obj-$(CONFIG_UFS_SPACEMIT) += ufs-spacemit.o
>   obj-$(CONFIG_UFS_TI_J721E) += ti-j721e-ufs.o
>   obj-$(CONFIG_SUPPORT_UFS_RPMB) += ufs-rpmb.o
> diff --git a/drivers/ufs/ufs-spacemit.c b/drivers/ufs/ufs-spacemit.c
> new file mode 100644
> index 00000000000..e596a093783
> --- /dev/null
> +++ b/drivers/ufs/ufs-spacemit.c
> @@ -0,0 +1,443 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
> + *
> + * Ported from the Linux driver (drivers/ufs/host/ufs-spacemit.c). The
> + * hibernate, event and PM hooks are left out as U-Boot does not use them.
> + */
> +
> +#include <asm/io.h>
> +#include <dm.h>
> +#include <dm/device_compat.h>
> +#include <linux/delay.h>
> +#include <linux/err.h>
> +#include <linux/iopoll.h>
> +
> +#include "ufs-spacemit.h"
> +#include "ufs.h"
> +
> +static int ufs_spacemit_dme_set(struct ufs_hba *hba,
> +				const struct ufshcd_dme_attr_val *v, int n)
> +{
> +	int ret = 0;
> +	int attr_node = 0;
> +
> +	for (attr_node = 0; attr_node < n; attr_node++) {
> +		ret = ufshcd_dme_set(hba, v[attr_node].attr_sel,
> +				     v[attr_node].mib_val);
> +
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static u32 ufs_spacemit_get_sys1clk_1us(struct ufs_hba *hba)
> +{
> +	struct ufs_spacemit_host *host = dev_get_priv(hba->dev);
> +	unsigned long rate_hz;
> +
> +	rate_hz = clk_get_rate(host->axi_clk);
> +	if (IS_ERR_VALUE(rate_hz) || !rate_hz)
> +		return 0;
> +
> +	return DIV_ROUND_CLOSEST(rate_hz, 1000000);
> +}
> +
> +static int ufs_spacemit_wait_mphy_pll_lock(struct ufs_hba *hba)
> +{
> +	u32 val;
> +	int err;
> +
> +	err = read_poll_timeout(ufshcd_readl, val, val & MPHY_PLL_LOCK_BIT,
> +				10, MPHY_PLL_LOCK_TIMEOUT_US, hba,
> +				UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +
> +	if (err)
> +		dev_err(hba->dev, "M-PHY PLL lock timeout\n");
> +
> +	return err;
> +}
> +
> +static int ufs_spacemit_mphy_init(struct ufs_hba *hba)
> +{
> +	int ret;
> +
> +	/* reset all mphy logical */
> +	ufshcd_writel(hba, 0x003, UFS_PHY_MNG_BASE + UFS_MPHY_RST_CTRL);
> +
> +	/* power up all */
> +	ufshcd_writel(hba, MPHY_PU_ALL, UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +
> +	/* asserted ana_rx_hb8_reset */
> +	ufshcd_writel(hba, MPHY_PU_WITH_HB8_RESET,
> +		      UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +	udelay(500);
> +
> +	/* deasserted ana_rx_hb8_reset */
> +	ufshcd_writel(hba, MPHY_PU_ALL, UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +
> +	/* Enable reference clock & deassert ufs device reset */
> +	ufshcd_writel(hba, MPHY_DEVICE_REFCLK_OE | MPHY_DEVICE_HW_RESET,
> +		      UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
> +
> +	udelay(1000);
> +
> +	ret = ufs_spacemit_wait_mphy_pll_lock(hba);
> +	if (ret < 0)
> +		return ret;
> +
> +	dev_dbg(hba->dev, "M-PHY PLL locked successfully\n");
> +
> +	ufshcd_writel(hba, 0x1, UFS_PHY_MNG_BASE + UFS_MPHY_BKDR_CTRL);
> +
> +	ufshcd_writel(hba, 0x40, UFS_ATOP_BASE + (0xC2 << 2));
> +
> +	ufshcd_writel(hba, 0x0, UFS_PHY_MNG_BASE + UFS_MPHY_BKDR_CTRL);
> +
> +	udelay(2000);
> +
> +	dev_dbg(hba->dev, "M-PHY init completed\n");
> +
> +	return 0;
> +}
> +
> +static int ufs_spacemit_uniprov1p6_init(struct ufs_hba *hba)
> +{
> +	static const struct ufshcd_dme_attr_val setup_attrs[] = {
> +		{ UIC_ARG_MIB(PA_TXHSG1SYNCLENGTH), 0x4f },
> +		{ UIC_ARG_MIB(0x1553), 0xf }, /* PA_TXHSG1PREPARELENGTH */
> +		{ UIC_ARG_MIB(PA_TXHSG2SYNCLENGTH), 0x4f },
> +		{ UIC_ARG_MIB(0x1555), 0xf }, /* PA_TXHSG2PREPARELENGTH */
> +		{ UIC_ARG_MIB(PA_TXHSG3SYNCLENGTH), 0x4f },
> +		{ UIC_ARG_MIB(0x1557), 0xf }, /* PA_TXHSG3PREPARELENGTH */
> +		{ UIC_ARG_MIB(0x155A), 0x0 }, /* PA_TXMK2EXTENSION */
> +		{ UIC_ARG_MIB(0x155B), 0x1}, /* PA_PEERSCRAMBLING */
> +		{ UIC_ARG_MIB(0x155C), 0x1 }, /* PA_TXSKIP */
> +		{ UIC_ARG_MIB(0x155D), 250 }, /* PA_TXSKIPPERIOD */
> +		{ UIC_ARG_MIB(PA_LOCAL_TX_LCC_ENABLE), 0x0 },
> +		{ UIC_ARG_MIB(0x155F), 0x0 }, /* PA_PEER_TX_LCC_ENABLE */
> +		{ UIC_ARG_MIB(PA_SCRAMBLING), 0x1 },
> +		{ UIC_ARG_MIB(PA_GRANULARITY), 0x1 },
> +		{ UIC_ARG_MIB(0x15AB), 0x0 }, /* PA_MK2EXTENSIONGUARDBAND */
> +		{ UIC_ARG_MIB(PA_STALLNOCONFIGTIME), 15 },
> +		{ UIC_ARG_MIB(PA_TACTIVATE), 0x64 },
> +		{ UIC_ARG_MIB(PA_TXTRAILINGCLOCKS), 0x64 },
> +		/* RX_LS_PREPARELEN_TIME */
> +		{ UIC_ARG_MIB_SEL(0x008D, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0x0B },
> +		{ UIC_ARG_MIB_SEL(0x008D, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0x0B },
> +
> +		/* RX_HIBERNATE_BKEN RX0 */
> +		{ UIC_ARG_MIB_SEL(0x00F4, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0x9F },
> +		/* RX_HIBERNATE_BKEN RX1 */
> +		{ UIC_ARG_MIB_SEL(0x00F4, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0x9F },
> +		/* PWM_BURST_closure_length */
> +		{ UIC_ARG_MIB_SEL(0x008E, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)),   15 },
> +		{ UIC_ARG_MIB_SEL(0x008E, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)),   15 },
> +		/* min_stall_not_config_time */
> +		{ UIC_ARG_MIB_SEL(0x0088, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0xFF },
> +		{ UIC_ARG_MIB_SEL(0x0088, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0xFF },
> +		/* TX HB8_TIME CAP */
> +		{ UIC_ARG_MIB_SEL(TX_HIBERN8TIME_CAPABILITY,
> +				  UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0x64 },
> +		{ UIC_ARG_MIB_SEL(TX_HIBERN8TIME_CAPABILITY,
> +				  UIC_ARG_MPHY_TX_GEN_SEL_INDEX(1)), 0x64 },
> +		/* RX HB8_TIME CAP */
> +		{ UIC_ARG_MIB_SEL(RX_HIBERN8TIME_CAPABILITY,
> +				  UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0x64 },
> +		{ UIC_ARG_MIB_SEL(RX_HIBERN8TIME_CAPABILITY,
> +				  UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0x64 },
> +		/* TX EQ 3DB */
> +		{ UIC_ARG_MIB_SEL(0x00CD, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),  0x5 },
> +		/* RX garbage cnt = 32 SI */
> +		{ UIC_ARG_MIB_SEL(0x00F2, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0x9F },
> +		{ UIC_ARG_MIB_SEL(0x00F2, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0x9F },
> +	};
> +
> +	return ufs_spacemit_dme_set(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
> +}
> +
> +static int ufs_spacemit_link_startup_pre_change(struct ufs_hba *hba)
> +{
> +	u32 value, sys1clk_1us;
> +	int err;
> +
> +	err = ufs_spacemit_mphy_init(hba);
> +	if (err < 0)
> +		return err;
> +
> +	err = ufs_spacemit_uniprov1p6_init(hba);
> +	if (err)
> +		return err;
> +
> +	/* config sysclk and tx symbol clk before link startup */
> +	value = UFS_MAX_LINKSTARTUP_TIMER;
> +
> +	/* clear bit0~bit3, select b0 design */
> +	value &= ~0xf;
> +
> +	ufshcd_writel(hba, value, UFS_PA_LINK_STARTUP_TIMER);
> +
> +	sys1clk_1us = ufs_spacemit_get_sys1clk_1us(hba);
> +	if (!sys1clk_1us)
> +		sys1clk_1us = DIV_ROUND_CLOSEST(UFS_AXI_CLK_LOW_FREQ_HZ, 1000000);
> +	ufshcd_writel(hba, sys1clk_1us, UFS_SYS1CLK_1US);
> +	ufshcd_writel(hba, UFS_TX_SYMBO_CLK, UFS_TX_SYMBOL_CLK_NS_US);
> +
> +	dev_dbg(hba->dev, "REG_UFS_SYS1CLK_1US: 0x%x\n",
> +		ufshcd_readl(hba, UFS_SYS1CLK_1US));
> +	dev_dbg(hba->dev, "REG_UFS_TX_SYMBOL_CLK_NS_US: 0x%x\n",
> +		ufshcd_readl(hba, UFS_TX_SYMBOL_CLK_NS_US));
> +
> +	return 0;
> +}
> +
> +static int ufs_spacemit_link_startup_post_change(struct ufs_hba *hba)
> +{
> +	/* Add 0xe8 make UFS2.1 run GEAR3 + 2Lane@409M */
> +	static const struct ufshcd_dme_attr_val setup_attrs[] = {
> +		{ UIC_ARG_MIB_SEL(0xe8, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0x97 },
> +		{ UIC_ARG_MIB_SEL(0xe8, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0xd7 },
> +		{ UIC_ARG_MIB_SEL(0xe8, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0x17 },
> +		{ UIC_ARG_MIB(DL_AFC0REQTIMEOUTVAL), UFS_DL_AFC0REQTIMEOUTVAL_MAX },
> +	};
> +
> +	return ufs_spacemit_dme_set(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
> +}
> +
> +static int ufs_spacemit_link_startup_notify(struct ufs_hba *hba,
> +					    enum ufs_notify_change_status status)
> +{
> +	int err = 0;
> +
> +	switch (status) {
> +	case PRE_CHANGE:
> +		err = ufs_spacemit_link_startup_pre_change(hba);
> +		break;
> +	case POST_CHANGE:
> +		err = ufs_spacemit_link_startup_post_change(hba);
> +		break;
> +	default:
> +		break;
> +	}
> +
> +	return err;
> +}
> +
> +static u32 ufs_spacemit_max_gear(u32 pwr)
> +{
> +	return pwr == SLOW_MODE ? K3_UFS_MAX_PWM_GEAR : K3_UFS_MAX_HS_GEAR;
> +}
> +
> +/*
> + * U-Boot counterpart of the Linux negotiate_pwr_mode() hook: clamp the
> + * capabilities to the K3 host limits. The core falls back to SLOW_MODE with
> + * a PWM gear when HS is not supported.
> + */
> +static int ufs_spacemit_get_max_pwr_mode(struct ufs_hba *hba,
> +					 struct ufs_pwr_mode_info *max_pwr_info)
> +{
> +	struct ufs_pa_layer_attr *info = &max_pwr_info->info;
> +
> +	info->gear_rx = min(info->gear_rx, ufs_spacemit_max_gear(info->pwr_rx));
> +	info->gear_tx = min(info->gear_tx, ufs_spacemit_max_gear(info->pwr_tx));
> +	info->lane_rx = min_t(u32, info->lane_rx, K3_UFS_MAX_LANES);
> +	info->lane_tx = min_t(u32, info->lane_tx, K3_UFS_MAX_LANES);
> +
> +	return 0;
> +}
> +
> +/*
> + * Linux calls this from its apply_dev_quirks() hook, right before the first
> + * power mode change. U-Boot has neither that hook nor device quirks, so it is
> + * called on PRE_CHANGE of the power mode change instead, without the
> + * UFS_DEVICE_QUIRK_HOST_PA_SAVECONFIGTIME and WDC PA_TACTIVATE handling.
> + */
> +static int ufs_spacemit_apply_dev_quirks(struct ufs_hba *hba)
> +{
> +	static const struct ufshcd_dme_attr_val setup_attrs[] = {
> +		/* LCC_DISABLE */
> +		{ UIC_ARG_MIB_SEL(TX_LCC_ENABLE, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0 },
> +		{ UIC_ARG_MIB_SEL(TX_LCC_ENABLE, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(1)), 0 },
> +		/* TX_Min_ActivateTime */
> +		{ UIC_ARG_MIB_SEL(TX_MIN_ACTIVATETIME, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0x0 },
> +		{ UIC_ARG_MIB_SEL(TX_MIN_ACTIVATETIME, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(1)), 0x0 },
> +		{ UIC_ARG_MIB(ANA_HSGEAR_CTRL_ATTR), 0x25 },
> +	};
> +	int err;
> +
> +	err = ufs_spacemit_dme_set(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
> +	if (err)
> +		return err;
> +
> +	return ufs_spacemit_wait_mphy_pll_lock(hba);
> +}
> +
> +static int ufs_spacemit_pwr_change_notify(struct ufs_hba *hba,
> +					  enum ufs_notify_change_status status,
> +					  struct ufs_pa_layer_attr *dev_req_params)
> +{
> +	int ret = 0;
> +
> +	if (!dev_req_params) {
> +		dev_err(hba->dev, "Invalid Parameters\n");
> +		return -EINVAL;
> +	}
> +
> +	switch (status) {
> +	case PRE_CHANGE:
> +		ret = ufs_spacemit_apply_dev_quirks(hba);
> +		break;
> +	case POST_CHANGE:
> +		ret = ufs_spacemit_wait_mphy_pll_lock(hba);
> +		if (ret < 0)
> +			return ret;
> +
> +		dev_dbg(hba->dev, "M-PHY PLL locked after power mode change\n");
> +		/* Set ANA_HSGEAR_CTRL_ATTR back to default value */
> +		ufshcd_dme_set(hba, UIC_ARG_MIB(ANA_HSGEAR_CTRL_ATTR), 0x00);
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return ret;
> +}
> +
> +static void ufs_spacemit_advertise_quirks(struct ufs_hba *hba)
> +{
> +	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8;
> +}
> +
> +static int ufs_spacemit_init(struct ufs_hba *hba)
> +{
> +	struct udevice *dev = hba->dev;
> +	struct ufs_spacemit_host *host = dev_get_priv(dev);
> +	int ret;
> +
> +	host->axi_clk = devm_clk_get(dev, "axi");
> +	if (IS_ERR(host->axi_clk)) {
> +		ret = PTR_ERR(host->axi_clk);
> +		dev_err(dev, "Failed to get axi clock: %d\n", ret);
> +		return ret;
> +	}
> +
> +	host->ref_clk = devm_clk_get(dev, "ref_clk");
> +	if (IS_ERR(host->ref_clk)) {
> +		ret = PTR_ERR(host->ref_clk);
> +		dev_err(dev, "Failed to get ref_clk clock: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = reset_get_by_index(dev, 0, &host->rst);
> +	if (ret) {
> +		dev_err(dev, "Failed to get reset control: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = clk_enable(host->axi_clk);
> +	if (ret) {
> +		dev_err(dev, "Failed to enable axi clock: %d\n", ret);
> +		goto err_free_reset;
> +	}
> +
> +	ret = clk_enable(host->ref_clk);
> +	if (ret) {
> +		dev_err(dev, "Failed to enable ref_clk clock: %d\n", ret);
> +		goto err_disable_axi_clk;
> +	}
> +
> +	ret = reset_deassert(&host->rst);
> +	if (ret) {
> +		dev_err(dev, "Failed to deassert reset: %d\n", ret);
> +		goto err_disable_ref_clk;
> +	}
> +
> +	host->hba = hba;
> +	ufs_spacemit_advertise_quirks(hba);
> +
> +	return 0;
> +
> +err_disable_ref_clk:
> +	clk_disable(host->ref_clk);
> +err_disable_axi_clk:
> +	clk_disable(host->axi_clk);
> +err_free_reset:
> +	reset_free(&host->rst);
> +
> +	return ret;
> +}
> +
> +static void ufs_spacemit_exit(struct ufs_spacemit_host *host)
> +{
> +	reset_assert(&host->rst);
> +	clk_disable(host->ref_clk);
> +	clk_disable(host->axi_clk);
> +	reset_free(&host->rst);
> +}
> +
> +/**
> + * ufs_spacemit_device_reset - Toggle device reset line
> + * @hba: per-adapter instance
> + *
> + * Toggles the reset line to reset the attached UFS device.
> + *
> + * Returns: 0 on success
> + */
> +static int ufs_spacemit_device_reset(struct ufs_hba *hba)
> +{
> +	u32 val;
> +	/* Disable reference clock & asserted ufs device reset */
> +	ufshcd_writel(hba, 0x000, UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
> +	udelay(10);
> +
> +	/* Enable reference clock */
> +	val = MPHY_DEVICE_REFCLK_OE;
> +	ufshcd_writel(hba, val, UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
> +	udelay(10);
> +
> +	/* Deassert ufs device reset */
> +	val |= MPHY_DEVICE_HW_RESET;
> +	ufshcd_writel(hba, val, UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
> +	udelay(10);
> +
> +	return 0;
> +}
> +
> +static struct ufs_hba_ops ufs_hba_spacemit_vops = {
> +	.init = ufs_spacemit_init,
> +	.get_max_pwr_mode = ufs_spacemit_get_max_pwr_mode,
> +	.link_startup_notify = ufs_spacemit_link_startup_notify,
> +	.pwr_change_notify = ufs_spacemit_pwr_change_notify,
> +	.device_reset = ufs_spacemit_device_reset,
> +};
> +
> +static const struct udevice_id ufs_spacemit_of_match[] = {
> +	{ .compatible = "spacemit,k3-ufshc" },
> +	{ /* sentinel */ }
> +};
> +
> +static int ufs_spacemit_probe(struct udevice *dev)
> +{
> +	struct ufs_spacemit_host *host = dev_get_priv(dev);
> +	int ret;
> +
> +	ret = ufshcd_probe(dev, &ufs_hba_spacemit_vops);
> +	if (ret) {
> +		dev_err(dev, "ufshcd_probe() failed: %d\n", ret);
> +		/* host->hba is only set once init acquired its resources */
> +		if (host->hba)
> +			ufs_spacemit_exit(host);
> +	}
> +
> +	return ret;
> +}
> +
> +U_BOOT_DRIVER(ufs_spacemit) = {
> +	.name		= "ufshcd-spacemit",
> +	.id		= UCLASS_UFS,
> +	.of_match	= ufs_spacemit_of_match,
> +	.probe		= ufs_spacemit_probe,
> +	.priv_auto	= sizeof(struct ufs_spacemit_host),
> +};
> diff --git a/drivers/ufs/ufs-spacemit.h b/drivers/ufs/ufs-spacemit.h
> new file mode 100644
> index 00000000000..04ed50a0acc
> --- /dev/null
> +++ b/drivers/ufs/ufs-spacemit.h
> @@ -0,0 +1,64 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * SpacemiT UFS Host Controller driver
> + *
> + * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
> + */
> +
> +#ifndef _UFS_SPACEMIT_H_
> +#define _UFS_SPACEMIT_H_
> +
> +#include <clk.h>
> +#include <linux/bitops.h>
> +#include <reset.h>
> +
> +/* Spacemit K3 UFS host controller vendor specific registers */
> +#define UFS_SYS1CLK_1US			0xC0
> +#define UFS_TX_SYMBOL_CLK_NS_US		0xC4
> +#define UFS_PA_LINK_STARTUP_TIMER	0xD8
> +
> +/* MPHY control registers */
> +#define UFS_PHY_MNG_BASE		0x1B00
> +#define UFS_MPHY_RST_CTRL		0x0
> +#define UFS_MPHY_PU_CTRL		0x4
> +#define UFS_MPHY_BKDR_CTRL		0x8
> +#define UFS_DEVICE_IO_CTRL		0xC
> +
> +/* ATOP base*/
> +#define UFS_ATOP_BASE			0x1C00
> +
> +#define UFS_TX_SYMBO_CLK		0x800
> +#define UFS_MAX_LINKSTARTUP_TIMER	0xFFFFFFFF
> +#define UFS_DL_AFC0REQTIMEOUTVAL_MAX	0xFFFF
> +
> +/* Special analog register */
> +#define ANA_HSGEAR_CTRL_ATTR		0x00C1
> +
> +#define UFS_AXI_CLK_LOW_FREQ_HZ		409600000UL
> +
> +/* PHY register magic values */
> +#define MPHY_PU_ALL			0x87f
> +#define MPHY_PU_WITH_HB8_RESET		0xb7f
> +#define MPHY_DEVICE_REFCLK_OE		BIT(8)
> +#define MPHY_DEVICE_HW_RESET		BIT(0)
> +
> +#define MPHY_PLL_LOCK_BIT		BIT(31)
> +#define MPHY_PLL_LOCK_TIMEOUT_US	10000
> +
> +/* K3 M-PHY limits (ufshcd_init_host_params() defaults in Linux) */
> +#define K3_UFS_MAX_LANES		2
> +#define K3_UFS_MAX_HS_GEAR		UFS_HS_G3
> +#define K3_UFS_MAX_PWM_GEAR		UFS_PWM_G4
> +
> +struct ufs_spacemit_host {
> +	struct ufs_hba *hba;
> +	struct clk *axi_clk;
> +	struct clk *ref_clk;
> +	struct reset_ctl rst;
> +};
> +
> +struct ufshcd_dme_attr_val {
> +	u32 attr_sel;
> +	u32 mib_val;
> +};
> +#endif /* _UFS_SPACEMIT_H_ */
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
