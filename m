Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB92A606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 01:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j04M9m9p;
	dkim=pass (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=QN+4S+tu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17DE040CA8;
	Thu, 24 Dec 2026 01:43:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1LxdMa4v1-X0; Thu, 24 Dec 2026 01:43:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6E50440C9E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798076584;
	b=PE6OSuA7PcY85TdJ07wAlXpOAYPCLImcGAKCDzpj2EcSYoXANZzP0yYKXSf7qOoIVIaR
	 JEeiwZiw+QWokj87AIJRTWwdb/GYpCMSyVibpvpTUOupneDjn05jNU7sAplzgfyWeGryL
	 xKj9PruL3cjxkYi7avyrBR8dmByFIcggE4jh5SYt8y2FVhnXJg1ETm9EUYgVLx7YRrxUw
	 GOtEOVHrMpwMFLcq+5uqwBHECnwTZauA6Nm9jg2BeXb084lR3bmJbOzBxifr8TbREeWAO
	 /CERnywfNC6aoy0iBvaEmvcHpC9NmAFgRReaC0aZ5oFLnBlNh3zOa9F4MPo74BPlZMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798076584;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/QhPaiA6rglpQXonFacIZNPOc2ZE6Z2FnVpJeNdtIqg=;
	b=URM5zho01aQ9RtzSPqhUM7pTukCx6btbnu7LC4tGyhVkA5VJDD2c0C375/UgiQ1lXghJ
	 yq9ZeeMAMSirHZUUzHd9xQpibCzc5miPvk3abB4aRa0Ly8DWJH1gHg3FTfL++wMrjzchK
	 n7gNRQpIH/ihtoleozRTn45NeMbZfQ+xkHxhabCJO1PXtPTsy0OaSGx/tRpVfwhjYyeru
	 2Qv3dQ/viJ4hjOruME/RJwtSEa6/kxEOc7KExOVgh91dkWCfSg3HSCfaLnQ4+gjeluei/
	 9oammvt1ISs0RX3Zk2QzaP6Ehj07aFm7rDVtySI5k7Q/Yj3yuEKx2FrEu6N+E0/bs8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798076584;
	bh=/QhPaiA6rglpQXonFacIZNPOc2ZE6Z2FnVpJeNdtIqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j04M9m9pqbRbanv3mxaSKuq/HcffZkEWzHyhZ9szsziujWr/VpkoYFvWvfc0WJmk5
	 RYonrkv8dOOn5q0FViMDPpd5onpCRv+mImjj5T0VWnw9zlI6tCjv4fsvYfbju7lNdP
	 gH8OcUm+1jcpwx09KVSMGJogKpuVqRfveK8tERv1r/1dlEmMRUQE0ThqLZs8VURL3C
	 m76Bwwtp1wonba8QRnXoz2Yenor/gX5G2yk5KJsGyP69kPerIS4+EJ5WHVPjoOLphY
	 FheG9TlygLChnD0A18I5793qDI9qwvtkJxY4OR+vR+IwraNYHp9ElEZslInN+6n+zP
	 qAxcX+uG5f+Nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E50440C9E;
	Thu, 24 Dec 2026 01:43:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 745063C4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:43:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6644060B8D
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:43:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2SDc6DKVZh88 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 01:43:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 65D2060B8B
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=QN+4S+tu
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 65D2060B8B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:43:00 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QN+4S+tuwCqma2Xfxmb3jnq9jcnI6wfmn/WIR67IpBPxJ/3b8EZSePQoEWVjseI5/YGmQr+Wu5eAx8hnULIc2cCxRjfYqK0P0tgGp6ARGdYvEGkFotWCKFkSqEkoNZ32rgVfbrPddW2rsocFYLk9LKjlczWOrvAR/BvQwfJ1vWo=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=/QhPaiA6rglpQXonFacIZNPOc2ZE6Z2FnVpJeNdtIqg=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798076559991948.9979757865266;
 Wed, 23 Dec 2026 17:42:39 -0800 (PST)
Date: Thu, 24 Dec 2026 01:42:27 +0000
From: Yao Zi <me@ziyao.cc>
To: Zhouqi Jiang <luojia@rustsbi.com>, u-boot@lists.u-boot-project.org
Cc: Yixun Lan <dlan@kernel.org>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>,
 Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Kongyang Liu <seashell11234455@gmail.com>,
 Huan Zhou <pericycle.cc@gmail.com>, u-boot-spacemit@groups.io,
 contact@rustsbi.com
Subject: Re: [PATCH v2] riscv: spacemit: k1: Use the generic
 cleanup_before_linux()
Message-ID: <ayx4g1_9mQ6e8Orr@pie>
References: <D2E094145C5CB5F5+20261223121442.1725277-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <D2E094145C5CB5F5+20261223121442.1725277-1-luojia@rustsbi.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.68.41
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 08:14:42PM +0800, Zhouqi Jiang wrote:
> K1 overrides cleanup_before_linux() with an empty function. This
> skips the fence.i needed to fetch newly written instructions when
> go or booti reuses an address previously executed by the same hart.
> 
> Drop the override so the generic RISC-V implementation synchronizes
> instruction fetch via cache_flush().
> 
> Fixes: 1cd239f44438 ("riscv: spacemit: bananapi_f3: initial support added")
> Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
> ---

Thanks for looking into this,

Reviewed-by: Yao Zi <me@ziyao.cc>

Leo, I think this should be taken as a fix for the upcoming v2027.01
release.

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
