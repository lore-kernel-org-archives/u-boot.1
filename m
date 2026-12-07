Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47375606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SGRz1E0g;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=mYsihlGG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6647E60726;
	Mon,  7 Dec 2026 16:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KLxc4-4JAh5y; Mon,  7 Dec 2026 16:53:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C81B8606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662439;
	b=tLTp+9j7P8JM4ENduLRP0FpRo2/m9C7yZ8lEQyZmUw7myRKjwb77e6M6mnkvnw6nbCCY
	 qtHBFNgkLW6C5F4aC+gNV9PDtqpDn7XpCeGPNeR1QbMRKBEFwJrOmXkVb542wODWoTFiE
	 hy54FOBgCwzAf3i0ZgpsgH4P+lA1i+tlf8ujZFy8YwUiXHriEthQJHTHBORpt/fKO1KXT
	 8hVlKMHc2vuHB1krFXnqj3OIm72YpM0W2LwiRp5+/hX3/hGpm3vRpGk7TNbmEizrWushe
	 hYB02i3AjcdloZ5zJp1Sb0lzq1Q0TDL1KJ8IeUJoO91Z+prAlptKmwSymkf5r49FQKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GQXs3GVF1SU0AeN2uDlViH1YCj4bDbCy8hWArnRledU=;
	b=UzqLx0YlNCKXpf8cEh16gnpvJYRjTL/+wXJZ5j2SI4Mj7FkJKY0PYMZlQhr9JsxsfSfB
	 /8pOxOtnHEvrBM/5LzLGStfOzTpQr2TmhBYKTd1q5MRYRm7YOFQA8GMSYibDdWsB8xsIE
	 gwiaEDFcEJOMtu5O9JgkpDoGNenuSz3NdN/S2QVByWeTh4LXVvh4AitaUg1D03aluzyYM
	 mJhpXuBl5kU+h9qTA+uDd37MhJzqMzdKGvd9mSZJwGNSYezvK69+7TxWbOYpUZHP+vxwa
	 cm35CXDvV2QyFVOZ1kX+db5jdzm8yk/GNFtc95X9rMyU6IeILvhA+HOOxQc+xBkhFeA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662438;
	bh=GQXs3GVF1SU0AeN2uDlViH1YCj4bDbCy8hWArnRledU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SGRz1E0gwHxmeXV2fMePKN1UfKG5jd8HiiVynXuZftQsUCPVZZZ75+qJv1vekcda3
	 rDnih3N60UqFImdgTXWWucVeOKPjpzi605++99WtxJJYtnMAY1i4QSmnJOitAeZbjA
	 N1DWzFcldvEybhcdrTIbQaq0PkFvpLhXTdDd8lF2a2SzrrMzuTKZYoZh8ZQGJYs7Nc
	 VVHR6578PtARJ7KYTrMOQGGMZsY5mxsMsiF3bKgeqgFfQTZ+TMY2K5+OtnV3dTuwrd
	 N/sgwBMSpk8OSDJUbvpyXurPMG7LDqRUHtZusInZG9OqtRXxFIy+NMsw8OSXsA2UbI
	 yUqWRdV3BCXZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C81B8606D7;
	Mon,  7 Dec 2026 16:53:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 64B702A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4AFAD406CD
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wr_jQFdcTB-y for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:53:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E070F40665
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=mYsihlGG
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E070F40665
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:55 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so1997670f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662433; x=1797267233;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GQXs3GVF1SU0AeN2uDlViH1YCj4bDbCy8hWArnRledU=;
 b=mYsihlGG43Jwje1nXBoK+4LXSqE9smJFwNrnXkUIrvWacoyhU5F8wnSsI0L4OyQPWN
 0KjYg9I3xOYbMMIR+lpGFzmwtzka2D1h+wdPQeTA9NdpVswXxFvJ33fKYeYXXPMJOFGp
 TK1/ZcXO+y+lsDRRiW5SNB66yWcQKckAAeXWM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662433; x=1797267233;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GQXs3GVF1SU0AeN2uDlViH1YCj4bDbCy8hWArnRledU=;
 b=xG6H57aEQs38x9OjQoHjb2dhb1Kh9RsOL/j2qNB+sFWc8QT2tcNx3ZvPNZhIVF5khF
 7CD4Vfr0On07rAjmfvX9KroBxk2aXgjBnguk47MD4Uc3AuE4m/N7NWQCWsqEQcgTe/fa
 cKtYKNID0pWLbXR6v/i5+O6GRU24qPM/I61Uxz4/DamFev90qvMZv4jROIaKmdIUGuvE
 v76PGnya/vmB1GuDt7Bul/GgnxBteaV6NWphunyxaPkVWFqTJzdG40Hi5U1gkTUc2kh8
 PLBExU1WAV2M+b8dKDTeT87DWRpBRU/rRgwWiDORJI7NSSiZ7RwywlMI/6zeiYJii2Yh
 vMyw==
