Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A572D606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zviSiQKo;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UHggZMVg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7ACAA86488;
	Thu,  3 Dec 2026 17:47:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R7gAmsVwSMcK; Thu,  3 Dec 2026 17:47:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A860E86485
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796320047;
	b=ZlOT0B/o/a56JvqWLLpdhytYccmlYY4vHU8aLVctbXLekBwazedGGFdzXR3ll4uf+uG2
	 fa58aSf7v8G/c8nyiTin0kWvF+a6+0RK5Rn716V+ckxKy2Mp0Ya0hI6jcondQh3YjiHpv
	 Op8/xRExgjw4chpLxxCJaiwynl9sbfeJ9gj+mGfFqAGKPXTBXhHmmDCdJIZbEUoXDU2aV
	 jn0uRr1N6aoQIrGh+Khr37pAdqcWesTLkt1w5Tz5EogXl1hg+qXS7CZPB3e+DRLCYSHlu
	 quIE6t503Zxwf0PfyttBt1d3NOOOxNQXo+U7SnR3aBxAJ5pbGp62GMrv/wwdylFy5wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796320047;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tVokY/vwwh2Ke7wjuXoZolxlk57nqZtd0UZ2npwpXtE=;
	b=cn9bMnyid+gz4Z7pKrEg9N9/R+9j47s2Kpj8iOef2TJVLO7t43nG7lvMqu5LTM+PXxEA
	 VfwapbQuf/Wx7KunsVjb+XFLnrAUuF91UJUUMId0GCMRy65JpHpHK5w8uuZIw4uxojpRg
	 JPi6JLBwvMkzctX0YBTIuitNWzJ2OGXgLXsO2RbHRJWEMrrzPCK58QSSThP4cnc+UgHRv
	 5U5KcM2zss//luO8A4xipc+DN3jgsSbycDfl8fAoBlt+QM79D9j2bXqLR1Ag3wYpfZSoJ
	 xDu+fpDb424/yXmvhb1Gaz3Ffr+DCSrn0tWftyYO5UkgMjDe5rEJh/gbgr9OW8fw6zQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796320047;
	bh=tVokY/vwwh2Ke7wjuXoZolxlk57nqZtd0UZ2npwpXtE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zviSiQKonYw4id90jaaMHwSP2ayKghESstjMZ0kx/ozeua7hMNyLMdG5MuplRp5yN
	 URrsXgR4Ey64H9jVjB90kp7EVl8L+shAdxvjQ+hmXgboB1iu5Gdkm5ERSSmoV+BamB
	 vpHc7yR9m0d7rB2MWyQID3rRawuu21eBc1wMfXOAY6f9giDIwNFnzRGw8pvMrn9gC1
	 QpKbzzMJmTRubFx7h9VYClUGZ8As/HCYuR0/4+uGu3lsh8BzFPjq1zZETnTNfF7IBi
	 3iH7KVwz2NPpy/h1wbBTQGAyjArv+W6NqKGulxffsBIyYBMar8DjoFER0pphzTnRBM
	 GpRhOc+7XgD1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A860E86485;
	Thu,  3 Dec 2026 17:47:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 924392B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:47:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 787B740ACA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:47:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f3rG3ktxA7W2 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:47:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B28AC40AC8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=UHggZMVg
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B28AC40AC8
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:47:23 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso412925e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796320041; x=1796924841;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tVokY/vwwh2Ke7wjuXoZolxlk57nqZtd0UZ2npwpXtE=;
 b=UHggZMVgAISuwVP4Rfp39pTU4TPRI+Km6KHjSYWcsDahOMr+jSZicWLboOEKWxEssA
 oWnd70fOxkS36E83s+uqqdkpAx/0OGVxLUYc+QcGNuslRvdzLM5UXwx1/+J9diXcYcgE
 lw5ZFVAZl3EHJAC+Tqtq/5g2G452qp4h1WfPlfUW55nf8xv+JE+Ei155lqAkFngDgBT2
 xMjv8zDdnelqnqNLawvp6W40PzgAH7rYJb7WuULAsnE/d4kFvADjqyq0JeYHMxgYaqvr
 nZj/y3ab6/umj6ZTa4NM/Fp5AH6e28NXE5UAbvn1fAA7olnA0k8jL6uRSk/QEgGEZaP2
 Mm0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796320041; x=1796924841;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tVokY/vwwh2Ke7wjuXoZolxlk57nqZtd0UZ2npwpXtE=;
 b=bFIUguZvsUgkFZTF1nYEN1uN8a13eq7nFVzs6nw4yVBkTYWnISWg1CJZcQOSvJYZES
 m8xKm/pkDndFh1I49f7gCTbWPg2kaWhkAOLUAbSLBqCEf3UZtCQLJwrYjb8OU07hCASt
 TVjUIAt6WVXQP+Eac/R9W9uv9zFnyam3BmA7ysYBZhAiavJSz2MoWhEIWC5sIbyv/upK
 W5zWDBodI+BQW12nTOKunbIYhYL5uQEmBY4UE8d0xtqGJeGM7ReZN+9oyEyD2bXWmBWA
 ORJOSx1BZeVtw/zg9xIgy8oSMmKAtL5lELXlu9XKuwhRx1s1+Vlu1HEEKGlfDIrQM/FS
 24Rg==
