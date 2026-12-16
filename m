Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DAE606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 23:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cc+ciBQi;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=p41SW4S0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4035181149;
	Wed, 16 Dec 2026 23:22:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xH1bsxivJGxN; Wed, 16 Dec 2026 23:22:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D89381286
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797463362;
	b=Lnh4t6/SI6efCOmzby5/VmWvFfPlUgEPoGiwmn/EgKO5ukWVLFYGLeSn5JHkfk+UH+dp
	 WSmGqDev6WCQrl7VAdAz6hiepzVmyDw2Mhu0mRBC1LHYr5/FNiFCyx/Vfw4ZuC1sccJxR
	 CmQG8oTGj0pUphC1KvujlJ5jZk1V+0SwMKXfLzHvjZxBBLJkeegm9JLhSMSKCyN28UNQT
	 SKSO6Ud2BytpkoO6XTiAu4OP91ZKVZFjPo/60hCFIlhLq4TFpVWBqSuDtd15RhYNq5CKd
	 +knkD3Y3FPH0jdjK5DDhS3u8QSEbVE5aoaNvazSkO2Aq68FXi+bxacMvI1HGNgVhhJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797463362;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5CNqr8pfgqtsmbeWr8LgZBTrBGDPjf5zl+m/UwsetC8=;
	b=dl29UVgPr4uMpc28denenBXHZurdubKd7ITMJEG958UowUaRhDKvDJmXUDHcyccT3YE7
	 7ATvKFNGTRjwtwrzwDbEgEnn5q4AJkNbSQqNpzp1TebT3DigoiP/unqe9CLNpDd9OCMRq
	 xSz1MAt3BtI7mH7LOygDCflxzEhz2dW9UkzLpLQ8XJAdNsnAHG5OyGF/N/9b9RWOw7KQu
	 ME0vkFCzHkFTGU10pBK3WOOOykxKkcxi0TnRN4uUKfxYcVkfw0ypfsB1DlesbsDHArnTj
	 Xr+coiltvay+mb8P1pnvas4/damKlbtGVPeIlvxfrrTeL+NpUvM28iu+hRmmiI9chRA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=p41SW4S0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797463362;
	bh=5CNqr8pfgqtsmbeWr8LgZBTrBGDPjf5zl+m/UwsetC8=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cc+ciBQiyOG78twgJ9vNvBqgoEzOSf7PUUw1Ppr1VWU65Kw6Stcz0RFKoKc1L1TGe
	 2G4UGP3Zupp+Igl1zbHVws514Lb7R1lklizXtXWl4Yu5LROltoDAWiXwRgN9eACgSd
	 eRAXz75zHxwFpgPg0bvLCgPozouZGzBxFUPrfkjb+9hlHw1QXCr+S6uUgeYp3xzl11
	 LB/xG9AeonY3P3po0HMN1KPXG4ughbGkzydgfpLlAxaIt9WIIXdDl1gjPtJtSkSmjX
	 /jzcyBUSVdFdM//XGAP8L4DY/yBVMHg2NhQZKSA64bgdN0uAiG8H7YaL/WtmTweES6
	 y60KbXDIdP6Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D89381286;
	Wed, 16 Dec 2026 23:22:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A3A7B111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 95DC781E62
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M3XTmSdhyO6C for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:22:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E3A2981286
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=p41SW4S0
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E3A2981286
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:33 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-8643e92736eso50071a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797463352; x=1798068152;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5CNqr8pfgqtsmbeWr8LgZBTrBGDPjf5zl+m/UwsetC8=;
 b=p41SW4S0Jv6bVobN2hpN278f3Wxh/PZyPZZNz7OAKj7QSPY5oUigMtoaRvbfCdKyjW
 ou0JtvYc9VaLa0iWEVhRer2EtwTuyr6U0Y9rsM+2RQg/hLmyIxQWOJa5ZHJ1gKju4pBo
 hgJjeKbkKsbWzi2AS6CQ+lh8uytecM9C/vSek=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463352; x=1798068152;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5CNqr8pfgqtsmbeWr8LgZBTrBGDPjf5zl+m/UwsetC8=;
 b=ErFvu/0zZfjpMOWXpAWzRleMOqHVjS3JsGGIKby9DSl3d6cU+LdRxv7lX1+P7hVSvn
 o9OJlEwOj52HOa6F6OCVg48GWkxzdRoBJin6fpiX2r59EVfNxwVCm6pvtqx0x8n+YM1s
 6adcc5KC3FSgRLTrzySniAbtIUVQSJHCYdupvRz5DbasRKlbqaK12l3kRb0Db/1slAkg
 bTx1p05pamBz+tPjElK0L/kFs0Q41Qi+n2NdcSOgKi9MVQn6cJBywS7E0jIzTbb3FViI
 G0Cc9yz6sSOa4PtI6jlsoXHTdxE9y/OWaHa7J4Kf02SDUrd95YhlgY4fICwfzUZc3vKT
 y76Q==