X-Gm-Message-State: AB4q+uHXl3VuNeXa/DtBzdBbcoSr4RzIzrHYk3bg3YRdMJfmgMJEnWxM
 HHz3NqCfYn1UOSUwKdnKRWd4PY4AW2rGl75C0tA0LI6S2zSWnJyvZGdxmpsJvd7jHfTcQtbA53A
 8gHKN
X-Gm-Gg: AZFdTZer2CQB0CPja0WCJtEpMo0H2IMd3Ls5vXb24l2eEItW4pNyDAN4F8pLQtd0ABP
 Qgu7BP4dLEtIORVI9j9pcjSii2Yf/vl7w/S6coAfrXGBoBARktCOmXgJvrh0cbgmnQ7KvZRNGCf
 qPrMyMSqXpOfWv2zRsnwPdPOcgSSwAKrQ21fcuGc286neLo3FxJiwLHNDmfwpjIX2nffzHcgi/P
 orUW7cB5y60soevuhX0M9RYf9MLk1uHF9tqyWr5anW4QdqXrEqCxVcW66LxZOVRU7LNTeNEr8N7
 YmAmGHQmJ5RKd63+/A3VmjerIdsKBcq9sDmVHh1GKZQy4qN+9Ty7Rx6HuW+scMZkPZuS6Xd+C7S
 QN2cdadJI5D6hahyJx025rGUKSh1UJI83N59xW7oSruQPxk3RPSKzRVHDPQxf3Q1K+V4iyveD9U
 TLJMJEUlU1eVOzH9nxHr9g/bGa54x8YadlOdNxOZPfQn6m+bugwL3sudwNHSWksOBQ9OFADOQIe
 ZB10uWHcv2grn+gz7i8sqQQgi12XAJBcVeZkcABlrYXdb8hDncaVT63eRm8v//AoHlgDA3xetNe
 CGmDlHrws09AOAwyoTtmtiePxqm6HHEmFgR9wnZWCKrhNLlIXFNUdMtlZqgqroxPLe2BmBsVrJ0
 C+lW5hnmePQ2MMk0ptcfLAEtOI7w7ZEUEcMnwHWcunPbxyI5+jtyp7KCaWJrS6jw698dOa2sU37
 8dwM3T31gxRT6Zdwtwglt1ZzUiukSw8k5XnWncv22YakM4MB0=
X-Received: by 2002:a05:6000:18a6:b0:4a4:ee9f:a3d9 with SMTP id
 ffacd0b85a97d-4d1e8dbce4dmr21845640f8f.16.1796662433421; 
 Mon, 07 Dec 2026 08:53:53 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm27042232f8f.39.2026.12.07.08.53.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:53:52 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 michael@amarulasolutions.com, simon.holesch@bshg.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Brian Ruley <brian.ruley@gehealthcare.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 0/6] clk: parent accounting fixes and i.MX8MN video clocks
Date: Mon,  7 Dec 2026 17:53:36 +0100
Message-ID: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series makes the clock framework account for the parents of the
critical clocks and of the reparented ones, and adds the
CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_UNGATE flags, following what
Linux does. On top of that, it adds the video clocks of the i.MX8MN.

This is v4 of "Support display on the BSH SMM S2/PRO boards" [1],
now split per subsystem as requested by Fabio Estevam [2]. This
series does not depend on the others. A branch with all of them
applied is available at [3].

Tested on the BSH SMM S2 PRO.

[1] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amarulasolutions.com
[2] https://lore.kernel.org/r/CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com
[3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v4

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

Dario Binacchi (3):
  clk: ccf: enable the critical clocks when they are registered
  clk: clk-uclass: fix parent reference counting in clk_set_parent()
  clk: imx: pll14xx: add 63.861 MHz entry for PLL1443x

Michael Trimarchi (3):
  clk: implement CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_UNGATE
  clk: imx8mn: register the main_axi, noc and gic clocks as critical
  clk: imx8mn: add video clocks support

 drivers/clk/clk-uclass.c      |  70 ++++++++++++++++++++---
 drivers/clk/clk.c             |  15 +++++
 drivers/clk/imx/clk-imx8mn.c  | 105 ++++++++++++++++++++++++++++++++++
 drivers/clk/imx/clk-pll14xx.c |   1 +
 include/linux/clk-provider.h  |  12 +++-
 5 files changed, 193 insertions(+), 10 deletions(-)

---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
branch: imx8mn-bsh-smm-s2-display-v4-clk

-- 
2.43.0

