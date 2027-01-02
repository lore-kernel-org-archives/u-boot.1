Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8073F606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 17:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VACLsoFZ;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=CFIuKJ63
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68B0D405DA;
	Sat,  2 Jan 2027 17:29:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MZ-EeKA6uv2l; Sat,  2 Jan 2027 17:29:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 590344057A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798910980;
	b=hbRbnHBVKEL+yOFztt9AXQr0HVWsrNNH7Ugt3skSw2wTObS5cPI0s4nNPnG3jnf1RfH7
	 AIKoFpH4+Jupb8yJESdj/NQYhiunhf8xGCTAgWs3yjPI+HA6Lk+c6Q88qTE7QZ2zg9yfP
	 1UrwZHqtKjGnizHyoc4pO1dXpRsvU9poIhZ7vZ/novbn1hXTvCiWhZXVzw7IUVwZZNjCY
	 +1vleswRv6fBlpq9PHGaQCRYr4VOEbART5CEXXmCj+byUxXawxVy0N38cdLkmuPi55QR1
	 5jJIi03r8+TnQfNSThErgv2AOepSNyaN9Ujtbt1kHvpoZgEqMe1hacCd7c4y8F0eKIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910980;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IHAQ6nSJGvsOwW9pW2sWqNan1+A0F6ymYRhJGmWkCGw=;
	b=KE6R1ja7zqBiXZotx3t1O3xCfU1Gs807ruzkEV7hCbpi7Djq07xsJE2qn8y+CIkwzSvY
	 f4eSr3DYlb8ImbrAmL72k5JiLzUmZtsS0Meng33tGRNb4o/yYI5qlAoFDi6w4Ks1v9Zk0
	 MPD7bDkv1LYaIo0z1LYvVjhrYTYGCut6gjMB72CZ017tmnNNVFCosLBOy5+xhokUD9bH5
	 OyZ007EXtX9Jq7GeovCs7dWc5jDsn2Bq8FpJv0gF682AxEd7zyipdgFIHf0StWiXM895C
	 PVyydVZntVpaRWPAPSQyHQg/1ZC0NwC0c59Co3v2q4v8wSUvcNUrp4/u0/cKtl+0uPw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798910980;
	bh=IHAQ6nSJGvsOwW9pW2sWqNan1+A0F6ymYRhJGmWkCGw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VACLsoFZno96QBt4vN+GAtC+lfuMl+DJDj/Prez9JjOq1U/40jGCD1OKiGvW+49MY
	 yMktN9Ce8DmVlOsH4YgUIYt0dLmqDb6VhvcOvZWzBhZ0z9npu+zTDIKaT0NFXtHqHq
	 6krnl4dsYjlUwKy5xILCg8FXSTl1RWUOKf1bWjWDqvZbnmywBDxnjX0bke9jOfm2pR
	 K9S0uyMh0yRecPdCGpstrnGOZCAzv8aPhA75MOiim2fKDEwamYY5CB4AVrFdZe0C6v
	 7oCjiEeCkOxFp/FcWtvmZP5k5f1m9X8mL3/CgrfUvz/ljzHpucYyvBChfkhSdPioIt
	 4kqJ+YLA6T0+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 590344057A;
	Sat,  2 Jan 2027 17:29:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CF5E51A6
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C11158083A
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sOdJba6DOO_8 for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 17:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 784EE8082F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=CFIuKJ63
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 784EE8082F
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:36 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso8332118f8f.1
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 09:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798910975; x=1799515775;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IHAQ6nSJGvsOwW9pW2sWqNan1+A0F6ymYRhJGmWkCGw=;
 b=CFIuKJ639IDMMp0+5UrtH1AO9PHDQcWotpViLs9dwmsZQJyIY+bIb825NwsRdHcAT4
 7YmmIWokylokUYSqNW1rawT18oDyzRywa61jyozvNNrAjKGX1S90o3yvbG5j0FJXliUR
 MmvykXQ+TujTLVv9zasIOAWBi3Zb7oyTg2NLw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798910975; x=1799515775;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IHAQ6nSJGvsOwW9pW2sWqNan1+A0F6ymYRhJGmWkCGw=;
 b=ns4FG1mxo6r9bU1MuiaXrhYWNaa1zrkBW/Aj3vwknttOYY0Exrt9OWFQPycYe8HxaV
 OYfwVC0VSpsqxoNg13pOmwiilIbDUBJGW9MUzeTGSaQJRchq0KaTZXkDt0NAeOS4AwiY
 xYHbqEgt6U4raQA54Ub36SrkpR3xVO8H7m1yfYp7jhxiXyYCq4sgu3qycg6Z0E7RfK4w
 PkMiGBOX7MRNYCcklSwok+8nbfEMCMuMY37QRljoYlZQ5a6mlPRtlo5i/yJd2+my5O3N
 rfXTpaMzrAjmLVh1luJC5Oc2g6Huj0WY0NWwzOcUNnmyEfI7YMf5MhPUTRrtXLbgKNa+
 Susg==
