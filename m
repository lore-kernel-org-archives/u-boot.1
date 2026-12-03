Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E025A606A32F
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 08:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=i5yYaVYe;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hKe6Z+yN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE64284BF4;
	Thu,  3 Dec 2026 08:18:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oI3Fy-m5OWRL; Thu,  3 Dec 2026 08:18:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B90BE84B0D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796285904;
	b=rBtZvhGJhWLmfafuz/qb7KJNzSvL/Qw8J95y0vRE9A3+l2N+f6URx2ZAJZ1SgIbAmk0w
	 3B+Cr2ssVBWoLvSxcT+4F1/MOkZgXhbfmvTKoEOxK3g5i8JcYW+9TNqnM/VHcRfYTLXfM
	 bzMMlcBlrPH2YUh9RXgdlc2TDWfB9zdnxmdAcpFBLyFX8qAGk1YmeNAkld2BAhu+cBrAT
	 2ZgiwfzCaeDghn1qUFRfdfZ2VweD4HhMGHZyTO5Fakcz/mDYLwrnBxaL++p8NEw0h9j3d
	 ilRQssom5VNMJuKPuE7PhivVtA6MQWAya6h9e3HkIm2ducnYp7L3B27P9TdgJSunrCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796285904;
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
	bh=TYVIn73VPe/5pv9HfVQelQnF4L8oaUUPD0D2ShctpsQ=;
	b=o4BMVzLUs87M4puZJNZkl/7fG9CrnBmAoW5FRg23jwJe9Mhnw3FnJdKXgdYbnJW8PPGO
	 nEceyUtAfkp7Pfg7vn5QFVWB8xrkXzu4YWXjFiIG9Fn3XfchqWp0jswJG0YNwTxRtZ/0v
	 SWh34zDW+1RL/7b0j3yD4Fe0sB3N0vV+B15UX+CbIxPPetcupkrqEoWRORuQgjyjob/uu
	 vaWp1BahP7YgvXjHPD1s4H612H3NzIFdPEwIHu0GSQEbDzR3cxbgwY9ICPmkJ5mj7YJ7Q
	 nQsw94yiVuAdKuy1NpeGL0eZ6qxeexJg6NpthbxNKdq7y2DGuGCa2W3LqrKeQvPAnJA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796285904;
	bh=TYVIn73VPe/5pv9HfVQelQnF4L8oaUUPD0D2ShctpsQ=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=i5yYaVYeRTkOpyezox8/nNHh952qXJia03MnwLIDqxXjjMInc53UjItDncLE/DFXj
	 2l6GZdJOJ8poBr6XL8WRvTyNF7g0O1Qgk0rFL2u4sJbbc8Y9F7EHfR6iollUWHrvX0
	 08eX+A7QSK8b9+VFAcQLLBHgA22Dycl2/pFFYKVWGRLyxPMd7xZPFvj6xa8y+7WloF
	 H69AAd1xoOJvDI6GXUPgSYxIjpn5ZhuFDRZgfaPp3J6tSqSjzeRIAtEogpgVmRmizn
	 xe2khIfJoeM9jI5FxA3Qnn8QHKopwMwVlsuXgklhFVQE1qYafiYNrUAxWGpVBlKH8Z
	 Qj7i3UbeOboCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B90BE84B0D;
	Thu,  3 Dec 2026 08:18:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EB59539B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:18:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DD33740A8E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:18:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UXTOh2Fv-IJz for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:18:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7FE040A8D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=hKe6Z+yN
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A7FE040A8D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:18:22 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo427174f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 00:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796285900; x=1796890700;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TYVIn73VPe/5pv9HfVQelQnF4L8oaUUPD0D2ShctpsQ=;
 b=hKe6Z+yNF90S/784ylZFi3FbIeFnA8E6xo7prPJz0x+glu/b+WI/Li01n7mapmkeJB
 WlXetSsE6SpaA233mzTRUB3zqdaNKZW2xHsPcBG5akooF2rwcF0xSmm6fyy15a90chmO
 XbJHs53efbKzCMebxN+K27zwm/FVDomW3t4ZEbt2HdaBo+YZ/WS3x9ZFyCMrHYUki7Cb
 POgdtuWDRlECDxg9rMqbWIq0U8eSNZxKEczFePDzC79cKYswFaRh6Tr5NYlxm4IxGYh0
 lO0t0yEJknF11EMB13e2YUvI13W20pB4xZFa1TzERd3RIzv42hMbv3+sMvpNtuLhAX+h
 A/2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796285900; x=1796890700;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TYVIn73VPe/5pv9HfVQelQnF4L8oaUUPD0D2ShctpsQ=;
 b=RomBxFvVbSLShawwI8AUWtT74iSVhpYS8bxmGtqs7JEi/ifXY8u5cW0afoVI3bbs/p
 4fb1OR3Yxp7yaM2BCXWeOcT+PpqTuo0Kvu6eSUH5n2rokIyyi9cy0u/xrNPtm8ULmJ0q
 B8Fn2mI0KccHh6NP2RsWekqRV7PyAz020y181JiY/YSj8+aqUiiweJNJzY7+zcIPHHWE
 IO36N7srEWN4/g4J1457qNLH77fRk+3BbM3DR3lKy2RwphRBC5rwH5RuahzUxMFda2fF
 hBEnQIkcrCelmrFcharjrigmpXcIVJ6gm4+QhzyRMLdEMXzBP6EHff41/1HfE0tULV0S
 AbTw==
