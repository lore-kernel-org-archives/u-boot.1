Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144C1606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a+SwXc4I;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=RAShFT79
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9482D608ED;
	Fri, 11 Dec 2026 03:53:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4M2m1Wsi7ITk; Fri, 11 Dec 2026 03:53:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA1CF608B9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796961207;
	b=fVbrlJ5e2nGZ1EpClMiKrFOQM0Wb8Ciqlc7VhKtcxIa2OsWZp1W9t7CtFFLSCOQE6V+C
	 q2vhjgckBh8VoiX0RgdawLoltEqctnXHIsJQVhwXq13PsrxdKqmDo9rxyfnmeHSNHZlwL
	 hdcwU0XIiJcsMEuPDP+a9g7cTbzNI3ZcogJNhpYRl6VJVZGd5K0bhS8U7gJRFqU1nxJkb
	 jwuhdqovjH2Ca9uyyNO1ZFeblxdYg5I2qz1KUZF0DMIoCPNfAymLCi/zSJdErTWrg0VzC
	 eUbeupEXFfKKzADbY2bxuK2S4QZql2HCRWNPJkQFbtbHj9ByW9hwHjyfJpkwy/GiMBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+tTAp25YbzA0eIrnjYLmri1de1K52kG7ozWBtxzSR+0=;
	b=TtVKPrGrOF9fPhGewSXEejO7m6HZ3rOr7YfcIOMIJRYcD2P5YI3XJkc1SUZPRut+U9XX
	 IY5GqJGlDPlH2XnTe7NfzxehliuFY7hpMayWtl8JbmAG6WGsLiNWSUwo51cJYKAxfIQ8X
	 5sHVwLnAgdBugPyNYojMLR8+S/uOEkOtxYIkZCzyiax7/kaCUrJ98Q1DbE85XDYLbb9jY
	 QvOGgZbQCKeHejEctYt17NtnP1szP+OWEKInJNo++t6YkVh3hS1s5QLyBF0IgUav6CJ9V
	 YBTYe9OZ5qkc4RV/upBezerNkEr1zP+A6fnFbbLrfZz2W8Ylz3QIfZcyg3oulQqNctw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796961207;
	bh=+tTAp25YbzA0eIrnjYLmri1de1K52kG7ozWBtxzSR+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a+SwXc4ISMWeePRSxXKeClMrsc1gnhhGro8fJl5DQao/QKYKbDT/09XhBsfE/Lhel
	 zrL9+5xFV0kIb1+cQTxmrVwNAtgYBNhrnoQcqgs23lpwJpk8v3LhljMfTOqap2gLez
	 Ms/Bm0lynuqKtPuYqHv5gaKU8MiNcXH4cU7yqR6GkgwYUMiNr1rr8mEzj8SGhxV2QO
	 z/oK2Qi3OtjNllLcHyw8xyQCHlQn6hWyVwjFEflBLhErMND3rl88Z9uqJ7BNKhceXZ
	 NOioHZ//qLMhIUtReepCmBp0cV7PO3VmOj/wjh/9vCRzWMWrvZFk8+Rp2En2E8d8e0
	 yVApSEF/yFF4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA1CF608B9;
	Fri, 11 Dec 2026 03:53:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 90E22372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 82A2B40688
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id thka-VHyG0Dk for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DA8FD400EC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com
 header.a=rsa-sha256 header.s=google header.b=RAShFT79
Received: from mail-dl1-x1236.google.com (mail-dl1-x1236.google.com
 [IPv6:2607:f8b0:4864:20::1236])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DA8FD400EC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:17 +0000 (UTC)
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so320254c88.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796961196; x=1797565996;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+tTAp25YbzA0eIrnjYLmri1de1K52kG7ozWBtxzSR+0=;
 b=RAShFT790yhzwIESxSjm+0d1lbtgPicXdwZFw2jtxe7/l7+JHTLTIHg2WYdjaQSgfR
 6kxRByRJICN+rEUbt5VPJZuTZjDq6znYjVjaeFJnut4Jj2d3nBCnuNfgjPllUz1MlryD
 fsFXcqGC/rnapiI1s/WjD3yDnzGapfq9YlBVdu3Ail8jRODWaSYIw6xeRpV2w1hJxxP4
 5PdRz0TGt4O8dYyYsyIX4w1QMg8Jwr4oxd42SQhrGq6OUOlPJ/dluxK1GTl7yIoLXok7
 jSqASnqgGM9zSpSyNjaChtBS+1AljjipbnsV+apenV2HrQ1x1WcMBEBCWmWNdsSo6KAT
 q9yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961196; x=1797565996;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+tTAp25YbzA0eIrnjYLmri1de1K52kG7ozWBtxzSR+0=;
 b=n+8+WitbtGpMUik2+NGgHgSGcmgrnbZRWhJUD2DKQx1lhY2F8d77SaWSHvvbf4loTO
 8zbh20hXmRXrWShZVTivWDjnSppWtNWM+Dovuz8uB09hk8os8lGfPlBwKjTXUSz5u+Zq
 PmYHw7DPkSB3Wk7ng9ngsYGDj19gJwQVaJbkk5TZ2pNoqwWvZHwjdpWIg32KpopGAPEP
 U+vh8LnKIeOiw7Jc24asT1tMZyBrBgcd3QXbMJOqfQzTYhxEK0TBv97no3WTrGU7cPjy
 0ZQWH4IlEoMPEK/m77GaF8jOKiXjQDgt89mjDikAwziT2zt05fgveSs4Y3bdMmGrPKyA
 tlOQ==
