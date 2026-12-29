Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE5E606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ny/eA0AH;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCuBvbNz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 500C980874;
	Tue, 29 Dec 2026 19:37:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xKbmExzHY3Ns; Tue, 29 Dec 2026 19:36:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4671A806AF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798573019;
	b=kLooTH6LUUpO+TbY012xEVtpRcFURsRugBt7H/5e1nriUcFLreDQLc2pihaEwmfhmxWA
	 X+y1KCXFFGlBC//yLpaoW1Zfad8y2ydpPO1/CYKgBnqksDdb3WqjiMFAjGKghXZH/r7HE
	 NwV6yJNQbsH6jYGocWNRwY32zPQo0Qvb6+uL/p4SgLjWm/d9bqIBJmRcMI0JzLw4wwsaQ
	 0gnVbHJrCfut0Jyfthrou2dnx4dORx7kd7kDqDxNvN6tJqJR108PB3TA23Ex4aI9jOang
	 SDELymnN12+mc5s4Z/qjINEC1/YLcbyOA1Ku5kPkMbzye7iONW0IR7IZzehtncTxdLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798573019;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nlrQ7u2MlP80+KvlWrWlyIebdb+DlHo5UoMKU25GLhY=;
	b=QqLTLD9y4PhZw7oYt7PgKL5F/A+vyM+BQjqOx+HvAnr811rWIzl2rSZEN8P3ic6w6Rzb
	 Ed2DrCQ0CCMmAkNpqqbuBRHXpMMaMi4zSq80MpcQ+N2cYrsOqy23mVW7osh0VFdAV2Aru
	 pLtiS1gPqhlSCxY1qwEHcm7BOWFC/d3gnph4Fp/R4y1TpgRTwx+me/BM0jEGAWntnMuko
	 zJfQeFYWGi2gDapXlr+wv7bUqNFRnddl5HLr/A7+njf3//+SrX6VNxP1DgIN9LV1VsDdw
	 0CnSu0ElUvn88LqWSpXxUVVR5yEPGO+xWDHrz2vihTwfl+ugC1l4oLmSDE3MiSI3x5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798573019;
	bh=nlrQ7u2MlP80+KvlWrWlyIebdb+DlHo5UoMKU25GLhY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ny/eA0AHj3BkFyPKxMUMNnv1m4ik2yG7WRyBtJb5Zpe8mfUaIDcAAN9LXCLwO7i7s
	 vKE6+3XGmND0mu+d+hXzgpsGNsLQ9c+Zx/CaGar6FRxUADcKzlSowBIUhWDOLj4x39
	 Gen6uV0jJHTI5hZfql/HCArY64aT2iugUoAdymkzFI26dFChdueRlmjkwzi3QX6pn3
	 Zs9ajv58MIaUajla59dOO3FWz+DT5/bAIJdpotypcGGHkN97PCe24PzUqBXc9JeUEm
	 16nveGfZW3qf17FWMh8GRM3fOgIOF7okVGzWSkFn0cCakV9i4E7BUm9yOwSIZmSJd9
	 U6PkEsvsDY1Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4671A806AF;
	Tue, 29 Dec 2026 19:36:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B3110A0F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:36:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A4DB0606A2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:36:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ipeTxZEVbfa2 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:36:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F17DA6068B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=MCuBvbNz
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F17DA6068B
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:36:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6414D4142F;
 Tue, 29 Dec 2026 19:36:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42C21F000D9;
 Tue, 29 Dec 2026 19:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798573016;
 bh=nlrQ7u2MlP80+KvlWrWlyIebdb+DlHo5UoMKU25GLhY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=MCuBvbNz+C6g4KtmtPjTkFXhf34KcBc+HMGWbwkXAlsMuRl916AoG3YUHUumgi7JN
 Vvd/Dysn4s+A4/5EVSvWbpPKDfPpsiz52ZCqDl8tQJjxsXF4A+A2IwR4tZL/RgxUc2
 nQnYvPBurujvPPFtRJ/S4tPhCjDhYoNjdYVBHOSY62HHUR9JNmSkhJigi/NJkkgDGj
 LPlGvIygDed6UygQSFbecUORSd+3bUYh3vgBnJudepHud1P0rAByUQC2+76pyTvKR8
 GXyiYji0HA+NMWEgz79T4Un9EKv7mUlT/Id7Q380zr4wJtgLqusS0VNCjqDpJRf/fB
 UDUW+d+xCwUlQ==
