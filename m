Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409F2606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gXC9OnHF;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WnEJC1N7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02DD180CCA;
	Mon, 21 Dec 2026 14:40:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BGlMnU8SdNyQ; Mon, 21 Dec 2026 14:40:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C359C80C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864050;
	b=cvKtuBsofm3JVHdn2WpdoJgq2NfT8cyYUEwBUmWSdE3K0axUTtPAFE4vPsRgCmyuYW1e
	 Cq/Fk8YTM0BKRHBXe3v8YFwPqDJG7llmbvC3KY1lDGwtwellXd2ZblcdRajKpGrgSUAKF
	 57X4RhTMYEXnvVQKRzEntXeta5L60IcsA8X0ZuPxqZi64fqzHmOrTAMA3B9B9upoBfbX4
	 CwgUhSMGXTDivlflbGOqtatJ7JhjL4EP9MX8jizumSrdA29+uZddQ+AYrzDu25K/ZIs2l
	 LO6pzvU/OjsSLaXOGw8O7CQMlHtFvsuGOGwbxeBp4pYhyurriWbZnuif7+mqxfJVtiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:Autocrypt:
	 Organization:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=fTwDtAlthumdP3+4loGrUrHo8V+y9OTjO4yKilPCy5A=;
	b=XlcRe9Kt7CcGqjobkVnYG9ITHCjNiub54oEboYNEWAUJgB/aX7UB2pdspUdlB01PyLU4
	 F0veeE9fbI1v4/xKPsBxxMRefAlrnMjQpfA6/cBq0fpU4Uk+IldBvzyBxIyZIcrltMZfn
	 bDAuL4iFv8Q88xBf58+60v70I+DhBOW/jcEdxSoHk6DCZ0iGzAwal7lqUPgS9tOLF1XrP
	 TwvtWc36AOKn+jzxnJIGPdC6FiMAxpIzOwZH6Ue/TNPpKBD9O4kTRsgRPDw8zpcrDdUT/
	 TbFNGpMM6C19n1ZK7eCq0GxkxV1+wXHNuNeu/rt0cTQYhT/P117WY1vSMNKHbmO2RQw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797864050;
	bh=fTwDtAlthumdP3+4loGrUrHo8V+y9OTjO4yKilPCy5A=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=gXC9OnHFBBH0VXxiPbq9HdAcp+jS8NJQ6iEgmndRjgulg30oPHWqYuPLdxTLSPkXJ
	 7x+0HFIhouSYA9zFo2F+6xhImcjcGVIDccMm4h9KZsjR0+QfXkSud2ZIW7SvRP36jx
	 /tYVGET3iYoEdkV7RM/8/TxC4MjyYmaFc34jQ38hiSbe8Ju5yDsG0bk4qGHJPiR5Yc
	 3pl4WVMsWAeoZRbJ9PBxK8WoA1JObNE++UU9ahkyp+umoIF8cp5buYXd3lMhnLJurv
	 9IFACYaIaiGPHOgT1ijmfm5Y3WtshM39JtTQoGVaq0zqo+ECnV5oRA4kgTWHJymRJq
	 5ISvPaNsT3xcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C359C80C77;
	Mon, 21 Dec 2026 14:40:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BDA9C25C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:40:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A528A4016A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:40:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4cG-ZBN1-eWw for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 14:40:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6924640173
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=WnEJC1N7
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6924640173
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:40:47 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ec69f21c42so3068719f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 06:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797864046; x=1798468846;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:organization:autocrypt
 :content-language:cc:to:reply-to:subject:from:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fTwDtAlthumdP3+4loGrUrHo8V+y9OTjO4yKilPCy5A=;
 b=WnEJC1N75Lu/Phl/gR1X/l4D6LRgNqnfj0eZBEsKieklyPvXJIQT3FUYU2Bx3Wx2Ry
 piWA4z6gRe3HNnLgRayWZtADHhciPxy/dDCo9FlhrpuTFD0S9U8mO3T3mOCXlO5Ksddk
 Y1/4zcB9tAp7EEt03apIA7BSP1GZYVNulLxGyPrrt8Gvuflf6XbFX5VS2mZjETgXVBq8
 E4kWr3enJoox1pL28SJd85XkJYcp8ApPj7hwZYEy5PPQ4kdRXqlXFukb6UmPzJ+sq4Qe
 SQnShWxX/RVOm+7rOX4pV4nn9E5nsdqrjPfDlXNRSXMJ/a7/iRrCBHBzZudzPUHiWHcm
 3kiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864046; x=1798468846;
 h=content-transfer-encoding:content-type:organization:autocrypt
 :content-language:cc:to:reply-to:subject:from:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fTwDtAlthumdP3+4loGrUrHo8V+y9OTjO4yKilPCy5A=;
 b=KX5WZW8cYuNzi/I9839HV2kP/FAdFUubAXe4QTBTFFaWNZ3FXhvQ0jBEjV9d1NmEf3
 +CzI+YoA8zghVv0D8zmy+a0bD33F2Z8hXXx/2N0Jv70BFJn0kx8GuthqQu+GQCZywemp
 PjaQwiCzvpceVv/6wQNCBPW9q857Bclb9IK25mJ7m3ryLdUdVIkOorPnm4bRQvKnXvr+
 tX+HQtA9GZZ0BqczhcVtvxIrGiPuqGDcI/dso+R7+5a0F/UqZgtrSaN/wiwrRyeynB5u
 G9sxm1twHwZi12doDPKd1VhrQTQxe/WLAZmctFhZ4XU/YH8PhFEemPZDRXHqUZubvVPL
 SR0g==
