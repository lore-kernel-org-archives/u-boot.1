Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41A5606A333
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aqsGMBJS;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iUBWDjJM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B217380CCC;
	Mon, 21 Dec 2026 14:47:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9xfyKGZkq4eC; Mon, 21 Dec 2026 14:47:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A7091809B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864466;
	b=WYllubeSdzX7h0A6u3kZV2DrxWT8tGTNnjEvn6H2Vo+Vt/BBuoWEeaZPYQJf3zQ9KbVM
	 2wrLINNHyjZRz0R+vHtOBTwkddLz7PRi6iComvrg9SpUI89KpcmN3d4bX4aF2wvpJJ47X
	 aLTfJHWdtSUFiXQb6CG7XwmBGi0vclv1urJmrjUaqjo/2bk2T9l7C9EWGMk2pjlLOm+mh
	 8rZ145hZN3XZX5txpjyvDftXUA1UoW6KhyBo3/hSCrZOlsTaoDITtnMPVg67nalp+5XSD
	 VyHUnQ2sVHWYkN0/j5YWcTl2pHH5hSiergQFZgsW1AX66+9S91fe85gZn3aRS6Dwzlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864466;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:Autocrypt:
	 Organization:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=xJklNJ5ihmWs5ZbXRXQZzP/PiCwcBGqUYKupw7om6vU=;
	b=BKr759ViN95bwmH1cKXZKKZUWzwDEgBNJ+1XnB377rnCFuV7sjr5rR4jL+ZSmZZ5zh2P
	 1Yjy2FropsLfsULzsfxnrBrM6O5/oSmma80jtOQI+3NfAkizL7zT9+di3TW1xKGRvYIkP
	 d2isT2o51E2Ycj+WIHqAE7JqhRykNBfGSIuZI2ZG/KsBjcN/tv5Jxv7XZrZ6qda2DXbf6
	 KytpWCCM9ZxP+f9OBX4pPc2T9WRNYzL62CHOEJ5bnzyws5UXZ5OYpJ4KNNJ0Fe2ZP0s7W
	 pQXFXtg8Uz8gJrszDJztyW/AzToUgEPVZusk8Z1Ut1AZti2a5f4Vm6mYIcADJCB8H7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797864466;
	bh=xJklNJ5ihmWs5ZbXRXQZzP/PiCwcBGqUYKupw7om6vU=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=aqsGMBJS4sb4+1qI/COTIoesb+neN/FwrGCtAePlQzdsJJOpKMUzOuL0/s0ZGcsdz
	 S1NI5n7C7w06aIVdl26Hachi68cPKebZ07HKcXcMNDP8+uolLeOe1oI/corlvhWz+b
	 WSE4YifvNLTQrEIVebRrcDGR5+i8f/R5o7ZpR1hT3ZGDnCAen6lbx49wWG4Sf4jjzQ
	 HCj4Kc2FcSl+A9V1g32tjF9cjJaDj4sYtE5EMrtNeNE9pQzcE62Z85oZHwtqrEG0J/
	 TInMw1dBNa4jtEbjxgI0sk74EYUnnx3cqnVPionijhVztiNr4iI28LgyR5LKGxfVLG
	 re4k1cOe7pwig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7091809B5;
	Mon, 21 Dec 2026 14:47:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B80BF3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:47:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 687D340103
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:47:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gQSmVMLYUG8l for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 14:47:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 26A344009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=iUBWDjJM
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 26A344009B
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:47:43 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ed8035ab61so204957f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 06:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797864462; x=1798469262;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:organization:autocrypt
 :content-language:cc:to:reply-to:subject:from:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xJklNJ5ihmWs5ZbXRXQZzP/PiCwcBGqUYKupw7om6vU=;
 b=iUBWDjJMXyD62ZqKhEEvvuHRNWN3godEcUhrV5SSIfJQffWhQ6xacue+AkUuLjUzeL
 inO3jy2bPRE7RI1B6RuQqim3Fc7BMnhr88NTQXbp5clbBoCysZ2YEcRiQv4z05uc5CV3
 N5RAZ0WQjdMDoVEdIL7eNn9HoDFNCW0eJvnaSrhNU3HFqAtvBMC5ixu/vh6jVClP8zbU
 fDrp9s50mZH+oNSY+Xt1gi6Xf+5kwTV9NSoDr2JciuJMbTe4SYmj5wuFmCrkiSuk7/wy
 J5wiNTlVYsfV7Y6chD5Pm9X873sTRZ13QzQxreeMI00Y/W3MPyeUMMs5ADjdW5+MWins
 CfGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864462; x=1798469262;
 h=content-transfer-encoding:content-type:organization:autocrypt
 :content-language:cc:to:reply-to:subject:from:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xJklNJ5ihmWs5ZbXRXQZzP/PiCwcBGqUYKupw7om6vU=;
 b=1mWScYA+20bFNOygHYFjynxHi3KqmxsN+fl+exorVwvo/EjwgF6ARj9M9zgI1UNImQ
 BbI/263KLzDX81UPg1+JoJED9kcew/vnyh+ZSGQwBmdjHjdrZYOxS2MVhF1iLzuLHQat
 yypMj3GIc7r142LvdMlFmjQ6FlKx8/kpD3yVeq7maavQRAtV+ZKjyqgCR4s3CT6it9K0
 oCSWNVeHThB5eRPSB3kYfs66+QTRU+leju+aNdNUp2U1IwAX1TvRnd0skyBS0oVPEgwZ
 Sx97xEjcyxmqyMnIkmYw+Wav4FJ+neQYePPcQrKPJLuwI8WGjTjbpx3AFOL0nzTbSI2h
 VXIw==
