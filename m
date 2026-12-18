Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB774606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 08:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0WjNpJzI;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xz6cDmed
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE402822B6;
	Fri, 18 Dec 2026 08:49:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o2Rwa1kxasdM; Fri, 18 Dec 2026 08:49:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 16836822CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797583755;
	b=HysfuPmq59/oBkkKfBpVfQnXTaW70ES1fwFk35dp6Dap+JmPEFZayHMQfNUXbdpZJvRz
	 GeEwFtl5JtzYbNPI8bFTv16MxMl27i1xOQ6NrWA+aUHrA8CBLJE/CVMyXYdAqr09MgfXV
	 CBIgX9XS27BMLUTlQ4ZdEw3aR33MKAer7mVnz+aynul4HE7EPujF+RD2bjMVenhjYKx06
	 gT/mN16KT7HkQX0hXiuP3cyurcSpngFlckEM1Mjkiixkzz3wYmGf4Ca6N/8okAzYqnYOy
	 ymcn511Y/VbPCwQBngSGO+yZzBB2d5T/r17Um9YSkclRJl7nScEAryV8firIUehlpHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797583755;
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
	bh=HGXycaiUOLwYFOjDWh8/gyCFQH4hUD4ytIpR7i9XBDw=;
	b=I2rLzrlRxXZ21R1ASuNHS1AGzxAtxilPM5Y2D2pqcXkkhmUg5sIRwN8TLUtC7xZMKADg
	 06aAZR9eZ12oii8oaW0K5jkQw6/qNnNWrbmnLdrcEh2qUypNfXFsyNBd1My6uzStakRzO
	 JfTviMcy6Kji+ZDclqfS+Gf0KzycQ2pcKAOWTFxqP1jt8cTpefXbLjnrSP6/6fHzYO0U9
	 /CqS3zYTCnQzMK0QUKJynA0dhjH974NPKW+uoc3UddXHy3AZPH9CNGsykhkCtp8IhGYEf
	 IUEzUW7RcYrh/nVIUYjqkovtURZNK3Thrz1qyAF9aZDa5jvWxLC+c2dui3N3xM9j9aA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797583755;
	bh=HGXycaiUOLwYFOjDWh8/gyCFQH4hUD4ytIpR7i9XBDw=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=0WjNpJzI8PZ4okewOnNJzUF8NeW22j3N4angAZr78i7s5LwpuqdqfHIKXwaoudg+q
	 0whtcLLKQt5n8Kwm3+taCzEczS9VZ8gNrI9bTysmyn8mdThBfte+icV6Z2D8J38AT8
	 H9gLyWeDQM2l42HDxI9hJT2lVCxzDHWdg5c3a3cS4evVBEMggE3U8mWFazi8FFAaQo
	 PDEqXbLVZbozcItsD42Y8CqC3KIO7x6BorH4LjzGWtcNrlDT1adW+z2RFJjsZGdwVp
	 MZygg5fjZRxieVy9dfzVEFaZkKDpNz/tIe1ApFKuBfxJoLmJas/cnSCBN/Gh8FYeMK
	 OOHqYBtu2teGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16836822CF;
	Fri, 18 Dec 2026 08:49:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE097111
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:49:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C00FE40F47
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:49:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vXdOogNLINiN for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 08:49:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9698540F31
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=xz6cDmed
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9698540F31
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:49:11 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso1354541f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 00:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797583750; x=1798188550;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HGXycaiUOLwYFOjDWh8/gyCFQH4hUD4ytIpR7i9XBDw=;
 b=xz6cDmed8MFHdmXhlaLxY7ZP+d+/qSR1gV92iOMPM8a+5zWB7e9btCffM50psVkanO
 ivT8cR6AZkLIcZiddmUIksyUJhtVWUmX9tETaVIHDah6K5ta3kCS+4JTr1JpuDMvu7az
 A3o921QWmh50b5Ntb1omwuEKW7TTWJ6oYmdiRzXKaXXTZzZdVZLFAx97gCXOGrx6+D18
 E3pQT1DQmfCfk+BCnZqMNS5DyfApAkrhqwqAUqM4+Zfc4bbvEcgYfd76n//qeZd8hhAj
 aGUIRoHlU8R9avQGEndgWmgIL90/AmSDZmMwyuhXGsse2n/MdFiCdYXi0LfFtK1PIU9E
 awEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797583750; x=1798188550;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HGXycaiUOLwYFOjDWh8/gyCFQH4hUD4ytIpR7i9XBDw=;
 b=a4KuALGhm1UdVKLdjT62nAeZdUU/ovOVSU9IX7D3AsZRhX3c0IhzwS32Qmr1HmEi0H
 vhnHtglYDZPBBZnBiCeA7a4dbuIi6WS1s7Y7LnpMgcEfCqVsHvuMfnFEa/U+UhyLSdEx
 I/Om7WgxlIMP5fVMMFiI6zhs9DbGJ6Q8FhN+u8vzIz3WPIPjVVLC79DFcoFVntAWOOQy
 Scf8ZZ39T9/yYXwBDi4O32WxF00id6py/CDefzKdcyaSlKB1pNGcd7fNMjL7vjniYob0
 0jlIQxX2q/15MN1STUwwqh/kBE8uOfT9+OVAolNYljwJ71xvLC0mc3ArL11SQiSPzcPh
 HWEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE9zu/hbmDHnTlVmVRqcyiKWaNQ0KJk/gUVRbiIWDEOb9iuZNOSrKkKbl3XaxXcGsxKNv4cUac=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFx4G0Kggb0ePyDCXJ7MrHF9aofZASHV+AZ2bWtY9IIYHLLVr0c
 tQnezDL0FKAXW+XvhBwTHP2civmHieoop/TNZuAvI0gZvw428zCWMI2iJoaRHJX5k8QtCeff1xi
 TWmAR
