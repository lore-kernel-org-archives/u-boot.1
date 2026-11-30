Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425DE606A32F
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 14:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KATcVh+h;
	dkim=pass (2048-bit key, unprotected) header.d=brivo.com header.i=@brivo.com header.a=rsa-sha256 header.s=google header.b=qemnBKUD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBEB84064A;
	Mon, 30 Nov 2026 14:30:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k34zlmSQd7Pb; Mon, 30 Nov 2026 14:30:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 16C884062B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796049013;
	b=S8Dhly91AWF5ffSkiHPqaFEFvN54y/CJKDy6vfBXT6hoB8C5TZHvxuuv2EIFd14FEQN3
	 ep+ol2qcKUcpGJ5Za/5QoJpvNWEyHOVBWquoUYeI6N8oN7uz/gxDhTqQwJz4zDhSXTVDM
	 P2HvUfPLhSdYqQBSmECWdturo3mZDk6le+7GXX48bsP/DGkGKKIENGCD6YCkR4Z7L++3x
	 ifptRMVJfx8dNFWvxYA3gzXD4Ul9TyHQHNOcDMYSaXjwBu8AuBEVS0lfj/MTPXYlBczyv
	 FV2P9ZFLB93hPwV5j/kR9Y+/eLI4UwiYlbzQpvltOPuqELW+2C9wGtKTIpNYgW7i1DQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796049013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Q2TFzrItI7s5IIHJ/7vfopUuUZ3H8JHZyr/BiudmxNA=;
	b=DUw2MhYj/2uOseAAft1mwRxXcJFNGRoSHoPbeYLs/DLbXZmA/OrK4yLxeNW99c49xAHG
	 SJSWlt5L+kJIghtWgpOYMAyyUPWVADTwmYYx88clVS/LE06bqKLMihBBuw2Sd5l9+Jfnx
	 pu3eRrdYAgbUjtehX6Pu7LuFgAHhTdBP+g8O/fbcvSwdyzc48jUy1F7HnNbuXmrpLa/hp
	 NBihXxUQ9PH2U1LkwKe/b9dXezfZ0he8n73KJHHkg8bU58hMRtwVb2Q1KBifpXBsA8Arq
	 w865NRfTLk4Kdos1HUyQRvL8ZIlvE2h2fwQDQL4ulFot/q2OmLtQQbB59JHzKzcN1MQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796049013;
	bh=Q2TFzrItI7s5IIHJ/7vfopUuUZ3H8JHZyr/BiudmxNA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KATcVh+hEq3UefAOM+HKEHJ2Eiw/d/kO2dbg/nlxjeDjzdrX5KUgikU1Wb/+/VrhZ
	 wnB4oMGKRXXD5GdOKCVi8Umzo6E2GdFw+C/JNW7ZwC65rolQS2YgUDeBPCF/vbYXfF
	 9UixFMizXjHt7RVUm328rLvedmQZRrOUEA13Bs5/nvALXdzmRzXFS/WJSIy2b3kpLe
	 qlUzabVocGgCkxoCpNaVACFGoLg7Bv3jwVBosGfgS93GrntObQDn1/5rcs7orvhlAd
	 qTCgRqyMYYhUbdRRxYtrZqn49zgU8VcmqVSKk4XPb6GIHDnOWdpWxtI29DIDRB6ezu
	 2P4rb53eIAykw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16C884062B;
	Mon, 30 Nov 2026 14:30:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 83083325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:30:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6D2FB80DA6
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IB9KHsUbAEv4 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 14:30:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1615880BE2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72f; helo=mail-qk1-x72f.google.com;
 envelope-from=sanderson@brivo.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=brivo.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=brivo.com header.i=@brivo.com header.a=rsa-sha256
 header.s=google header.b=qemnBKUD
