Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532AA606A6BF
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=InZuf3hk;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZoeVYCXI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2981E822D7;
	Fri, 18 Dec 2026 14:05:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7lBAq3sUo_x7; Fri, 18 Dec 2026 14:05:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2F3E7822CB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602728;
	b=Ig9tuteV0Uuc6sLmxmxGXy/FIoRvqmQUHvZ7v+XJ1g4WI+dfiUq5KljAjoJbtHwesPeJ
	 fJi762jXnDOrgcVflc1Zczb415ek/AY2RiRzBiEZa2ZfFOd12WEeZAkQDx+Xw5K0LW29o
	 PDpL7tLBTmrU8ss2myhF57ssoXWDS/EK19lX8xctZMJ5ivaVb3FbxOi7IPUOiLfDkGGHe
	 3tR0wtuxAv39/uWJh6oVP1z2sV1hqXgBCNUSes1DIk2rehhukFMRq68Th6YhV6BaQy5UU
	 3pgzEff7QE0rp1YZqIDcWHyRS0tkME2ezP4AZSu3i5xqVmxEXLDXlsQYEPIeEqeltHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602728;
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
	bh=crZGmQ8JVNYNm4SwAaSGEb6SustrLZWsZnxxodZs0lw=;
	b=iH1kkNME+GaI1rQWLrthzIeWW/EwLBkKItVyhftaYrrrFqULaA7DuaZP1eQ60+nu8C1j
	 Fuc7M5vK8SuUTkcUyf4H+GPgi7SAanqLyW6eO65JL7KZoF+EAR+aGbzs+Q9tbRGAh964r
	 GGMavJDOBB0g0KQ0SFTDBJVD1I9r1RXnw0VmZyVoXyO8YAv/noMEaaGlqlEiW9nktv/mr
	 8zRSQLJePMSjtea16l4rXQbHAkUGkxeWyqwc3BTgQU6X81TH7oFIBRT/jlnVapw7I8bXt
	 +kfrfUVHWsFpt0m1wGsUOrPZD9NjIxB0ywseMwJI+FclkFMqQWt4JmDNpG7gbGBVRNA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797602728;
	bh=crZGmQ8JVNYNm4SwAaSGEb6SustrLZWsZnxxodZs0lw=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=InZuf3hkMLLbU1jbqM3FuiFZhWQ9XUutoaQ8K6zXjLi0Y/6gEjfvZaDY9mykrID8s
	 QWpIC0UJCxn36PU4htl0oniZ2eeKczzOsVyLs8hrE+tbykxKRnNZ0ktg289quZFlXy
	 oWcONoDV+wAYT8MVdoppXgJvOs+iGUdHVZUlkcdzlfy8SSA/Mo/StIVxatNc4SYu/L
	 D/NMIMbACMsFHfogU38Eo/71ba9LlZiBVsU89yAc2yYD6J4S/jAzm12BV5QYc1tJ/W
	 rers1QqYt5tzAP4hysgKyH3BbUM2CWEIy9CHzkvDJhW4nsV33P9N+pMjwEq0VqhhF2
	 DjZsuZ1m0TASw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F3E7822CB;
	Fri, 18 Dec 2026 14:05:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 14047364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:05:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 04DE840662
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:05:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id csgdMb8fWb-D for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:05:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 93F5440128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=ZoeVYCXI
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 93F5440128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:05:24 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so346931066b.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 06:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797602722; x=1798207522;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=crZGmQ8JVNYNm4SwAaSGEb6SustrLZWsZnxxodZs0lw=;
 b=ZoeVYCXIjsBIOZm/TlX5a8hggAUeAKUt/MCZKc7PlGsVVNCQmM1ZTyUX+ZJQylL5uJ
 WB4Gh6niX/nzVHGx/LU7s+SghRMys/VNidRNErw5x9n9BRuOsedC1cp+Gxy54o8cH5yP
 RkcW6/aBzBBWBIuve7OmHDOgGyRW+sFmEBoUb2NY+kRoRHhA0kQQOPOon0kAKMWmg//7
 XtzB0Va9pMy4y9vroiIKyZWCi4XcIzfjSgtMxCtJhqJftKpOf77PywuiDDjgOcJjI9no
 Ml5KmV3Ns9e3s9LsTba2FFEoRnA4GNEw0Wc3ohCIg0zE+5Skqb78EhirrM/pbmTiy/Uv
 eq1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602722; x=1798207522;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=crZGmQ8JVNYNm4SwAaSGEb6SustrLZWsZnxxodZs0lw=;
 b=Rc8mVzDrGMIb6G/CaBiLHPbAL4tkFGjqnDtcNd5E6e44QhaZhCrt4l3+Kh9C1WlOmo
 nmWsGCgPpkxh/gCJXUi/8rEmih2vnxHaCAWXPm4bPbUQn0VH3psAiZ4cbidBs5OWvcct
 acjlXEvbY86gK3vITIxp70uDyQQo4cPpYrPIfhBf8c/vgqnPSkYPoFdFGFiPx61QB/Uj
 A1upVWSHxGVIKsB4VuKnZC3zi9iAOWEN9uX0SrhSyR3y0rXDTNlFTtQLWB37yYrrF9Hd
 cUGz/+8DGiZKFqU3OnfWNiCugmR4JLVu9MOhFt+R38HXb8mcQfQ1BZ4UlQq7lCUQckYj
 zb0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG5/Ck9RLa1hbl0oWlJujsLHfZvQrV0LCHIB0gyzOhyEvOYE++EHmVj8EUFH2Q/aLXwFQrD4GY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEgl1v82Q1kwAppnvMUWGB/XKwFnv+eKEEVUVAIvvDnWl8oRs9Y
 MWkucw4CZ3nTzA7Qz7LRlHU8XZ4OdKZ/fdA8FZ+PZU4qIz6XSwxd2qvOsX8T/NMa0T2Rvqmdcgl
 PWshk