X-Forwarded-Encrypted: i=1;
 AL+hErHgDBQ/jMrOyqU4CUti7nBdUE4V6+PruG3DkaIASIQ5bxObKA0r2B6CQkOoAVp8NbSOCQT1R/E=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEProTsc1rUEYRVE4zfEc0J9+Sm6u5WXaRCLjjlAoQuSXYeyvs9
 KMMXuQFfdHcyCl3SdPpZ/zoeCXQ7v4OJ3hzMfjNB7shrmBbpnwxv0i6K4bBRYNs/IpOyudYjtkt
 RZEzW
X-Gm-Gg: AZFdTZdIwlpyuyRTlu+YUrP0SfFHFHkFyhLAFGk9JP0XBdiftNxYqGqpt78pRI8rz/1
 80CUcpGkLvDV5Klu6iteTC5yZBgRlHcdXxYkMdyuXMvQaYgbhYk2cTCvnhGc8vg7yOXzjVZNsII
 +5srAcxjWVUAWS9wU9Sgt9+ai4FYOhiTvcvfPo+QSL9VvFuoQvpQa5/ZFPvk/bWHVMwf+J0wAPu
 8RHDXcdxTsxftcgVafcANJLa6OqF9k52AG2kLGAowGBI5DIjypQJhM5m1dvCQn6/g4UubhxtxoX
 jPd26jgHu/0C2bWABTPVN9Nll4dLQlwgEZ0OtYhiXA8gQo/pi9XUmhii1e75NtMs0EvfztGEJ4k
 4ZCeliWczAa+gArhcm4Pts4FHqazHFfA8/pGZ5RivY23xRMUg2LaCwveEHjUYakV17ozLT+89X4
 7GCs6Ba4kxU2BTrSrEjUFz14BIuWiEnIDOqgDSjr0yRXPJNoExF/qyEXw5hVtuGECRW6d2OcmGE
 XxEv0dRvKbjK27QYGBAjS9TlsLT0fM0wFI4mEWRlZ6b4diL1/XTltEsYh+wSjGByBICi79VhSFQ
 47JuAVsf+mjwiWjjNrRUTn+ktQ7/duSxpAZJkUdjSz42BTRw6Si+fPpeeqxW3PzaVNEiVkRTBN/
 10eZBEdLKaUAXVLBNPlkb/UwP6X96zA==
