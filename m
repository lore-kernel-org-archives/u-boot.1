Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DA7606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KypJ/kXY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3Jh3Tmq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC765410B6;
	Thu, 17 Dec 2026 13:32:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Ky6oZIkuiLf; Thu, 17 Dec 2026 13:32:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A905C410A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514379;
	b=S8czdSk+ZM+ElItbjsUZ2KZQed/F+pMzNjOwHGu4axpyP6Xhkmq0wxAg2SEO4N3UlzQt
	 AxkiMOyFNhFSUwBgDX6M+Q3vbvBjSFaZ5gk7ca+aiCXK/J6VVjstV8y6XtQNBBI+oh29T
	 tyLE42g0JDgStQ0QSUCPxaVT9xeEq1Lc1o6gtnbm8BIshuQsfugTMSUcLrCb0i8ulqrRQ
	 e+7Exfj9vXElhu7MfgadCux+oIKK+m77ALMZi4r4JhrOrrEiZMQt09NbpB8OUS8SfMLX+
	 lga4i9lNQi8C3UdKEsL4ljcdm3Duvw8t2VegnyoPDX4J2doJB7zydbrSe8ndKdV24yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514379;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VSGaUyd8eEx0G/tn0cjLXIryncS8hNJ52D272+0G4+c=;
	b=c+363VJT1YlEiwIYYqEtjXq2Gt/WD2S5d3NSEpHRLqupBpZ9SNiI06u1Ahk2s/HkBZq3
	 i91H3Fplw/G7EEKmGndN4z+V81/D4R7SfsQYt57/juHTmDCsb9d972OSTTmi1aF/18/24
	 qb4il0o2sZmcm1YWxYHoRrLvqOotr5s49QDHTqwmpI7nodwq8CO1WHBTlzM/7GHwLg3FQ
	 AoVFTzstlXkFe7R4AU7LmlxaWk4TijIwVsR5HJcpjl5FneYYlIvxg9x5qgU+C5sao8pmJ
	 ImbCgAfOeH4GUI7xlDuytDI3AnCprWhnNMU3HCkHDikit1wEe7rPEl+cN3RRLCBXkAw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514379;
	bh=VSGaUyd8eEx0G/tn0cjLXIryncS8hNJ52D272+0G4+c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KypJ/kXYfZS1jzmSAruCmaQEUAlYo2fE6Hy7eC5R1J8K4lRyYn8hLbRvDY/V0CwtX
	 ktp8jTmn1edfE4Vv6grTp0gesw7ANh459kXDhID7ZEKAcCdCIOpbPLqBvluurStmV9
	 2kmABXHiORMoCgjzOGFDHqOsbGHEnUWeI4UJ6RZ+hG7eI0uxhYyu5E012PLKrxH3Hr
	 wmqcrOM1ILv2X2aGRIuHjKP6Y7MyfdqFU2Uzjwln2zXFmhhQAX+OrGuIYEgrS+zPBg
	 UGILtAyrdhQ5rPpn5N6DbOMemWQI34W/+cxGxaNVDWwQpQXWpNkOW3dShAFaXMrTjh
	 bDBvePA+GiC9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A905C410A8;
	Thu, 17 Dec 2026 13:32:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 95E5225C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:25:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 87E9D820D6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:25:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mH_-CWYdbW_d for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:25:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F0DF4820C2
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=D3Jh3Tmq
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F0DF4820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:25:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 28BB0412E6;
 Thu, 17 Dec 2026 08:25:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5E91F00936;
 Thu, 17 Dec 2026 08:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495942;
 bh=VSGaUyd8eEx0G/tn0cjLXIryncS8hNJ52D272+0G4+c=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=D3Jh3TmqgZL89JNFN2ECGe9BtQJf2XNnGdJP8yUrQKEJXLVAT3AEZMS505yivH8k0
 tNOpixzs+qnXEmd4gbV8xkMGhcSssiQ1Rh+6zBiffrBMbp8x6I6UJKtDPJWghGikWh
 2KgOKOzbhZrfFNRNxxcYOnQzCGw3ozwOrKu/BThphT2w7J9DfNvpIyMf12rUHuC8BD
 hLBCcUZiK7Sw5IHAAZ6oNpIQWCokeWNUFqNiLKilpoeBiBh+UgwhXQ73sjjGcYGMgl
 M8/o8urm42gLUjVcFikxH2mMZLOA0C2ErHrFVnfW76ObtRjH1wKGgfiJ3/5r19rWPB
 t5w/OjLq+qQKA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 2/6] ufs: qcom: add SPL_UFS_QCOM Kconfig and SPL
 build support
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>, 
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Martin Herren <sputnik@on-the-web.ch>, Julien Masson <jmasson@baylibre.com>, 
 =?utf-8?q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
In-Reply-To: <20261215-spl_ufs-v6-2-4059f4af7bfc@oss.qualcomm.com>
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
 <20261215-spl_ufs-v6-2-4059f4af7bfc@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:55:28 +0530
Message-Id: <179749592866.26825.5650817363286725079.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=702;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=GfgI2GpTyyStbql9BQsFpULEPy0gJOrsLRVFNr9xF/A=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV51QzPPdbrL41K333iRqHOzNSX1p9c3oeXh0/ISLxu
 LnchwrTjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE9gQLk4BmMi9vYwMZz/I+tRofE477s40
 izdN6Vldx2FVwXwP3lWv22cY72RezPCTke1W4aQZaxdy/Jb4PVOg95XDj32MPRrzmF798y6917m
 fAwA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a new SPL_UFS_QCOM Kconfig option to allow the Qualcomm UFS
> host controller driver to be built for SPL on Snapdragon platforms.
> 
> Switch the ufs-qcom.o Makefile rule to use the $(PHASE_) prefix
> macro so that the correct config symbol (UFS_QCOM/SPL_UFS_QCOM) is
> selected automatically depending on whether SPL or U-Boot proper is
> being compiled.
> 
> Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
