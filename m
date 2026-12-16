Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB865606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nasNBbKg;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PRfoBX4Y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 90DF881154;
	Wed, 16 Dec 2026 15:08:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Hk7fPLtEJjK; Wed, 16 Dec 2026 15:08:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D646F81109
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797433700;
	b=iZBiE5c8Oq0a82f6ltR0ce7v6EpTtiB5jJWKaRRuK8RzM3EsyZeZ7LvTuJNRppB1gHV+
	 6/uSYuWKtBcsQZEPPqa0ObnbQUqgj4+O0mgCdIIO0JalHdHtNYZGUd1o6rmB8v4ZzI6Ly
	 lngRYLRsD0AIS1v+sA7bGkqV2up6lTEj4intkL3CMK+WZO5I8wIyhRZ2FSz35rq7FmnZ7
	 m76QOgbo0K/MiyjvZKw8+bG5dJKg0MMJ33okccvuinybmFQp01LHH09uFPoLIXBIexVwj
	 cJva8oZvKRcykyVb8EJN+ZK4lu4UHSjCqpPJ4APfqcsUfiiEqLj0/yIUmgUJCuI/J/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797433700;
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
	bh=3X8OmAPIDokgLtP/gMnefsk5Bb/q8OIYxvnsCFS0RhU=;
	b=OfKHsqU9+CwG/+4cNstS4BbSHipTByNRhMPju4c1gMT3bwdGbmpd6u6N3dgQWZfza/pe
	 8ZOnRM1lXpwhbJoreb1X5ee7c8RaF4r0Z1E0p8rVUxpDIgUU6ZEIU9I0nBIFTh3BeGbri
	 6UaNH/G8/FQpnHA7yqYrjmctihXxpKU0V8m8VH/CEWHyOsoqIYw/ZRYtkxFqpFhRaMNv4
	 kPB/v3fcw1ofda97XUJ1TqivVNi6vNuZ+JjEfd2gxnRpeC977oEY1wgCoaW2M9aFmtwRV
	 nBuDW3c3zJTGTvj/e2P/j6lHZgOultD07d3Rs2DiYTAZIcVUetuBDRI84gz8P0t5DnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797433700;
	bh=3X8OmAPIDokgLtP/gMnefsk5Bb/q8OIYxvnsCFS0RhU=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=nasNBbKg9nDwHKSlZ9z+I5XETnoYiLWPe7p/ZCYbkyUSES64yv0avCzY52Exhjhqs
	 6A9h8lcPCB548WnGy783QcA1pG9HfrJUJtvlvLvCbif74EdYtnyXTzGKdlFIu09U5w
	 +qqbAbqxpNfrP8H35oMs57VklYV0avuC5WwNaqDmKGQFXAQYaUvG+KN6R0eMLUmbDT
	 T2yhsiyIv0WGv3wS8nKXFKOk2w25oqgcnm4/FmjpSrl7nGlukAnU1NafTakHRVBuC6
	 0BFa1EGPsx2OBxybV9C6LFhufTwP5TJ3Ns0ofLtavntbvXQUoqAa4LubCZB92r8rf1
	 TKiU7LEqEdlfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D646F81109;
	Wed, 16 Dec 2026 15:08:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AD4125C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:08:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 00A1360627
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:08:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UCWrJBaHXlOk for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:08:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E559C60601
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=PRfoBX4Y
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E559C60601
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:08:17 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so99166f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797433695; x=1798038495;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3X8OmAPIDokgLtP/gMnefsk5Bb/q8OIYxvnsCFS0RhU=;
 b=PRfoBX4YhdAxr8nNeTl15f0OAW8yI63UqHSrimX2sdry0DMI/9/CT9Ozb6vjbJ3KbR
 0SoHXfr6GQPI+bWmeRzLd+vR0s3Mbdw2SAN5AcQlXb40JMOEacA/Chf7EeDFIBV+cCWE
 Kudx7ZCgXvoJqE8wgtriL1I2/7kBHvmBGzz768jyV1VqB/AdqClY1JeahmBHpobI1Gge
 C5Jcs+bFRhDl6oaeMa9SgPYkt8S2pIoR+IwDj5EUOK8kluF1QPgk2Bs9Sp70Zs8kpV3Y
 bC9lW5qL/ygzwv5CnaQAKqvmKMAXWAoxmF5XhQwkk2gkWnbJfmdimTB4DgjWKLRxNWbd
 mkMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433695; x=1798038495;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3X8OmAPIDokgLtP/gMnefsk5Bb/q8OIYxvnsCFS0RhU=;
 b=irA9gRQdOW6/Ozqn5EG7Ba2vSuIwofLUlfKbJAYQqg+u8qRsmrpijQYeV5KxXdtk6x
 JWOlLy0/ClXh9W09KI6Q8WtxmDZWkXNUFBqrdaezq4lsKtftTQGHk+BUf5RqgWalti0q
 Ol0iee0u8dIwbCd/6s95dmWXTixvjzCbsxEn27RWHmtos12VnbR34Ls5wSNX+E7cEktm
 JIkAzYlVpZQmg6PzTzJuj2K/WirmYEtquT0cAm9lvBt2UMpRWA0rKPHoZWLEEXAE1i9z
 wB3oxbYH5cB+RXmHtkByYOIXmv0+1+XYB1/ow/tYFiImMYtwBup0V7D0zcm1fbP2knI/
 r5Zg==
X-Forwarded-Encrypted: i=1;
 AL+hErHPnJRmtHhiPUv/mPOunSWnEhVCqNXFh3g1Xxx6sGEx56+XLtDR/orzkoHLcnNktG0bxKqTX2k=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF1y9uxcX/kvtVRFQbCtUF0EkVTkq+UlOP2A1HWJEEgU57Ep8sg
 qMOkvqT3JkTmLsww0O5zSzmice4dlv15LdZGW+gH169BEIXRaS00Bq47l1CLjeANARM=
