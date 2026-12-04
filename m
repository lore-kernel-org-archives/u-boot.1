Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA514606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 19:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mAA1QQ5+;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=L/C2yB1K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AAA8981064;
	Fri,  4 Dec 2026 19:08:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RQgHpGzQztUg; Fri,  4 Dec 2026 19:08:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 706AA821B8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411336;
	b=j640auBtTo674W2zFbmQNTQRcO7n+jIx9/XDFmNh7cmfMVi6uOpu6VeyDH003D2p3pu7
	 ISa3dS3SJ9zAXxEebreGHwG+SSfqIiS0ZEO0C3Iq7vvKTa67xtkxf1Bozk/LLgPMX43Nt
	 7OJsQByMw+V43H9VuJ08DX6CAc2L5t9aftZ4R8WCphQMaLkIUA96HbrcUB7UF+C2IomlE
	 YIUkt05wu2ZKVw3OaZuzkQWCU/I03VhWYw0+2W/SgvA9BxOKOyxgQY3IbKxT+T8f4RpE1
	 ssZZwDJzttIbBWb1Fi++DVdS7Jhq2JwrLsJbR2968UCgqMKsoS4//ktluQUCz7mDGeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411336;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lm7jlPWoBnm2nvPrszr5jOuU+5aIbLBHkCWWM7cTUQI=;
	b=Fpk0JvKIDXzU3d6gNEBWdC+J1cK1x0r+zKdE0xiVBCrdhCdjDCi3o3+H/Qcd2w1BHVvb
	 UK1MUwJV9bRJeTUWYZZrlgiPiNwBUT78XBSXqaBLx0Vqc3ofNUnbIEwSw0J8uBr8TxJVt
	 3OewKBIzCPOBK5B5Xeqt0hZ107PMoeJd9MdNTVfxLS5+pGrmraV+vj4HxnFtB+sqjtch1
	 b0+njsCEFLe0NSL4YxfwtzN/2RK9fORnBoPf9pN/KfIFM4nZ6jpe0oV+HegM+TpNO+lea
	 U8AbV6iaH03z0SGOnLC1ywwl9Mw3eftYhzeFAIbEz4PNW+8bRMB4YS6oPOkI8nmLFSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796411336;
	bh=lm7jlPWoBnm2nvPrszr5jOuU+5aIbLBHkCWWM7cTUQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mAA1QQ5+q0h+ThD6A2kEQ/vsVbyA/SyAWZH9foe79FPqwe0LxaIKK7Xnk2p8ARs56
	 VkS9CIw1AcVcH/Lu4v8Yby5v3wJSP6iX2QesEcXQ6mbAMfm0ajg8dT15X2O+1o5uP5
	 1msuPNInGdnSZjXd9H0GHplyrf0GPR5ZQOyg7lhfLL+K1BBp98YrYiHcXxpr9S39hr
	 +d0l5P0EIFL0HDlgFkhYput16ncaxqJgIPYzkEm5TQqqcMMOVrnBKR8b6ZlBV1agVM
	 +LQTHNkMd7O2Hfrrnny7Tkpzytd0geyYNSjLac4ZPftMvgQc+aOncfYTHM7/mx4knV
	 LVKa2zo/Os1/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 706AA821B8;
	Fri,  4 Dec 2026 19:08:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B48AE0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:08:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E5438400BD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:08:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DoiNuLapIXWy for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 19:08:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2E522400AC
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=217.194.8.81
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.194.8.81;
 helo=mail11.truemail.it; envelope-from=francesco@dolcini.it;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256
 header.s=default header.b=L/C2yB1K
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2E522400AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:08:50 +0000 (UTC)
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
 by mail11.truemail.it (Postfix) with ESMTPA id 7FB7820688;
 Fri,  4 Dec 2026 20:08:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1796411327;
 bh=lm7jlPWoBnm2nvPrszr5jOuU+5aIbLBHkCWWM7cTUQI=; h=From:To:Subject;
 b=L/C2yB1Ka1B9pfmSYSKqCJeQee94/xMtmrfxkZKYmC7qQQ00fPtRS8L0fABTBhh9l
 6bnJeSobeWA7TZ6Qrq4y58fdtKGlUw2JY3nFx2eQV2Dga1dLvqCdJvlZQFYIjUpOms
 3a5uQR8W4i6V2Bihpj5fHMNpf/gWQcUiImIsVnCKh0Qm+hkfYWnhV5TlwUTnHKvr44
 9ZA8APybVdi7CuyigNBh5Htrm6sNNp8vnx/nF0EPyIYry2r/K/Itu8rO0M8fmhkXma
 EHlJJr+V9f28p4Z76EK+fEqiC/Jam0G6FJJEpjNvHA0pEO+M/bQqJRZgBJ7hFuNUIx
 vufGkTuDnvTCw==
Date: Fri, 4 Dec 2026 20:08:44 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Advait Dhamorikar <advaitd@mechasystems.com>
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>, u-boot@lists.u-boot-project.org,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Xu Yang <xu.yang_2@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] usb: dwc3-generic: support i.MX flattened DT
Message-ID: <20261204190844.GA330505@francesco-nb>
References: <20261204151537.333228-1-advaitd@mechasystems.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204151537.333228-1-advaitd@mechasystems.com>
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

On Fri, Dec 04, 2026 at 08:45:37PM +0530, Advait Dhamorikar wrote:
> The i.MX8MP devicetree too is expected to move to the same binding.

Not anymore

  Due to the compatibility issue, we give up on merging this patchset at
  the end.

from https://lore.kernel.org/all/wsvzr6sl6xg3j7oqn24ohjoi2shftat3lxc4nl5j4gazax2ham@oz5c3jjyboxf/

Francesco

