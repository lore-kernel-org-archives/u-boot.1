Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8A0606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JckbXxBa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aISNoVIo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBF8760EF7;
	Thu, 17 Dec 2026 08:29:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j3B8JRljiB6H; Thu, 17 Dec 2026 08:29:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05FB860B5D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496166;
	b=gqNcJf3tlk1rYPLemff5mGrW+8BJv0KVrSxOHNQodzvddLlqjRAuuVqdGEHaVZVi4xa1
	 dy5h49ClzPnrPsF66ZMnIPTfvHw3kUN7NsBmZ3qtZtkEmB+pbfR15Viacq5CKrWJkX2Ue
	 MauU/pTe1c8u8TBEy8/6OH5OKpe73K9VX5zny0vZZZQwC/shtfmm8PPjhX45QfsRLzsXV
	 +63g6gpS66DMfSlPsssReajwsXDBz7gxyexXeMtYF5fM7uD3ytKJjTZrCfeU8RHdwUXO3
	 jnfWnkQ/dBjt+dY0Ys0LxQpEZgV/0fD6xlR3MIxRT+QI2XaMMWMgaofRMg9+bbXVSLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496166;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fzYyjW+iakWcZpThhH0JzXGUhaa6U8iSAcVnrhxDGok=;
	b=K7qCMtRQvWWj3HlKsnuMwhf15UEPl3C2moLZ3pkjoYW1iaXexjLbT6XFFHwNOEAj2Wxo
	 C1jOmE1+Rzrh7G6yhw0/v1n3gcAa1M4HqaL7h1uOE2Yc1Vo6AnJOmg/RO80sTjz79Cp8B
	 hgs52mq+hOoU/S/UIZtWZY8ZlBUZAdqepbI3h+lmRBQ/vAHrW26L8e/kMRrqt35FvzLp8
	 OobOUK/vMFO0b94t3WooREPM5HqXxFC4JpvePYHEUIDwYMC7eE8Okzoed5AHjbIx+ZNlh
	 RZd+z4RZL6xgkqDnSEgf6DbzRCymgngeBxznOFl4aeteFYacujCkNnDLoXp2/L3pCHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496166;
	bh=fzYyjW+iakWcZpThhH0JzXGUhaa6U8iSAcVnrhxDGok=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JckbXxBavJbHfVBECmWymnrJIXTvAXBW1yxOxB0q7rAq6UQPNlV+kpTNl2G3Fhwcy
	 4bhMJkVZqohKgRVx+cpyk5yp2akXlSUwMoTF194+cXet9g8WJiFjxMYc4Zd/ejP4QD
	 CzvfO230kirJfGcv40bmE2Y+TgVYwR/zQHFKmtqkoCNSLsK1Gt3Bnc96cMoaV14Iq2
	 OckbTuG/sMAv8ypAaTPM++AqhDEtKg/Ps66onBIMjcKzpsOm5eFsKg7qLkFw56rzFv
	 VgeExPFkX0zvCOrRPgswgoCLgcLIU7zI7cdI8DKvUPE1u9Xiyjq7YGjB3sqUl8danU
	 uZob9MalPLVZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 05FB860B5D;
	Thu, 17 Dec 2026 08:29:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 540A71A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 399B2820D6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0iPWxvcD0OS9 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:29:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7FDA2820C2
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=aISNoVIo
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7FDA2820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A5C8B612BC;
 Thu, 17 Dec 2026 08:29:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF921F00936;
 Thu, 17 Dec 2026 08:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496162;
 bh=fzYyjW+iakWcZpThhH0JzXGUhaa6U8iSAcVnrhxDGok=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=aISNoVIo9OTXS5ScklYITuPpWGGg0Ja5KCxzNk8HKavXDXqHHmk2H6QkoGtoS5qiV
 IUIOAmWXooJbjQv9MadSnPLp49cbb+VT7DQXrWtGil1vNYD+M8ClxVjEIlHLMqj0os
 7wMZ/xU60Mkw1yUVgbdNLFloAk9yHYhvlRNnPl/vwSutGQ6HCT9OUDDh1uHhbWaKEs
 7794b/mpt8L5vGq3hH01KjLWtAtpHa/4UfBTzVm+SYrLYUlCEnVABgHy8sfcCMCToY
 pdO1J5FeIduaNc7Sn5fn2q0lVw4xUzzIhqvHO618AORCb4Wgc49zqqPO57DTZ/j3xu
 HfOZEI9C9tPbQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 5/7] arch: arm: dts: remove Lemans EVK override DTS
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, 
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, 
 Hongyang Zhao <hongyang.zhao@thundersoft.com>, 
 Linus Walleij <linusw@kernel.org>
In-Reply-To: <20261202-snagboot-v12-5-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
 <20261202-snagboot-v12-5-ecff58506766@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:58:44 +0530
Message-Id: <179749612461.26825.16654715756196638129.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=344;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=AtjJLyiwk1RRTGPsXUEp6hKiOazyeVr6g+9woMNN0MU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5zrUMmuc0dPTWRybV26y8cKD7ZNX5c7y54gN7lh4w
 T/Lfv2njlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZhIbCcjw1G2WJ1Wo+f/ZeaH
 /9FPEFj3KqFP80Bmq85kzz27nikcO8nwV9BfTuZ2/tNnIgUHfq+8psr341x63h/9rz97L/ke/ne
 9lg8A
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Remove Lemans EVK override dtsi: arch/arm/dts/lemans-evk-u-boot.dtsi
> 
> Memory node is not required as we can read the memory info from SMEM.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
