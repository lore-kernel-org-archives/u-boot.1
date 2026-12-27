Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1DA606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 12:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EgZl+5vH;
	dkim=pass (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=gbe4EOaZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48321605DB;
	Sun, 27 Dec 2026 12:36:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qmh8Ph1fg2qW; Sun, 27 Dec 2026 12:36:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 87648605E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798374966;
	b=J8j0AK7WUbkcO76dw1r1IPmCpJPVuARvATTXJat3GNMFT6cgaLN7kjUq5duQRSLgSWE8
	 kCbmw+Xe7GVgq7dDuATnEbDob/aaBoBXpt6/MVq/dE82n4s8OxxfpjqO+NsnRheKoGNL9
	 9v6SH6zKIBcW/wgrQoDUDSssIJFCQ3Iut+i6zs1BTgY40y11O0u6Pau5fOOG06Bgecc2Y
	 EbXJH0mftC++u1BaXsP3ExqDroznuc7EqgiXt42A2hiuiy1VCMOp3zuY01QKwxIjusbqL
	 6YTc/4Jep0xm3dHpxixoayy3sQi/8Bt9OIP6lvP/8jw++jNWUdLRtO3DaBbDhf28uLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798374966;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Zoho-Virus-Status:
	 X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AneF+GIPKpKXbQA6wAOMsR95r/4ojFDQ/DWltI446K8=;
	b=Km4dKxUfq4opjzeU5myNchELmAjy2gUYo9J+Q2wgMkwzqgB+/6WVPOxOcraUGICvA0/m
	 a8n5wR3InnbWZxVdAZArW2hx7V7cG5qLlj9dXdvawCTdJCEIcxwd25W83lDnt8z1dkUjj
	 eczalb2mdx9PLQpm2yXt6l0rQZr4KKLWhqtnlR3X6dsoQFgEZKj6EtICZ09zr0KLoZ3Lg
	 1INMjxtWOvOiJYLr80YvLeXkTeVRTKq2tokFWdeYUeOs8wjvOHLizNsL+3/rb4+SoLl6f
	 SPlkGMWZCVBGGj3B9TyzX49G7BkyeV+e35135A/q3za73Iw09vg9RgA3uE+rdGjzqdQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798374966;
	bh=AneF+GIPKpKXbQA6wAOMsR95r/4ojFDQ/DWltI446K8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EgZl+5vH5unY/Dw3s4biyfffOzug07Yy+gKZCxRdYi1FPeqPrVXdE9sINoWetULsG
	 8pl0BnKvDQTEUuHR/sragfdfiPWadMslpaULHA95RUAEWt42EEzk/kF2wXkpL670oy
	 TboLi3HVVpZWHXRvS4Cqnttz07NhfBfJgAshXFkkFSjkhlGlXVmc4K7elb+V+0nLO5
	 YU8YomICcrpBzYcwUeIJ0fI2GHIr7Nq7WZ9Afi/dDSu2GLNYgQoVI7pR2LKPh8jpTo
	 qwDzuse24EAxRqCBt4SODC433XUFxcjUms4pF2YVJgV1KpwzqbUmIxpAynRg18Bodk
	 2VIyVyOcn58KQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87648605E9;
	Sun, 27 Dec 2026 12:36:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A230A66
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:36:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E4F040517
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:36:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fw3HohLjLJYZ for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 12:36:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 68EEF4050C
Authentication-Results: smtp4.osuosl.org;
 arc=fail smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=gbe4EOaZ
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 68EEF4050C
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:36:02 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=gbe4EOaZYq0eFufeW6mPWM3zn+2IRCFOrZJ3TZLG5iVh39odFCSJKBqTgMZxEkSQY66EW9PWfv/s/yCEpMWKzc8mifcpAyYOVEnRQX2+N0ZeOIXzwwrVc2kqGLg7gGQFfAkE+NcELTMlYgYIu2Bt8RSSIxZSCEdODyA4zzFAgEQ=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=AneF+GIPKpKXbQA6wAOMsR95r/4ojFDQ/DWltI446K8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798374929253696.8202486461624;
 Sun, 27 Dec 2026 04:35:29 -0800 (PST)
Date: Sun, 27 Dec 2026 12:35:11 +0000
From: Yao Zi <me@ziyao.cc>
To: =?iso-8859-1?Q?Jo=E3o_Paulo_Gon=E7alves?=
 <jpaulo.silvagoncalves@gmail.com>, 
 u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Tom Rini <trini@konsulko.com>, Sumit Garg <sumit.garg@kernel.org>,
 Gui-Dong Han <hanguidong02@gmail.com>, Joshua Milas <josh.milas@gmail.com>,
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>,
 Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Hiago De Franco <hfranco@baylibre.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>, Yixun Lan <dlan@kernel.org>,
 Andrei Lalaev <andrey.lalaev@gmail.com>, E Shattow <e@freeshell.de>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: Re: [PATCH v3 0/3] board: sophgo: Add support for Milk-V Duo S
Message-ID: <azEF_3ebe0-tr_49@pie>
References: <20261125-upstream-v1-milk-duo-s-v3-0-9ed94b63cbbe@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125-upstream-v1-milk-duo-s-v3-0-9ed94b63cbbe@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.370.84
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

On Wed, Nov 25, 2026 at 09:20:27AM -0300, João Paulo Gonçalves wrote:
> This series adds support for the Milk-V Duo S, a development board based
> on the Sophgo SG2000 SoC with 512 MiB of RAM. The board uses the
> upstream Linux devicetree via OF_UPSTREAM.
> 
> The Duo S gets its own board directory, based on the Milk-V Duo 256M
> one. Apart from the devicetree, the two boards share almost all of their
> configuration. However, they use different SoCs (SG2000 vs. SG2002), so
> the Duo S is not treated as a variant of the Duo 256M.
> 
> The board doc describes the boot flow (FSBL, OpenSBI and U-Boot) and how
> to build the boot image (fip.bin). It follows the same approach as the
> Milk-V vendor SDK and the community-maintained meta-riscv Yocto layer.
> 
> The vendor SDK builds the Sophgo FSBL with the T-Head toolchain,
> together with the Sophgo U-Boot fork. That build does not support a
> standard GCC toolchain and cannot pack a mainline u-boot.bin into the
> boot image. The documented FSBL build steps therefore follow meta-riscv,
> which provides the board memory map and the FSBL patches needed to build
> with a standard GCC toolchain and to pack mainline U-Boot.
> 
> Most of the boot flow and boot image generation is common to all
> CV18xx/SG200x boards. For now, the documentation lives in the Milk-V Duo
> S board doc. As Yao Zi suggested, a follow-up series will move the
> common parts into a generic SoC document, referenced by the Milk-V Duo,
> Duo 256M and Duo S board docs.
> 
> Hiago and Andrei reviewed these patches internally before submission,
> hence their Acked-by tags. Since they already work with these boards,
> they have agreed to maintain the Duo S support.
> 
> Tested on a Milk-V Duo S.

For the whole series,

Reviewed-by: Yao Zi <me@ziyao.cc>

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