X-Forwarded-Encrypted: i=1;
 AL+hErG4vXy91nE0iIfuyRPmUSZ/Qtu6g6jdGHk2GJNpjoI3OqKNJUSsVJE+K6EWibgAZKrAeR4RF94=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGJQj6F2ODMv0hOoAZC3/5oGkZUnrsvH3+vhZJxVtNQGMWyaWFi
 idvKHcLJGEOg7Hnybx2YrC5GsiUhEOYaYPdqIRzHGwCViZE470CR77llSdTygc7k0rE=
X-Gm-Gg: AZFdTZcM3fXWFNifu/AVR3qojkCs7fbrDWRLS2vS824erVp0sg1PYwmhZBBM3+PNZJi
 AbrZJ0BGijm6PgMfBQKaakBKB6FTn+FY3iojqj//LEDC4sM0ckmIhrHYAUzd/NXCGDV+cB3Yfzh
 0rglDle7BbtSNFBgz4I6tCRGxzPboD8rdVANPjRcUeqHO463hj0ZFI1Df8q83qDjfwhRYX/h29u
 iT5ye1P5lUmgv2OrzUlJw0PsxospJBksrxMQts62Y9uvUnTMLp6JqdzrmaziwnSgYZVj8K5ZFEd
 RG671os5vseQjhp6bnfal7mtU7mn72C1zStSNFfandYU2zFHqgKrKHExhJ7vZBURyMMgLl2fhQ8
 bvriJ0kzpeX/2qk1Lcap4OqLq5S2tBFTETWwB4mLrI0YqKst0Svm4/pA6Cs1sgEMHe9xn1ncWAA
 D5AwsT7mK6xWSHvLI4ZGmmg8aydV8X12gtQqTbaDGz7I0ob02VJOg1OwgTXrifPlUDvpManTFF4
 mpzPzNkVqPXuCil1+UO/eG6KOGoy3fBuZ9YTiQiVO0kJiQDgkOvGf9AePYiuUXuRLkez+tqWlOT
 SvdbBevPWphNERIdcc/MJ8w+IW/tYua4gC7m/wiVAmS7ww2KmFe4LC6c99Eb7E/sgvbouT8YDm3
 n9nagOcovmVbYtcRWhEIP5ukAZ7aXng==
X-Received: by 2002:a05:6000:29d1:b0:4ef:e4e8:324f with SMTP id
 ffacd0b85a97d-4efe4e836fcmr3054528f8f.22.1797864046037; 
 Mon, 21 Dec 2026 06:40:46 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5?
 ([2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm18879183f8f.26.2026.12.21.06.40.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:40:45 -0800 (PST)
Message-ID: <50b8a6b4-a488-451a-bc04-90f6e45ae8b9@linaro.org>
Date: Mon, 21 Dec 2026 15:40:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] Please pull u-boot-amlogic-next-20261221
To: trini@konsulko.com
Cc: u-boot-amlogic@groups.io, u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Here's a set of Amlogic changes which are fixes and enhancements of
the Odroid C2/N2/C4 & HC4 boards support.

Thanks,
Neil

The following changes since commit 6851b31c76c8ba6ff148f59bf53ce1642ef95987:

   Merge patch series "Avoid 64-bit divisions that need __udivdi3() or __umoddi3()" (2026-12-15 13:20:55 -0600)

are available in the Git repository at:

   https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic.git tags/u-boot-amlogic-next-20261221

for you to fetch changes up to 74a9c57368ea6a2f02bf9860960ab2f217a3d986:

   arm: dts: meson-sm1-odroid-hc4: power-cycle the SD card at init (2026-12-16 16:28:10 +0100)

----------------------------------------------------------------
G12A:
- send SCPI user data to the SCP firmware
- odroid-n2:
   - tell BL301 whether to wake on LAN
   - enable the SPI NOR flash
Odroid-C2/HC4:
- enable Wake-on-LAN from suspend
- power-cycle the SD card at init

----------------------------------------------------------------
Igor Velkov (5):
       arm: meson: g12a: send SCPI user data to the SCP firmware
       board: amlogic: odroid-n2: tell BL301 whether to wake on LAN
       configs: odroid-c4, odroid-hc4: enable Wake-on-LAN from suspend
       configs: odroid-n2: enable the SPI NOR flash
       arm: dts: meson-sm1-odroid-hc4: power-cycle the SD card at init

  arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi |  9 +++++
  arch/arm/dts/meson-sm1-odroid-hc4-u-boot.dtsi | 10 +++++
  arch/arm/include/asm/arch-meson/scpi.h        | 17 +++++++++
  arch/arm/mach-meson/Kconfig                   |  9 +++++
  arch/arm/mach-meson/Makefile                  |  1 +
  arch/arm/mach-meson/scpi-g12a.c               | 55 +++++++++++++++++++++++++++
  board/amlogic/odroid-n2/odroid-n2.c           | 31 +++++++++++++++
  configs/odroid-c4_defconfig                   |  1 +
  configs/odroid-hc4_defconfig                  |  1 +
  configs/odroid-n2_defconfig                   |  9 +++++
  doc/board/amlogic/odroid-c4.rst               |  9 +++++
  doc/board/amlogic/odroid-hc4.rst              |  9 +++++
  doc/board/amlogic/odroid-n2.rst               | 21 ++++++++++
  13 files changed, 182 insertions(+)
  create mode 100644 arch/arm/include/asm/arch-meson/scpi.h
  create mode 100644 arch/arm/mach-meson/scpi-g12a.c
