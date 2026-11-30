Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B04606A32A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lK6bJUYP;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gnxKDSbi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 46F116070A;
	Mon, 30 Nov 2026 16:43:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ss8rN2Q51lI; Mon, 30 Nov 2026 16:43:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D17660715
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796057037;
	b=WuycBzl01T4jjN+d7DZDqYPAeZnc9u2UjG72MNInElC0z6CO2daHp1qsGsqeiDMQzSjc
	 OAEeqbs+nnzfWL9t9Dl08C6ts5kXT5fXijKaWTtSazuA9cuREdIqNDZgIQPN7yntBgbuy
	 ZUa7goUq0OULnCTxB5/om5qPnTTr7yYkgQP9UMevnZtrKpDwlHKMAgfHT5jRRnryIwUOh
	 2eAdZAfSDkwuG1YLLIXa6ddwcVDizUxaMyYAUd9CNXC9RyD7QtUQVlF2/ZRT/7ddbfo8C
	 HL0NJA3JaYOtEetn6ni5RdHu07aOF9FDPc8at46/rbLmmqTBP2DsoOBiaznSJqO0TBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796057037;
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
	bh=hF7t7mW9vDRA6rGCGff/Qiv4UyXKn8/obQiTMgjxW/A=;
	b=Heas2thob73ZP9QNWtyBv4swYMElIJ7D7fIC8a5nCq1Bwie2HuSt2FLe5s9R977U8Q/z
	 mylHIHTjnESqbrcb3HCRUltTNSfDxcSv0puSNhLn+6+NSlObQVq+avqq/pTHGW/TNuYHV
	 z/PO6jDuwW8wJIdYNd5Kn5BLYBFAsPQVJJ4f/2uJdKP57FKMOai09fwklpVnPiH54Ca7F
	 uBQBOVtjn01UIBwyg4uHxDrE0mbZXmbpOCGw/NcMJ2l44B+xR5+OeZ+eRiT92wGBwsplD
	 fZ9N8MAPKoKSrrpCXcSTT13t23jaxI4o6IYFCwkMRG2I+RDiV/Ej+Hq2hSEVXUEav4A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796057037;
	bh=hF7t7mW9vDRA6rGCGff/Qiv4UyXKn8/obQiTMgjxW/A=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=lK6bJUYPPRFapp84rYI4EK+xESmhtG9QGlmZNNBslgCQpVTfg+TOt+RJ60gdnx/8Z
	 NmpSh28swYSp1aPhzM2Ty/J0q4NVGapkgyorFqyc+OLGMjj69h5Lw8xj1R/ItkM/kN
	 zqBe5L1EHidv90LyEWw5jvUy3rYOcDZs4zWBiaW59NTy1o2yxHNvp3YLLXJamPmTHm
	 7TqNMV10cz89VA9CbkGGX8f92rxMN1uYL8Tz0yu2r01yrmjrLrJurPpsm3pR1oOzm7
	 FS6GL7K1vM69atoFSIMcHH0ZmDSNjF2/Q88pRF8HnH6T44Nc8/AtGaen8OOKTdF8/s
	 pkC5RqCfVWO0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D17660715;
	Mon, 30 Nov 2026 16:43:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E2666D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:43:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3FC240281
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:43:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b3DaSIwJl6U1 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:43:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C77324016D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=gnxKDSbi
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C77324016D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:43:54 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so6623404f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796057032; x=1796661832;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hF7t7mW9vDRA6rGCGff/Qiv4UyXKn8/obQiTMgjxW/A=;
 b=gnxKDSbi6cuGselpus8pNXk6IaKgof76j+9wzU3cnw7G8b7i0i1eEnoX4ivEa2LiU8
 /op3espyDLJIYGdazRvdOjROFC6SErNzq2dUQMguMCDnpilsZkZsDSOKyzWjNtYYgwM1
 20KbKRlxCqkq6idSLNT/ySxlY6F37PuiAHtGAGmc2QCMZTKUHnUxExYKsYKeTXWtcZuI
 9n/1R+0SJEWLN+OwGtwvkoh06qbEYe7DERLpXGldXP3SKd9gU9OUxUp5daKc32DETzcJ
 au5x2qQlyoLgLW6rv2ZJZrLMSMnXFfBV4A0qbHMohi+qs0xB+yKyYeHiY7Qwq2u+GJsg
 Kw5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057032; x=1796661832;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hF7t7mW9vDRA6rGCGff/Qiv4UyXKn8/obQiTMgjxW/A=;
 b=2YusG63qdb5gfbfqgek7uNU36L6QW7KCjxuk/1S2q9C16B5xIVDUCuGgACImNnOUlj
 gbhhK4AzQF8s0lOcK1J434P6YiVD6MACDbdhrrh3bMOz2WOjUe79MjyeC00r00Q9oLwn
 fdy5Z8KJWKYAPB8Trk/3vvc13wgOK8RKq3Ux9/fnHPmn+Nr50p/sTX6oKyol7IL2RGuk
 KZTmvRwJXVzhy+kkApy7z3A9hxTbmgQSg9KPDWan+wAaSE0xTYRpoXXF7gtpm9SowLp9
 otPXjm3VaqYY8eKgrhE1e55N/U7sBZCzruFKCyp0Ou6KZx3jaTno5DohJ0FtFXkvviZo
 Ui9A==
