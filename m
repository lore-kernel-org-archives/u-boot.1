Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F525606A31D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 01:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VPsszW/K;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=DGv5DRFx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 720C260FEE;
	Fri, 18 Dec 2026 01:03:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ln2Q3wvE2ziG; Fri, 18 Dec 2026 01:03:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0BD4460FCD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797555791;
	b=H/3HATbJWWJUbNPRyCSa0m1XMx765y71glKkaGg9vqrHvht+F8xZQKkT1sHMAo7Ou3E8
	 MLlZn7+h7Ua3Jnsz9eFdIEPZBtkBa9jYwtRm0saqC0PHFUvgItPZYEhcTLv0DxlBcTiyT
	 7D27MCkFmMN/5z/eDKD1JFpcKEWOaKc+uRfZiI0HGE//pZJTRtR1gyH/763IMVD6yVRPp
	 xFoKxF5RAfBA0ss96BTHA82Uajojkyeg5gbziXxMAVc6Gb3+Bo6O/DwZ+aN4Bnk3u8uyF
	 PYCVDyF+HJ32VBuBC6mfRRiuZpo4/+YKM8AlgetS695QpoZd7UQtl55nM0JD6bncbTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797555791;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3ivzVaddX3iWKwfZQM69cci1NNtZeqLFqBmrdwW8tV8=;
	b=jvM9vDX5J+p5d3ZW3SoKG0cW6I1F15fnaZXdTOEGwEdmYvJgSk/t3vHs1yFuBpHqqlc+
	 d5ZKOs7K1Rl/nXOMq8T0VP8DEMQU887le3yk8xWxBChb34HzvkpFCSOERu57G1R463MrO
	 teL1l130N82A6Ln0/nRBkXcZE04pMSkAuk0NdW9YdmJ8qZgCuwFYpRGe+DvmG7dAidJ4w
	 Q1FkEGCxhNhgeBsbtKJj+dIHKi5L+jk3hQ1GluX6ZXdCYTenMx2uocxnCBVRsZskDI4E4
	 6TKwmVA+OmxdOdc1KKUCDwPoWyzGd5gAPn/CI1G12saqMtnYUXxXU1ZrYmVdhwz1Low==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797555791;
	bh=3ivzVaddX3iWKwfZQM69cci1NNtZeqLFqBmrdwW8tV8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VPsszW/KMvGLSnVppUB8pgQqdSdosKKfP+o2kzF+UQTAYVIbEa2tIakOCT9HKDPFb
	 RG+Cc1MS58zxlsCM9OAPamfY5dS6fgN+ssUh6wFaPPB17dWLIEvniD2Lf7KlvZQLc0
	 keQWskznrLXGn4gZTd3HtJrYOeHHhE+3FSdXuDi4bNVYqq1r2ygAOgrTuO8Aiw1AQz
	 Lha24A88pkmpO2qe4ixpywyLzyQdPEFjzLY6hdB35gsTELXdexZ/x8Fb64Q5KfXiXT
	 Qd0rbfDADYyYIWhnmRDDpkuqiRe7r2wezyE8OP0VvGqu9Awa/DCFiUDXe63ioOz+Xq
	 OexstxtJUepmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BD4460FCD;
	Fri, 18 Dec 2026 01:03:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D315F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 03EB240DE0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CeA8z4Mk-VFu for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 01:03:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4799640D9E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=DGv5DRFx
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4799640D9E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:05 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-499f20c7054so774707fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797555784; x=1798160584;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3ivzVaddX3iWKwfZQM69cci1NNtZeqLFqBmrdwW8tV8=;
 b=DGv5DRFxMceWfIWOBlQ8LEZldzWuOA4KDrRa5HD2uctAmN8AzcVfzYInF+OAux/6aF
 e0FfGcYCI4jumrKE0trnUV9sexIZjrYnCpFFwfWjhWMVtu1XkKIlQm/hiHUhoqJcu2BM
 K5Bj5pVfKmCjX/jxXPvkwhxpYvz/j//uIZ4lE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797555784; x=1798160584;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3ivzVaddX3iWKwfZQM69cci1NNtZeqLFqBmrdwW8tV8=;
 b=JSIHJpmDrSvmex/ILBW/+wuOfef2elmmVMumIM3Nkwtv9F89abfCYlTGYkNp2xVzbJ
 NYg0C9h5LpdU2m1S9M8WIkb7BimypLbb7OfFBk2+slL66r1XHtjmlAkAzQ1CwzZcAIz8
 RSQ6QAuU5BfEV7CVbUT8OLHHbiCq89ZxihuIwmAQIKFZFMITx9+9n1dzaYBuAvJSBzdr
 AXE6xDg+4ei2nzGRYg2YoQfwrUO+W3y1/pOXQsk5LHeHaFpW+OafLlXs5hVr0s6tkx44
 vPKt5hagjZ/Qx+c1yiz7ETGULeDauKla7AzZhsxV4szBypgosn+CwGsH5POJ0UMYofwM
 HWKA==