X-Forwarded-Encrypted: i=1;
 AL+hErEkcVF6uy2dUBI36Y+z80eFGV4Pd1Sc4lulN02FFgRdqMFq4/Y/cL8ESCn5XPMHfwuJSOObWK8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/iVQ0rH6I6eGVEct1qaaCvTWpjxZOLWlpw6O0TXf2mYVNJYQp8
 D0MKjjKZZQnrvGw7nAtK65QhbeKs4L/R26XPy3sWFDwAv4X7Dg5k/xnBSc2OhhwWwNs=
X-Gm-Gg: AZFdTZeX999qDteqb5TMvU/QfK+HkUFbWsiINyrBtZFdQ4z+nf0pQYuqmSGLgPnjFPE
 Oz95ZNQhyy7Tso/9kq3f/ZcreBtKLcc2REI/wfbboff6ztVyJwkw5t1ViEbHuLe3OGuH/psDAm/
 xsY9GNyOcpeqs98yWTuiLqIKb2OcnlJk1G3EPJ9gwqikNE0i54nQtHAnv8rInR2FmcmH9BuIKoo
 jogTlir6gHRqRlRkQp/KssSkvAnH3OtxxOym56YPbYR0M8t7mjcwNdJ8cPYgklBxLSFQuaCYKDH
 5NQxB1NR9S0TPU4qg755fVJ9G2/n5mxV8wb5WznFG7x45ydGxB3IZCrM5f2UNxTliK0smmv/9h+
 ys96XNgX2GZaciVazTfvyBkOdSsKytKfAJ910X7tgzOVLg/Y7iPDGAGpI/SSYEbf035tTWcCBq8
 QXLxqROAIU6UbckrvX6+rlwFV83b0MUiOXLl4NviHkwKCy23RCeouaPrA5zMqgWJkyfWhZ6+IDP
 k5L48Ir/eI+I63oidoSgjTvAXKztiw4jYDW+/ngZBBj7YQmAyFMqZsnSZKjcMQkoUa8bNxynXXv
 0RZEBaqbmhUtmVgXcPDyv9zVp1Pmqd+rObIG1SBgHtzzEIRawgXRjwrQTEkpx8NrE1rQJqMRDiL
 hkM5FL4XUEkTOx3NKPpHqDWUODUbI
X-Received: by 2002:a05:6000:2012:b0:4ab:1d39:92c3 with SMTP id
 ffacd0b85a97d-4cf4a80e998mr2821591f8f.20.1796285900320; 
 Thu, 03 Dec 2026 00:18:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm76555252f8f.25.2026.12.03.00.18.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:18:19 -0800 (PST)
