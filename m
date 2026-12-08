Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430EC606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ugEOVLH2;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U4PCuSty
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F45280CA3;
	Tue,  8 Dec 2026 21:18:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SdlhAINEOjQr; Tue,  8 Dec 2026 21:18:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4A81180C7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796764708;
	b=tLwi75VCGpNHHKPLXzw5lTf/8kUW1+AtTIzsjmfa3i/btZzdH78kW7KBC4Tb/rQ6ID6z
	 R94XRDZPtCPtvhJy+DmAMuOi2vHdbS8yIo3AYE3YHvB2sAWeidTTxSpyi2qzmd4p0ybNT
	 2t60H6OLUJmnG5FEbDfjc0Aj9HhEYVSGE0kMPjLsw8GVV0XxSZcYCE2iVadR99wY6Oj2m
	 lSUASYlgiqyhSRzdaOF4sW9WFgNa/nrvPscBCjnhKnlvppZsBBInQB+6SraRikpSWQVqi
	 EGqT3Bcu6E8Qjq5olImqduYnYn4M4ZzvB5tW5yBz4W3uLj6pSOdvdoYOouyFB7AYOww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7BKn+F98sADTF4julsAs1eeHnzsRycUKv4dRrDebA2Y=;
	b=BeIR9bbRhqCztj7RdJS5TwrAGkk87hpuQxoY3nIJouBgGxhmeFVu+wNIdxNWqyqjkoNx
	 wohDSUpyGyoOrNHtQgP0hr2S01y9YRMul64Z/uUM4OJUUxXA6hVb3VtbNImO8fwMIZfKi
	 43gAIHA+5BPkJSMH02P39CvSgAQNQZrGi5xATM4G4intCM3WVK7MjsFEZHXioktm4Ms6q
	 0DJhNXOpn43ZjKOrVyPPlaX5GkcDk7D3CmEX2PsFkz2Y3aD9N44hfNoz2Q6l/w0dbyMZA
	 qGM92uhR/1rBwRHhXEunCfWm/LvzF4uLcI/pvYOH9SyLILMdZZADq3Fx+vK1L4gcs+g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796764708;
	bh=7BKn+F98sADTF4julsAs1eeHnzsRycUKv4dRrDebA2Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ugEOVLH2KEhMoFDu5F3A5xv7NU3/5pdmCS+tfCSuHliD1f/zlmkTrHyI/fCSVX9+c
	 CFN/zOY3UUr9w3ZeVCUrTCaNtwFtRCWBLjJ1cQLohcrYCFVfrJVhXuUdJSwY0mBllF
	 XpxpxjnnYGXOaZljvIwNLGfwnY5PL6TH2Y9u95+GIf8+mk+mMFj7AtYEOKN+UCh61+
	 zmlazrF0nBZBfuOB5w4cMB/ce1cqOUUfwEln7TdPeiQHl51qMnT0ZkfaF6MfgZfys/
	 AID6xEjJF04sRVlMwOB5zIe0Z9eFLV+5rJlc8vkqq4w/E/y3+SFnnWkgVzuMMcKAOi
	 TCakH0ls/jhPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A81180C7E;
	Tue,  8 Dec 2026 21:18:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F2C0018CE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F0676405AB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jft5lg5ck0kF for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:18:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0AA6E40519
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=U4PCuSty
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0AA6E40519
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:25 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so1259085e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796764703; x=1797369503;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7BKn+F98sADTF4julsAs1eeHnzsRycUKv4dRrDebA2Y=;
 b=U4PCuStypm16r1FoGVBKiv8iDClfwNFuITjiI9Euz2HceSHvWzJ4rmeD4sIJnRjbsf
 7HhlsTQLrIpKGdPJ7VouN3lQYioid7fFRIIGNnZ+PLuUMV/cXbHgk141Yo4rP6HGgxGo
 wiBCw7Iqajd2m4da4VA3h3qamG39YPPnN8whbz0JeJ0QGOMsNfiVZ4yKI30ikYwNXyY6
 jpMEIAeosbDk7E7uD3ZMqbPycA008dxrEK4Hw/nykY4Zwsa7EhVjRM4wkCPpj1YZqQyf
 OxSu/THpHH5PwRj3ZHisC/PS/fQb9n0VWuvuTXQuiCsKmmsz/d4+4LGmGX5KsjxA1bZX
 Sg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764703; x=1797369503;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7BKn+F98sADTF4julsAs1eeHnzsRycUKv4dRrDebA2Y=;
 b=q1cRa3YPj3hi1BFWL5QJbP+3RzYeU4LUrG2UcBOZwLL1nSMAKqfueD1aZy+LksbcZZ
 g46WUc1V48LRuyUzppTc2IDx5/85QszupluCQGk93O6IPFMoL3/xU5Aq2qa9OUQeT8F2
 pXokOwb7nxtZxNW0ZRecxXIZ0wq340+EfTiQ7UZ1XYrl5brl4Wu97UxUL3Es9cfRoxYU
 9v+P+rqhMgxTRp/YV0BfqOOYSLNqPdwpXgwi+EodKorMCo5CgEoLhYds8DMSNGI26WRE
 5PCuZmPIsb/jct1rHo7sr2wsQsRR2aQIA/lwGFVvB6iueCV6UgBXFgaq47+Y3ki9RbU8
 QWBg==
