Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511A9606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 20:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y8u3Bd0W;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=jPFSWD5I
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 07A6B60FFE;
	Fri, 18 Dec 2026 20:09:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hv6Ux17dmL_Z; Fri, 18 Dec 2026 20:09:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8852A606BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797624591;
	b=kHWU0tkLFcWNQMR2/xPaoJYSZHAn+WLYD4avQzGBE43aXXPtXiHsVDjJhcpJMcEMIFt7
	 yPubBSNFn+G6XSovXDAbTqniTiX4UMsDILplNOHkYNm2KxwQTiWr6zXco8VEzRqYuZsAB
	 7yQ2Sj4wcgwOlfGg9AGk4f1TIp6ulfbTL5x6s+rvezaSRx5jNMMMB1KvnghQLPWQ/ZTUE
	 sevBHxqYt3haI3EvpCcjqKNd67DRN6UCApx2aTko7bj4QWEIMGx/JJHF5wFnOabPz6Rju
	 7Z/If3RCzlot5nwjEHK8MczJFyfgRjl1g9Zh+gWBRUs/vnJFYcs6PLbZy6bO/xcYfyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797624591;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rrGsWilooNa2UBsbPf7xzVZIbi4/U3nqjIotMAQNfyc=;
	b=R5/OEPu6/nfBV+B8uUHYzD+dX0bydh2YQBdPFLNplRUkuWVpwhxZG+1hg0TTPaIWf+zs
	 w/OpNurNtqAa1WEND6H5Phc97fAigwHDq9dd+2KpgCr0zbTGcZlzmax8deOqXVhW3No11
	 PJveHQ4AsoSCivN/pFvHfxzsvClcUheAqAcYp7wO5lh5+TKAmV696QCCm+/mpfo6YW18e
	 Cy7A1t1g6B+CKpoTeKb2Br89EKbQjGieqRvm6Xb9jZMcsXp9mrld52V7kue1JBbMjXimD
	 +eh4obtgTlI1o17mw0RKmi2k4SlOY2W3V0242hnU/XzjzGMW4rBxGHY743OAWge48Fg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=jPFSWD5I;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797624591;
	bh=rrGsWilooNa2UBsbPf7xzVZIbi4/U3nqjIotMAQNfyc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y8u3Bd0WCQStfhczr+TX7CAqDZj5OH5vPm8kqNONHu7aDutxSZ88t3Qp2ciS1EE3Y
	 vAPiOnf15K4U8Gk8oMUyQXZhWtQDV/tz0v5DCj3Lc9RraX/c7HHKbuZVvp9OdnQeeS
	 UNJ7MNZYGhvYiyzVsF57zbVm+pCU5eQ20RgmmIqXLies9mYDW7E6B8XR38bctg5whb
	 10b/ghXuXt6SlMGU3BqpM/V6UeZ7eHLHP7hUS8TNzCuXEw2FcKaMHqmHvWatIrxloI
	 5A5Ju4YXodvH8/3Ms2KHLCmjapRrmq5Ie2jJJ7RMLx1hl3PxHhkQ0QO1E7ajxejCKS
	 qxAqedaF9EDYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8852A606BF;
	Fri, 18 Dec 2026 20:09:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AF2F2A58
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 20:09:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A1A99606BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 20:09:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ihpz9MkTBdvr for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 20:09:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BCF466068A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4b7e:0:8::81"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2001:4b7e:0:8::81;
 helo=mail11.truemail.it; envelope-from=francesco@dolcini.it;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256
 header.s=default header.b=jPFSWD5I
Received: from mail11.truemail.it (mail11.truemail.it [IPv6:2001:4b7e:0:8::81])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BCF466068A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 20:09:44 +0000 (UTC)
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
 by mail11.truemail.it (Postfix) with ESMTPA id D85F21F990;
 Fri, 18 Dec 2026 21:09:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1797624579;
 bh=rrGsWilooNa2UBsbPf7xzVZIbi4/U3nqjIotMAQNfyc=; h=From:To:Subject;
 b=jPFSWD5IyvMMb+hDfpwLa0U6fGLogG6buG5OZXr03U2f/Yy0N/qq/v48klnYcmZQe
 SE7PbAuA//wTbQCH9df8lrVC5CDQoncNt/dIWz4FNIeBkjwCdQsq6F6z4Aj9qmI/R8
 iXUm5rqsCJtT6p6sbnLaE0JLRqSXELNMX0ZDnVOOBTbJwnSTynjfDbEifTC8hKSs5r
 ah3JntZI7PtemWrkzCScS3GtuG45jL5SLudtgiEem+fustYWPBihPu+nBaWvmIEtm+
 2toOTg3k+n8dsQKVK/vbsBa6AA3Zbhe9fGBnR2RuY128+zhvQQAIGDe3B/uEyDdbnL
 ES0gpoyOSGdog==
Date: Fri, 18 Dec 2026 21:09:35 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Leonardo Costa <leoreis.costa@gmail.com>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 u-boot@lists.u-boot-project.org, linux-bsp@toradex.com,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
 Antoine Gouby <antoine.gouby@toradex.com>,
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
 Peng Fan <peng.fan@nxp.com>, Alice Guo <alice.guo@nxp.com>,
 Joseph Guo <qijian.guo@nxp.com>,
 Franz Schnyder <franz.schnyder@toradex.com>, Ye Li <ye.li@nxp.com>,
 Max Krummenacher <max.krummenacher@toradex.com>,
 Leonardo Costa <leonardo.costa@toradex.com>
Subject: Re: [PATCH] board: toradex: Add initial support for OSM iMX93
Message-ID: <20261218200935.GA449632@francesco-nb>
References: <20261218-v1-osm-imx93-add-support-v1-1-bed4b7bd030e@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-v1-osm-imx93-add-support-v1-1-bed4b7bd030e@toradex.com>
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

On Fri, Dec 18, 2026 at 03:21:38PM -0300, Leonardo Costa wrote:
> From: Leonardo Costa <leonardo.costa@toradex.com>
> 
> Add initial U-Boot support for the Toradex OSM iMX93 SoM, mated with the
> OSM Development Board.
> 
> The device tree files are copied from linux-next (next-20261202). The
> board will be moved to OF_UPSTREAM once dts/upstream is synchronized
> with a Linux version that includes them.
> 
> Link: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx93
> Link: https://www.toradex.com/products/carrier-board/osm-development-board
> Co-developed-by: Max Krummenacher <max.krummenacher@toradex.com>
> Signed-off-by: Max Krummenacher <max.krummenacher@toradex.com>
> Co-developed-by: Franz Schnyder <franz.schnyder@toradex.com>
> Signed-off-by: Franz Schnyder <franz.schnyder@toradex.com>
> Co-developed-by: Antoine Gouby <antoine.gouby@toradex.com>
> Signed-off-by: Antoine Gouby <antoine.gouby@toradex.com>
> Co-developed-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> Co-developed-by: Stefan Eichenberger <stefan.eichenberger@toradex.com>
> Signed-off-by: Stefan Eichenberger <stefan.eichenberger@toradex.com>
> Co-developed-by: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
> Signed-off-by: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
> Co-developed-by: Leonardo Costa <leonardo.costa@toradex.com>
> Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>

Reviewed-by: Francesco Dolcini <francesco.dolcini@toradex.com>

>  board/toradex/osm-imx93/lpddr4_timing.c            | 2000 ++++++++++++++++++++

checkpatch complaints about this file, but considering that this is
auto-generated, is better to keep it as it is.

Francesco

