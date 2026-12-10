Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E657A606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sJfo88+f;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OPVNUO1O
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4068605E7;
	Thu, 10 Dec 2026 09:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fv_UkYdh3F2y; Thu, 10 Dec 2026 09:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ECE9360787
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896742;
	b=VX3kERHjOngxBavn2JxKkTREu6LkNg2NMx/fG5PmVJsxFGGpkPJLcZl+5aZT5WGwBVK2
	 wxRs29uYpKb/68HEcotu67GBOcC7t1kSHsZSJwzVm29pqPetqQuHjR2VMyrnrHSWzHBKw
	 uP1SMJNMO8X1Cyu2HF/lhCbpUmWKDwEk1duA8BHLhXtsdHtyzNGJyf6A/RjighxBNxh7+
	 Ql8obac/IxNHIl5my+g1GAI8jqZtxkFiEPcjrFHczYBIkSZKBLF9QfdUC9X868rzdw0F3
	 kXbNFw2FevhBg/gfMn/vvvOhL6t6PyvmL4GkW+tjrT6ig9ZHzlIsOpUeXGfsnWJkQMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896742;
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
	bh=3STrDAXtdrBdg3lg39PCaqKGRgW4iR6viG1dDjCktec=;
	b=EV949R79eW08MGNmzhmfAMFQi43f/Ae4lho1sZgLL4ZTfSerzlyfJIv39MFYQfGg0bo2
	 aVbenHO+u7VU5NJESNjel1woxf2Vr1dMfSFzEf0jR8AldOJsfM1RnXqSzbFXjJVWJyHMg
	 ONiW9uB4Zy3sXA0OOG+jp9l4drsonsweo6Ws8AV5FXTGrbHYjSe0lJzeq5cv5L8LTEMl+
	 skLROmnareTs0BQ5aycSN6O3jv2E3dFn7LZLjMo4CC3p8C5ddqvKz7bXJMhgoIFBHyuTN
	 SYSkaEhhkxPHbfB5R1QCoAYoTOrtmvIYbPMQMA68kWkvtuIYipKhChcOOHOXbuIJTXQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896742;
	bh=3STrDAXtdrBdg3lg39PCaqKGRgW4iR6viG1dDjCktec=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=sJfo88+fM0DB5vTjSvPyIZ6bsjiyD7Qf5H1uwvKayjnrd0DVM5RusgtryQbkEhd/B
	 AxFlLdvJWmEVSZqUp87pUBzB13nEOa5raslpX+5+O7SXVxC/rV3UWlmB6CHwiIFJXM
	 XO8KistkO+/Lr80OzTrY0/LC5LVWzOpn20nTtlztzWkCiVBszhIky5Lze5AcmuU/8c
	 WVT8yNHACMW6dv2fPTh+ETDX02P9+qx/65qWKFrINtxp+xvay87qkhFTH3LmhpLyjv
	 w+LenEOIE1w4PUWhWzzZfbtgX1KAcxBUkuXURB1orRVX7HPNk6TFAjN1vKPGeQ+JLP
	 IOCgYKQRyfnsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECE9360787;
	Thu, 10 Dec 2026 09:59:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 45F1B762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:59:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2B8E0812A1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:59:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ua266BT8w4Zo for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:58:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1AB4381293
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=OPVNUO1O
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1AB4381293
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:58:58 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc1e2f1123so4231315e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796896737; x=1797501537;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3STrDAXtdrBdg3lg39PCaqKGRgW4iR6viG1dDjCktec=;
 b=OPVNUO1OWw1V7AvsSvY+GSX8YZBW+wzQVJ2K1ghYrldnxHvpM1k04gQX4SXE/ZMPuO
 h3OCHsfjp5a0MEfR3dOMBZZ4VGa+iLElnNFvYZASwUO1+u4x8YUVR/fNRKh9bditPf0g
 KFFNH1VFEt+Wg3Kn7OstzUiazf2KA29UuHi8goGAY79t/gUcpK/osF4Uk2Sc5gw90FiY
 01k3XV1kZOZfDS5KLqoDyZgv4yN0yPUn/flrAPRHMYgmKWssWABUMmEhhyLYWptHd1jv
 jKiyYnLdLw4gDULB80RQtYiizM9AfQjU+iiOk/vYktiKXLKV+MWfLQBxEYcG2azQAS9u
 Gr8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896737; x=1797501537;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3STrDAXtdrBdg3lg39PCaqKGRgW4iR6viG1dDjCktec=;
 b=ki1K6iFbHv7Nq1Ur6dRgVnjO4mes7579Kgh0bzE55Mn+1+/uyYYttd0pe4BEnoK63/
 wCRqwYH5LnPrfIPfLJXYKSoI/SK8oH+1BUA6TVt5VH4cnOZo4ich9u/Svv70DZq1ccPr
 TVLIfcF7/Bl0CF/hZbveH+AEvLcS4KN+BtmZyetdY0M37nrdo41xRPlLASGM8Ee9Qrxs
 SZp+kJKMnO4jeaJqws5vSRMD18ss3xeLeeg00kPGxC5jOeczjLYpYqvsys3Ryd63yNQE
 1EdURepMpX9XcgL1YpfgdeV0Yb+GDrU4a4CP0NHI4VM8Au1v7G8NH1ZylNv3Dse1wKze
 IQTA==
X-Forwarded-Encrypted: i=1;
 AL+hErFI927rHXdIrurSoGaVRjvqLTfuheC+vETRkg/hwZzpbOu5fLJURy0FglqJmyK/v0qLemIT+rQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9iNaZ7bw7e3E+roCGfR0iMQ5o4k3A76KRyw/UpTz/OpdSdAYJr
 zAM95MS+I6U/3v4hJ9avdrlvAmYIHIzkTdJ+U623+B3y7ngmk2Fnupkhul5xbTbNdwo=
