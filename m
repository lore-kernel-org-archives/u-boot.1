Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630C4606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NPWG+sqd;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=I8gZxK4o
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3931481F5A;
	Thu, 10 Dec 2026 09:31:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XLqRYEG_HvgQ; Thu, 10 Dec 2026 09:31:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5F7DB81F5B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895079;
	b=WxrGtofZpraZDfHHORn/eGjc4gxilDm7dsdXBA/OVWP2/Q5gtTLElg682PTFEuKhzNYr
	 Zmnad8ei3MwvfpF54VMBsUoIveQiWubecBvPzLQ4fHDu6F8P8KKXcRyy82xstcYZMGCat
	 3IvxQ2N3htVZyqDfO2RLsnZ+O7VCTIklYWurOmVqk5yqCLpV9g5AN26cWvis4CUzHQqys
	 cKjwJJdykJ0mF+qWohNNYDdSElfifSnahWDD7ajc77DQqgl8GSD+Se+zh+TJyNa/2rOSv
	 EA89p/rZGpQdPG2pXRZ0tWYQ1tN8miYw95BNwj7J+vIriial1eixy2p9NJXpnpTcroA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=k7uURTxIxiRHSFZS+U6qyWVig8wEXh82JgfY7eE5Ppg=;
	b=C7xJHCCS+u2FfKIKH2fZzMk2xS1EiqbdP1BB2NaX4cL8J7pz13McmoeWXo4bkolUrdld
	 CStpjjZw67oCnspRnnDMA3j1JtMJMintGBUGo22+NhqA0RI0LGTXvKXZFYHxesQnjoCL3
	 YaFK52qRsXsZ4uxqGHME/ByaHWPS4GbxZ6AraKkyvwhtG+j5YJoadavyPOlCCMBjdr9Hd
	 zYpNKWIOPVjwnAf8jZKbWOah7E+LhZujwP9xEtcI6QvDEArUkc1yUHcxB2eb96TFy8SSS
	 WUgPzFygM2TRSZDs9jr/ZD+mfJV+whCKCeSWpfDr8A9vCUI0XxJMhzBdmFOxAZhIxFQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796895079;
	bh=k7uURTxIxiRHSFZS+U6qyWVig8wEXh82JgfY7eE5Ppg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NPWG+sqddPkH44Xthct2L00/zgD5ZYkfzRT4uha71YB/LpWhf00JaOQPX9WdHT8s/
	 sYBTUAYDYyo1/i0K11IAwP7bRFnazV6qOrIKEFk9yOMXtE+3DwF+oFiXOGA3wL+Pp1
	 eqpfehO1LqVdHY/DPXoOnRCNPGsMZUESX6OP68fxt8ukzzs31uYtDIwBAlIaVgO4ai
	 PxeGrFWCL8ZcDwvFv/OPPejsXm460+Jv5y4sYNygCRQfdeGpyMdwhykE2WBwnSjcsz
	 VAiuBVfsrqKtXEn7Qsz8Xbpd4DtrGYiGGiMjngrYIOQP/fI6e8otf268DIhv8CwUEy
	 Vbhm+QxMIY1fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F7DB81F5B;
	Thu, 10 Dec 2026 09:31:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4291A317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:31:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 290D940B57
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZYgARcS73nyl for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4ADC540B56
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com
 header.a=rsa-sha256 header.s=google header.b=I8gZxK4o
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4ADC540B56
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:31:15 +0000 (UTC)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f03eeda984so2725965ad.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796895075; x=1797499875;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=k7uURTxIxiRHSFZS+U6qyWVig8wEXh82JgfY7eE5Ppg=;
 b=I8gZxK4oYuCPFLd3lmvuVrOpGZ9i89dI+f9XdwnT7FQYtM7YDx+XUh3Eampcc3pwe8
 jnA7EvgpkMmjQtQcdsL8SPmrwZ0jHMraAZM3ABdEuun6TTojZG11MrUB5Y+NM3o3LoWy
 qu5saOhxdr6gDl4x6wQUg5fiJK9SHF+kwcZM0IyzJNUcENo8Jc64Yctfhv+aZRr0JMsY
 fzCIKqEadpefjM29CWOcPS0wN8biB6DODo5i/yDhtpfwqkFe+MHTelG2NJYnZvkum/2D
 do4R/BYADO5sPvJFUgIMq4CnTPXnuihCdHYdZfFgAT7OtTrZv52nCa4ejfr9k2TqBT8H
 fupA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895075; x=1797499875;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k7uURTxIxiRHSFZS+U6qyWVig8wEXh82JgfY7eE5Ppg=;
 b=G9I54/UWnRtRIEnJpXHC1ovbvecTw38z5TLdQStL5kHAcfDbKEmNINgSbR4tb4iisl
 Mhs+1Cbano8YFr3iHBzOJLR6dXsezAzNszUbpykiNtMzRu15wNwHb66jvGynM462mLtB
 wfIOkYDKy2q9hIws1goTHRb93P05Uu0T7EQC1Kd2sSc3Nl4/BfAbcRmofhNTzEePPeV2
 xyVVe508Jd3nTiFsxsR3P00mDed6wSEmSu4Ry4DMbQV0PXkQpquv5dYgzQcArql/Or1X
 3/e1tCWTlNxad0KwEvbzcC6IM6XUOafgseQ7ksYnmI0gNjD2OVXJCBl7ho6hq3irii0d
 OWiQ==
