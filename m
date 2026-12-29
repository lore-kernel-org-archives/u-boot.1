Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC92606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fVra6s63;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=T2+KwYnX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2317540500;
	Tue, 29 Dec 2026 20:10:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uOEkjNvhpUha; Tue, 29 Dec 2026 20:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C0A11404A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575013;
	b=iDJG7MdyDGDA67tUQh0yv4ZwmLygJxoGXo6gZfLSbvNH8nFsyqvBW5ZCr4Gc/eu2PPUM
	 mXag7DYVA8SUjTBcY4Fnzp5HUfcm1GSMXEDmuVrXqnUhb55rJ3jZSnh6KgYN3xx0YMfFi
	 A4F2eWeKMaenvgEsIrt9rJNo2KuhtMMIVHy2Fcl3nbL1+3wV1tUkIOa4V1mWhpp1YzEbp
	 DWjEmtpcpkrgJVjwCjO7HG8PLMfBF5P1GNeCC1dIVMEmmYncJuQV3xZPCp45X9ZX7rWTD
	 4tP1y9JJO36em0tWMgXcP9tVUz+xCK0Ipw9I5t9cFOKf/irQF9BqZqml0NvtjhdXh5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oEK7Zne1LpDAg7Gl0JC6PfemihLKXmypILXv31Sbkec=;
	b=CxDQpDIJu7corJ//PO4DbzhWcmLpvWyVL8R5CxosQjKCFK/WhTKC2miLWFxheezQQ7Fc
	 6bD4ZFLi38gQFy60+P2ZXcWfhGT/Uj9+j7C+2gOxtb3P5q8GpEd5Dl3zxBofvnr+4Rily
	 Nyer0TqAWK2hvmdpc3I4dbwkFshqD9BpiOATenBUE+lZkkqHa/mXuKYYqkY2iP+nZenwM
	 XdIzPCalZMXwiX6u25qmsfzQYgURI42llPiDy+xGSXYuKtjeIBxIBGeBC1PZLIAKg1mQf
	 0gPOSda0vt1201Qg8Dkilozm3ojUbxkbZtdZdj+oLWTQ9rUQ/AZ1kmot7hkHXqbXMyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575013;
	bh=oEK7Zne1LpDAg7Gl0JC6PfemihLKXmypILXv31Sbkec=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fVra6s63ojyYqpJhyH0ov5tVlI6t93mBa/Uzb0pG8qtqvfPezl2OWtgiPbxzz50US
	 dok58dz5N08vcD2dzV0jaXZvfm9OH1cfpK0Tsm3Psyo7Fdt+uPexbUdlQ87vuhEtub
	 QSDiaqM+lVTuKPhwtWbvQouz4RSsnz94TUOmVFZFd2g/hrqoAioIwO7RtqQsusgL1L
	 YXY8wXY57C4AfkU1KC72VLul8iNdGW3d25QztcNOkufbpxyoSTle1DN2TURXcfxhcE
	 8XHy9NYvPofv9Gdn4OWytpWfIIOwbz9ICWQTDz55XXZA6x/1USjQ6+kqJcc1JZM35m
	 0hpZw9fm9xT8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0A11404A8;
	Tue, 29 Dec 2026 20:10:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 37C3943
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1DD13401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rnDSrbI8yadv for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BFA8040127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=T2+KwYnX
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BFA8040127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:11 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so44720515e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575009; x=1799179809;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oEK7Zne1LpDAg7Gl0JC6PfemihLKXmypILXv31Sbkec=;
 b=T2+KwYnXlLZAm3trD/soq/S+Ct61yRieWgualsisFPZFn6iocHnwLGfTboU79LLT9I
 mTm0JewBNfLGQXjnbpO+KqMp9Tgb+cDemAqqdtmMovfbbZIdc7XZEbKpTbjT4/63wnqi
 9rHP+mwKzevRKQPABVYNK/xlcA2CY3ylWpnDo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575009; x=1799179809;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oEK7Zne1LpDAg7Gl0JC6PfemihLKXmypILXv31Sbkec=;
 b=g2X0C/eVxx76s2axJ0urdTZ2rAX6O2/C4WYAvb0fN9BZaErtAsJYhcULO9mdrd34OG
 xRhN3wEdomOfz//ZARi/NNj1zhwGBUy/4yyOZL+YJ+i6ltJEe+SVRLU2/r7vWde1Oikt
 TG71dS21vprBy7Zc85iWmve0kJYVlc/7xz6yvind0aOiEOzbJ2fwPG5JlykcoLsftku2
 CrpIRnXD1mfKDK7sC/hHORdGXNRDxLlJCNHV2SiIffKAPUY0x5zGXUdzeh7DcdPiGhiW
 ZFT4zSlzx6n5YxaNIJ8wH3uslTfrWS9l0dWTtBP21+Mi+d+HQJPoKvD8AyiaOgm0Pf+T
 ffEA==
X-Gm-Message-State: AB4q+uGFCgJPgmV29onkwGCMHG/Bb6VKORYE0+CtfnR/GgwRpekmUObh
 9h6ezSGlxk1ZPBZ/JcpaWpbt4pmH0T97g58OK8eMwozz/3e3wpfkDNoqOgCSxrsb7jmVTyS5W7G
 Q/t0X97g=