X-Gm-Message-State: AB4q+uFMmxQK4X11M2eoufLdhVybtpmXGaTgvrNIxL7umrx0F/WsYuF/
 3TIpmy5jWy9tMqdejAoTeuijYjxVcvkgFTQWpEHdYSLI8sf5JrU5qPy6BcKiPMpmCSE=
X-Gm-Gg: AZFdTZf0EB/mrODkQsVn5D50j5C5MnXvkkk4tgfph4pRqrfTN4FYPgXQ2pUmDmggPjb
 1IcmrC05UvB/C3aqb1cFWQKUEUaxE5FmAuaoqnpxK/TmH6gfeOelZHC01OlqOPQkGR5d1XdhcDe
 5uXR9GzCIAhiuHEdv09gmqcumYnj1tBpBdBtdxZoWdnDOPl4rt+rwTySqxLNb0PHmj16L3nFvop
 HY/KXn8KuIeY18E195YpRw+AVSsGWrT2SWoAqQyFDoqvwo/ENTTAu3cCOI0no4MD9DBw9XBAswL
 8R/urEsseCY6l/H2NsI2Z249838vPJTIw6yYc08XZSLRpqJ73D43d+LF4h8E5o3gtW4gUOrfi1n
 EdbzIXtGoClH8v1mBAp+KtOJA9viwNNzUJQqt2SlIAx05VYqczqWe3Fi0Ie0ITKmWuJNTI0zGO2
 P+LTmi/dQS1E1MQlmbU0NLFBuCpEDEYz1C/cyiiupSfFQH2u52l36MnSC8cdaMwaxIJ/HqRUAu+
 xj12bvyBz6a/mIhY7TiyY42dnVP5TXcaQW/f2NJj/TftwGKAX+ogYziypdjA6mTtw3NROiHjpgh
 EQ5f3bSX7u1M5b7Lw3YOi0YOVgcL0aFN7lHNqjwWsxYeSy/tv2NrZ3MumMhHswXy1arClymZoBn
 tAhBREZnR/7eAgUX+RhbEJhSJ0w3st150/rWAeJChIbAaoFW4BLu21Rrsfub449QC4vRdaQTm5z
 Bgl5L0h0pXpuwWQ8i5XoCCu2j5LO6eEyh10hK6JGmTUv+PlINdF68=
X-Received: by 2002:a05:6870:812f:b0:47d:4a10:7303 with SMTP id
 586e51a60fabf-50c8e21173amr2876965fac.31.1797555784057; 
 Thu, 17 Dec 2026 17:03:04 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bca08b7asm9135443fac.15.2026.12.17.17.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 17:03:03 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Vincent Jardin <vjardin@free.fr>
Cc: Markus Schneider-Pargmann <msp@baylibre.com>, 
 Simon Glass <sjg@chromium.org>, Denis Mukhin <dmukhin@ford.com>, 
 Rasmus Villemoes <rv@rasmusvillemoes.dk>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, E Shattow <e@freeshell.de>, 
 Daniel Schwierzeck <daniel.schwierzeck@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Sumit Garg <sumit.garg@kernel.org>
In-Reply-To: <20261206004826.2156344-1-vjardin@free.fr>
References: <20261206004826.2156344-1-vjardin@free.fr>
Subject: Re: [PATCH v4 0/4] dts: build the DTS from a directory outside the
 tree
Message-Id: <179755578264.1271981.6874357885725589948.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 19:03:02 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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

On Sun, 06 Dec 2026 01:48:15 +0100, Vincent Jardin wrote:

> A board whose DTS is not in U-Boot does not have a clean way to build it.
> 
> Today the build systems copy the sources into the tree and follow its
> layout: Buildroot has copied BR2_TARGET_UBOOT_CUSTOM_DTS_PATH into
> arch/<arch>/dts since 2017 [1][2], and had to learn
> dts/upstream/src/<arch>/<vendor> for OF_UPSTREAM boards this September [3];
> Yocto layers copy their .dts into arch/<arch>/dts and sed a dtb-y line
> into its Makefile [4], copy their -u-boot.dtsi there [5], or tell the user
> to patch the dts into the U-Boot source [6].
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] dts/upstream: mips: no repeat of the dtbs rule of scripts/Makefile.dts
      commit: da8c0c0a80324744df34210b0e020ded6332f8a2
[2/4] scripts: Makefile.dts: build the device tree with DEVICE_TREE= too
      commit: 83530eb3c33114fab2676a0cb1d0b2d91faa3571
[3/4] scripts: Makefile.lib: add check of -u-boot.dtsi in the device tree source
      commit: 4c4e3b81f5d2ecc8b345207c0589005663e8fe42
[4/4] dts: build the device tree from a directory outside the tree, EXT_DTS_DIR
      commit: 50e8389078f4bf9bd08fd041919d58b9cb8dba41
-- 
Tom


