Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A46606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qgBdx05Y;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tE2IjYs3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 991A48219A;
	Wed, 16 Dec 2026 15:20:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gjbHhLcVClrz; Wed, 16 Dec 2026 15:20:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 739EA82131
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797434456;
	b=YUsX5Bn56VKM7v+60KvaoUBz+9TuKrlzwz9lxE3BeQqTlA+HuOtrelSiEFcJTk222RVn
	 bT//W0xN3FcogYBmu7laF6C8cYXgfjpzydJa9YUYQY6OV9mvpiQ+iLTx5Y4FHq7JnhoXu
	 oM8q5iUgggVsEvoK8EpiMmydoC+6KS024R8sFWm3wHANcm24dHumYmFtJEBWJvHsoRJyp
	 cW05KyEHnzi7hmoMrzUbsJgR7yrJh1g0W9GzkHsGytCb89AIgrzJ6t3jBtszk/d6C+aYi
	 S3bUKF8+4yFejlEYPpV4VzApLbZj6JFAy8kIcdnZ1rc6OVyiRJeDp4iFxJkSjZbU7Hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434456;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=2TAJCn9z0PsiNj09ZbfyQ+e+Y+C7tj9s/j8nlOatzGI=;
	b=nEpgAxFNq7gIkAkbWRKRcaT0MhfCS8bJWqTRHEVzWzmuOqn3iRLADo0MX4bUBb/9yzdR
	 A7EgZElfrya2B1ER8TemKg/t4NvgvpIR9QLD7EwkMbzxdDOGx/QZQJ414FL7Dk2VVp7MK
	 rZxSE4aBtls0KnEAy+p3QuDCDMiawGA+0dOvCoK4Wl3mFo8zhYgGMzn/f4xgZRXXLmMeO
	 p09NgUQkBYP+o+9AVpedG+NrvVuL1/bcajNw/Vi/+KYUYQGqFrXHchErk+RzbyTN3cnL0
	 mNQGqby6KaGUqq3mTydyl30iWU8753K2kM1PKsUgzQeT7Ndcq2e4epJh+pxVXs66ogw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797434456;
	bh=2TAJCn9z0PsiNj09ZbfyQ+e+Y+C7tj9s/j8nlOatzGI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qgBdx05YmwIto7P/wGp9qqJ7K2vne6eELdsCrqW/7FiMpikDBikaKNKaRU0Fq34XO
	 u6YJAoxaqx3QNGe10/PjlK/tZZbysY2YURUkepZzyg/AyH+3emKz72bxKZMrNJvVtF
	 c68XjOtJvPmv9uROJhL1Sbzt4s/zku77z6385jEjlekdOnWUV9Pnpc9+Nokw4+BEPK
	 ifDkt26fkZW2rl8M2hIGlyfvOe8CF6cfzJUYeZVNog1JUTzLpJRO1ZAyMqAzkO/wr8
	 bT2aWN8pRTQ3LUeXN2bsNiiqOQSZglmWV+Y/dD0Pn8t1dtj5Yqs65e9cSDA9PBD+Y0
	 zNbeX0Wg6xteg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 739EA82131;
	Wed, 16 Dec 2026 15:20:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E58521BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CB8B040FBC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EcxnN2X-S2qT for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:20:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D49ED40FDF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=tE2IjYs3
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D49ED40FDF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:48 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so17449045e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797434447; x=1798039247;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2TAJCn9z0PsiNj09ZbfyQ+e+Y+C7tj9s/j8nlOatzGI=;
 b=tE2IjYs3BmcfeM1l9SUzMaKzxEQesYJQUeYnOqj4zyLxC4w4l0CqAWJ/4kh+txxv4R
 EVPKhzbeQAKZoU+rrIKSlehEm8KKJ5AeOdNgeEjYDupQtoTDxZJ2phaY0V9CMVMcChZT
 U8SX6gQwA3to+AA55YmVhmR8BBFidUoiW7UEV5rYQWq2hZa7SDO1VWZbgtikeeYu6orw
 bcuEbZMWu38GyVU6K3vEeXhrk+Kw7zbokEEAY/v2YIqaNnMWIkiWYVU9NJem4DgsncGf
 Mgg/pKRVCllr/nY0GLDyTFFGw24gnG1y6LgUPC2eSmQSgTYFmzA66vBJhosXUbRmFT4W
 lAOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434447; x=1798039247;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2TAJCn9z0PsiNj09ZbfyQ+e+Y+C7tj9s/j8nlOatzGI=;
 b=K4bvUqLMNYjay3yAMlqnrNCkCfPXG8Qab53ZptCXkYyxHw7FdXF4xxJoHllQXgAvyC
 tXGDaOOl2+Gf3fr5Hh9tBrITDxkGfh0MTZjLsuX1A3uegBpvfJYdEF30or71cyDxspWa
 D90b3iU+Bov8w0SD2YRax4LociIH9Zi77MVHKlxJuMRSs21pCtVSgy3wi2X1ZmlMvIBg
 yTM6eRF3P8cYt56wZJpESXbsPkO7rqgqO4h7U/nZavXUJMgeHvZeKNe+0Cm29Ss3axY2
 Ya6x7lkI4AKjPQ+8NZQG3GkND9IQ74o3WC/ROnkgU3vNLGL4jRdBVP9TVfIcvtvVEJZ7
 adeQ==
