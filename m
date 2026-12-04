Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8FD606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rblioPti;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4mm5x89
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BD5440ED1;
	Fri,  4 Dec 2026 18:15:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bqLNQa1k9B3t; Fri,  4 Dec 2026 18:15:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA9C540ED2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408138;
	b=quG3vUMtmNYfqJPpgJ7uVcXGVxdEDMReIEjPcgzlGJ1dL+9jKArG6wQ+yOg7lVVLxxel
	 R7AnFVS35z97q5gzMMfiQLm2pN9dJd6UsISKAMNerNqUHeNNElwyKoPcP59UdTvCq5zoE
	 p5PLVXZo8bBLsLJflxLI7LiRZKGDxoRIDcTDHTikGp66/c4LSJhJuO/YHRdX4eJGBcM0R
	 r3k8klb5VDt3hUMKBeLlY074V8ZHDyP4s9k/nYEef5HRm7jxS5iKx8YmUt3/ZzOL0osNQ
	 oCZ3cirUVsIptvyyrhmN86zpPwR0PWu+GSIByfru4gYvH0askQC4F2R996KA0agcFtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408138;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rN0x7uaI+UheSgrqRLmtEqaDTdS/d/11raV0ylbLGuw=;
	b=A2SPmDyfrPNUEm5LfJQHVjliSYfaj1Pd+hn2Nun1mAblLRHqG/GqXrIr66WgcLvAJDnt
	 0RbdIdH1bFAE+h06eYcWxC4pv/V470ajgA/k+By5owwk7aiqQ0YQ7Qmh2iiX5pj03yo1g
	 RCXzPT2zSazo+aSlgl/HJHo6mif3wkwOl2yErLhQC1/Lc3PqMrKWr2syip0LB4og0ePNH
	 lD+3KN4+w/654IFLUZZxoZ3Qpi/Gm403vJRC6EdYdK47xwldrjGlYzTDUHimU5nbosGmE
	 sciBwfvXwWECk5zRvJG+rt7z+LcYo9bG1mV2VyriZ9nBUZV2YjrVxfRWzR7WgiKSJRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408138;
	bh=rN0x7uaI+UheSgrqRLmtEqaDTdS/d/11raV0ylbLGuw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rblioPtigzeeOPrizfI7XUV2/VacWCdkPyvdPYFNgUdGKW5qElmC42WLGFfW2h1X9
	 xAXiGXTzYppdqpORJxzB8CVKPw0nNsmuTlmmHkqBEks9SaK8OCX5FE64uHFqxBfEDw
	 lBqJHfoeukVY2ygDpY2FBVDmShe8+dd1taGZpDCpRm2puBGNGUAqDtRZ4ZY4OJRAnQ
	 I30JdtFa2Smyor4Que5AdvEeMEHklxu0pJB2X/osm3wtpHMU6EyC1FE5JhsTL5pyZ1
	 bCMlf25HBzXhPi7G6HIc3cRzYUFci8h/Gq9zyi0Q5vKysCmqCwHEFxriHAyxIoihAD
	 xx4eRq/13ZSlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA9C540ED2;
	Fri,  4 Dec 2026 18:15:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 56B1B9D5
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:15:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C9BB440A45
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xgsXqh3R3-fh for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:14:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C9ECE40107
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=W4mm5x89
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9ECE40107
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:51 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so11728835e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796404489; x=1797009289;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rN0x7uaI+UheSgrqRLmtEqaDTdS/d/11raV0ylbLGuw=;
 b=W4mm5x89HMZ66IFnWWIBhAow1xGhR8X8Fke+uoJj0IdhSiXugc65t8a5KwHGzOuMgL
 8d6LNBQV3N8uIxQCBETvKG0qSD9OnnJV6jzCWlrsvZRaeSCPFvGqj3n6k+bD6TRT9PSx
 ZbxyCF6U04Morde8qd0t6ztxZFDkJkee/5XdYUlNAik71M6YxBW/2gfjJXJVThAcWJMf
 xqOD8yIEbyzPuovGrbRngPb4MXsaFrOpFUpXV6Yjirpenct7bV3xJXEigcqqP8sMhC2j
 SOBCGi7oNf1oeIpyIgn9XcCPhYR55P92CygIwZbpAiXYGtgUpIMIz8Wr13+8pLVPlnpv
 Fo9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404489; x=1797009289;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rN0x7uaI+UheSgrqRLmtEqaDTdS/d/11raV0ylbLGuw=;
 b=gFmg2pUEcvIJPs3h0ChpeL3I9cyLOW8CZSEDLFHwcNaUHuXOk1VsMZTSKfBc/XbE+R
 htGY1Na0XdLi7sUzvTYsoemehZvD2gftgcrt/XnJvBc8s/ttfGMenQG43dTa6cN8rivs
 nyAut3v+RkzN8PyuyAAHtFgqpIUwA6QgcoFsxGMWw+wWv52ueyKP00xHHC3igJdiDzZz
 vzAZY6MVJSofxqtyU1jKDWoACxhR3lUBSY7IuW6Y1gptpwTQmi7YLRrtdJgDOQqvjxe6
 ZbCCRAtq9yEf+jwgSjjEu6ezfQhSg+2c0Zcit/055JTzXw+kP6i9d1EAaYxRAwgb7C5n
 7WCw==