Date: Tue, 29 Dec 2026 19:36:53 +0000
From: Yixun Lan <dlan@kernel.org>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Guodong Xu <guodong.xu@linux.dev>, Heiko Schocher <hs@nabladev.com>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org,
 Eric Chung <eric.chung@riscstar.com>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>, Junhui Liu <junhui.liu@pigmoral.tech>,
 Raymond Mao <raymond.mao@riscstar.com>
Subject: Re: [PATCH] i2c: k1: fix null pointer dereferencing when debug
 logging is enabled
Message-ID: <20261229193653-GKB22052@kernel.org>
References: <20261220-k1_i2c_fix-v1-1-6f45d6dc2659@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220-k1_i2c_fix-v1-1-6f45d6dc2659@oss.tenstorrent.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Anirudh,
 You could add a "spacemit" keyword to the title.. both k1/k3 SoC
using the same i2c driver

On 18:53 Sun 20 Dec     , Anirudh Srinivasan wrote:
> A null pointer dereference in __i2c_read() and __i2c_write() occurs
> when debug logging is enabled in this driver by adding #define DEBUG 1
> to the top of this file. These two functions can be called with
> a NULL addr value when doing 0 addr bit reads and writes. These kind
> of writes are used at boot time to read the EEPROM information and this
> causes a crash.
> 
..
> Update the logging prints to check if addr is NULL and print 0 in that
> case.
> 
But maybe 0 is a valid address, see below for proposal to improve..

> Fixes: 271546fb8e54 ("i2c: k1: add I2C driver support")
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  drivers/i2c/k1_i2c.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/k1_i2c.c b/drivers/i2c/k1_i2c.c
> index e2e4f9e5344..a1ddd4db91f 100644
> --- a/drivers/i2c/k1_i2c.c
> +++ b/drivers/i2c/k1_i2c.c
> @@ -282,7 +282,7 @@ static int __i2c_read(void __iomem *base, uchar chip, u8 *addr, int alen,
>  	int ret;
>  
>  	debug("%s(chip=0x%02x, addr=0x%02x, alen=0x%02x, len=0x%02x)\n",
> -	      __func__, chip, *addr, alen, len);
> +	      __func__, chip, addr ? *addr : 0, alen, len);

Please check, I think the alen should be either 1 (has address) or 0 (no address),
which is the address length (the offset of I2C chip)

Would be better to let user know if the address is valid or not, but since this
print is only to show verbose log for debug purpose. so how about slightly adjust

	debug("%s(chip=0x%02x, %s addr=0x%02x, len=0x%02x)\n",
		__func__, chip, alen ? "has" : "no", alen ? *addr : 0, len);

It's not really worth recording 'alen', but here still show addr=0x00 if "no address",
can't think of better way..

>  
>  	if (len == 0) {
>  		pr_err("reading zero byte is invalid\n");
> @@ -363,7 +363,7 @@ static int __i2c_write(struct k1_i2c *base, uchar chip, u8 *addr, int alen,
>  	int ret;
>  
>  	debug("%s(chip=0x%02x, addr=0x%02x, alen=0x%02x, len=0x%02x)\n",
> -	      __func__, chip, *addr, alen, len);
> +	      __func__, chip, addr ? *addr : 0, alen, len);
>  
>  	i2c_reset(base);
>  
> 
> ---
> base-commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b
> change-id: 20261220-k1_i2c_fix-2a58f3bdb7f9
> 
> Best regards,
> --  
> Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> 

-- 
Yixun Lan (dlan)