X-Gm-Gg: AZFdTZf/ZuMkoG+iuWdRRK70K7CNDB2/K6paj0wBJ5+UFcOZ7KFNM5wV7DDMzbWVaLb
 0YxvC8XnoUT0dCbZSzCKwJyiA8WWgnNg4cTrCekFCaG4eTxks/CX06GDDLKHgjLTcgL3TP6/lt/
 w4oBa4F3Gnw2K0f37d3qB81mBD9sQfYmMXDpWJtId9ybh4RkF9c+eBUV/5W30ETIenSnObdzrqc
 hACDM/4P3okhrV9aivLo6dscZYi3UlgsR/GNuK7uIeeVaxKQOWk0lVOwwIJBkusWdlQeyWxNUCh
 FaA9ZPGI44luHNOrQguNuuWeBjEpHJKz9vuqOMGniu90zVpSR0ZNpOcfEuFJ2WHJhOCaycf1sg5
 DRub9PxYZlrwMp+jcuvl8z09JOYVoM6KTfsNsDSIIKqKzl3RtLGnx0pB/HkMC0lrvy/RFXDRITF
 PgBvpbvUM7V5oUKQnibxFdVHa2gpTOBBVpJmAN6XklFSUylHl9HR9t8pHZtAwp9HTuHmLtGTjgY
 ysmOnkulZGw8zDzc8SLQr7qE5by3mqYlAgnulHCvjssBj6cvB+C+FxMc9IhVlIqzb7nMZB1kelU
 MgtIozeN/J48dGwEj2DEjH365suuUxcW5VwipzUHAcnAbwgLCJ+yO0L3tR0Cgi8CTbLoKqZB7c2
 HrNGAFUjEoo1wyGJfRhwoo+FD1oo28KcNLXnlUw88/oHhx2R4FQc=
X-Received: by 2002:a05:6000:144c:b0:4ec:d913:46cc with SMTP id
 ffacd0b85a97d-4ecd9134909mr4783449f8f.28.1797583749727; 
 Fri, 18 Dec 2026 00:49:09 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a95b:9013:66ee:65dd?
 ([2a01:e0a:106d:1080:a95b:9013:66ee:65dd])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eca70db00bsm7880053f8f.1.2026.12.18.00.49.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 00:49:09 -0800 (PST)
Message-ID: <084ecd7d-853f-41f2-8639-5ed1efe9dfd2@linaro.org>
Date: Fri, 18 Dec 2026 09:49:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH 2/3] ufs: Bounce buffers the controller cannot DMA to
 directly
To: Joshua Yeong <joshua.yeong@starfivetech.com>,
 u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, bhupesh.linux@gmail.com, n-francis@ti.com
References: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
 <20261217185153.973929-3-joshua.yeong@starfivetech.com>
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
In-Reply-To: <20261217185153.973929-3-joshua.yeong@starfivetech.com>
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

On 12/17/26 19:51, Joshua Yeong wrote:
> The controller ignores bits 1:0 of a PRDT data address, so a transfer
> to or from an unaligned buffer silently uses the address rounded down.
> Cache maintenance also works on whole cache lines, so data sharing a
> line with the buffer can be lost.
> 
> ufs_scsi_buffer_aligned() only checked the 32-bit address quirk. Also
> return 0 for a buffer that is not cache-line aligned, so that the block
> layer bounces it. An unaligned transfer larger than the malloc pool now
> fails with -ENOMEM instead of corrupting data.
> 
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> ---
>   drivers/ufs/ufs-uclass.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index 6ef01f8e4aa..fce7a050f47 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -2288,6 +2288,10 @@ static int ufs_scsi_buffer_aligned(struct udevice *scsi_dev, struct bounce_buffe
>   		return 0;
>   	}
>   #endif
> +
> +	if (!IS_ALIGNED((uintptr_t)state->user_buffer, ARCH_DMA_MINALIGN))
> +		return 0;
> +
>   	return 1;
>   }
>   #endif	/* CONFIG_BOUNCE_BUFFER */

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