Received: from mail-qk1-x72f.google.com (mail-qk1-x72f.google.com
 [IPv6:2607:f8b0:4864:20::72f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1615880BE2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:30:09 +0000 (UTC)
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-94961d90b79so1057214785a.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=brivo.com; s=google; t=1796049008; x=1796653808;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Q2TFzrItI7s5IIHJ/7vfopUuUZ3H8JHZyr/BiudmxNA=;
 b=qemnBKUDKOqoXLjsUosrljdG9v0RcKG+Lx0Q3UHdR9bfbjAPKcaXAT07P3n6Fw4Ra9
 Eov7tfZ+NQJ+0oNLqRXPvwjsKhiHLoqoSWUlHVUC2NnyojXaGiX3fLtbGc/u5MC6p+92
 wmqzsAa9DYKk/Pdf4JBMqvnsP/7CABzsoiR8ktc0FV+MPLXEgacj0Yu0sGgq8WMdUmp8
 nf2Wv4tUTbzTkuI/dRW+K6I1tx8wWMxGH3cet0Fx71/Dxp6yAKdgT4caaAS56EAOyDmV
 jzgyvGMTSOgTS+IpWpKJK3+xwSWDOoKIGP6ecGTnMM4DsRkcn9H3e3Fmw5GdgwbrMB5V
 62IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049008; x=1796653808;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q2TFzrItI7s5IIHJ/7vfopUuUZ3H8JHZyr/BiudmxNA=;
 b=VPuHR7eUE+cTfEqdRYYD1NQbKB96xpelkIjFxvrP/+hsPlRK1hwbeH61TojhSQOdGl
 bP5TqE3XTbuv7hDnV03uw0GZ/9eCtBTJxpqk5PY0ZKjaTNY1nE3e5n4d9lJuaFgLluWZ
 KYMty8rE1MByqNBzTLcIc1gNVveZZ5yNbKoAScRtI/7HnxRThBoYdF+qwvESdINLq1vE
 KsQERu6CRmXZqX9lY/rLST0ezKFzRlRigpoWEQw+z8HkGjjaSBNPALQj38frCvxBVWn3
 kTbRg+maU9TMkdA+oFoNdSXAmKeC4DANsjhJZ4pLilCYrlbz0kCf9VKg01y1avjzeWfi
 dWjg==
X-Forwarded-Encrypted: i=1;
 AL+hErHISP3/TdOLx0PfbGhY82DDodNt3gFHNJYwHxs/bKI3wVnO0rGR5BQkx4MpZ+QjElInGY/M5v8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+Vdmrqkj0RSbRLxQ41M9WCOtVOF7RnAyjUBJ2gkpEvUWPB4TMS
 MP2IfSbuC4b4lVQK46pQePUq+IVLWSkMUSNOAm7DJPDerOQ19SSYSncCxODnV50vXPqjIz69Shm
 DSj+Sc5gs6tqZ7g9VVAE34vNukv9jMX6ZmUC4CsM3R7bAR85V9jG1zGHgyfV2ldW3BmrPWFg1xU
 V7P6I=
X-Gm-Gg: AZFdTZf9ng9l17BOOug9V8cs0z4E1tlkG5iqTxaBHKuFEHzSboynZZY6KrT0H3QFwQN
 AWiFe8Ixzgwre93So5aXveu2d387l67zIk6ah0RpHwMst87yLMQ2HNaNbwANLOuAhYmlfvLDJ6e
 iZWJYits1bPG+5Ij7eWosQt/kWPpfXvp+4aWE53fsN3KZeo92GFfOMDIw8EK8mS7Cv1Z5Nm+mLb
 HsR6m+F0igMfUKzkxjM1ms5qbM5oQlMJiDKxcOj/h+d28Jr2SkzweqZ1L6Sk5cvVfYeqITnb+p1
 4BaV0xnPGJw/hQAF3bT7vu6erQNKkc01PoNCk9XXPS4dWSgioW6ZZJWbx1VuIcaXGHpQNDux9zS
 asLUxG7GqyyrSHlEKgTrtTEtWEvBBlKEnGbyz1rDEDj99KCr+dRHNAEfHcdaBHdA8pEokTqByqN
 HROWn1OQroq5dDRNB4TFCFF6wdaMWm3/92ipdldk5YKK7aohicP88HLkt32/eSp7nDt9Qhe2mlN
 WqTLaVKzNyTf6IFrbMvuJjDRbXU9p+qyh3PWUTQo2UEMH+jQjwzlKaEUHG0XrPM/5Q97LBAEVLq
 vIh1//5lXVVIewqfOo7QeIuV6JZlzfWRvCOmFc2uOSQDgrmJkRLEWxqT
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id
 af79cd13be357-949ba99424amr5959340985a.32.1796049008008; 
 Mon, 30 Nov 2026 06:30:08 -0800 (PST)
Received: from [10.200.233.210] ([71.163.254.246])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-949bb40ea12sm2574407585a.35.2026.11.30.06.30.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 06:30:07 -0800 (PST)
Message-ID: <f23ac140-b25e-46c7-a201-5c72103751e0@brivo.com>
Date: Mon, 30 Nov 2026 09:30:02 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm: dts: meson-g12b-odroid-n2-u-boot: limit the eMMC to
 40 MHz
To: iav@iav.lv, Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot-amlogic@groups.io, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Nick Xie <nick@khadas.com>
References: <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv>
Content-Language: en-US
From: Sean Anderson <sanderson@brivo.com>
In-Reply-To: <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/26 6:29 PM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> Since commit f7e3eaebd300 ("mmc: meson: Parse devicetree properties")
> the max-frequency of 200 MHz from the Linux DT replaces the 40 MHz
> limit of the driver, and U-Boot runs the ODROID-N2 eMMC in High Speed
> mode at 52 MHz, 50 MHz after the clock divider. The meson_gx_mmc
> driver has no tuning and uses a fixed clock phase, and the defconfig
> has no HS200.
> 
> On an ODROID-N2+ with a Kingston 128 GB eMMC (Y29128) the EXT_CSD
> read-back after the bus width switch then fails with CRC errors on
> DAT0-2 and DAT5 in 8-bit mode and on DAT0-2 in 4-bit mode. U-Boot falls
> back to 1-bit, where multi-block reads fail too. At 40 MHz the same
> board runs 8-bit and a 256 MiB read matches the crc32 from Linux. The
> same module in an ODROID-N2 ran 15 of 15 starts at 40 MHz and had one
> failed session in about 120 starts at 50 MHz.
> 
> Limit the eMMC to 40 MHz again, the limit from commit 8fa0db145f6b
> ("mmc: meson_gx_mmc: reduce maximum frequency"), which is also what
> the Hardkernel U-Boot for the board uses without HS200; the ODROID-N2
> and N2+ share this DT. The limit goes into the board DT rather than
> the driver, since the DT describes the hardware.
> 
> Fixes: f7e3eaebd300 ("mmc: meson: Parse devicetree properties")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested by starting the builds with load + go from U-Boot v2026.07.
> ---
>   arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
> index a92f9e9ff13..d6cb2f3c245 100644
> --- a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
> +++ b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
> @@ -11,3 +11,7 @@
>   	status = "okay";
>   	vref-supply = <&vddao_1v8>;
>   };
> +
> +&sd_emmc_c {
> +	max-frequency = <40000000>;
> +};
> 
> ---
> base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
> change-id: 20261128-n2-emmc-40mhz-3e8fc711c743
> 
> Best regards,

Reviewed-by: Sean Anderson <sanderson@brivo.com>
