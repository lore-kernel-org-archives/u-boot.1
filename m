Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B21606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IWxazV7G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXKUamyT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB31040C6C;
	Fri, 11 Dec 2026 21:47:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8wu8IydxsrBl; Fri, 11 Dec 2026 21:47:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BE3140C65
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797025622;
	b=S8XWJOKHacaM6j4j4iUzXGPZn5idzitCPOv3kSXrWK9nHdkUbB08G84BpP3Vk2swASNq
	 bzGEE4MI9TJsc61KxrkhRWOHZYRuaF9PwRD3LD8Z6exzBai4h8bwi6jjDGhoQGwZzOD31
	 JHiAyeiInlEy06kEVWLSGioAg56wP5wu85e5ZnqrbbV2ILzlPme6RoifKKvLWE13CMfkI
	 Ug/mQ67KK0hYvnI94qIEpmtOR5pzBEP7BaJEcNtUhxj+Dz2pfdTwpVDhgX9pOuiJFjoDV
	 ixVX2U1gh3ak6GEyMF74Ggk5ZxIu0TncQ5fm7Jcb9NSZpBBSuFM1QFqpSDfU2YcboKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025622;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=I1fASpnO5f1Hmg1dEbn4zpuHMObaOmr4Fdg3iIO7koo=;
	b=d7rJ8nyVlsRKFl2XVXTpHBSMy/zZ+3AcE7t9dGgN54Bgve3EioDRK3aE71JbINkKlJ85
	 6BN2Z3YlmRkbr6NBkgYI1TfuR0WUAQ/EtACB80HflxnTYmSLbOBkf2HC9OW2iZUIJmY/R
	 A2hOypH8kli51zr1woInP7zq+xA0n2xsVXSPSN2ucdKU3FqOlhoO1yIy35MhOpR/Y8oTq
	 fTIxgYlhATN+QE+d7Bz0QNyLES07qZ6hIgiK1xBR0PSzJvykawteJEeGW4DXMg7IlvSOh
	 FE1Zc2P+CH++M6W47JHNE2AC97HNMlELkweHZqiAU51NvQj6R83hvIG1NV6gAZxMxnA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXKUamyT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797025622;
	bh=I1fASpnO5f1Hmg1dEbn4zpuHMObaOmr4Fdg3iIO7koo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IWxazV7GXLdCTEareFp9TYvpvVKVOUswQcnmLZYkyib0tArfVk0OpopdpLo64LDa6
	 zm9Gwiukh+BuYlD6IXZwNDmG5u29qUpmO4+i0yF1CVvOb5vLPgUvYKggB7ZJej4j2Z
	 aYi3LPjHgz6me9AoOvQnJNGrGuIZG1bPTccjQusvU0xMR1V94hu+0zKiNIGZYCJQ0F
	 BXgX5iya69GvX2RwG6J+NHUQrD/RBydp7B/GXGmxvdS6gU4+bCGz0S4Pjr48UlRmM7
	 +fgU7zZ/sH8+nvITmeSCGsJQfDDg8Zl3WWa520i2Rjw7RbdQWYDw4pzPmP6SF10foC
	 CaifDiJP7t2dQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3BE3140C65;
	Fri, 11 Dec 2026 21:47:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 55C7FF3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:47:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 476A340C54
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:47:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ck5PLuKW9etr for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:47:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A85FC40B76
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=fXKUamyT
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A85FC40B76
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:47:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F274B43C8A;
 Fri, 11 Dec 2026 21:46:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F201F01562;
 Fri, 11 Dec 2026 21:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797025619;
 bh=I1fASpnO5f1Hmg1dEbn4zpuHMObaOmr4Fdg3iIO7koo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fXKUamyTjrBlPfaDRXGka4b+dLxVKg2F2Gfp/O7cD2x2zH8Ob51C02ujqIHQenNIF
 a9dmv/XdGtWzS4VAW0k7sSWGE4r7jD949MSXZ57pBDaLqxGfdIPlYy/R6ez+BX5hZ/
 5i72uE4puV3cfK2xCRzHsSyywttRvyfWznqVs4lYtYS8q+uR8AAgNBg79I9O6yptK1
 LK7WAVrxDtAr8Zoy0Ad01fw3tJLD4uCRfDpq16nus8Ovh7qXtAx5bRWjZto+CzmT7B
 qVkXHUP4fxgHi7JccAEVydZDIJkL8Uc4QkYse+CgHttIfNIAKBwcc3Ujl5yvek7rKN
 hN4oog9E4ulqw==
Date: Fri, 11 Dec 2026 21:46:57 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Trevor Gamblin <tgamblin@baylibre.com>
Subject: Re: [PATCH v3 1/6] clk: spacemit: k3: add UFS reference clock
Message-ID: <20261211214657-GKA233071@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-1-5623243c47e6@baylibre.com>
 <20261211104315-GKC230918@kernel.org>
 <CAEHHSvZ9Lt0OGsL_hQ3fVtQr_=SDiuv_0m6Oy5gHyzC+hjivLA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEHHSvZ9Lt0OGsL_hQ3fVtQr_=SDiuv_0m6Oy5gHyzC+hjivLA@mail.gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 14:15 Fri 11 Dec     , Julien Stephan wrote:
> Hi Yixun,
> 
> Le ven. 11 déc. 2026 à 11:43, Yixun Lan <dlan@kernel.org> a écrit :
> >
> > Hi Julien,
> >
> > On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> > > Based on upstream Linux:
> > >   8abba78dc0ee ("clk: spacemit: k3: Add UFS refclk clock")
> > >
> > > CLK_APMU_UFS_REFCLK is defined in the K3 clock binding but not
> > > implemented, so any consumer referencing it fails to get the clock.
> > >
> > > Add it as a fixed /2 factor of pll1_d64_38p4, giving the 19.2 MHz UFS
> > > reference clock.
> > >
> > > Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> > > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> > > Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> > > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> >
> > You forget to collect my Reviewed-by tag, "b4 trailers -u" should help
> > you with this thing (as you already use b4)..
> >
> 
> I did use b4 trailers -u.. weird this particular tag was not collected
> . Sorry for that!
Sometimes need to a double check manually..

Also missed Neil's Reviewed-by in patch 4/6 from v2,
consider v3 change is quite minor, should carry it.

-- 
Yixun Lan (dlan)
