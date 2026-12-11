Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9657D606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 20:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aQZEqYy/;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=NY1Dj2kl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1395740C2E;
	Fri, 11 Dec 2026 20:48:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gAc1UHdf8GhZ; Fri, 11 Dec 2026 20:47:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9DE9E40C1F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797022079;
	b=Rf1NCaX3gItXn1gC2PVN+i3XlgQ7YcmlyObyO3y5zf8OjvJwrwlR1yThOGau058BD0Dc
	 Rs2p2gunt+uTOR31FkkpAXhHVv5AeFeF91RZrA0q0F8dfzWwTqJDIz9+2htAXGm4wRdaJ
	 flO9P1yPO3mbyT1NZ3PFnyz4xnHfMaNUJe/jRcoFGPNaCT/gKPuAGEHx0onA0Zk8Rqy8a
	 xtug6khDILE3qN0g6xDAceAoRnfCt79aGjuuMOzjSEHUhgdJpNctmdV5Bw5TXrxcdF6l7
	 imur1/wW7g+YNZaAZAUmKZrssvHtoLWW18On1AYm/JdkV1eK0gQ3XheVTiA9LgmIzaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797022079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=V6YEVF6oE72RssYTh0qO8nS8mXpQ/+BuaODr4Hul01c=;
	b=bTlcxRn2FGgpBwPy9Rq3rBpkgqCTf8Flb6hDcXXzAVxhQwwxX0fpWleVKRmRbAHEuKaO
	 OkPCPthJhQ8ffoGh7qbQmlGqWvxlLeWZ8H09kUUz7xcMK3FqnG2MKpI8OOEdy9M4Pm4T/
	 drUDZDbSbQEPwn7VSwvwQzk5todSSOejkYvJk0RC2b6n6Ej/dMIRxY2dQuhHlyAeC/paO
	 XQ6Q45uGrMe+mBDdlXAi3Z8nyDcP9AIwJmHOIzs/tsORYuzbfjp8x+YI5nM380zbwMG2u
	 lwscWRPJzQsCEAo3vhbVhaad/cn08lp2aoxchUNrrF2WO9G9sX3cM3IW2MoSb7tCQ2A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797022079;
	bh=V6YEVF6oE72RssYTh0qO8nS8mXpQ/+BuaODr4Hul01c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aQZEqYy/D3XMw+GwF6NPs6DKyIDEHxW7edsb513r/BmwO04AtQjGXOGQ69tRSO1Ia
	 2DFSM44vQBpokWmuFOeQwd4V2MPCgdDuSte/QI6svRpKawNVC+/uebjgIWjHSfp3w0
	 lZq9DHfKC64uD5bhZ/xnbx/hBybiK5yeia7LYUcH4MJReq1ms1C+pF+5C3LD8UqgzQ
	 eOZ68FFDdEcD27GlPfs2gBuURFh7CMUtNAckydzTHZT90yj6FORGSbLtz06LQ7VTed
	 V/8KVgW/sNz7B1IdX9PEFUZ0YeUDUCikx2eyVW80cr6ZV1OaAxhCRXovbxlTJkW0Uo
	 9TsWZ5c/fMVgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DE9E40C1F;
	Fri, 11 Dec 2026 20:47:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3293B1BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 20:47:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2417680DC1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 20:47:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 23GQf2Vmox5K for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 20:47:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D491B80D1D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.11.138.130
X-Greylist: delayed 77 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 11 Dec 2026 20:47:55 UTC
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=sntech.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256
 header.s=gloria202408 header.b=NY1Dj2kl
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.11.138.130;
 helo=gloria.sntech.de; envelope-from=heiko@sntech.de; receiver=<UNKNOWN> 
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D491B80D1D
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 20:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de; 
 s=gloria202408;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
 bh=V6YEVF6oE72RssYTh0qO8nS8mXpQ/+BuaODr4Hul01c=; b=NY1Dj2klqJzvy/3GJLEIxEW0k5
 GuqkKf9KijEhE1Xili6gMC8yS9r8Y28heWxHt4pOb2UkyieTGdrfUP1vSOnFfiTz6kVoYi3Zc/h6l
 vkXStRNcXFPCnOTJVso8gvDNu5o2LB8s8Q5N8/u2ssXdmp7mmc7g/SgVMnrev8Ofg+FJ7OWLVazmI
 /rDVrh4oAfUi3F/C3R6oH1JkngIKaP0+ZC78hktpCkWQga8BWyn/0WzRguKCCEVD71hxBsuFMgxeF
 JNZVn6QKfhIH0A/x9QSi5r6zx4YsbV2RzJvk6oSUJ1mIMZ31Mr+N4Ya3sCwcw7dWsbJbtaB2uAJMs
 nXNwRmbA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Peter Robinson <pbrobinson@gmail.com>,
 Matthias Brugger <mbrugger@suse.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>, Anshul Dalal <anshuld@ti.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Johan Jonker <jbx6244@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>, Yixun Lan <dlan@kernel.org>,
 Simon Glass <sjg@chromium.org>,
 Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>,
 Anders Roxell <anders.roxell@linaro.org>, u-boot@lists.u-boot-project.org,
 duwe@lst.de, Torsten Duwe <duwe@lst.de>
Subject: Re: [PATCH v2 0/4] Almost complete Raspberry Pi 5 support
Date: Fri, 11 Dec 2026 21:47:39 +0100
Message-ID: <6BGXxdOVRza9pjaSkwQ2Nw@sntech.de>
In-Reply-To: <j3anm_eGRn63EvpXwnr5Cw@sntech.de>
References: <20261211192538.48AD568C7B@verein.lst.de>
 <j3anm_eGRn63EvpXwnr5Cw@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Freitag, 11. Dezember 2026, 21:46:14 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Heiko St=C3=BCbner:
> Hi Torsten,
>=20
> Am Freitag, 11. Dezember 2026, 20:25:38 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Torsten Duwe:
> > Hi,
> >=20
> > The NVMe part is now completely merged, and the board_late_init()
> > has indeed turned out to be unneccessary.
> >=20
> > The remaining patches are simply the RP1 components for their
> > respective subsystems and the trivial enablement of DWC3 in the
> > config.
> >=20
> > Changes of the patches themselves are due to the substantial feedback
> > by Simon and Anders. Some header file additions were (meanwhile)
> > superfluous and thus got dropped.
> >=20
> > With this series, USB should work now, ethernet is still pending.
> > Remember to apply the fix[1][2]!
>=20
> can you maybe trim down your recipient list a bit?
>=20
> Not sure why I made that list, but I'm generally not that interested
> in non-Rockchip SoCs, so I guess shouldn't be part of any relevant
> maintainer entries ;-) .

I take everything back ... wasn't in the list, but was somehow parsing
my u-boot list archive without realizing I'm in the wrong folder.

I guess that teaches me to sleep more ;-)

Sorry about that
Heiko