X-Gm-Gg: AZFdTZdsXudM5wvaq1cCg47tOMmlU/ktHPZt9/+5c26ApAhjBN6ZxV3TTnpnXZdV8C1
 hll4X9GTmIyLB3tkAMfln/QgUZqVluLgarng+gpuZTni/OGkVyEzZs1ArCAHyNa/a4VpOjQL/XO
 qUVIoV/R2m5DqCc//ykQ4mHAfwKDshDpEbHM8GOQ4whtP+KmoNBaGcINJAYF0zr8kDlqZSzELjC
 GrfNWaJzVRVgaZSrkw5Tg7Sc6N4+96zgDLBb1EF+yEZwSCkCRIReGpO/y9InCg9OCQDDbGyYTDF
 x66Guu4YPRbuvY4Fsz+1d32oTD8xjEEPtZ4W71AjACfmTl4NfKP5CIKvJ7kfQuye/zSDscF5QsZ
 mZDVGEd6aI2qOXmvsA55HAn3zJpXxL/GFx4uWO2+P0ywsg013ZhuPg9Zqap0JMZt3dM8v0e6uEK
 nMg8L2+PV2rqWdaqZp4aXIciBSawPYjMYVHyL2W6+nxRwFQ8hp0h4pjftmIGh1b6ZYr+Ji3yxDe
 x0UexXwjc+hWLt6ac5DQNL8dpN3znM+kCfrPNbWNnTjoSdig1DdA2soVmU3akgMGWDWI9xmHUpm
 uQsnQKs6Ytly5PYikqWDznGWN+bbQsvxWQOT7to7ZZ+puDGYTRl/HJ8ZMLHTHjPit38lO7KKXVv
 0myCmBsLFhfzLpLj6RewNPiCVW8HRwA==
X-Received: by 2002:a05:6000:25c8:b0:4eb:63fb:c5b9 with SMTP id
 ffacd0b85a97d-4eb81fd2451mr612508f8f.14.1797433695132; 
 Wed, 16 Dec 2026 07:08:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:77a8:e8de:7c85:22dd?
 ([2a01:e0a:106d:1080:77a8:e8de:7c85:22dd])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848b205sm6150156f8f.1.2026.12.16.07.08.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 07:08:14 -0800 (PST)
Message-ID: <624b841d-7b3f-4f0a-9bfd-c2d88a909383@linaro.org>
Date: Wed, 16 Dec 2026 16:08:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/2] Stop the NVMe and its Rockchip PCIe port before the
 OS starts
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Bin Meng <bmeng.cn@gmail.com>, Quentin Schulz <u-boot@0leil.net>,
 Tom Rini <trini@konsulko.com>, Denis Mukhin <dmukhin@ford.com>,
 Oleg Kombarov <ok563595@gmail.com>, u-boot@lists.u-boot-project.org
References: <20261210022826.1439274-1-weihong.guan@gmail.com>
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
In-Reply-To: <20261210022826.1439274-1-weihong.guan@gmail.com>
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

On 12/10/26 03:28, Weihong Guan wrote:
> Once U-Boot has read from an NVMe disk on an RK3588, Linux may not get
> it back: on a YourLand CodeBook (RK3588 laptop; its NVMe a MAXIO
> MAP1202, PCI 1f03:1202), Linux gives up after 128 s with "Device not
> ready; aborting initialisation, CSTS=0x0", and an extlinux boot from the
> disk never finds its root file system.
> 
> Patch 1 gives the PCI NVMe driver a remove, run before the OS, as
> apple_nvme has: the controller shut down, bus mastering off. Patch 2
> does the same for the Rockchip DesignWare PCIe port: #PERST held, clocks
> and PHY off, and the slot's supply off, so the OS starts the device from
> power-on.
> 
> Tested on the CodeBook, v2027.01-rc4 with its board support (not in
> mainline yet), mainline TF-A v2.16.0, U-Boot run from RAM. Each build
> ran "pci enum; nvme scan; nvme read 0x10000000 0 0x800", then booted
> Linux 7.4-rc6 from the eMMC:
> 
>    U-Boot             Linux's NVMe                 ready at  unsafe shutdowns
>    rc4                lost (-ENODEV after 128 s)   -         -
>    + patch 1          lost, the same               -         -
>    + patch 2          found                        1.56 s    +1 each boot
>    + patches 1 and 2  found                        0.69 s    +0
> 
> (unsafe shutdowns: the drive's SMART log.) So patch 2 is the fix, and
> patch 1 makes its power-off a clean shutdown.
> 
> Build-tested: rock5b-rk3588, quartz64-a-rk3566, qemu_arm64.
> 
> Related, both still open: Denis Mukhin's "few fixes for NVMe and block
> devices" (v3, July) exports nvme_shutdown() for a board's
> board_quiesce_devices(); patch 1 does it in the driver for every PCI
> NVMe, which may make that export unnecessary for PCI. Oleg Kombarov's
> "pci: pcie_dw_rockchip: add PCIe reset configuration delay" (August)
> fixes another hang, in U-Boot's own scan, with the same controller on
> an Orange Pi 5.
> 
> Weihong Guan (2):
>    nvme: pci: shut the controller down before the OS starts
>    pci: pcie_dw_rockchip: stop the port before the OS starts
> 
>   drivers/nvme/nvme_pci.c        | 12 ++++++++++++
>   drivers/pci/pcie_dw_rockchip.c | 29 +++++++++++++++++++++++++++++
>   2 files changed, 41 insertions(+)
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