Message-ID: <31950c89-9ed3-414d-9a14-6edae00d015b@linaro.org>
Date: Thu, 3 Dec 2026 09:18:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 4/5] ufs: core: wire MCQ into probe, operational setup, 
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
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
 <20261202-ufs-mcq-v3-4-b24e163aa980@oss.qualcomm.com>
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
In-Reply-To: <20261202-ufs-mcq-v3-4-b24e163aa980@oss.qualcomm.com>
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

On 12/2/26 14:27, Bhaskar Valaboju wrote:
> Select MCQ at probe time the way Linux does: use it when the
> controller advertises MASK_MCQ_SUPPORT and the vendor
> mcq_config_resource hook can locate the MCQ register banks, with no
> U-Boot-specific devicetree property. The hook is called before memory
> allocation, so a controller whose MCQ register banks cannot be
> located (for example because its devicetree node has no "mcq" reg
> region) keeps using SDB instead of failing link startup.
> 
> When hba->mcq_enabled, route the transfer-request list base
> programming, run-stop enable, memory allocation, command submission,
> and OCS readback through the new ufshcd_mcq_*() calls instead of the
> legacy SDB doorbell path; task management (UTMRL) is unaffected
> either way, since MCQ only replaces the transfer-request path.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
>   drivers/ufs/ufs-uclass.c | 75 +++++++++++++++++++++++++++++++++++++++++++-----
>   1 file changed, 68 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index b922012b740..872a70d1e80 100644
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

We were not writing the TASK_REQ_LIST before for non-MCQ, is it really needed ?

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
> @@ -709,6 +732,9 @@ static int ufshcd_memory_alloc(struct ufs_hba *hba)
>   		return -ENOMEM;
>   	}
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_alloc(hba);
> +
>   	return 0;
>   }
>   
> @@ -915,6 +941,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
>   	u32 intr_status;
>   	u32 enabled_intr_status;
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_send_command(hba);
> +
>   	ufshcd_writel(hba, 1 << task_tag, REG_UTP_TRANSFER_REQ_DOOR_BELL);
>   
>   	/* Make sure doorbell reg is updated before reading interrupt status */
> @@ -964,6 +993,9 @@ static inline int ufshcd_get_tr_ocs(struct ufs_hba *hba)
>   {
>   	struct utp_transfer_req_desc *req_desc = hba->utrdl;
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_get_tr_ocs(hba);
> +
>   	ufshcd_cache_invalidate(req_desc, sizeof(*req_desc));
>   
>   	return le32_to_cpu(req_desc->header.dword_2) & MASK_OCS;
> @@ -2201,6 +2233,33 @@ static int ufs_start(struct ufs_hba *hba)
>   	return 0;
>   }
>   
> +/**
> + * ufshcd_mcq_init - Select MCQ or SDB for transfer requests
> + *
> + * As in Linux, MCQ is used whenever the controller advertises it and
> + * the vendor hook can locate the MCQ register banks (for example from
> + * the devicetree "mcq" reg region); otherwise fall back to SDB.
> + */
> +static void ufshcd_mcq_init(struct ufs_hba *hba)
> +{
> +	int err;
> +
> +	if (!ufshcd_mcq_capable(hba)) {
> +		dev_dbg(hba->dev, "MCQ not supported, using SDB\n");
> +		return;
> +	}
> +
> +	err = ufshcd_vops_mcq_config_resource(hba);
> +	if (err) {
> +		dev_dbg(hba->dev, "MCQ resources unavailable: %d, using SDB\n",
> +			err);
> +		return;
> +	}
> +
> +	hba->mcq_enabled = true;
> +	dev_dbg(hba->dev, "using MCQ\n");
> +}
> +
>   int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
>   {
>   	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
> @@ -2243,6 +2302,8 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
>   	if (hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS)
>   		hba->capabilities &= ~MASK_64_ADDRESSING_SUPPORT;
>   
> +	ufshcd_mcq_init(hba);
> +
>   	/* Get UFS version supported by the controller */
>   	hba->version = ufshcd_get_ufs_version(hba);
>   	if (hba->version != UFSHCI_VERSION_10 &&
> 

