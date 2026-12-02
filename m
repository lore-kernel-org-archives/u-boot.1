Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778D6606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 08:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Apk/LAHA;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjE02AVL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F6C640902;
	Wed,  2 Dec 2026 08:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TaKHnADU6wFw; Wed,  2 Dec 2026 08:08:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6F8A0408F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796198886;
	b=aCKRLjecLH8gjQZACGHPNseKUDryLUnPQ45VRHrjzes/D0LyjwQ04IlCrBL3yIFQwSXu
	 UQXLnBAgUHQeu9g3behou6Yl0FLOPNnPGaPCSQdEcyOvjgndTiz3vfXyRipbl+wMG4/1J
	 arcPAugGqAjmha0cxEicohxKRzWYCYeCa5r7zdTVrQwKXiJ5sZLPYv4E1f+baLsdVczaY
	 EvtsSms9FedWr4Ap8Uyf4xpoj1ECnZACE9Bdjlbw8lO4yCQ5jSZNckEe9mhpstJPmdzrO
	 Ki5xPX21YUFFIrPdHmiC9ensE8rdoHonnKirGzQ6Y2VD1NzvNZVNEff9W2174H3faZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796198886;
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
	bh=VCsroK2ilRct7UAuLXh5AN2SdDLjm2DQItwxgZWKIlQ=;
	b=obfKBqlPSKqJX5sNp5jMiUEfWryJ36inqIUSDpgS6es94iNW33HdMbkIl8YwWHp3T4Vq
	 HoNVgODBslEqWHo3QLiJCIF1pMvLWzFqh2kwaG2DC8vI7oeU54JGp/oUVnuuDjsCtJ2zg
	 ApHhxcwOVapZBYCtme6DD1OdB+/k5Mvw2XIcvalRcaQhNaT3j2rMFG/t6W3KNo5i99AA0
	 tbhuKp0oRe8sU+O63pmatN7jxWHGTClRtXbXkSkBouDkEUGHt4ld4kYpiZ+xW/X6uYRjz
	 i59YAV/PCU3FnNHEy3CbCDIjl1TWzDJLi8hMt1ENdM2u5AfeR3kgH8k47zys7fmoqKw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796198886;
	bh=VCsroK2ilRct7UAuLXh5AN2SdDLjm2DQItwxgZWKIlQ=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Apk/LAHAOIhtc7u24ErCR1Zj0IJ4ckxCkmLOSMg0FIPyV0ri4WRL8VrLls0q5z3jM
	 Bkzbut4/xhVSAuKpoU5o2cw6/isEGBb2RcJFNmyxwXJITC3iuHc2pv8BrckJ4Fm79K
	 qMi2ytVola+8gqm5xD6hapgflyGTvnikkDNTwhl0pG5Px2JFhiHEQDlGVKGoWBXEX+
	 Ovx3mDM0+1tLfWXv4IwIoPQ2N8S59TgBnBXwDcEfNmlXs1upMdw1fIbSPilFciLSnF
	 eEc2k3xBxZIoecR4aM36c5tqxHZMdORmzP09qRrjX4+eyGwXXuOmijlnQA6wZaUWDZ
	 6mL+3pbIIJAaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F8A0408F4;
	Wed,  2 Dec 2026 08:08:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D5AE427
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:08:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4317240179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:08:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id biIQJQg2Bjnf for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 08:08:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C24C94010C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=AjE02AVL
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C24C94010C
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:08:03 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so132783345e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 00:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796198881; x=1796803681;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VCsroK2ilRct7UAuLXh5AN2SdDLjm2DQItwxgZWKIlQ=;
 b=AjE02AVLjaGYUCiWNfCsvP/1sJkMy4bE2KTtwVQDXgJkt0DM2Tcjb39hWXLX4W/g4D
 7mFPJwWX9eUM+3O8Nf8kfe0uI+TCP+rtagT7+ymaECUF1XbOF7mvXDaymknGwouAQXJh
 3q7w1h/WcJA2V4krUt/1Ovy0mVnOVaG0x0dkx4hX7sFouijdQFC0QYYqMVYYY3+Ix6ck
 o6WHA/1wCK7xxwcx1/FpcTwVYeA6zRFHSelRYcmPAOAAMbvsGTTN+O5IwgJBTdx+Xq4L
 MpoZ6/b7bSXte4vzsHQxtotTepMASmX2KyGpZO0c3cjzhquhWb+7eqbjpZ5c1SLShKC3
 x4JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198881; x=1796803681;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VCsroK2ilRct7UAuLXh5AN2SdDLjm2DQItwxgZWKIlQ=;
 b=IRRAmqbS2tiKW2Wk/9u7KONFRlt/FG/De9NgI3hiCWJ/AhRQV4sUMzFM+XG0hM/qoy
 cIGWj5MD8Bgp/GBXHx3mt3fF8dWzZS7G5qZOzGPaoZC3/zJP9Rxo2gTN5odxvu6dk7s8
 vP7z8/zG6lyOcfgUC8wbQUaf8h7NftC4KMSooCQ0Hh7TOW7HCymDhpDa9aw/B3PuOQKj
 3ALKHzREs1sG5pBUsfEMV3Hsmh7zHktefi/eml/yCYS5y6sg7nQTaEhBJBfJ1Q16QOZc
 VFbc95jOBSRbXQ5CY3/Pj3S8WyeQ10mQQAXs6GHyVOPJ/F/cVYqjfSDpEDVUfWgeypLA
 XFmA==