X-Forwarded-Encrypted: i=1;
 AL+hErElY04g+AQ7sx5nWsJD97jGSxW6Nf1AzvJmVB82dni52C10j0lqzDE3PvMqvCsB5woTk4EqyUs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9PBnKEZFSXfV3dcJVCQsemjiJ978+Wfin9SdgVBtK3sQyz5gw3
 AZO8kKgY9tHW3E4ArsYdmGrb3CJT6d5obcF7vETCpS5pf0Ou/jc7dCxuVo6nCwdrprk=
X-Gm-Gg: AZFdTZdzDAz12t6b9OaNudAbUygKBz9aaRg62ypDeNo5x1G5kt87DsnkCLPZi2G6ll0
 +7IDR4rbfSQgdqOpuUjcfv0VBjmmdGiZYk9i/G3mAL6qwSwJ/JAwc/CxMs6iUISwtZaQsla2y66
 X9bZvyuVP80H3ELnG3ZwXfP6ew4XmiO7GT3ZpqDQrQ2cVDf6UeXh81NpWa7CjQWjTOihdbaKcMW
 OXryo3EiQ7OkkjPWD9cMDTY59l7JPy81fdSDyAw8frwXBlJ1tpsCL2uk252l4nKzYy71kX0uNTZ
 qpArjyEWD6T0wlySj82+RPKwlqHy07eGX4Gf4osnNtJX002dL5qj+H0zczHbIgqEo2zfkf3OhXX
 QisyjPdx3QoqNyaPYzhSHFA7kZXwZXphP8f4bQz8D1sbJZwgF+hSurCR/ogAPRCuwgdZPtmMbjB
 ew9L2UuXcru000HvoaqiMo0fme0R4yYFYMygpvPEcN6zuL1Y1UirhKsGlXg5yYEsXn98c1mfqrS
 Q6bsOYPR7qkssQwyK7vBp9IR72cX/eal69UYVSJ4rML0qQhBYQ2kDhp27LjO8RMULV5s+Tu+57E
 RG4iDIpKsWcRXgN09lL30rBXHRdKjUiu3wCTUTQxP86hFw+fp/7x8aNCdXaJNmECG+tzMnwOfRt
 s0/es/3s=
X-Received: by 2002:a05:6000:2211:b0:493:72f7:1d5b with SMTP id
 ffacd0b85a97d-4aa5b235116mr73242145f8f.29.1796057032244; 
 Mon, 30 Nov 2026 08:43:52 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:f889:c93:19f8:886d?
 ([2a01:e0a:106d:1080:f889:c93:19f8:886d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c340df4sm74979005f8f.55.2026.11.30.08.43.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:43:51 -0800 (PST)
Message-ID: <e37a9090-615e-49db-b4e1-3d516d337edb@linaro.org>
Date: Mon, 30 Nov 2026 17:43:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 8/9] phy: qcom: Add SM8350 to QMP UFS PHY driver
To: me@fromdisposition.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Biswapriyo Nath <nathbappai@gmail.com>,
 Vitalii Skorkin <nikroks@mainlining.org>,
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-8-414271f59474@fromdisposition.org>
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
In-Reply-To: <20261114-sm8350-support-v1-8-414271f59474@fromdisposition.org>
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

On 11/14/26 03:22, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> The SA8775P configuration is made of the SM8350 init tables and is
> Linux's sm8350_ufsphy_cfg, so reuse it for SM8350, as QCS8300 does.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---
>   drivers/phy/qcom/phy-qcom-qmp-ufs.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/phy/qcom/phy-qcom-qmp-ufs.c b/drivers/phy/qcom/phy-qcom-qmp-ufs.c
> index 35fa38a5b3..5a0c406b0d 100644
> --- a/drivers/phy/qcom/phy-qcom-qmp-ufs.c
> +++ b/drivers/phy/qcom/phy-qcom-qmp-ufs.c
> @@ -1747,6 +1747,7 @@ static const struct udevice_id qmp_ufs_ids[] = {
>   	{ .compatible = "qcom,sm7150-qmp-ufs-phy", .data = (ulong)&sm7150_ufsphy_cfg },
>   	{ .compatible = "qcom,sm8150-qmp-ufs-phy", .data = (ulong)&sm8150_ufsphy_cfg },
>   	{ .compatible = "qcom,sm8250-qmp-ufs-phy", .data = (ulong)&sm8250_ufsphy_cfg },
> +	{ .compatible = "qcom,sm8350-qmp-ufs-phy", .data = (ulong)&sa8775p_ufsphy_cfg },
>   	{ .compatible = "qcom,qcs8300-qmp-ufs-phy", .data = (ulong)&sa8775p_ufsphy_cfg },
>   	{ .compatible = "qcom,sm8550-qmp-ufs-phy", .data = (ulong)&sm8550_ufsphy_cfg },
>   	{ .compatible = "qcom,sm8650-qmp-ufs-phy", .data = (ulong)&sm8650_ufsphy_cfg },
> 

At some point, perhaps rename the sa8775p_ufsphy_cfg as sm8350_ufsphy_cfg as it should be

Neil
