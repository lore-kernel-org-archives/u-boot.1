Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C3C606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 17:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G8EVaD2/;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XdUMtnF6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9D2741056;
	Fri, 18 Dec 2026 17:06:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 541ylGGKaVK9; Fri, 18 Dec 2026 17:06:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ACB8140FBE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797613601;
	b=KgIzuClGwo3sJ5NTU75UO3uGnImKEBksz3qPPkRlebV10F5iLlQamkbT/ZWLcyqdKBmG
	 ALW4oYERVSKvOpKUU/UHxIQYC7uJmGo3WpIc2Z2dEGf9G1oYqVZj69VAqc0cgYyG/GmiH
	 46l8nsGTOt2pr/3Ho+145LSqI3kJCve7nP5EyFj/K215okMGzadnTF1yXyzNO9zmBCsGf
	 LPpEfUxSgy3OW+d7hJzos+98mgHNO1KPJiv60D+lRMehM17g41SiZSuVmTeOueoJQrVqM
	 HL1J/6NTGWVHSThWwV3vRRRBTriJMiDUo605/Gq9o7VSMCtiKJJ7u2si5Lb7i194cQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613601;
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
	bh=UpjyH+oFca9NMutHuvb6b5GyX3OjLtCFrXI/Nvdik1s=;
	b=A08yEL4XasJtK3avvVZuvZWXJETZsEUbhNEUTlKRSjDSxs/BoDDMaV+t1XA/Y/oWflEe
	 7wuaml0eq6/t/vAIpZc/XBcUwBwsc7kwEfVsm8J9WQlf3v2DYyoqa48IiPBAG4OonReBR
	 /+VZQAB1ktptdXT9NZJT/C62sTDT+whp2MQ3PtLc/Gq/E13Rgk9/s0UPUxjHwKW8rzE4v
	 LZ0O+11k1fgHQS6yTXR5jh7OHaoY1GhdLOPkXlJBA3hvr3YldH2lMlbfnexN32zawRg8Z
	 iXAkfoT4WzwkZ5RpdYz8Tu9RcCdpzq1LfZC8C+r1yW3bY/ACCyH6h9D8+vPDmfp1w6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797613601;
	bh=UpjyH+oFca9NMutHuvb6b5GyX3OjLtCFrXI/Nvdik1s=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=G8EVaD2/7lDlV3IjYDQjaUgiE0UWtofeDGQAjrG8EaGA8mj+OCWRIElL3uFHPLVPN
	 9t3lZiXFN9m5iE0QX/R3BSPXZLE6ab1xiwkdRQBK6yn1MEK9c+iVTVGfsgcDxmEN3N
	 rvJeCXxLd14TxXqPM9l6E4G9bBTfrhG7WkifbI7cms7z3jNgflUIiJztk2TGCd2N6r
	 2J+WdDVrKV8UtmvC+ssWQtB5jug13aQalN7r7XiezaiTEZyheHXeMiA/68ynKk+GKs
	 oGNul0dOp3+I/zbWkPQILilN3Yi5C4gO5qNxEL5oM9APQBMphLseLRbEKloC1DbkTI
	 PEEfyQdUCScsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACB8140FBE;
	Fri, 18 Dec 2026 17:06:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0306A169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:06:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E81F0820D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:06:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id brOX-48ElaVu for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:06:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D613381F8B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=XdUMtnF6
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D613381F8B
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:06:38 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4ed5ab3b0bfso852335f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797613596; x=1798218396;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UpjyH+oFca9NMutHuvb6b5GyX3OjLtCFrXI/Nvdik1s=;
 b=XdUMtnF6OyC4WlXMPU8yydjck8m8AFhazIGPOjCw0avuM5J+gJORHggI/o4nVDv8/k
 K+uW6py6ht6z6CDG6MrgDCXBTjG4c9GRTU9v/mImBLKVyiASy6u7Q1R7w+eukBFTBp6I
 yLhBxPh7QBrNgYOJNoML55FXlEPkjlxSPgEyoc8By/FpFPhICr7jXhxLFu40eGY+8MqM
 SIkFVwo1jwD7OxeO4WDcBMDQIPCbrjghkUOGIsOx0XWSoss0uS7KKauaPPPgfmWUkw9M
 7ifZDEWeyPZjKSmQdcs2c4q8M8nkooYFzrEAAR7T4wwlAyo97uLomJCPteszDFn51RTG
 5T0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797613596; x=1798218396;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UpjyH+oFca9NMutHuvb6b5GyX3OjLtCFrXI/Nvdik1s=;
 b=vlZ5JLyD/c+1PAbqlJT8dmLRHBDNdXgYF9FySpTBWeQHByV2JmI3WPShTTRjwp4k0K
 TKaofh8RkkmzQlWoJP/E7cWOJhVMhZQYVYSWjNo97jwVI+Vvn6yNccsS9hA4LkLNdtn4
 arfKBffta/V95dMkPy+keGntg5qpHdKkYyuOKSJtsVjiHkr58aKue94/8M/WHmtd2zKo
 vXbyJ2axLYqBtEIWX6DC+IFtuR+6b3cmbsmSUdBRyD/0DWit+uoweFwnU5rs7B1P0L9s
 P/Ab+/Xyw3rQnkv/lU6JehaurBeGXjQ0SH/ePRvgT1NLm0jDysR+0y6fCCDMMjismGWU
 03wA==
X-Forwarded-Encrypted: i=1;
 AL+hErGXU1aqWmeyJD7D1K4yDpvk9mt2A0q4d36oOPer37FtCEDwfM3V8fWd5o6yLCuJyM255cpWECg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEyffct4mg5VJFNeL4RJguOeA+aY0YJFoPgBR6s8J4SajBzocUg
 vX3IS18+etgvPXdcY0ZNP1/4tquErOZqnOl49KL5j82c4MmbsjWh7L4p4nP8hMm/HxY=
