Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18458606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jAd/Y9Al;
	dkim=pass (2048-bit key, unprotected) header.d=breakpoint.cc header.i=@breakpoint.cc header.a=rsa-sha256 header.s=2025 header.b=UD9CLqpy;
	dkim=pass header.d=breakpoint.cc header.i=@breakpoint.cc header.a=ed25519-sha256 header.s=2025e header.b=efBOuEbW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBDCC40D9C;
	Fri,  4 Dec 2026 22:00:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LbDyUf09yDar; Fri,  4 Dec 2026 22:00:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D1C240D29
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796421640;
	b=q4POvo2LlBtf+1U4kJ86kx5ZSN65A6RwGF0SPgxWmmU2KfPznHNJsbENJ+/CXxzhXw5X
	 85SrNDbsyJo5CRWh9zHm58CcKAAJ2nb4SVGCSgarEvu40prtqNXniMk/sDAa01r38b6Np
	 nl8GuOv0EGuaotqbT+p07AYd576OSN2200n0XpUgo13BmiYxCYWpwBaRs+x6qrPaEkVC2
	 DO520aecYT+V3IQDoNd409M+7DrKDe89IEjMunCdDd7vCEp1P5y6Fkt25iaClAppMiNIz
	 sNFWRrciHEIN6RAucffEbvB87vZyZT1S2DQPGk27kqVRWLRvfISAYTQ1ocMtC83BN/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796421640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wskSeQ+waF+LIBkFtUL9sE4sV5G79TFZXyIdj2QhKoY=;
	b=GxzPOiyrQUKCO84AVGcZTTL08TV24Rfj4zwn+tIyFUpnhCxQIxZwEX7TKibg+fwjMW9A
	 GWA1y9G3882gYmVCPxNgEMwXg2wilkGaXeORNOIrk+a1pdKCIL5eKPR9/yq21i3r74PeO
	 bNnY2c9nqQkoLAaif4hQrjIVcNBKDnzVBlOM+wcVJjpWCJPdzfM5RB5OnXKVwqRzKE+e1
	 hwUKMZCOMaXnPeNm0mM04jN4HhKwGAVkuoVU8UIjFDGxcBELnFSnGoGaIza2hO96bXRpg
	 KGJQdWrZ0h6PFyL+ZkWFIXF5g/8YibEfa2cvSL6ik44ymAzE5youhoQBDYejqRkxQmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796421640;
	bh=wskSeQ+waF+LIBkFtUL9sE4sV5G79TFZXyIdj2QhKoY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jAd/Y9Al/Rqutcna+YQCUDJj2eEEv/4KxSod6RGpn6uRoipy/pLGaTwjvEG3cNw4l
	 linkpp7z1ABkNCKCAIjHGmszIvlC4LmhIOsa6EunBiIziLYFLOrRIAymDqUS7a70Kv
	 tylvx0umpTbgnoIBPrfkm/eA3L5fzOStGGxPdp9GNNMvGh8rMxUmZGLNlD7DT9lAoM
	 wbgk4yJ3RufxSNY2TNF6JAbQNrgozXjGtmbXxoURUwqECPE/xMY70Xg8fWnX3ooikA
	 C5O4TyuU1w4kshyy1xde0oYgyEQhBYCHFkDdq5xPUkFPteFa90Jj+bs5QJct5XTPN4
	 TaOOqvf3nsyKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D1C240D29;
	Fri,  4 Dec 2026 22:00:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E38876A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 20:24:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F833822A2
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 20:24:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 15NFicxgx2ju for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 20:24:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E0A3822A1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a0a:51c0:0:237:300::1"
X-Greylist: delayed 310 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 04 Dec 2026 20:24:34 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=breakpoint.cc
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=breakpoint.cc
 header.i=@breakpoint.cc header.a=rsa-sha256 header.s=2025 header.b=UD9CLqpy; 
 dkim=pass header.d=breakpoint.cc header.i=@breakpoint.cc
 header.a=ed25519-sha256 header.s=2025e header.b=efBOuEbW
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a0a:51c0:0:237:300::1; helo=chamillionaire.breakpoint.cc;
 envelope-from=sebastian@breakpoint.cc; receiver=<UNKNOWN> 
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc
 [IPv6:2a0a:51c0:0:237:300::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1E0A3822A1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 20:24:33 +0000 (UTC)
Date: Fri, 4 Dec 2026 21:19:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=breakpoint.cc;
 s=2025; t=1796415560;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wskSeQ+waF+LIBkFtUL9sE4sV5G79TFZXyIdj2QhKoY=;
 b=UD9CLqpy8Vq+UoUHFNy96JfWTwXbRTeG48qytw5fIO8ZjRgYVNmuLosDf5QMcc74cL8dEk
 W7XJnE1nR4x4QfnN32UXRH31R15HzZldiQn23orwKWi5hCcs8io6DssweuFNw7055N5MBm
 CA9DWluRxs59WpU5Zglucl4a7kZEoiu7C/V5tZ261j++49O7pfAx0ZtrBFFI95Wu+53MRd
 2uI5AeYDvIraFwdU4ES6JoQm7GzQfwjrmrIihQqfEYsVERTWeNTYIOGOtvVw7NU+m+Kpqa
 T02bM7099ww6wIbyTKSGHoAFREqfXaRksFjxQSkiQUQt6/vz7gLFdiXxEQsR7Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=breakpoint.cc;
 s=2025e; t=1796415560;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wskSeQ+waF+LIBkFtUL9sE4sV5G79TFZXyIdj2QhKoY=;
 b=efBOuEbWyQbZyHt0nnR5dpOr5SND9hjZq+nAUTWFcLKHqfEmllokAiwNZi/A2GwwPw92aE
 eGoNJKsHK3Qc75AA==
From: Sebastian Andrzej Siewior <sebastian@breakpoint.cc>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Marek Vasut <marex@nabladev.com>,
 =?utf-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH v2 0/5] fix build on engine-less OpenSSL
 versions/configurations
Message-ID: <20261204201918.ZTbZHfHl@breakpoint.cc>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
X-Mailman-Approved-At: Fri, 04 Dec 2026 22:00:39 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-04 19:52:57 [+0100], Quentin Schulz wrote:
> This fixes build issues on OpenSSL 4.x and later, and on some OpenSSL
> 3.x-based distros that did some tricks to "disable" engine support
> (Fedora 41 to 44). It disables engine support wherever unsupported, and
> fails hard if a user requests an engine through mkimage when it's built
> without support for it.
> 
> This has been reported in multiple places already and patches have been
> offered[1][2][3]. I was not happy with them, so here's my stab at it.
> 
> OpenEmbedded carries[4] a patch from our mailing list. With more and
> more distros switching to OpenSSL 4.x, I'm expecting we'll get more
> people to complain about this in the near future. Note that this doesn't
> add support for OpenSSL providers as that's orthogonal to fixing build
> issues. OpenSSL provider support will be added later on.

Thank you. This very looks nice. Let me update the Debian tracker to
this series.

Sebastian