X-Gm-Message-State: AB4q+uFyiKmif2uxxIZ4zATBC+Gtc2tK0xYRFRw2H5k4OOUtlPPLIVW6
 fzMqlqw4676bEx+NYxMqoakkPFoX/G6OCFQ8qtWiWLYpzyXKFr8KB7rtvZb49nz2KHE=
X-Gm-Gg: AZFdTZc6aL+YZut8Okvayu96v9BvOI8/pB5abLrAydK8y7LfeDCvmejkOkF8nkpxKAK
 OoPTEbYG9Rw+wWTyVXX5ar6szx/YQJObtzlVaZSCLLpt4GvwmgCdLfApEYFf4fQqo/G9SoXt3t8
 HrorQiaPZz3WdlqDwXmc2yohMpjp18A96K529AoW90/3oFJTjoHwL0sC1dcVWXqrn2iEaix609+
 rEWMGLP9K7V7Ee5YlEFXKEOj1xcGvfA2VZ/2+UNIcV8SxxieEHpp73yk2wk1gUi1eXgYetFm4YQ
 eRaq4VTxyoeP8YdTgmzivj53cj1msfxihDl9wM486NP/uGa5QFIO2gGJmzDKylH+nnlSvyXAnGK
 Lq2pRWokgpDr8V6ggTjdZOtERo9zU4KIElmp9qCKUvegcI/I9LpDwfgtkxuTiw4oBOPUmvRspGd
 Tkv3Mt9bVm6IV8pCBPLi1Fh3z2rRXnB6sRN1uXg37dBreZAyZ9w36aobt7aaB8PSwy5ehDYxlPO
 W/CSVpfY8JwfYBBOyADQH1RzlZDSfxE8qkeZnndRdZI+/WgE/uoSbwkM8VMLK47PTdT71JDIh96
 0HzA6gUWVn1yA8ImmEfuQnkZzyhbqQYhHQeMGDMeulNoaA==
X-Received: by 2002:a17:903:1b04:b0:2e8:7686:4d46 with SMTP id
 d9443c01a7336-2f42c53535emr57992195ad.34.1796895075081; 
 Thu, 10 Dec 2026 01:31:15 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.187])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3dde68sm35851365ad.52.2026.12.10.01.31.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:31:14 -0800 (PST)
Date: Thu, 10 Dec 2026 17:31:09 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Zhouqi Jiang <luojia@rustsbi.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com,
 tim609@andestech.com, me@ziyao.cc, sjg@chromium.org,
 alpernebiyasak@gmail.com, jiangzhouqi2025@iscas.ac.cn,
 plucky@rustsbi.com, Chao Liu <chao.liu@processmission.com>,
 Daniel Maslowski <info@orangecms.org>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 0/2] riscv: Document RustSBI firmware support
Message-ID: <axpxXYDPC4nfp89E@lliang-1876.localdomain>
References: <AEF561F2E6C94301+179509169842.3130233.16129671820912856303@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AEF561F2E6C94301+179509169842.3130233.16129671820912856303@rustsbi.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 08:35:28PM +0800, Zhouqi Jiang wrote:
> U-Boot SPL can start RustSBI dynamic firmware through the existing
> FW_DYNAMIC handoff. Document how to pass the binary with OPENSBI=,
> alongside an independent update to the SBI_V02 help text.
> 
> Thanks to Tom Rini, Yao Zi, and E Shattow for the feedback on the
> earlier versions.
> 
> Changes in v3:
> - Drop the RUSTSBI= alias patch, including its binman test and help.
> - Describe the SBI_V02 requirement using the SBI version.
> - Document the existing OPENSBI= input, the board load address and
>   how SPL passes scratch options to the firmware.
> 
> v2: https://lists.u-boot-project.org/pipermail/u-boot/2026-November/641115.html
> 
> Zhouqi Jiang (2):
>   riscv: Describe SBI_V02 in terms of the SBI version
>   doc: riscv: Document SBI firmware inputs
> 
>  arch/riscv/Kconfig |  4 ++--
>  doc/arch/riscv.rst | 20 ++++++++++++++++++++
>  2 files changed, 22 insertions(+), 2 deletions(-)
> 
> base-commit: f6e8f09ed39347359ebddd983b96993c78b4ec7d

For the whole series,

Reviewed-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