X-Gm-Message-State: AB4q+uEHIgZM7WDFzefM1ijMIUmBV+tJYxP9HQLRgSztMvf8Dhe8KYxX
 ORvkvRma5sL0TmdkU5FQDEcQIUfEB4xw8bwBAeg7MCR0c3/gfpYmN8dytMWe72eTeFhT+1xYEl1
 MXY39XMs=
X-Gm-Gg: AZFdTZdXpDDVkoG/Rrh58Z6IqLgDQW2oZmWeU0L4AgFDpv8b7Ea6saoZfABF/M1N9B+
 PpSWLlrUf89JIHSbjG8Be26OTjaNUDExLFkW0H3Kbn6XYiSS+adl1XIYYp4qjDffEi1hud7obA8
 LL/TKghaHAf+JolmoZP+M9SEm8Y1pMXesU/Vb+8UU8ZYOifXPEUc0eFiU5RgEUVoGoijUUX4OFp
 6iVlFHOqPBwebFZTeZT7vS+a+6PB+3alJyeXLBYqz37tux7msZotilhZ+QSUg881E8jPOPKllNP
 UV60aMj3XuL1SVSX/F+5c3VksDYA6a3mmzkYpVQMmtmqEDYuR/LLamHEtQBKdcvvITsMA1AuPRv
 2JRSHJ6cjlTo266yVEx5DoYZFvo0cDE8OEPReo+Z5vCIPGigjtuASyhlgOKOjRPEVa/IufzGkVr
 UL7sPhntumnaMN4m1Pci8Zvs2BQzN7LFMgv/e/VNqtflsSiUFTPIPBn+el0NFfioseonHcMUbQb
 0A1K2mlX6OoUltqzXJrvo3a2nFsrUPg1fGoDje8IKVAwyG/cT66t1ivR7sfFmLvtPNA4m2i9dlC
 h0XcMmlq4FEsdQl/jgHIXa1EYnl3UGa695nL+zgu/4buaMpzRHGNBDow0N9mGIaDMSd3yhnVeGS
 yw6jibEx4KDiYcts/9IjQ5FgAp37pSP25r60eUzaLdhCg8/Tfajj/qNgVOahF+JMy42Sd0Me2HP
 xfR8CNVfaFYKsnxEHemH4NfGD5Xjsdio/BYufyeTYXX51SUls=
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id
 ffacd0b85a97d-4f14ee74342mr45614495f8f.3.1798910974968; 
 Sat, 02 Jan 2027 09:29:34 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-95-237-97-23.retail.telecomitalia.it. [95.237.97.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f2020aadb4sm5587347f8f.16.2027.01.02.09.29.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 09:29:34 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Claudiu Beznea <claudiu.beznea@microchip.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v6 0/7] clk: parent accounting fixes and i.MX8MN video clocks
Date: Sat,  2 Jan 2027 18:29:12 +0100
Message-ID: <20270102172923.907086-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
[3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v6
[4] https://github.com/passgat/u-boot/tree/imx8mp-icore-fe-ctouch2-display

Changes in v6:
- Disable the new parent on failure only if clk_enable() returned 0
- Add a sandbox test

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

 drivers/clk/clk-uclass.c      | 103 ++++++++++++++--
 drivers/clk/clk.c             |  15 +++
 drivers/clk/clk_sandbox_ccf.c | 156 ++++++++++++++++++++++++
 drivers/clk/imx/clk-imx8mn.c  | 115 ++++++++++++++++++
 drivers/clk/imx/clk-pll14xx.c |   1 +
 include/linux/clk-provider.h  |  12 +-
 include/sandbox-clk.h         |  12 ++
 test/dm/clk_ccf.c             | 219 ++++++++++++++++++++++++++++++++++
 8 files changed, 620 insertions(+), 13 deletions(-)

---
base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
branch: imx8mn-bsh-smm-s2-display-clk

-- 
2.43.0

