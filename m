Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889F4606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cFcbIYkB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH2dSnhP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3987D60B5D;
	Thu, 17 Dec 2026 08:29:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ArmvX07EoCMX; Thu, 17 Dec 2026 08:28:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D36B60665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496139;
	b=U9BNcMV529KkDYR6gHrhpBzkQqzY+zIKn4mPvwb51GBmznbjz8iPzTGkHklCPGG2dRwK
	 I6Td4km8IlMIGe5f+pst06lZ7p1mkEYmfBngFRYz5eWMKTbDrJCDeC4BDpFPVql9TgS4F
	 T/f+Ev7snvzDOmC0kOLm+XwCfzbcPeQd1plxZ3AA8bmHlXTbAUZ/yixUXz2muoi5YrbgB
	 KHasYaglgD6L18GomATW4ELdmlNm/SC2JKbqsnnbnSRnXi2ErUvl9CpmSMlsgnFLOWhGJ
	 KMH1xz2QHdGX48Pccb6355wy1UG4d1/yttUbNdNg5v+cEkzWjKb8QI5t5Vrh4t6LXLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MQQO6UaBazZw8WUnPD3UDPY1mpFJ4uIv/ZGewtKmeus=;
	b=pNcvm2CicrxfCwtsveJpYhIfcKzM37ASRYxJfQpSa8Be8s7y8B6erQ3plTTEDed9qJ4F
	 +1OT0jnrwDT/tvK7guwBnDJDiiH2BIET7gCO0WowK/L1iv67CRFNPvmLvh3HtgIJ0ctHj
	 chR4gLyBKwHCB+zaZsZUssmrEcTL4By3SaTiP0KlOk+npKcTTloNVgohlw0pjBu3QIx99
	 lEHJW9FPMyRLYm8pvaE3lzcL/z3edfOZtOEKtZlMjUA/FJ/r+J+ggq94cf5Q6h7do92O/
	 a+MUamdrK7kv/CrdMOQQ8Qzphnj4P/jvUxD567uorJdTQGAZ2vC5iSL3l8mhdZyKJiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496139;
	bh=MQQO6UaBazZw8WUnPD3UDPY1mpFJ4uIv/ZGewtKmeus=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cFcbIYkBkhglrvJdmrwoLQCS7WwQgy7dMlySawDcawZzds/qU7x9RBgY7ZpNloIDv
	 xpXOpMZX8tutVBbkeWZ/yvmwQE5hlRcQ9tfVGlzUnY8buQGYECjLky1hmzZkwwZ/WD
	 90qVn2v8XPv8WIfsOWgYdgm6xBPgpNm75PrEaQd7KHxCGO58dHYoViIfXmRXy+Eo7B
	 excyywW7jLnSNu7PR3fRtoEa1h6KwKBwaeDu02/HYORxJ2R9oBgKaurzCa3nZzfkpn
	 gSXxfyHHTZs9/wDRJM3DIRcfnZxbb3Xi00FGOw+bqwwIHra+zrrFN+aZIiPZez5jM2
	 KcN3bnjSOobBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D36B60665;
	Thu, 17 Dec 2026 08:28:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DACE75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:28:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7FD70820D6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:28:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hdid8yH7H57i for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:28:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74318820C2
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=UH2dSnhP
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 74318820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:28:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 22146611B9;
 Thu, 17 Dec 2026 08:28:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28CAB1F01564;
 Thu, 17 Dec 2026 08:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496135;
 bh=MQQO6UaBazZw8WUnPD3UDPY1mpFJ4uIv/ZGewtKmeus=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=UH2dSnhP4T0FVcTR0QekyuFHfFCzUg8yeWAKR0mrIH9mkgWb7mz3gyQXm27aC5UJK
 WUF2rWJO6NW80N0PLyeDgaa44AZpcDFrx/1bOFLP/4/gnArfB4UK9sKYnT1x1RBVb9
 50RqO7goubeZ3fS/InYtjxhBsbZwWrWGunOJUBvD2A1qZioNkCiABRI6f29H8ITOOq
 EksZcr2DuHwXsHP0wmRRTo1WJez78sSRlXG6CE38cgx4jpdIk3yvHm2QvRJEWWFnJ+
 JWKM8VbNFgDSFukS0tPFzfkuvr9ritNqHPTh1UW3WMLD+/xKot6bMt0j8Ckq7w9Vz8
 KqcnVP6WpwCxg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 1/7] arm: snapdragon: Make SYSRESET_PSCI optional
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
 Linus Walleij <linusw@kernel.org>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
In-Reply-To: <20261202-snagboot-v12-1-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
 <20261202-snagboot-v12-1-ecff58506766@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:58:44 +0530
Message-Id: <179749612461.26825.10398578784109386103.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=408;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=/NElIR33h6Y3xhSDgKOvj41uYs3zUGNixG0QMjpcdf4=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV59oHSd+48H6XY158tmOmvtk5LmchedakuX19fCLM8
 TPFLIw6SlkYxLgYZMUUWVK/fpu2TehfbajVCR6YOaxMIEMYuDgFYCJsvxn+6XJunZnobmooyvlL
 +caeFpnrXuyVSxYf1bd9eGbVz7tszYwM1yJvT4nrCwpKbDj3X3iqUeBr60b5VemWly2ZDj5775X
 ODwA=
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> In snagboot mode, there is no PSCI firmware and U-Boot will crash if it
> attempts to make PSCI calls so disable it in this case.
> 
> Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