X-Gm-Message-State: APuU4Z/Cv9snA/n+lInr3lQSM0x9t2ZtXyZz7ty12ZqObZG+qW6AbhGO
 NWgaR1ZWo9fjsci1UmPsWjUpHNAG9biCggIO/2PRPBVmbyIeDpoMcsU98ay7hDsqfrcBqsRtn6l
 ABzfWuq5fJITRhQedosLE7ivibknAa9ZBQrV6AGM9LUwzZI/j4Qy0V/xZgOj5VQgOoyq4tj1vDj
 H9k6iV+GA2D2PH9EXAEdq4GKrMESft+19/vRfwHjeULRF5ZUm/j8B3TUoX
X-Gm-Gg: AZFdTZf/kN2Pe6wU8gWrhdhWNY8JcKwjhDknBIpBr0JSqc9JC0l58ihkhAKT6bsBFRU
 j/FgVoNPfe/qbX1mD5w05NeHdE8B126OujiComR89gHk/cZzfPfjT+dV8wJNTVlsz8YSIiiE8bG
 3xwwUD3UjtDgDVfyNZdhWNjlqaLYYnJ4zblD3Ya/c0qZnEdncxW4eB7b9Qgd+XpiDtp/iql1DYc
 1ssJzGYWxkISrmAvzGINSGB/i6zVCpFOSIn66vkryEmATe7L+jxK/ZR7aKDj0Qr25JI4iq3Gdox
 JLkFamvUf4J+qHOdw1xvbi0qfXd7Dbjikaj54ByumTdR3QjYD7pyLclyOkP9Oj0+/SG8wQdnZUb
 JDJZSoxMqix9mO6ZjPvSqbeDGbC1ESYil18C1+96dGWdm59EeWa7SEW7s6l9SsvL35iMckVfQ87
 aykIUNZSOGiq7sD73JMckQ3TsSZSgisDrwOC59ZPbsMrUSA40gROMhVs0H+mmSSpAlG7aylq8Uv
 LCMgBdqYywF03SARW5tYZNmJ4DBmcgkra+N+D70W0DolIaQqo9iEy45ja7Sb20HnRTzF4ExLnCy
 a7AcBCSZSxEjZoYV8c4oWqDPjoneDQVhqWz1wXTv3eqY
X-Received: by 2002:a05:7022:b15d:10b0:1af:16c4:d06b with SMTP id
 a92af1059eb24-1b614e08cb8mr1183120c88.10.1796961196323; 
 Thu, 10 Dec 2026 19:53:16 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c54848sm1135605c88.15.2026.12.10.19.53.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:53:15 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: u-boot@lists.u-boot-project.org, Thomas Perrot <thomas.perrot@bootlin.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Rick Chen <rick@andestech.com>, Leo <ycliang@andestech.com>,
 Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>,
 Conor Dooley <conor.dooley@microchip.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Subject: Re: [PATCH RESEND 0/3] riscv: Add support for the BeagleBoard.org
 BeagleV-Ahead
Date: Thu, 10 Dec 2026 19:52:55 -0800
Message-ID: <179696098135.1299324.15871334861586184397.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261105-dev-tprrt-beaglev-ahead-spl-v1-0-ba7472d69ebf@bootlin.com>
References: <20261105-dev-tprrt-beaglev-ahead-spl-v1-0-ba7472d69ebf@bootlin.com>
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


On Thu, 05 Nov 2026 15:05:55 +0100, Thomas Perrot wrote:
> This series adds support for the BeagleBoard.org BeagleV-Ahead, a single
> board computer built around the T-Head TH1520 SoC (4x Xuantie C910) with
> 4 GB of LPDDR4X and 16 GB of eMMC.
> 
> Most of the work is already upstream: the TH1520 SoC support added for the
> Lichee Pi 4A (SPL, DDR controller, clock and pinctrl drivers, binman FIT
> generation) and the BeagleV-Ahead devicetree, which is available through
> OF_UPSTREAM. The board therefore only needs a small board directory, a
> U-Boot specific devicetree include and a defconfig.
> 
> [...]

Applied to u-boot-riscv/riscv-features-for-next, thanks!

[1/3] ram: thead: th1520: Add single rank support
      commit: 263dbfe0e77c777000a12fb3c31ab055c889f287
[2/3] board: beagle: Add BeagleV-Ahead board support
      commit: bab6676d0e1acf92f34e98508697a2403bf88ad9
[3/3] doc: board: beagle: Add BeagleV-Ahead documentation
      commit: 4f987df9deb32f553fcb852734765261b26c5439

Best regards,
-- 
Leo Yu-Chi Liang <leo.liang@sifive.com>