X-Gm-Gg: AZFdTZciFT+UsbbmbPxYH454SbP+HiEVXuFPTDtf/05KDfCSNu6gBcWd6b3kZPVFRAk
 N/bdiAVBaRWRcK8yUwFK4hXBC7KLzX0qRgS5msdOtFX8gdmrilg7sPEoApYz71DLWecEDo396Ip
 u5jKOvqvwkiEjT9wwApaJxsPa1bSWs58CsJCfCuB+ntAKurDFkPsSpWU0RL7PkqdMFAgoPS8KDW
 JLHbdBEp5c5xdDM5EQcysGDLO+tbDYZO1ABrw6HY/plM+7cRFf1RTvidM7QcPDfQlU+uPMGh07R
 417Nk7+OFv0pZNRHqo5l1XJt5GLeRWOb2SBnPOAinbE+GHkyUFbD+HSQvzaYjDETNg2VGtIAvMI
 dSAugp0Bn/QwyqdGNVQEhA1gRb4jGYS3j0QseImqJWFFJ2EtjEI83193HctIZ9zXDNGzZZS+g5j
 hFxfDCL5SsTDjSdQCEr+sEHGFPJvNZBEBljNLi87vYt4mCjSurnAKHkn9tVMBWvOhRU1gpeYs0i
 ROmBd9mNsNKpFLTiWaG+/Yn1bIZJHfalyLtASq3BKhdDwwRpLrdqqJPoiXQSIYuVWx1v8Bi1C2H
 sogJu/gPuXZUeVGDC8oRmoaIzQWTfBlfnlq9CL7zKUB36NTjHuiKzM3pLnz6mOarFeLNhrC9G4z
 5XYzOZTPyOZcwBDCbon5aH2IT9XjPGr10I4WxzwR5xw2oBzc+WzI=
X-Received: by 2002:a05:6000:3109:b0:4e4:64f9:46d6 with SMTP id
 ffacd0b85a97d-4ec205e7a68mr10701582f8f.49.1797613596254; 
 Fri, 18 Dec 2026 09:06:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8a46:5d52:3088:a53f?
 ([2a01:e0a:106d:1080:8a46:5d52:3088:a53f])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm21064909f8f.8.2026.12.18.09.06.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 09:06:35 -0800 (PST)
Message-ID: <0173c6f4-7e1d-4b74-94f4-e3ee68395b4a@linaro.org>
Date: Fri, 18 Dec 2026 18:06:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] pci: keep following the ARI chain behind single-child
 bridges
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 George McCollister <george.mccollister@konsulko.com>,
 Bharat Bhushan <bbhushan2@marvell.com>,
 Suneel Garapati <sgarapati@marvell.com>,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
References: <20261218155351.867337-1-maxime.chevallier@bootlin.com>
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
In-Reply-To: <20261218155351.867337-1-maxime.chevallier@bootlin.com>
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

On 12/18/26 16:53, Maxime Chevallier wrote:
> ARI (Alternative Routing-ID Interpretation) lets a PCIe device have up
> to 256 functions instead of 8, by using the 5 bits of the device number
> as extra function bits.
> 
> Commit fbde868ba4aa ("pci: skip unnecessary PCIe scanning") made the
> scan skip every device number above 0 behind a bridge that can only
> have one child. With ARI, functions 8 and above of that single child
> have a non-zero device number, so they are no longer found.
> 
> Instead of skipping these bdf one by one, stop the scan after device 0
> on such a bus, and move the 'end' value forward each time the ARI
> capability points to a next function that lies beyond it.
> 
> This was found on CN10K while implementing the networking driver but
> should also impact Octeon TX and Octeon TX2, however I couldn't test on
> these platforms.
> 
> Fixes: fbde868ba4aa ("pci: skip unnecessary PCIe scanning")
> Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
> Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
> Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
> Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---
>   drivers/pci/pci-uclass.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/pci/pci-uclass.c b/drivers/pci/pci-uclass.c
> index f4ce630118f..af51163d260 100644
> --- a/drivers/pci/pci-uclass.c
> +++ b/drivers/pci/pci-uclass.c
> @@ -956,7 +956,8 @@ int pci_bind_bus_devices(struct udevice *bus)
>   	int ret;
>   
>   	found_multi = false;
> -	end = PCI_BDF(dev_seq(bus), PCI_MAX_PCI_DEVICES - 1,
> +	end = PCI_BDF(dev_seq(bus),
> +		      only_one_child(bus) ? 0 : PCI_MAX_PCI_DEVICES - 1,
>   		      PCI_MAX_PCI_FUNCTIONS - 1);
>   	for (bdf = PCI_BDF(dev_seq(bus), 0, 0); bdf <= end;
>   	     bdf += PCI_BDF(0, 0, 1)) {
> @@ -969,9 +970,6 @@ int pci_bind_bus_devices(struct udevice *bus)
>   		if (PCI_FUNC(bdf) && !found_multi)
>   			continue;
>   
> -		if (only_one_child(bus) && (PCI_DEV(bdf) > 0))
> -			continue;
> -
>   		/* Check only the first access, we don't expect problems */
>   		ret = pci_bus_read_config(bus, bdf, PCI_VENDOR_ID, &vendor,
>   					  PCI_SIZE_16);
> @@ -1049,6 +1047,8 @@ int pci_bind_bus_devices(struct udevice *bus)
>   					bdf = PCI_BDF(PCI_BUS(bdf),
>   						      PCI_DEV(ari_cap),
>   						      PCI_FUNC(ari_cap));
> +					if (bdf > end)
> +						end = bdf;
>   					bdf = bdf - 0x100;
>   				}
>   			}

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
