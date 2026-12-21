Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5753606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=V/XL6RXD;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EAyLVdOX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5912980CB6;
	Mon, 21 Dec 2026 14:44:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ijJ2vycJBp5w; Mon, 21 Dec 2026 14:44:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6617680CA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864282;
	b=XarH1StcJHOBLLHGHzcbYKvD5iszoo56nvEhXgNx/nB+7jIsFpG09TV6SSKdjl59x+rk
	 Rg53xGR2A0qEj/F76sktosfy9qFfS4zveTZl6l+w0IiwDIDvpJ87FHGzUPhzT4XJfZJ2e
	 uJuUjfRBj9y/7x+my/rtaGxp8OXGeRR2Hjjga6/KiRBx11cBKPI0s1qsHadeGoabS3rdZ
	 Lpxu1tBeEOwfZdsYjpIJxnXz6dzEqjJI2cFyz9phchh/zDkF8aPndxCoknenXOTgsbLOi
	 ON8ntb8fY+woGOqJJt5Fu1XtoKwjEmy/dI1CC9mmngZv9bWa4GHYhEVzSnouhzvUxFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:Content-Language:Autocrypt:Organization:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Errors-To;
	bh=533DU8jdoOwrHZD8jqlOImISrIbHdOJvhSCknExmwBY=;
	b=Jh0Xq5h23LrbWTruA7s0cJaI/lQBNGt+w0+Ip9PGSPdMyWQZAGQhbGAuibrJGWOMA+zO
	 4F8Yz1l5u8wfPEyofk27RWADont9lbv6LblIf4F/vuThEiRZDV3ZPkhbOr1/pJwouo/Wk
	 P4Dy1PIVRXv7JRdoRxH9HVg0zUcdTVcyEDMPRjSxctjLHDnh54+uSEUn4iEbsN/7TW7+e
	 gOqI7GXJ/KSBlSOW1ZnZAOk7J6PwBoMqqrmdMkfdyGY7UvxRhIiPg4jFpMHAAlOvsQDoH
	 cxSQ4hiXTVBekcq4YUt6Gbj+dAxeqv+fUk7Hc0qVHZ+ldAUfEUXZpjxppglZpV6pAqg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797864282;
	bh=533DU8jdoOwrHZD8jqlOImISrIbHdOJvhSCknExmwBY=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=V/XL6RXDbHcECsQYA3GmK7TTO9ddCk06PFOBSLA8CC+oDRYWisIFIcFfn9YGH0i07
	 d7VgvieXtMY/F6dvuVoqhnexh05tlHNsTYTOFOnwgDlZZ1Aqz6OuuHtV+QNCAo0f8Q
	 5xWBie0iAlG46tUuzbByVpwKJwtBfEhDSsi5IAh4Oku2qABO08Nfd/F34N8ZsWY1Ja
	 5dYayoOdKnPIOHpL7SMEk2u29iRRqFui8ziX/nHwUMZmkGuSgnjLWQXpqTaLvaodW1
	 N9TYpqdhTog3g+QFhyHR4EU/038RXReGTcoLUgJ/6KBHAs24plJD5bAmuDF1VpMMOJ
	 Mr0w47mL771BQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6617680CA4;
	Mon, 21 Dec 2026 14:44:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C370F3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:44:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 69A0B40565
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:44:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q18Wr2KEFXP5 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 14:44:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 35E0040560
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=EAyLVdOX
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 35E0040560
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:44:38 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so5849605e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 06:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797864277; x=1798469077;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:organization:autocrypt
 :content-language:cc:to:reply-to:subject:from:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=533DU8jdoOwrHZD8jqlOImISrIbHdOJvhSCknExmwBY=;
 b=EAyLVdOXzEtd/vlLH/jTsjnwJf4SceiG8zPNY3cmB0uuCcfm2HYm5pilIJi+mza2Yk
 vH9pqX8e8IsdBTjDxxtWxlpOTg8kmfGjSZTvDRAzjq+Am85iIytftFqeY+j/F0Rfvm3i
 V/SLf401eZWKi6fh4n2I4a/3B5QqlkRYDPgG7QNRZ7m6lk5MQrlOXh696ZikNW2K5jKk
 jxRhhuIxMnnn2tLzei0QdahgSb3/pJHRC6q+fwQbClkLRd2NWYv80QsuilZQEyiXVi+4
 RnPzngMJmr4aYDatzscKX9ckEiv82wpjeyQ2QP6yCLikNDHo8mGBhDtEugnago9qVEPu
 4b6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864277; x=1798469077;
 h=content-transfer-encoding:content-type:organization:autocrypt
 :content-language:cc:to:reply-to:subject:from:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=533DU8jdoOwrHZD8jqlOImISrIbHdOJvhSCknExmwBY=;
 b=fzzKb588VFG2OgpZIQc/5hdCqT6nO0PA1qccIEpLvXHmKOWUBbt1GEnl5WvxffAz7Y
 9PDXQiWl2WNtuKqvXKi7crhWF5O6CVhLh3/cXTz3T7ZCOgVT3Va4RephXogFG3PmJpf/
 7pRdzYEjaL/RnPNDuhR1U7BgpYRRhlVMN16styPwQ3ime1ZfCtZa01j7MAsnjIXHlJGf
 h2KYP3yLr3jEGsHgVJoh3cuvfGedPSa3rhN/p4KWHFC3kWhmBCENc3qyG8BPIJcgAMha
 MoGeGlwTtFU5hS5x9vfQKtysND/+jekDV597H1wzlCCWxMcu2J8VekGls3jY6eRWNw/O
 ZOsw==