X-Gm-Gg: AZFdTZcCs660xFQBUkLA0nDz7CLSb2nTW/Pryh1Pw9xwv8oT6S5zAni7vchfIWUwKOT
 C40Y257jU3uk4zuV8gPppDEoN2vGIhlHUSf3D61qOhUq9UbMFB0BggCP2mXHhfQRNLGUI9gJwnF
 COiHL5HW6RMeLIZVWizXOpWFwEBL/Gkzr4O1tOdS0AvIjg1vkuoGsNo0knwa0wy6c5Apo59A6by
 iiAKTwn0/ejN9gkkySg43UKec2YhddS/x94HAUsr0OjHPRy4byxvM4grEvOHmwLkqQ6WoXEJskk
 +Zx4NG39HhtAifiW3vOscUWe4QHoRzwRhzBd43GIW1cAIQUqXZt5CjTzDlH4ip/wsKlGNok2oSC
 j4EBlaIL3TYy7HvA+RnfWjK9dqOle+nI/Wk9Y3uTgJw/XPVvofme0rtSYdqY5+C7t8KmWMXhtAz
 a1JzJkE0BjPlzevWfBHD0lF7pJHVbH8h6RpzjrsgmM1eT+kGw345kWH5mbrVgAUdBwMhCP+Zkn2
 1TnyUUPO3iSc5W65QdlWxTA8RbNyd6ZQjVhnvOm5oQXIFTlFvIv4RrQm6jIzJSWcxL99vc07xcw
 yoLowQRc8gI1uks10LM7HaSIsuaCwRnnegq83XoyFJjVEVZIilBR0WnQSxAN0wopTAe+1WfU1q5
 ptfIU/vLdpdtkz8IySNUYLyXSDGCqGCh+U9rBT+3CU83+4DuR0fdJJ1XhLCT5SPXJWUiDeY68Ol
 9nI5VwZjdQyahb3vTtKPikf15e0l3znRgnSuA5wGT8ZJFE
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id
 5b1f17b1804b1-4bdd38b46famr239292495e9.24.1798575009505; 
 Tue, 29 Dec 2026 12:10:09 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm495423445e9.10.2026.12.29.12.10.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:10:09 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Claudiu Beznea <claudiu.beznea@microchip.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 0/7] clk: parent accounting fixes and i.MX8MN video clocks
Date: Tue, 29 Dec 2026 21:09:42 +0100
Message-ID: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series makes the clock framework account for the parents of the
critical clocks and of the reparented ones, and adds the
CLK_OPS_PARENT_ENABLE flag, following what Linux does. On top of that,
it adds the video clocks of the i.MX8MN.

This series was part of "Support display on the BSH SMM S2/PRO
boards" [1], then split per subsystem as requested by Fabio
Estevam [2]. It does not depend on the others. A branch with all of
them applied is available at [3].

Tested on the BSH SMM S2 PRO and on the Engicam i.Core MX8M Plus FE
C.TOUCH 2.0 (i.MX8MP), the latter with the branch at [4].

[1] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amarulasolutions.com
[2] https://lore.kernel.org/r/CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com
[3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v5
[4] https://github.com/passgat/u-boot/tree/imx8mp-icore-fe-ctouch2-display

Changes in v5:
- Add a sandbox test
- Add patch
- Add sandbox tests
- Drop CLK_SET_RATE_UNGATE support, no driver uses it
- Read the flag only from the clocks registered with the CCF
- Check the return value of clk_enable()
- Do not register the video PLL clocks in SPL

Changes in v4:
- Split from the "Support display on the BSH SMM S2/PRO boards" series

Changes in v3:
- Say in the commit message that the parents are not changed
- New patch

Changes in v2:
- Add patch, replacing "clk: imx8mn: Mark IMX8MN_SYS_PLL2 and
  IMX8MN_SYS_PLL3 as enabled" with a generic solution
- Add patch
- Rebase on top of the parent enabling now done by clk_set_parent()
- Read the flags from the private clock
- Add CLK_SET_RATE_UNGATE support
- Treat an error pointer returned by clk_get_parent() as no parent
- Reword subject and commit message
- Reword subject and commit message to describe the change
- Fix the coding style of the new clocks

Dario Binacchi (4):
  clk: ccf: enable the critical clocks when they are registered
  clk: clk-uclass: fix clk_set_parent() on consumer clock handles
  clk: clk-uclass: fix parent reference counting in clk_set_parent()
  clk: imx: pll14xx: add 63.861 MHz entry for PLL1443x

Michael Trimarchi (3):
  clk: implement CLK_OPS_PARENT_ENABLE
  clk: imx8mn: register the main_axi, noc and gic clocks as critical
  clk: imx8mn: add video clocks support

 drivers/clk/clk-uclass.c      | 100 +++++++++++++++++++++---
 drivers/clk/clk.c             |  15 ++++
 drivers/clk/clk_sandbox_ccf.c |   5 ++
 drivers/clk/imx/clk-imx8mn.c  | 115 +++++++++++++++++++++++++++
 drivers/clk/imx/clk-pll14xx.c |   1 +
 include/linux/clk-provider.h  |  12 ++-
 include/sandbox-clk.h         |   1 +
 test/dm/clk_ccf.c             | 142 ++++++++++++++++++++++++++++++++++
 8 files changed, 378 insertions(+), 13 deletions(-)

---
base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
branch: imx8mn-bsh-smm-s2-display-clk

-- 
2.43.0

