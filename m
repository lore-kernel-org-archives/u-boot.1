Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D2C606AB13
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 18:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w+BAdcZ6;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=unwwYspd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A6FB40565;
	Mon, 21 Dec 2026 18:50:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id usERsaJt-1Pe; Mon, 21 Dec 2026 18:50:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1227140553
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797879033;
	b=LHyuq7p6cwcd4RTSNK1ZhtBO0MYa9OBxJK2FFx4DbYi8fdQAHZxySN/J9caO5YBtduuJ
	 Qg/kL9PYSzxdHjYc3DIz/Hc8v18d/z6WdbKX6ee2W8SFEnrBiTcgdwRk9usC1vcZNyKug
	 K4qHD05l3cj8JmlnyTZVIL/gq7b+Vh6mdBbeEMH2SekNfAq7Wfh192pvIxJgx4m4m2MXJ
	 acj5pP4WT1vz7Np9Cy5cHAVxNUwzwCGp0sC+aLwqtZnA7HOwC9LNF71Pqbyn1Bn7Et//p
	 ftQPkD2cME8TY6bJXaFYjVBmx0LwFiWzoBIZSIxTuvg6CwsZvfiWfYOU5z3wxP7NLEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797879033;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9uYj/tU5cG3GvGSvhH/GL9bMRzup0pUSspmVbFIYwo0=;
	b=HmSpU/FzLp6UETp5S/eBPVZl2l8xeZREq14qU4ONaNgaQreyuB9WwHID4ySkcDvsNw0y
	 Kk0JGRo64vMXk97OBeJdH/ki9NkuiJIx4t2fElfz6G+3u9qvZz93e2KKxJ299Rb8/doEn
	 TS9bt/Q69WmkAMMWPfR4JyrnaWt5WRWt0AyUI6AP4MNT6ZE5vaIFoAZ4ShO1EyjRq17uu
	 ksQvsgpuxf/AeZsMxwkN3D7NLNWlgL87AQB54UC1f1jAIytpu8J59gPgFkE4cMY1D5l7U
	 s/BjoJQiBY1ZdeTPuo65e3BxR2OE9Zho0L9ARhHex8J2+s5UooUg3M5NRnJXUMfhp1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797879033;
	bh=9uYj/tU5cG3GvGSvhH/GL9bMRzup0pUSspmVbFIYwo0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w+BAdcZ62OI+hjmdLYo6+kvZsycHTQspD4IzZSqqoOClto6IxXp/4XnyaX7TUR2F2
	 tYB5JejK9AHxBUpntZOIudPJZyZuitxOnE/ViePA0SRBSMaQwzc3ZIy8Lk9Xyq91GB
	 cpHU9Z2n1Y5O8zfhunKWqm1+IqVK9hI/9CR/QCahTz0Xn3V9i7EYCVWtlcV/qdEwnu
	 54fc3pYf2zODEWdL9Ffu4J0tCqWKQ/NmiC669HqzUC7vEaF6pfbhOJDCmNGha10fWO
	 LcRmcMtlIAuD3jlipjZxVZQHSsE5aHH3MU4CgRE+EXqj/aW/QVMdsNSYF90zIymksE
	 AGU/rERYZfV5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1227140553;
	Mon, 21 Dec 2026 18:50:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 96A9030A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:50:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7B91280D7A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:50:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uYlgyrUZzQPt for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 18:50:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1E1780D5E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4b7e:0:8::81"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2001:4b7e:0:8::81;
 helo=mail11.truemail.it; envelope-from=francesco@dolcini.it;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256
 header.s=default header.b=unwwYspd
Received: from mail11.truemail.it (mail11.truemail.it [IPv6:2001:4b7e:0:8::81])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C1E1780D5E
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:50:26 +0000 (UTC)
Received: from francesco-nb (xcpe-178-82-167-143.dyn.res.sunrise.net
 [178.82.167.143])
 by mail11.truemail.it (Postfix) with ESMTPA id B09F622EB9;
 Mon, 21 Dec 2026 19:50:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1797879022;
 bh=9uYj/tU5cG3GvGSvhH/GL9bMRzup0pUSspmVbFIYwo0=; h=From:To:Subject;
 b=unwwYspdTl4t3DThYHdFHSuEMU5ceFzGz64DI/0a7SUmHuDACALyKDw/tPAgXjrde
 VsOaOVQQqGwvm9EXRkVCuxqiXJfmBSRzDcDnEKRNWbOzXWlt5kkZK72nffKyBmPSWO
 7+Mxedpp3UaGYAw0+/ZAUoPGjsx0uoAshzZK+hC2mlSZo49rM70URfJ2itqoiDUD7/
 l1ftoUycUHBouRwTsZzAGrnSDmXQbWJ6M+xJSFiNK4ZEi7TIFeI8e6S291INNUu1tE
 8OIkrz/RuKCufhHmfohYt5Rv2yVfxb+oEZCxIsNHhT+DB5tKSYk6UXafz+jrJulvnx
 amapb9+GmI+Ww==
Date: Mon, 21 Dec 2026 19:50:17 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Matheus Barbosa <code@matheusmbar.com>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, linux-bsp@toradex.com,
 u-boot@lists.u-boot-project.org,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 Leonardo Costa <leonardo.costa@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Matheus Barbosa <matheus.barbosa@toradex.com>,
 Antoine Gouby <antoine.gouby@toradex.com>,
 Joseph Guo <qijian.guo@nxp.com>, Alice Guo <alice.guo@nxp.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
 Franz Schnyder <franz.schnyder@toradex.com>,
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
 Ye Li <ye.li@nxp.com>, Joy Zou <joy.zou@nxp.com>
Subject: Re: [PATCH] board: toradex: add initial support for OSM iMX91
Message-ID: <20261221185017.GA5308@francesco-nb>
References: <20261221-add-osm-imx91-b-v1-1-07f58c3713c4@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-add-osm-imx91-b-v1-1-07f58c3713c4@toradex.com>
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

On Mon, Dec 21, 2026 at 02:07:39PM -0300, Matheus Barbosa wrote:
> From: Matheus Barbosa <matheus.barbosa@toradex.com>
> 
> Add initial U-Boot support for the Toradex OSM iMX91 SoM, mated with the
> OSM Development Board.
> 
> The device tree files are copied from linux-next (next-20261217). The
> board will be moved to OF_UPSTREAM once dts/upstream is synchronized
> with a Linux version that includes them.
> 
> Link: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
> Link: https://www.toradex.com/products/carrier-board/osm-development-board
> Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>

Reviewed-by: Francesco Dolcini <francesco.dolcini@toradex.com>