X-Gm-Message-State: AB4q+uGCaA+S0//keUm1TYgRtFyjBV8nRd1tPnLSfR7AD5QhYW7+pv9T
 k4JgyaHh2C+1msl3SHpA7t687TW0PQNk9fV1LJbntmG0IN22Us6+Gmthn+r7ktAUn0VFqTflcW3
 OKgO5
X-Gm-Gg: AZFdTZfQF5mcDgQgerbqKkaiYx94DxnpARqFX4LT3ssR4sFp49FpbZ1sRgSzgecBr0v
 zWlnIDDVvFl0GcxUyJ3G6mELYa0w4h8cG/K4+YxWpv9Azo030YAJ+OKh9TLPAlTw/7bHxuNUwv5
 A2q3RSMLmVQWKJ6m7PaoWvedu2q4exMUPfYhVS9XGk2XzQNxVpWpzzse5ekAlIChVQ/tGTCDTZ+
 cdEmaUh60OE5mhuLET2STHSAwvnR7tA7ist37dVCBXCs/GTcHdokW9Bvve2DcEIFK5TMo0+ziuW
 xnkmCDA/l6X/W1uUoEOO+P1p3sJukDyCl+lRsCIos7r+TNQrEDwR9V+JU9jieQTdL5S5c/DyNLe
 dktvGb/6OXwe+AOe2A56gFqdypXAjEQ+yt7zj4MOp1JeOLshPLiCAFtqNL8KUypyI+d7PxoQyQF
 iJMVWecO/nxvIOkNmmwWOB5P8Zwu624oR9N8/rkqYbY6N51dXjIJAGVWoHh9slQD3xB7kCah700
 5FsJT/FQ6wbuXWcH5TunZpAr0ZvCDMG8u7FHSV8Nt5KJQCqUKvAiQ/dEC1jf/tQJ7JZYB2vDEe0
 Wk9PjuLG2XXbR/l3N5o/rRAeYBNXuryz7QymmYVt+tLOdkxIu3s9wJnVUHe0Whd23uSNySM8EC8
 LW/msGL6a3cF8ih48c4IK3dWku+ilXg==
X-Received: by 2002:a05:600c:4e54:b0:4bd:afed:266f with SMTP id
 5b1f17b1804b1-4bdb2546ce7mr121414035e9.15.1797864276720; 
 Mon, 21 Dec 2026 06:44:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5?
 ([2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm177982505e9.11.2026.12.21.06.44.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:44:36 -0800 (PST)
Message-ID: <77816a52-08ed-48a0-958d-a7755f631c1b@linaro.org>
Date: Mon, 21 Dec 2026 15:44:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] Please pull u-boot-pci-next-20261221
To: trini@konsulko.com
Cc: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Here's a set of PCI changed added a new Controller for Nuvoton, new features
for the Qualcomm controller and fixing some corner case issues on PCI implementation.

Thanks,
Neil

The following changes since commit 6851b31c76c8ba6ff148f59bf53ce1642ef95987:

   Merge patch series "Avoid 64-bit divisions that need __udivdi3() or __umoddi3()" (2026-12-15 13:20:55 -0600)

are available in the Git repository at:

   https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-pci.git tags/u-boot-pci-next-20261221

for you to fetch changes up to 4cfa0007cbbb49197a54186fa4efb90f7d7dca57:

   pci: keep following the ARI chain behind single-child bridges (2026-12-18 18:09:18 +0100)

----------------------------------------------------------------
- qcom: support PHY and reset GPIO in Root Port node
- Add PCIe root complex driver for Nuvoton NPCM8xx
- dwc: add inbound ATU window support
- qcom: program PARF DBI/ATU base address registers
- Fixes:
   - NULL deref in pci_bus_read_config
   - qcom: fix BDF-to-SID table never getting programmed
   - rockchip: stop the port before the OS starts
   - keep following the ARI chain behind single-child bridges

----------------------------------------------------------------
Aswin Murugan (1):
       PCI: qcom: support PHY and reset GPIO in Root Port node

Jim Liu (1):
       pci: npcm: Add PCIe root complex driver for Nuvoton NPCM8xx

Marek Vasut (1):
       pci: ep: Constify driver ops

Maxime Chevallier (1):
       pci: keep following the ARI chain behind single-child bridges

Senthilkumar (4):
       pci: dwc: add inbound ATU window support
       pci: pcie_dw_qcom: configure an inbound iATU window
       pci: pcie_dw_qcom: program PARF DBI/ATU base address registers
       pci: pcie_dw_qcom: fix BDF-to-SID table never getting programmed

Torsten Duwe (1):
       pci: fix NULL deref in pci_bus_read_config

Weihong Guan (1):
       pci: pcie_dw_rockchip: stop the port before the OS starts

  drivers/pci/Kconfig                    |   9 +
  drivers/pci/Makefile                   |   1 +
  drivers/pci/pci-uclass.c               |  10 +-
  drivers/pci/pcie-npcm.c                | 523 +++++++++++++++++++++++++++++++++
  drivers/pci/pcie_dw_common.c           |  59 ++++
  drivers/pci/pcie_dw_common.h           |  23 ++
  drivers/pci/pcie_dw_qcom.c             | 139 +++++++--
  drivers/pci/pcie_dw_rockchip.c         |  29 ++
  drivers/pci/pcie_layerscape_ep.c       |   2 +-
  drivers/pci_endpoint/pcie-cadence-ep.c |   2 +-
  drivers/pci_endpoint/sandbox-pci_ep.c  |   2 +-
  11 files changed, 771 insertions(+), 28 deletions(-)
  create mode 100644 drivers/pci/pcie-npcm.c