X-Gm-Message-State: APuU4Z+wjEjS3i9o7ag/9xQan98ikvfhup08MwgIRU/d6CoOJnSinLLI
 2JlHvOyfiRKkExNpyNDwlxjwZBnkBL3AQEW1LPVF7FCaYlkHqVbIDz0IrQKt505BIWY=
X-Gm-Gg: AZFdTZful3bnizNyDUafEk9V4oWvwOu0k6mvhRHIbjJBu5LSf2LGxcj79Xprh/iV8Rn
 p5UTqENmaGIr5t7+AcPbXxAzbTpKYvOmD1Sdsbc+MlSxVTN8uCxwENI5/Z8IJIp9OVY24gynQHA
 XDhf4ONQ3qftKenoaN2kwOM9o2/M0/mrCzI32IbDzc57pghwb5sAtrUKM6W2NDefiHf4znxstzu
 koTXeeTmw0L8Hky0f4IQfF7jaNZ3J8/lzsaswNLB2mFRky7ab4cFSdTxtGbAOaZOJN3uyFDGAEo
 ubX5GCHovUPTUMWfYdVqSoGYkNTgXXRLWPpp8qGcI3xZ4RzIn9c/KFygVs4xXeyP4K1hvRxbIVf
 QBEBGELHH5kkrLKz+m4QpY8/6H68sxOTxpiCZkzs12BQpfZ6jHcuQp2EIRQqYQsT04jO3JXxeD1
 m6QhDvOVSSgmafu4DgdYYIFpQPUOWC5g544AawcKy3mPYIi/rY3sUrUtJnG4qkOyuVL0+os5vWz
 gI048fvb4vuJk99ND4pLANDWWtVvlergHH0OYqveRsV8F/YKEqq0y7m7SwQ8YdWXvg5QqzbU7pH
 ADJ2eUqj/W3Qv3hd/EutplCzGCacm39ukUrYVAhd3VcXRzhllVk=
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id
 5b1f17b1804b1-4bb8881e969mr851415665e9.28.1796320041488; 
 Thu, 03 Dec 2026 09:47:21 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00704ebsm95636785e9.13.2026.12.03.09.47.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:47:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/4] riscv: spacemit: k3: Extend SPL boot support
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, Guillaume La Roque <glaroque@baylibre.com>, 
 E Shattow <e@freeshell.de>
In-Reply-To: <20261203-k3-boot-dev-v1-0-d4170d0250ee@pigmoral.tech>
References: <20261203-k3-boot-dev-v1-0-d4170d0250ee@pigmoral.tech>
Date: Thu, 03 Dec 2026 18:47:17 +0100
Message-Id: <179632003746.1602264.14234527253117501782.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320040; l=940;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=K5NrVF+trBQumXYKCgCS+A5CpbeZiB2hjDpTf86AZm0=;
 b=yB5UdJSIK2mgUoZOsJmXPR+8tp1QCKP1Rhd+qo21eIyM/g0ovtGA4velVJuhJzqw4m4lUK9iw
 15ayEI0U6oQC8SaGnOLsbgnqnEXjAFwixcHJNg58pkg/BKBAfZe5TBX
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 20:44:52 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:

Hi Junhui,

> This allows K3 SPL to select the next-stage loader according to the boot
> source recorded by the BootROM, replacing the hardcoded SPI NOR selection.
> Enable YMODEM loading so SPL can receive the next-stage FIT image over
> UART.
> 
> Also pass the detected DRAM capacity to U-Boot proper by updating the
> memory node in the FIT devicetree and using that devicetree through
> OpenSBI.

Tested on a 16 GiB Pico-ITX booting from SPI NOR, on top of your DDR
v2, Yixun's SPI NOR v1 and Anand's v3. SPL picks SPI from the BootROM
boot source, and U-Boot proper now reports 16 GiB with the devicetree
passed from SPL, where it showed 8 GiB from the Pico-ITX DT before.
YMODEM loading was not tested.

Thanks,
Guillaume

Tested-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