X-Received: by 2002:adf:e00e:0:10b0:4ef:bba2:dac5 with SMTP id
 ffacd0b85a97d-4eff7a2edbbmr322148f8f.14.1797864461560; 
 Mon, 21 Dec 2026 06:47:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5?
 ([2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef44748f1dsm16097143f8f.21.2026.12.21.06.47.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:47:41 -0800 (PST)
Message-ID: <2da5579c-921c-4e8b-9327-787535e545ec@linaro.org>
Date: Mon, 21 Dec 2026 15:47:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] Please pull u-boot-ufs-next-20261221
To: trini@konsulko.com
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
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

Here's a set of UFs changes, adding a new Spacemit controller,
support for Multi-Circular Queue, loading partition-based U-Boot in SPL
and a few fixes.

Thanks,
Neil

The following changes since commit 6851b31c76c8ba6ff148f59bf53ce1642ef95987:

   Merge patch series "Avoid 64-bit divisions that need __udivdi3() or __umoddi3()" (2026-12-15 13:20:55 -0600)

are available in the Git repository at:

   https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs.git tags/u-boot-ufs-next-20261221

for you to fetch changes up to 3f43d3179d277751a3f10360eda6bffc3eac1617:

   ufs: Flush the whole descriptor of a WRITE DESCRIPTOR request (2026-12-18 10:03:10 +0100)

----------------------------------------------------------------
- add SpacemiT K3 UFS host controller driver
- add UFSHCI 4.0 Multi-Circular Queue (MCQ) support
- add partition-based U-Boot loading support for SPL
- Constify driver ops
- Fixes:
   - Bounce Buffers needed detection
   - Write describtor cache flush

----------------------------------------------------------------
Balaji Selvanathan (6):
       lib: update charset.o build rule to use SPL_UFS
       configs: rename SPL_UFS_SUPPORT to SPL_UFS
       ufs: qcom: add SPL_UFS_QCOM Kconfig and SPL build support
       phy: qcom: add SPL_PHY_QCOM_QMP_UFS for SPL UFS boot
       spl: add UFS boot mode defines to spl.h
       spl: ufs: add partition-based U-Boot loading support

Bhaskar Valaboju (5):
       ufs: check ufshcd_send_command() result in ufs_scsi_exec()
       ufs: core: add MCQ state to struct ufs_hba and vendor hook
       ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
       ufs: core: wire MCQ into probe, operational setup, and command path
       ufs: qcom: implement MCQ resource configuration for UFSHCI 4.0

Carlo Caione (2):
       ufs: rpmb: validate requests before issuing commands
       ufs: rpmb: stop the model string at its NUL terminator

David Lechner (1):
       ufs: service the watchdog while waiting for a command

Joshua Yeong (2):
       ufs: Bounce buffers the controller cannot DMA to directly
       ufs: Flush the whole descriptor of a WRITE DESCRIPTOR request

Julien Stephan (3):
       ufs: add a power mode change notify hook
       ufs: unipro: add HS gear sync length PHY adapter attributes
       ufs: add SpacemiT K3 UFS host controller driver

Marek Vasut (1):
       ufs: Constify driver ops

  common/spl/spl_ufs.c                | 153 +++++++++++--
  configs/nanopi-m5-rk3576_defconfig  |   2 +-
  configs/rock-4d-rk3576_defconfig    |   2 +-
  drivers/phy/qcom/Kconfig            |   7 +
  drivers/phy/qcom/Makefile           |   2 +-
  drivers/ufs/Kconfig                 |  30 +++
  drivers/ufs/Makefile                |   4 +-
  drivers/ufs/cdns-platform.c         |   2 +-
  drivers/ufs/ufs-amd-versal2.c       |   2 +-
  drivers/ufs/ufs-mediatek.c          |   2 +-
  drivers/ufs/ufs-qcom.c              |  33 ++-
  drivers/ufs/ufs-qcom.h              |  10 +
  drivers/ufs/ufs-renesas-rcar-gen5.c |   2 +-
  drivers/ufs/ufs-renesas.c           |   2 +-
  drivers/ufs/ufs-rpmb.c              |  22 +-
  drivers/ufs/ufs-spacemit.c          | 440 ++++++++++++++++++++++++++++++++++++
  drivers/ufs/ufs-spacemit.h          |  60 +++++
  drivers/ufs/ufs-uclass.c            | 108 ++++++++-
  drivers/ufs/ufs.h                   |  56 ++++-
  drivers/ufs/ufshcd-mcq.c            | 210 +++++++++++++++++
  drivers/ufs/ufshcd-mcq.h            |  52 +++++
  drivers/ufs/ufshci.h                |  47 ++++
  drivers/ufs/unipro.h                |   3 +
  include/spl.h                       |   4 +
  lib/Makefile                        |   2 +-
  25 files changed, 1206 insertions(+), 51 deletions(-)
  create mode 100644 drivers/ufs/ufs-spacemit.c
  create mode 100644 drivers/ufs/ufs-spacemit.h
  create mode 100644 drivers/ufs/ufshcd-mcq.c
  create mode 100644 drivers/ufs/ufshcd-mcq.h
