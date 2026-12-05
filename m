Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52AF606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 02:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PyT9sTjF;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=N77eXJI5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A6DDE8227D;
	Sat,  5 Dec 2026 02:14:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J8siasbMNEu6; Sat,  5 Dec 2026 02:14:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C13F81F79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796436868;
	b=V4kl1c4BQ+9sNZQvULBiMLWRWC5nbCCpfM/cY40n3pWo0VGyHHxPfVHEyow0j6qndXMp
	 fmofnbnQ2EB4JBQ6zRGdJsubmKrg9P/gAOGQ2bRoxKx12XyHqce4DOuvrp0kQQLiTFbUQ
	 yq1RwTd4fAFrZAvhfVcsn/TsNfT7D1dZGprDIqoGak0YXBtwK/6Mu8Az6xqMM0Wy+HCAR
	 Iz0a7K47fnjjGkHJEPnRexEr8AExtZhYFYvArA5Lso6UkZooGTuCfs9TcuJKbxo2DIdEA
	 xmbIQ58UvbUgHC0PppciHU2d+3i9rw/cOw37455CbD7LJJoO+gI5mjy781yavEguqlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796436868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lLJT7+7X0U3Qa2aEHy79dVKZNFFY5g0HgGswLLHmXhE=;
	b=MXCIvndOyjC5KmthED0TGJqYII3qdBvU33p0fKZwUQRFLdv117QuSbdceXaWuRVmF43J
	 7s1pmCgVj2GIQDV5BuTYKOAPMsaEeDYOaz8X5ruEV10WJ+Q7vN6bSTA5uRVMamhGq+w7f
	 ZIwMUhWAf2cbBn1lDBwRcWvjth/dtta7MJpUun14xeo5t9/sa/T/RRh31PgwEtVmq5oJf
	 AXghZyuCXlryFvw4KZVhQ82Ihky906uAxFvgK9wp7+XE4Wm2wg5DgLcbjKENYaLeHOsVh
	 q+S0jysaPfEGLVNMgk8jJQbjj6BYYWyjDXFQQo8NgczrjpsNcb9jndce7BgZ8K5j7VQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796436868;
	bh=lLJT7+7X0U3Qa2aEHy79dVKZNFFY5g0HgGswLLHmXhE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PyT9sTjFDircePnGMTYKefHLrsdwPD2vvnVXnyzLCzQw9rDS68dLfg8TsvQb1lpO5
	 tikkSa/uciywGvqvsZpTYRKDB68fNip3wyPhwQcL5XNMZW/v6KFbys0JTeIIjEJ0ao
	 qTlOQy7ZWEaOhrVktqGF5WH7EGye3LuaQ+o70pOnnkPVIz8J+5ee+o5akN/gWVwqeS
	 P5gJihpfrszb+jlh+Z2BAriYsKyVnwAmWbHxc9Z+DqkW+SlyLxidhEszSK1PtvPsFL
	 mBSW77aZyrJ5edTAgfBXRK0M11ZO5paUUuyp87FKRNMaFHtijzSYhFePlFx2SP5M8S
	 jr0WGXmy6JvTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C13F81F79;
	Sat,  5 Dec 2026 02:14:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 52E122BD
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 02:14:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 44A52405F2
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 02:14:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K7qqgmQ9qa7R for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 02:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 131B240589
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:231:482b::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:231:482b::2;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=N77eXJI5
Received: from freeshell.de (freeshell.de [IPv6:2a01:4f8:231:482b::2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 131B240589
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 02:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1796436814;
 bh=lLJT7+7X0U3Qa2aEHy79dVKZNFFY5g0HgGswLLHmXhE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=N77eXJI5Gv4ivCPSGvbSExVhi4LYxJ3eTCs30s2WPRwNHGqd+oJ0h/J8yWS9O0zgn
 STfZH7NlODounn/zxWjNV52rm1c2fcLAA6LJKRjiTtXacBJQpHJ2SYxOHG6ZqjBZEE
 Z1+aBrUh8T/n4FnXWtidmK7e09P6wrQbnvcybKka3NBUaCcuyFP4puFYMPIw2b3KrG
 FWlBV8hIvoUOqI2q0ubdcuqgPjEsW6X6QwxxwNJpA7fpOjcDxifz471uvraNmYaBIp
 r4HR/almoR5Ozf5QqqgL2P+/BfF/RvUCls4GIVIrTCKGhoDHEuAZkPtllRyh819X7Q
 5/lfSB2YzJZ7Q==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id 0E526B2200F6;
 Sat,  5 Dec 2026 03:13:31 +0100 (CET)
Message-ID: <eee29a7d-938c-47ec-94d6-53efb051b031@freeshell.de>
Date: Fri, 4 Dec 2026 18:13:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4] dts: build the DTS from a directory outside the
 tree
To: Vincent Jardin <vjardin@free.fr>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org,
 Suraj Kakade <suraj.hanumantkakade@amd.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Denis Mukhin <dmukhin@ford.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Simon Glass <sjg@chromium.org>, Markus Schneider-Pargmann
 <msp@baylibre.com>, Daniel Schwierzeck <daniel.schwierzeck@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Sumit Garg <sumit.garg@kernel.org>
References: <20261121120445.3795725-1-vjardin@free.fr>
 <axNSvFeJRRhztNAx@L30177.local>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <axNSvFeJRRhztNAx@L30177.local>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 15:54, Vincent Jardin wrote:
> Hi Tom,
> 
> A gentle ping on this series: it does still apply on next and main.
> 
> Thank you,
>   Vincent

Does this function correctly to point it at a local clone of mainline
Linux git tree? Does it handle the dtsi or dts pre-processor '#include'
*.h files from Linux local tree that are newer or different than what is
in the u-boot source tree?

-E