X-Gm-Message-State: AB4q+uHiNvmdfpG9Ca1p2I9ZjJHvPjRfOPg5Dpm04SefXkShrEyGYtvq
 jCwK16DVElXVxFM8rE8ZYZB4jd+yoj6Bj+brBhKDP8Qk/xDIw1L5/V2J3Ey0226JqmvaNWDtq+h
 lYlPF
X-Gm-Gg: AZFdTZcw16RpS4M9OX7FvbqdeaSFCbHZnG8MJKrYw9D8OcGjDr3a9fVVAtFFHl/a2hB
 XrRQQGBfVLYmhSSSrLx1thftb8QfAXy4H2OFN0MPSXHFezkU7qNTOCn1f3dGCvJPti9EtqBkLnK
 +sTCsbnVvqb2z9trBRXQ3gv5jXwID1R97ZUvc34Vl7T/edgHdeh0F+5xEScmNiCGbO0RssN6jKE
 +WaL4jpeKI7HOO1EvV7ot8rgpVqesxMch9rQUooFP5Ct5IHxcTzXG+sjXF7vnboRzG+GCVLAcJO
 A6WkcAqZQHHeZjX1Omgb5zDmEp+NGGO2MQaxibtB9QHRqnGMwvg90yYXQ4iaXQtaxxwoxcNt5R7
 /5jHLtdysaR1iDAAP9JnQybHFDvlAFNk+GECFh1lOs/ZNXuVUN03kgnOTP2elggFLJUEKb4Py6T
 XlYdtRj2GoPGsjkdZoWKLjJHTWdU8Ay7dSZHj5noenbj+AWEzUa3dHi1xKz/YU9rSMGpxb1IQow
 +b2B5A1G5fnxc9n9/sTxTljUoXtv3O+7mmBZDJc7GNWs4Hxe9kOgNn4am3YNihBTuA634oe7F1t
 C4JqqGptY3Ls3QCgxZFN65OSfqmAma3KEkU231gU4q5gteMvtO/DDAL5MVvCPovyGfQmfsAGMMu
 EmpphU/mT98sXAvgo
X-Received: by 2002:a05:600c:4685:b0:4bc:2528:e971 with SMTP id
 5b1f17b1804b1-4bd92d0cdecmr58545845e9.11.1797434447038; 
 Wed, 16 Dec 2026 07:20:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm216739045e9.15.2026.12.16.07.20.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:20:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Peng Fan <peng.fan@nxp.com>, Simon Glass <sjg@chromium.org>, 
 Tom Rini <trini@konsulko.com>
In-Reply-To: <20261116174000.3488119-1-marek.vasut+renesas@mailbox.org>
References: <20261116174000.3488119-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] pci: ep: Constify driver ops
Message-Id: <179743444627.2407626.9030947721684533816.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:20:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, 16 Nov 2026 18:39:56 +0100, Marek Vasut wrote:
> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.

Thanks, Applied to https://source.denx.de/u-boot/custodians/u-boot-ufs (u-boot-pci-next)

[1/1] pci: ep: Constify driver ops
      https://source.denx.de/u-boot/custodians/u-boot-ufs/-/commit/bbd622b460cc381b3c95978a5eaaf4169928d1ef

-- 
Neil

