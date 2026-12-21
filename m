Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEEF606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PvRxS4Kh;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RdntD+VL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 453E5405A6;
	Mon, 21 Dec 2026 14:42:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FAzJ_XA6c-m5; Mon, 21 Dec 2026 14:42:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C740405AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864163;
	b=Uv1yf8/sjFLnXGHS4b2LtL+5RnTvqPa1DLssatoPYy0UAuuUfNcn6JB1ejVrR/wi6KLX
	 2+VTUcQZ1RZPBYUs1oqWv6DYMnSFY9rtcYf0fMtgH556UA0QJ0EShWh2T+nWsrYAxL2JX
	 5FzB1Wi1/SXInGWojDZLk0l+M6VGl/MwLeKLo/JeauIGhj2E++fabLzCk9fwA9amaX+39
	 NNwvUOpcPFoUPQOnL20Xlj7bkha0d7wJi44OM+S219GJAeo+xchGFTodVkFjSWAfj5typ
	 727Xsz/RM8PUmhh64T+EyDDz5ajNPy5bnN9qo4HaxROKz47PgdxsiQp+P9VZDZcfpIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864163;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:Autocrypt:
	 Organization:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=+TOhnrCYE3SZeqkk/9DAHOC3Yz9aZBHva/5+D9UMmc4=;
	b=aiq5/og3IpqjnhppmuVx48D3zvbFr8ZY9+kXXj73laNc6CTPK2sIiAsRRbm55EVJHkGA
	 7qJFi0L7WcyXWyPodHpaPAyntvaRDuWpxjR66OVn19uDS/5YTw/VumCZDknSV24RrD5mG
	 Ewec+uc0pZV5p3gzkDxRapq3cmR4j+aH5h4t3qbIwziAOOax5BCc66IAl7M32/Kw2zZ0p
	 s5tlNfTLYRJy4oV1fvMwPqA5THPRFYQhPIHom5apc9CKGv34KZOaKTfWz9Yk++WWgisqt
	 TLBoHkZnty2sglPiWAA2oaMnPwkSlKht1lJd+db7LExhVuz4W08bjGuh6hALoiLu1SA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797864163;
	bh=+TOhnrCYE3SZeqkk/9DAHOC3Yz9aZBHva/5+D9UMmc4=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=PvRxS4Khmqo4skdt6Ce6XlJWjJMIkOQedw16J2ij4yjO+zxl8fTS8ALnJUtdj71Mp
	 ZfmZFL0/orxJIw5HBnWfW2N1LTUSsLdgTRK1Dve5w7VF7HxI2y8t6EuAUktowXPTq2
	 s9REIgx321T4txbdZ0HL6TZ7y1CoGySIrJm188PfZZnOf09jQPaGZoyoLheXFFBOvX
	 u96DuDejmmi2qdEYOucrVh4wYKRhn5cRMsLHLoc30sELKdrFYBjg86T9R3IkixRbaA
	 tYXo1UjdqsQWeAocsIQN/Zs5VNE9OERMlSdBowF95VJIhAYOfNFICHaoYusZ3rsTCg
	 K3nPcPUKQjVJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C740405AB;
	Mon, 21 Dec 2026 14:42:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 96D40F3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:42:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 88AB06067A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:42:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CHmHUsXpjU0w for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 14:42:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4174F60624
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=RdntD+VL
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4174F60624
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:42:40 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so506663f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 06:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797864159; x=1798468959;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:organization:autocrypt
 :content-language:cc:to:reply-to:subject:from:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+TOhnrCYE3SZeqkk/9DAHOC3Yz9aZBHva/5+D9UMmc4=;
 b=RdntD+VLT5lFeaA7TjB7eqB4vW1eXQePKNOn57UQmuw4cpZ5Yb4E9dVx/Ww1wcaz28
 bsn01x+k1l52LIJX1pgUbKyBvpTeEEFEh+V04hmzbVkTG1rGFs6eiNxAQJ4y1yX9wkZf
 KMPw0Dxe7DBZviRkq6RdO80vt+aWm8Kl2Wtts3gfecHqGSx8vkNl1u5PGs4Vp6fWNYPk
 89L11Fes7xhPGgJeExWicLYD3mz+cdesSeUYZLDWPUyB/ZfZEPXCaCjjVmMs1t8JKloU
 JeHPXGqbs963F1P7qrdRRqk+1tIKvshwWlDKFubwjVqd7qqQ1flw2dA9GX6JowMQzMaN
 rpCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864159; x=1798468959;
 h=content-transfer-encoding:content-type:organization:autocrypt
 :content-language:cc:to:reply-to:subject:from:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+TOhnrCYE3SZeqkk/9DAHOC3Yz9aZBHva/5+D9UMmc4=;
 b=cRF8TUs9+lltrdSXrJAdUW8x1MORh1e0Qqq12VX0IKj24AU8sS49ihDm1wI8x2cO9w
 dYxkUB690HBqoOZsOgc7W4lrEcxGbobO42JN/Q3UmRCtsKtYxd+K47P5Od6nGIPTChqr
 xidzXis//72RdwBl30jnGmyzfm8YHfUit+JWGxDo3cj1MWaIsEUKnRFyNzZwBcJpyGMY
 x9zdsS1zfMFZfGjKqNFMGMYFYHi/1EU9kIE3sQAPBftIB4XT6BuWd8PZztSl+Tir1N3v
 nUFF7EF1h8f6IlqLJg5OQRKNFcnMwN14CajWKYBAxbnycmEI4WRagN7nqMuhtpmk7qBJ
 JCXg==