X-Gm-Gg: AZFdTZfHihyGHfjpak6PPOWOjWdK6aM+UQPw038gvp00d+tz9ufD+DsRMPVrqn7vFS1
 CAl3Rzm52bkAqawaBR609w2XxQ+rofJ+9mxs+aCvWncGw6TVJW/7W5KyIv2HwVCMdAzHvwggQEF
 QKvVxs9nFh304hKwly4dNTvdPtIIq1WF4KSWcAlwsMDW5n5BdrDdblEMocKYTWRa3vsp3ois8z5
 6WbmQc3j4Pb9mVUr8hYQNintUD+64P1yHUV/o7rKIKOS2UP6Z6okog0x6p/ksOvf5469NDXuFGr
 j30fvh9B3m3IQBJEnVhfJyYxGxdNfhe4t7RN/4VqkvPE1jfyf2C0+VLkUbBaOfVqIdAwNKViTIz
 pCa68T7gvnugKLQRLQQCWJnHdHGtuKTKiprvJriuzUztBsQrznciKVj3xwJR8xR/HN+ox0R+w5C
 YqsO2YcGyPWMEHhmOyu9iADDZHuBj8M/mCUQlkyWWw86oktWr98hVjYRIwlRxL9f28aYQLfAFNS
 dyk1MTa5mgyVWp2bpytghX83k+afLhs1eCexFsohrt5Rr0vLyNeeMHTcDwKYuIfTj3gQTOwu8tw
 5iLZF3Q8ji8NtwbLsM2z9knTj/4fWRAB0I79hWoQsbIoMhDDf/dizmTS2f0A69Rn7WqW/6sk7h9
 xcUcScTC9htJt6j2dSlrGHdQWxQuBqg==
X-Received: by 2002:a05:600c:4e56:b0:4bb:ddc1:b729 with SMTP id
 5b1f17b1804b1-4bc0ed1bee1mr96637645e9.16.1796896736705; 
 Thu, 10 Dec 2026 01:58:56 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:c4bc:cea9:87d2:c548?
 ([2a01:e0a:106d:1080:c4bc:cea9:87d2:c548])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e031b150adsm11669165f8f.21.2026.12.10.01.58.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 01:58:56 -0800 (PST)
Message-ID: <9003f1e6-2cdc-4f64-ae56-22c013283ec1@linaro.org>
Date: Thu, 10 Dec 2026 10:58:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/9] pci: spacemit: fixes for the K1 PCIe host driver
To: Dave Klotz <DaveWK225@protonmail.com>, u-boot@lists.u-boot-project.org
Cc: Huan Zhou <pericycle.cc@gmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot-spacemit@groups.io
References: <cover.1790975598.git.DaveWK225@protonmail.com>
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
In-Reply-To: <cover.1790975598.git.DaveWK225@protonmail.com>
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

On 10/2/26 23:30, Dave Klotz wrote:
> Fixes for "pci: spacemit: add DesignWare PCIe host controller driver",
> following the Linux driver and the bring-up order that works on the
> boards I have:
> 
> - power the slot from the root port's vpcie3v3-supply (the vendor
>    k1x,pwr_on property is not in any upstream device tree);
> - keep the PHY interface in reset until LTSSM enable, and soft-reset
>    the controller before bring-up so a warm reset starts clean;
> - check clock, reset and iATU setup errors;
> - report link up from the SMLH/RDLH bits in the link window;
> - leave the link speed alone unless max-link-speed is set, instead of
>    writing Gen1 into LNKCAP and LNKCTL2, so the OS can still train the
>    link at its full speed;
> - drop ASPM L1 from LNKCAP as Linux does for NVMe drives;
> - set the link width from num-lanes;
> - keep the probe successful when the link is down (an empty slot), and
>    answer config cycles behind a down link with all ones.
> 
> Tested on an OrangePi RV2: an NVMe drive on port B is found and
> FreeBSD boots from it by EFI; FreeBSD then retrains the link to x2 at
> 5 GT/s (with the Gen1 cap in place it could not). Port C, empty, reports
> "Link down" and nothing hangs. Under U-Boot this drive still trains x1
> at 2.5 GT/s.
> 
> Two observations about the RV2 device tree, not addressed here:
> pcie1_3_cfg and pcie2_4_cfg mux CLKREQ#, and with CLKREQ# muxed the
> controller gates its DBI clock whenever the endpoint leaves CLKREQ# high,
> so the next DBI access hangs; I run the board with PERST# only in those
> groups. And port B needs num-lanes = <2>, which the tree does not set.
> 
> Dave Klotz (9):
>    pci: spacemit: power the slot from vpcie3v3-supply
>    pci: spacemit: hold the PHY interface in reset until link start
>    pci: spacemit: soft reset the controller before bring-up
>    pci: spacemit: check clock, reset and iATU setup results
>    pci: spacemit: report link up from the link status register
>    pci: spacemit: do not force the link to 2.5 GT/s
>    pci: spacemit: do not advertise ASPM L1
>    pci: spacemit: set the link width from num-lanes
>    pci: spacemit: do not fail the probe when the link is down
> 
>   drivers/pci/pcie_dw_spacemit.c | 231 +++++++++++++++++++++++----------
>   drivers/pci/pcie_dw_spacemit.h |  12 --
>   2 files changed, 162 insertions(+), 81 deletions(-)
> 
> 
> base-commit: a000f2af240eaa996cec92f8d44bad96fdf3f898

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