X-Forwarded-Encrypted: i=1;
 AL+hErEDMwFQVEyMJv3hcvAl1jHtWUoUwX+sFNe3nmSgO/hBmxpB8UBuM/zP36Zscmq/iTxTYZ3y5VI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8DGEcrLiA5NCB/q7Z/MLOKUAJq3H0vFmNVVkxylmf5jIIjzTnp
 830ofxA2aFiabSX6YzjN9FjS5iE4SvJwnJxYRUY6osFmXcyIizdf8wtswskB+hYQSTE=
X-Gm-Gg: AZFdTZfma2jz8GmeyBjm26BXQWquuUzxsn9o5ytUaK0fsojqNwM32dguIZOy8R+4ZS5
 2W9jWAK/+pLiqMHALUyZcMUMRYFZt/zVQmqLVy80BQerVwmV+XC7GitAqtv0VsALwHPzn9cg8T5
 SbF7bdn2qjLTppob+AGbW/8wuf4olOERCqLaOVO/ABFMkWyQPx9hRfHtCUgD+UcNc6xwi2064UY
 utXWXprWlZWuMzA93n5k3pcyiKUWYubhi62OxXL1CuWtVTcmHjTJGwIN+EOu8WbsBmVEwWAbT4f
 azFmIb51wzm16igvX6FdO2ziDqRynDt8kpol4t8elrAvGW/vOvzjCKofhN7VMgfVpXnEvmvhNSk
 CzhfEdm8Gi4SS3fA26jhkiZobtuGFkeyIwwbqNoICfcOTRgYKe6kWHx4rcn+LlvwS8c+uVMZSTM
 YOBX34SSiM5tOrPY2O5ON9JLUtzFwZMxqQalH6pfB1vMRqPBh//HVShYFjRtCYKWbRmc6iYbMm6
 5YdusUIbCFQmGCQTFHdo/fPsO7kYSja7iFqSExE1chwJJUoUr6Hfq/F5Lde1TRBjp38OyadY2CX
 7VsfSCnRsSv6Kqbok75n9etO4m559lrBn1omVMw5GuizCdvNtxl2p/swSE6MgzjXQD/J+8usd5f
 mkHzoPlkmQUUyTZjpktdCCyyyJgz7
X-Received: by 2002:a05:600d:82d3:b0:49f:e701:51c8 with SMTP id
 5b1f17b1804b1-4bb8880f0ebmr818801645e9.9.1796198880548; 
 Wed, 02 Dec 2026 00:08:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156?
 ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9846sm1245534835e9.11.2026.12.02.00.07.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:08:00 -0800 (PST)
Message-ID: <630d34a9-e1d0-4d70-ba12-3e247830ae36@linaro.org>
Date: Wed, 2 Dec 2026 09:07:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 4/5] ufs: core: wire MCQ into probe, operational setup, 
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
References: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
 <20261202-ufs-mcq-v2-4-f46da4733bcb@oss.qualcomm.com>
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
In-Reply-To: <20261202-ufs-mcq-v2-4-f46da4733bcb@oss.qualcomm.com>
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
>   drivers/ufs/ufs-uclass.c | 81 +++++++++++++++++++++++++++++++++++++++++++-----
>   1 file changed, 74 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index b922012b740..28b0d830ad4 100644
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

	if (hba->mcq_enabled)
		return ufshcd_mcq_alloc(hba);

	return 0;
}



>   }
>   
> @@ -915,6 +945,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
>   	u32 intr_status;
>   	u32 enabled_intr_status;
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_send_command(hba);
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
> @@ -2201,6 +2237,35 @@ static int ufs_start(struct ufs_hba *hba)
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
> +	hba->mcq_enabled = false;

hba which comes from uclass_priv is suposed to be already set to 0

https://elixir.bootlin.com/u-boot/v2027.01-rc2/source/drivers/core/device.c#L310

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
> @@ -2243,6 +2308,8 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
>   	if (hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS)
>   		hba->capabilities &= ~MASK_64_ADDRESSING_SUPPORT;
>   
> +	ufshcd_mcq_init(hba);
> +
>   	/* Get UFS version supported by the controller */
>   	hba->version = ufshcd_get_ufs_version(hba);
>   	if (hba->version != UFSHCI_VERSION_10 &&
> 