X-Gm-Message-State: AB4q+uHzuArMRvotDvpB/LeqOTd0jfqZvd0VtD4AM3mivJRjatL6A2FQ
 nGPogLD/PdS+b4vVhWveLHFhJFtKFNNfutuDsgZJ+ch1pJ7cblg/lEi+IQjX+XvQKpKIa9O9ai5
 imG+h7HYoplCU
X-Gm-Gg: AZFdTZcAhYkFsKjJfWvZA2b6BS+MszMcw5DRQqPGVQ2nSwOpumNCa/9BeHtiqSPSMOt
 hh1DPGkxP9YGYmSr0PW+cKBe7x47i8QGyzK4rnXdkP+J/bm97b2Ubv3m/KJwI7YuF31N4Y51e6n
 Pbw0VSiRVq/qIDrqmHKQfG6lv7x9TMa86ccp+Q9L0MPdNuOgrai9VQA+JHlvfoS5AROpe/lp67k
 j81bigMLBZbs5T4EnbaMW5FbiOeWkWIq6ogZMapg10A8vW2r1zn9q5Yxfo9cAdMD2QWdLegP6jA
 kivuAM0thbhIy/yK8vaZA/WVYmzkQ8cRFIVFEzZJiP9fpguCJo2bJd6vGzj4fE1XgqtcK71PY1b
 +6jnpobNuNQcxPd9xpNvJrJcnkyN33AKVyLjg2t5LCcwghM6qWdEDUcn3Y1n2JDrxC/IMFa1nuO
 Ep7YD/VRyJCu0NtXehctct+YZArNz3I8WjD3fbMd62koJ/7hux/lIkMX7v6WGdoIszDLM1m8jUO
 aMYYiq+RZkpo1dKPCIf8wPTizJNxp6ktwcQuY+IwzU/3YVc5ec54SaygLwAHAd+aFn69zOu5HYr
 g0iUN7x9y9a7E5GWoiq032PW4taYnov3s79Va2vh0+WMU1we67RnGLqq6VADh1DWtOnZP0Wl20W
 YMZgQyw5dN5sIh3OIMOllOZ8fq9TVp1JZKbWHX3+Oy+X6mwtSjYYR2qolatGDKxsVSKkPlXoz4s
 jXLee89cK+yCNq05ky+B+5c6WWXyCCgH5Rq80pSbQOkYSVTjxea2s006juMGS+Z0Q4+c7R1keoT
 Waviw==
X-Received: by 2002:a05:6820:207:b0:71c:5aac:4acc with SMTP id
 006d021491bc7-725d7d63719mr62182eaf.44.1797463352635; 
 Wed, 16 Dec 2026 15:22:32 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961a2b50sm7267938a34.14.2026.12.16.15.22.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:22:32 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Stefan Hansson <newbyte@postmarketos.org>,
 Stephan Gerhold <stephan.gerhold@linaro.org>,
 Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v3] board: stemmy: Read persistent radio addresses
Date: Wed, 16 Dec 2026 17:22:26 -0600
Message-ID: <179746147004.938081.9827876645430294232.b4-ty@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202-ux500-efs-v3-1-eeb6c97ac0e7@kernel.org>
References: <20261202-ux500-efs-v3-1-eeb6c97ac0e7@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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

On Wed, 02 Dec 2026 00:36:39 +0100, Linus Walleij wrote:

> Samsung stores persistent Wi-Fi and Bluetooth addresses in several
> locations depending on the device and firmware. The eMMC partition
> numbers also differ between devices.
> 
> Locate the EFS and DATAFS partitions by name. Search the known Samsung
> Wi-Fi address files in priority order and support both Bluetooth EFS
> layouts. Accept colon-separated and compact addresses, including Codina's
> bt_macaddr: record, while rejecting known firmware placeholders.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] board: stemmy: Read persistent radio addresses
      commit: 88000dca08fba8f79c87e8af3a1ff56b10f4bce3
-- 
Tom

