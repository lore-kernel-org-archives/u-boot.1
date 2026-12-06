Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CCF606A321
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 01:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qMImV2sx;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=BiT/UyAg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1428A8109A;
	Sun,  6 Dec 2026 01:05:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2u4tMkusVNDo; Sun,  6 Dec 2026 01:05:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3275880F5E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796519105;
	b=ODga4avukvZbG999jb6x8ER3miQ1A/sHaCB09p5HfkA7ZHRr0uugJrBAv9pjrDxAA4MM
	 o/3KX57P/JUILkZTVXWz6KMgcqRnzw8FAQRFzbPdFod461JPwncshdPeffAsMdu/gt0CQ
	 lJLJelmaAfQz3tvrp0cVGhq0NpaVuv3PxR0/shwgQsVbqAQOzEnw+aW4xb8ky0RwWB49g
	 4glbZdca3JBkFMCPODowcZmuxIiqHDyxnjueNEnuHgEzvQc8xbiIf0ENZxeoudjrQ6n3W
	 LVzBWQVL8oXZORrADoMz8ZJ9andogSxFfpV6O5TK0l8KzFpd4x8FElyLgndvUg9ODjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519105;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=k1npVKEM6DhNNhLbzZQhd7LXHldUiU9HQc9Zaj3xXhw=;
	b=UNfBAXYDUTMqkTXOQPvvxz3p24idpRCMbVXOoIF/T+vmy43EFGouio7vImE9ndnRafeO
	 XFFJxjXWOqTXh2Nty1LQMQ6qVKkyKs6jIb0/n3+x+XAX7RnkrPzYbZ1yMNamQub4TwWps
	 315kBp6N41s5WqyDyX+BSqfZ8PDAExeYw09O60N+jT9sxdECyT9M6uNoi/2IgkBzZnkZl
	 YoKoveNXPsFlOt6Efoc7ULU1O8DjUYnfBQEcqVqQquP4f4BD3W6/H/rgRSsWDHhxUwKsa
	 7yZqlHK0aK20hAxxfFTqN8J/KG8JVRtFzDONXZIEIQd8vzN2qRGwMtnydz+5ZJectCQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796519105;
	bh=k1npVKEM6DhNNhLbzZQhd7LXHldUiU9HQc9Zaj3xXhw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qMImV2sx+J4biqX9/WICe4WRlQ+cW4hBRwAwht8emKNyy7o7D8ZoMYzIbsWM3SVTb
	 qSuAmukZ5bRJafx6xyN/oACvF0toOulpGRL2BJcN8pvhjlaOZbP1+F972NDmiy0Ptb
	 YGkO47dF+7teYfLzoeJqjy7p/A1YnkCp6S5ZjgxtduPnOOVdU/v1MaK75gj4Or1luv
	 Hb6DyLilVZDzWCR11OOtBeDheqT6PbvRfr3KgGRJngV+W11Xogepg6eZcOF18/NdKI
	 xSePbWXNTnWhOn+rziJ8C4d9iuMAESMWSlQ1oclg6e0xBeSKYV3uyteH541t+ngKxS
	 +7xQ2498VwcfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3275880F5E;
	Sun,  6 Dec 2026 01:05:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D946158
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 01:05:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7F2F26062B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 01:05:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_QKwMqIBDkQ for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 01:05:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0B27E605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=212.27.42.3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr
 header.a=rsa-sha256 header.s=smtp-20201208 header.b=BiT/UyAg
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0B27E605FD
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 01:05:01 +0000 (UTC)
Received: from L30177.local (unknown
 [IPv6:2a01:e0a:ac2:22b0:a13f:6658:11b8:12d2])
 (Authenticated sender: vjardin@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPSA id B767A13F86E;
 Sun,  6 Dec 2026 02:04:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796519100;
 bh=Dtmp36R0kfLj0Ib5ZYr+5hFV8dt6vqedvYoZKJEIgDY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=BiT/UyAggGvzFPo2acCTyKZwK4CzIkfK1bEvZvdU+eEjn5hyjs/evrhxolgWrPE8t
 qhR457j8kBsJDa9Z+7hNpgput7OjEWwWctOup0kAq1UVy7iMLXcOtOOkgriXN7Ee0f
 g7/folYbc4aXmCA1uYro4xMEqTZsK+TSbD7FClS/XCNEYMiV3smvRAPY2VscXVwkqF
 Ye/3XOKltDExxA6eBhl7B2Xd+i564wsqLbTXoabxEm7i/FxN9xrUeHcBn3panc/rra
 sKKFLFKe6rqMYZeL1AM4p3Vzxmps/b2PEijmGJV//cBoLddcW9IISWmrVvwglFeLKS
 gNSEX653KUZBQ==
Date: Sun, 6 Dec 2026 02:04:45 +0100
From: Vincent Jardin <vjardin@free.fr>
To: E Shattow <e@freeshell.de>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org,
 Suraj Kakade <suraj.hanumantkakade@amd.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Denis Mukhin <dmukhin@ford.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Simon Glass <sjg@chromium.org>,
 Markus Schneider-Pargmann <msp@baylibre.com>,
 Daniel Schwierzeck <daniel.schwierzeck@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?utf-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 0/4] dts: build the DTS from a directory outside the
 tree
Message-ID: <axS0rZglooxfaXJE@L30177.local>
References: <20261121120445.3795725-1-vjardin@free.fr>
 <axNSvFeJRRhztNAx@L30177.local>
 <eee29a7d-938c-47ec-94d6-53efb051b031@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <eee29a7d-938c-47ec-94d6-53efb051b031@freeshell.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, Dec 04, 2026 at 06:13:28PM -0800, E Shattow wrote:
> Does this function correctly to point it at a local clone of mainline
> Linux git tree? Does it handle the dtsi or dts pre-processor '#include'
> *.h files from Linux local tree that are newer or different than what is
> in the u-boot source tree?

It is a fair challenge, thanks.

With v3, you right, no to both: v3 used the Makefile of the directory,
so a Linux tree did not build, and the headers always came from U-Boot.

v4 [1] can handle both:

  make EXT_DTS_DIR=<linux>/arch/arm64/boot/dts \
       EXT_DTS_INCLUDE=<linux>/scripts/dtc/include-prefixes \
       DEVICE_TREE=freescale/imx8mp-evk

[1] https://lore.kernel.org/u-boot/20261206004826.2156344-1-vjardin@free.fr/

Thank you,
  Vincent