X-Forwarded-Encrypted: i=1;
 AL+hErEqy9EksFkZaMUaYirONXZXTRm0LNXFBNI+J1H3+c92HlioJEvBDJdb2yU6zB5claOUTKHKods=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHlLXDPXoquGfE/twdU+nonZfpGgUCWNDBQwm6nsFgoUYiVuHmc
 xDiOF0lqkFB7JuKJUEIzBz4dX72u35r0t1UHW0KP9XShf1v9sFxlUKlBt6kwONtn/5Y=
X-Gm-Gg: AZFdTZdcNB7M8PdFR2XCl2ViHWAtCmH2PLoIil+x1P8qVNZj/Blt/dTmlJBAXE5elzm
 +Sqpp7tBRrrNMk8gStabQ//HxONycNs3fAdByiqkzHjcvHjP6iBQZxTECHcmZCkBLVuejStYO6Y
 nhrHVq3bV6PyNC78opv9t6ccr/0CYk49Zk3+I6EoQCYHy2tjClw5/wvP047RPuQZJsrVhBSCZj/
 qUqEucZdzSkpPcIO9JnU0+8KduLubvaJN0opK4d3Kumz+23+z7vQY6CTnyDoKXxrt58Hpy80IZa
 uFESTvau9efyZVEOIpTBob1B6NifYNN+/BMyA2ZRP+qkGaTJl2myuSi3Zj78He8DK6JPzdNgLxd
 OXbk/EkzOCGD4o3oLgugf/fyff/7GAslt/LfQ5tNuQZVCxcaAE7UUiIBH8x7LlwCscBmTERuiMP
 cQtx56m2x2sUz4DlFUrC8Hqf6m0MuHYxEgYn204WAyH0/dwEEqVqrA/Yjbe/qsT8ruBgSgyGXNy
 NtpJa0PecpqO627P4NWcVVUMcj76g0TqBOcGiX6jJXEJiPpRfqY1OZ1Mw77orm8SR6bVIpIUVTk
 ApuD6Sphwmj644Inwe1dQNRZgo4JwN7Eh2//cgo+yuEAwYCWhp+BaN+fAU0E3jsL7ctnMkKzYY3
 DWT+sP8jpiU2fBckFoKSa+3mJDrDAvA==
X-Received: by 2002:a05:6000:1862:b0:4ef:c3eb:90b6 with SMTP id
 ffacd0b85a97d-4efc3eb916emr6200132f8f.50.1797864158689; 
 Mon, 21 Dec 2026 06:42:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5?
 ([2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm12586835f8f.58.2026.12.21.06.42.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:42:38 -0800 (PST)
Message-ID: <ac9e4817-9da2-43ff-a73d-7987553bd476@linaro.org>
Date: Mon, 21 Dec 2026 15:42:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] Please pull u-boot-nvme-next-20261221
To: trini@konsulko.com
Cc: Bin Meng <bmeng.cn@gmail.com>, u-boot@lists.u-boot-project.org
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

This is a set of fixes for NVMe, mainly for corner cases.

Thanks,
Neil

The following changes since commit b931b651a1f0af844c8045fb6eb35c8e34c04630:

   board: stemmy: Read persistent radio addresses (2026-12-16 16:55:13 -0600)

are available in the Git repository at:

   https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-nvme.git tags/u-boot-nvme-next-20261221

for you to fetch changes up to c9131ca8678cb1b9e1a17d210c4cdb5916ac8bb7:

   nvme: Consume completion queue entries in one place (2026-12-17 09:53:10 +0100)

----------------------------------------------------------------
Fixes:
  - shut down the PCI based controller down before the OS starts
  - Wait for commands in seconds, not tenths of seconds
  - Consume completion queue entries in one place

----------------------------------------------------------------
Alexey Charkov (2):
       nvme: Wait for commands in seconds, not tenths of seconds
       nvme: Consume completion queue entries in one place

Weihong Guan (1):
       nvme: pci: shut the controller down before the OS starts

  drivers/nvme/nvme.c     | 43 ++++++++++++++++++++-----------------------
  drivers/nvme/nvme_pci.c | 12 ++++++++++++
  2 files changed, 32 insertions(+), 23 deletions(-)