X-Forwarded-Encrypted: i=1;
 AL+hErH9pVGVYuPnif/VYK0OqU2l1wwlGaenpOvIoxcURzeQoR85hxbuver+wXw1F1ierSCNMKKgyPM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+Kl+R7SLNWRLhj5aE4c9e5xFTZJVMRm8fR66CRq5w31XwctGLI
 zYfg2tbtwnP2NUNuvRi835+95pUvUos+Gdhd04Ia38EFN6sT+k07kZEz
X-Gm-Gg: AZFdTZetRBNWd/cJKTD3Z+/EKlxzkV1A3uwcjCyU6mJH/wWPg5+yiByLwhtnFTE1Xfm
 nK/FsuhX5/oMljzmiN8xTkJcnx6ot5lTyqAccCxs8RR1/SkvBQRxlUBMomKfPn2SoPYaWMceTgP
 0EHXU+DgQ5OvqXy+XvYcA3zEZHSQp3aHqfK15UAs6dXU0lsCjL+ckguxErMdNFrxaYQoVHqOrbW
 RQFvb66JJOsDhigv9xyLPTasQV4GpunUPgWNTvPr/edXSH01AQBST3PZrcX3PsZX/gz8nKNjDBW
 9PfbETDQayXHX8CUjP+/dJPwoHCynCN4yuJPjj9y1Orxgb/aJIn2tHaKNcsDSVi3eNpqiwHvVsC
 9gX1vgy3UcuKPFMdb+5a4+r91f8Q7c+e3lnBSYgXXQAy00eCnfrfH+eG88BgKZwSkZ+owh6d/3x
 MLZlrhapuJ/G2VS5JZFFhvXFKo/P/gvrZ9cCezeGd3A7vhCXpxV7qB5lR6qBWz2fBONcXUV5d+S
 PA/UxxUdo4Q6i+jUvB7QJEYLdN7dzlTF59oBwwCiQZZmAt/xsbkr3RVm/fsLL1K1m7NoVmYyPXX
 7kSPGOjHfnQqXvQtJWk7IBES1atJz+keQu9OG3QM5YYkkCJAJnH56hu7Ok1TbpOKpDN/+ec+0KS
 6y0t3nM4cgSS0ukhzoWXsu1D693sWnGPM8w==
X-Received: by 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id
 5b1f17b1804b1-4bbeb8c92b2mr52940655e9.24.1796404489409; 
 Fri, 04 Dec 2026 09:14:49 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm5869388f8f.14.2026.12.04.09.14.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:14:49 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Subject: [PATCH 0/3] fastboot: NAND flashing fixes, keep UBI erase counters
Date: Fri, 04 Dec 2026 17:14:43 +0000
Message-Id: <20261204-fastboot-nand-v1-0-ca2c67e58c99@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWhfiKuIhYtU8ailU6JpHF3x
 fJbvBeB0RMy9FkEjycxOZtQ5hlMq7ILCpqTQRayLWVRC6M4aOeCsMrOQndGSVM1XdtoSM3u0dD
 1/YbxNx96wym8E7jvB3ZCQjJxAAAA
X-Change-ID: 20261204-fastboot-nand-b8fa2f35865b
To: Sean Anderson <sean.anderson@linux.dev>, 
 qianfan Zhao <qianfanguijin@163.com>, u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Steve Rae <srae@broadcom.com>, 
 Maxime Ripard <maxime.ripard@free-electrons.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404485; l=1914;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=aK9Lmx+kosuNR0aoMOwiQnT6xBN96sy1hPASzeGShKY=;
 b=nJqR3tYCw2r2UDvdlFnpu70lrOk4/61wzio6B4QpKhnTh5InES+LkEMSRp3z7Fx/TNBhZLGG7
 c3h+SO/LhUkDgzZZl/lB33RAHbmLqUw8ZrNpub+r14AzHV3w8wTL3ni
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello there,

three changes to fastboot's NAND flashing, from flashing a UBI image
into the MLC NAND of a NextThing Co. CHIP the way its vendor tools
did.

The first two are fixes. image-sparse sizes its bounce buffer in
blocks, which comes to 256 MiB with 16 KiB NAND pages, so no sparse
image could be flashed there at all; and fastboot's NAND reserve()
never counted bad blocks, so a DONT_CARE chunk over a bad block moved
the rest of the image.

The third is new and optional: like ubiformat, 'fastboot erase' and
'fastboot flash' keep a UBI partition's erase counters instead of
starting them over.

The CHIP itself needs more (SLC mode for its MLC NAND, in a separate
series), but these three don't depend on it.

How these were made: I developed them with an LLM coding assistant
(Claude). It wrote most of the code and the commit messages, and ran
the builds and the tests on my CHIP, over its serial console and FEL,
under my direction. I decided what to change, reviewed the patches
and the results, and I'm responsible for them, hence my
Signed-off-by. U-Boot has no rule on this yet, so I followed Linux's
Documentation/process/generated-content.rst and say it here rather
than in an Assisted-by: trailer, which U-Boot's checkpatch doesn't
know.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Filippo Falezza (3):
      lib: image-sparse: Cap the bounce buffer at 8 MiB
      fastboot: nand: Count bad blocks in reserve()
      fastboot: nand: Keep the UBI erase counters

 drivers/fastboot/Kconfig   |  13 +++
 drivers/fastboot/fb_nand.c | 256 ++++++++++++++++++++++++++++++++++++++++++---
 lib/image-sparse.c         |   9 +-
 3 files changed, 265 insertions(+), 13 deletions(-)
---
base-commit: 592f30997f6cd294ca04a9e6f0066f075659c0a1
change-id: 20261204-fastboot-nand-b8fa2f35865b

Best regards,
--  
Filippo Falezza <effeffe99@gmail.com>