X-Gm-Message-State: APuU4Z96Aza1VFRHFWEs3UDfQ0Sl7ujB5BxuK99BMWv4YID/wbO1p7Ug
 d+F2EKzUBh+PagcnWRT/Z3t4psJwAvk6Jrko24CcqfLtdQGu0z7bPPxEZ42anYBX7aQ=
X-Gm-Gg: AZFdTZcWadAFpgrrmgrAHA7Vu8vWptoaa5ngsxLvMrZqaLUhR5TprLfrO/xLF2PxFhR
 LOHQvE5Bwl4XgqbGgkcKEDzOsR2/jADVqS7ZwPniV/JNdjDR0ZMXLWg0GACoZy+8QbOdPZPBChP
 a4R6PaCHw0CYcomJHC/E+G+aKwTOLhfhmlJASf9/QDTApLbVgz6xhfEb+i+ZSnFzxZPhyDHgMZy
 gi74iMOAnZo3rMKrFyX5m+UlvAH0BE6CwEF7+bgyoVGwlplzsMiPq3OPUYxWMhC5R/C/bb0YnIM
 wklUcJ58PqOJu3p7jP2qMvbtf2787wgwfqXc01ToA2NJ1+Qppv821QHvjcEOaBJqQBPZOXAnCIv
 fQ7U2BxGPmRVlqf0QBgydx6P7gErs6W24hxiEnLsibqoxhMibPu7pGnD7ZkSotBvGqqaCBQ9+MJ
 mR0RameFunL6j84JmhiwTMZyWISyFBc0Sc0667d99c8P6qP32/YMr9frTLBenmW6k3gAp+k194e
 0pRgdELpDyu5bCAtfEQx0kR3qoLGesi+cL3ZWOWGF8EzvdmXEkuVVlX/UfVY8rzfRkElGZ7s+Ib
 6tPH6+JBayOI3haVEQ3u40thxMMbttv4TKxZIxbHr4VDbU/Img0=
X-Received: by 2002:a05:600c:3b18:b0:4bb:6687:5394 with SMTP id
 5b1f17b1804b1-4bc0ed14a7emr13796325e9.9.1796764703409; 
 Tue, 08 Dec 2026 13:18:23 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671555sm1356660f8f.25.2026.12.08.13.18.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:18:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/4] riscv: Add a common memory FDT fixup
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Eric Chung <eric.chung@riscstar.com>, 
 Yixun Lan <dlan@kernel.org>, Simon Glass <sjg@chromium.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Raymond Mao <raymond.mao@riscstar.com>, 
 Minda Chen <minda.chen@starfivetech.com>, 
 Hal Feng <hal.feng@starfivetech.com>, E Shattow <e@freeshell.de>, 
 Anshul Dalal <anshuld@ti.com>, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261117-riscv-fixup-memory-v2-0-4731aa6c3fb5@pigmoral.tech>
References: <20261117-riscv-fixup-memory-v2-0-4731aa6c3fb5@pigmoral.tech>
Date: Tue, 08 Dec 2026 22:18:20 +0100
Message-Id: <179676470045.819171.16337752388329365134.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796764702; l=1544;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=YwtE46fws7TEQgGFy5BNI0kdQN92V1Tv/lrmmZtNn7U=;
 b=O2jKv3Bd9f+8wYycdhUtixTTglDEDQdNe/zIpFDQyVnCG0PtkcUyrqAEmcBmeEj7BwM193cns
 3iPRtQTdH/PBbiONQq77fuQlR1LMsarWwiVRRw42cQqGqAddIiMh786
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> Update the memory nodes in the OS device tree from gd->dram[] in the
> RISC-V arch_fixup_fdt() path, allowing memory detected by firmware to be
> passed to the operating system without board-specific fixups.
> 
> In v2, add a check in fdt_fixup_memory_banks() to leave the device tree
> unchanged when its enabled memory nodes already match the supplied banks
> in DT order. This addresses the MPFS case raised in Tom's feedback on v1
> without disabling CONFIG_ARCH_FIXUP_FDT_MEMORY.
> 
> Updating differing layouts with multiple memory nodes is not covered by
> this series. Memory nodes may carry properties such as numa-node-id or
> reg-names, while gd->dram[] contains only addresses and sizes. When
> ranges are added, split or combined, that information alone is not
> sufficient to determine how those properties should be retained or
> assigned.
> 
> Convert SpacemiT K1 and StarFive JH7110 to use the common implementation
> and remove their redundant board fixups. Keep the JH7110 SPL fixup, as it
> passes the detected DRAM size from SPL to U-Boot proper.
> 
> The matching case with multiple memory nodes was verified on QEMU using
> a device tree with two memory nodes.

Tested on QEMU virt (2 GiB) with qemu-riscv64_smode: an OS DT with a
wrong memory size is now fixed up by bootm, and one with two memory
nodes matching the banks is left untouched

Guillaume

Tested-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
