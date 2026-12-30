Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F585606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 06:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Vd0zScOZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqoCt/lN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 351F480795;
	Wed, 30 Dec 2026 06:41:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mFz4QYHrsbdv; Wed, 30 Dec 2026 06:41:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4D8A78064A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798612917;
	b=TjB4yoTZP/nBDZprzDPVVb2F8SwRHV8PffYqZCzR3b9QtvAz72bgPVqVc/NXLiQK/lPi
	 bxz+gfXbgz+nCy0pM9FGYK7Md22Gp9eO87rrYMM+ywEliAhYPIsRHmtp6wgT6377cFkkY
	 4pOUmA/fT4C/F6M6N95MjY2hzpSLga32D97vTYWTTBokVPjmg6HfdjkLiu9v4e+l1BIfS
	 AK60SoCevQXbyI4dPRvCZxd1LEhDUqHBVuwlgrp5WMPMc6KgTA3f4iWoMU0Fgz2CQ+Chj
	 196r8At++qSPpvcQUKRm8urLuJqcuiy3Wm2eUG40dBVUQzYzX37+E0RsLbNeSpXhHMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798612917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=F6kQiqkZzi4iXKezmO1zqZJNWqKYlFycZ16FAwxIgQ0=;
	b=ZY8QCCIUJhEXSXyZuxdExpEwnLnY3N8qD9FYKRpu3fgWe9cfOHRdJwwVBRGauDrbTikZ
	 jeuGLqq4mlb7OVOUcd5L/R9+o6Z8kPky+jSiyeVxzkU+PB2wLA24OLfX9di4MY8ZhZxNn
	 z8E/d3dxYuAA2RCyUlJmivR0m0dURwevCMjEROnMDBqSdoptn6k9oZ/8l6AIyjljNcC39
	 rwa2y7Mrz5/e/tOH9imx6fuHtwpgFsQ8uvBD3M9p1BuW5vMPqLcniI9jmuOS0IDourO/F
	 QRInMa6n/XtHhsoFI+pdVQV9qg49Oz6zm/qwkHCDQtf98x17oQtwaGMpgegA/stQLiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798612917;
	bh=F6kQiqkZzi4iXKezmO1zqZJNWqKYlFycZ16FAwxIgQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vd0zScOZ8DwPRNugIWMi5dEg7COwfsn1syRc9Ng24CNpedIMi5pk03UJbzpGJXHAU
	 V4B2qyl7Zsf0OIRAcSb8r3ifYOSmxTMvz7F8bDmSzRkI0KsnTDa72Ijvpxk3lZtmX0
	 wYdrCEmXAQ4sQiVp/NKjOT3Fb5ZQKjpDRjj5lHsKyiAMRp2bUctRU//aD/UsoJweUD
	 sk+3RL8Uq0/RC619eRbx/cCfFvFRm8EgmEFKaK63oAwKIQnuaA951V4dFAey67zhFe
	 w/k2hOpbPw4cLPbpL+THxpNddeq0Tw8xzRP/nKe1Xvv2ssGLPgAwNBkJHaNm9S5S/O
	 7BmKQ5PDX2CIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D8A78064A;
	Wed, 30 Dec 2026 06:41:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 833B83F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:41:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 808D44035C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:41:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J1WiPQ3rTJcV for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 06:41:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9E5C94035A
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=eqoCt/lN
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9E5C94035A
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 06:41:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BCD4A6123E;
 Wed, 30 Dec 2026 06:41:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617151F000D9;
 Wed, 30 Dec 2026 06:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612911;
 bh=F6kQiqkZzi4iXKezmO1zqZJNWqKYlFycZ16FAwxIgQ0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=eqoCt/lNG3FGmWLx91kYpa8H5R2JW29ZFy8/ddWtgptHSIA79CseqYD3eO3Dg7Qve
 sLbC5Yt3bXl+WyjSQh5YbLGcDo+XZQ2lTgNMuX42ghZEkwC9Tc8ySCgHEJ8QsgNMdN
 F2WTi1A+xoIL2AZe/1AsI2wr0SAfJeonuNwBj0UPuNHjzHL7PDkyBUPZhpIHi1s26f
 +WDMBgeXbNfKF60LMIFVYB7RnIPUGY5KSpavK9MvmQsshJvc5CVq8V05DOcsiXIeLk
 dwpK7QU3d6PlBAp1xrP43R5Kck5HO3wxODk4ZyykzNqMo61JJ+5UWVBCXU+C87oTvp
 EWpwt3Uag46xQ==
From: Yixun Lan <dlan@kernel.org>
To: Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>, E Shattow <e@freeshell.de>,
 Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Yao Zi <me@ziyao.cc>,
 Guodong Xu <guodong.xu@linux.dev>, Raymond Mao <raymond.mao@riscstar.com>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2] spacemit: k1: add Milk-V Jupiter
Date: Wed, 30 Dec 2026 14:41:39 +0800
Message-ID: <179861283191.155863.9717257815781250528.b4-ty@b4>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226043802.525206-1-alan.tseng.cs@gmail.com>
References: <20261226043802.525206-1-alan.tseng.cs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 26 Dec 2026 12:38:02 +0800, Hung-Chun Tseng wrote:
> The SPL already maps the Milk-V Jupiter EEPROM product name
> "k1-x_milkv-jupiter" to "spacemit/k1-milkv-jupiter", and the upstream
> device tree for the board is in dts/upstream, but the board is not in
> CONFIG_OF_LIST. board_fit_config_name_match() therefore finds no
> configuration for it and U-Boot proper starts with the default
> (Banana Pi BPI-F3) device tree.
> 
> [...]

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!
(with slightly adjust commit message and comments)

[1/1] spacemit: k1: add Milk-V Jupiter
      commit cc1406a54eeb0a81a932fb50e792abdc1c6e0331

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