X-Gm-Gg: AZFdTZehtZ8JP/mXR5EvlUNzXl0BnikBzaATGSD7BJHZzWjN33iqM34fDugSIuhfAKu
 6uknkSBQRIB93VrhDMTg/DcWLfZLtKN3and+WbMXV7jlIG8lfiOywuH3JfO/n3jvKkibG5wr0Aj
 pKKwX0a5hZtFbM3az4cjjl0yBtG2Juw1+J+H807AcGdtvsNXLybvB7e2bz62NmPDPDgR3oNGuU7
 ciBXatmpPotO4YhD95PayLK9rtnv+1H2Ei1G0yfk/P/dcOOZgwP96RNcKP4ezG4jMGbDReXnIQs
 P9sTt7WIC7XGEqpoJcOVLexzcNpWfDA4LU5SNmYXXKtIag+1tm9H/pyMDkXST/ZzDiGheiQu0RM
 7kCe/kuLtpkmifMlZkfJ70Rb9t9vfE6MpzV/1Drfd2N7QqfqbOET6OSvXye+XinYPDaiMTW8/PH
 9zUQ58ZUm2awelO9sQrVjNz64x+uTcF9USb4eBbI0PjEnnKUzqOD8RvKUrBVIX66ZOAJm8w5fV1
 LNPQsYqBBhsD4sat2ex4GXaLTa5HHwECc5zKFNNqHm/j6PuOk9j7DRh6b8uDMN8qam/O9Wt5n6E
 O/PPLjNZ7NGUh85WUxBV2PJGfYh2QM1vpLE2X1AXSeZ1ppRkqrjXEteMItRjideeL+ZnfcwlcMk
 6+9iymIwWR1a4S26ccm6tZYB4yvWw5w==
X-Received: by 2002:a05:6000:430b:b0:4b4:510c:519e with SMTP id
 ffacd0b85a97d-4ec1edcb44cmr8696036f8f.27.1797602709186; 
 Fri, 18 Dec 2026 06:05:09 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1?
 ([2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ab0csm21285748f8f.7.2026.12.18.06.05.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 06:05:08 -0800 (PST)
Message-ID: <a1cbd56b-354f-4478-918b-2417890219d0@linaro.org>
Date: Fri, 18 Dec 2026 15:05:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/2] ufs: Descriptor writes and logical unit configuration
To: Joshua Yeong <joshua.yeong@starfivetech.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Cc: "trini@konsulko.com" <trini@konsulko.com>,
 "bhupesh.linux@gmail.com" <bhupesh.linux@gmail.com>,
 "n-francis@ti.com" <n-francis@ti.com>
References: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
 <72da55af-a96e-4add-b44a-45891eed850d@linaro.org>
 <BJXPR01MB0535D7CAD82A364E6E30B376F95C2@BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn>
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
In-Reply-To: <BJXPR01MB0535D7CAD82A364E6E30B376F95C2@BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 12:29, Joshua Yeong wrote:
> Hi Neil
> 
> On Fri, Dec 18, 2026 at 10:01:47AM +0100, neil.armstrong@linaro.org <neil.armstrong@linaro.org> wrote:
>> On 12/17/26 19:52, Joshua Yeong wrote:
>>> Let a board see and change the logical unit layout of its UFS device
>>> from U-Boot:
>>>
>>> - Patch 1 adds descriptor writes, and reads the geometry descriptor at
>>>     probe for the number of logical units and the raw capacity.
>>> - Patch 2 adds listing, creation and removal of logical units, by
>>>     reading and writing configuration descriptor 0.
>>>
>>> Probe now also reads the geometry descriptor, and a device on which
>>> that fails no longer probes.
>>>
>>> Depends on "scsi: ufs: Service cyclic tasks, and two cache fixes",
>>> whose patch 3 makes WRITE DESCRIPTOR work on hosts without coherent
>>> DMA. The ufs subcommands that call these functions are in "ufs: RPMB,
>>> write protection and the ufs subcommands".
>>
>> Why not add the:
>>     ufs list                   show the logical units and RPMB regions
>>     ufs create / remove        configure a logical unit
>> subcommands in this patchset ?
>>
>> Neil
>>
> 
> I split the UFS enhancement into 3 parts. The rpmb listing feature is in the
> 3rd series listed below. Was hoping that smaller patch series can
> ease the review and upstreaming process.

I understood, but it's simpler to add the users of the added functions for
each patchset, so it's incremental and doesn't require all the patchsets
applied to have the functions used, in order to avoid having dead code.

And having the code using the functions makes review easier.

Neil

> 
> https://patchwork.ozlabs.org/project/uboot/list/?series=541078
> https://patchwork.ozlabs.org/project/uboot/list/?series=541079
> https://patchwork.ozlabs.org/project/uboot/list/?series=541081
> 
> 
>>>
>>> Joshua Yeong (2):
>>>     ufs: Add descriptor writes and read the geometry descriptor
>>>     ufs: Add logical unit listing, creation and removal
>>>
>>>    drivers/ufs/ufs-uclass.c | 272 +++++++++++++++++++++++++++++++++++++++
>>>    drivers/ufs/ufs.h        |  70 ++++++++++
>>>    include/ufs.h            |  37 ++++++
>>>    3 files changed, 379 insertions(+)
>>>

