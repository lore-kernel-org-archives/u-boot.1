Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBA7606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EOIwTgwA;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=HsMbeV/G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D82B440503;
	Tue, 29 Dec 2026 20:12:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FejSZiBwS-rh; Tue, 29 Dec 2026 20:12:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D145D4048A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575148;
	b=JkzX68GX1mC2dWqJ/W5qWbUED3Sm0Ha0t8JPcgsqiSXOBfVksPHfsexWBeGX4G/Pwa2Q
	 J8nlnQjsLotcFXwTQ+TEtcqOuPtT4mGR1BA9ks6BJHKFEEHZyb+16nXEVhtoN9fg3wctU
	 pQExm+nWuAclZ+uChvpx7e423ntwqjBqVZJ71eWaGPZR9dDaTBH4HoJuGUxBRX7C/69gF
	 MLRuHzRf4BtIxkG0pAZP+579pujhIqrm0XrobD8ETx5p5B0HSK2X5v0+no0NMU6EZVEaG
	 5+8e6ujwS8co1lZxnHRjKAZ2I+cKVj92D9TVXix8Pcg/y7m+suMhcnTBXM36Ha45GrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=z1PPVrzuBpm+k5IlBFnN50qkVwOPNyFlbAZOin9Md9U=;
	b=I4DMZMOuWrUnR+L0szTi0HG6uS3k4e/mtdAlMRb6xG5fKQv5Q4BwYOn2hU9RKSZtNyBi
	 RL4zzQIMlGtmokPi++jt1wKGGFY7tvPK/SmP1peXfR6NL1fXFXhplwHhKbFfaO6bDm28t
	 tOpS174OeU4ZOZp773Vz1Qg6eWcYYS0ohh0YKxRDSrf7S2AN+6KQfqnvrojpTMhUVrOVg
	 mO1PTdxM3mdb9eJMGuDprMwcKxam3dGwj7ouz4/iGAn2r4xD0O/cFzKnOGUYCf4Iua+dh
	 WQYha5JLkvl95eCt07UPZJohkS+yEFu7hr1i34jnIbXpYeUVeIztj/9jNIDoRpXp0eA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575147;
	bh=z1PPVrzuBpm+k5IlBFnN50qkVwOPNyFlbAZOin9Md9U=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EOIwTgwApPsaBCaCJTT6uqYz1fREe4ggLHVurYyPLzHBh6JPkuMUwzqQt6VG6MHvm
	 R0Zj3dS5g2/ZQ1ZurNoN9Oe30VAOFN+lQeLNJ7JBeU91N943AapOjB+U2pPqRxOE/D
	 8mY8vXTS23ooAlury0ioxwhhqLS/q/7yHPHScY6uS3XFsOrFm9tK9NEyMJiBZJ602j
	 UA5QQ9qF18y6Owq8BY8bjcdZAAzhWq4obVMGjLDLUEdsizhUdv7YsS0LQLipSiV5A5
	 3ujNukDYLmfXZ3mQCgYKZ92DBZZ+d2fk4ECNdnf92/kL88cwP1LOfFn7rjAgPEc+rv
	 xfPQWQlp8LPBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D145D4048A;
	Tue, 29 Dec 2026 20:12:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 59DBB296
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4B963606A3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UIMHeVUV35Fv for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:12:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2544B6067D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=HsMbeV/G
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2544B6067D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:24 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso46956265e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575143; x=1799179943;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=z1PPVrzuBpm+k5IlBFnN50qkVwOPNyFlbAZOin9Md9U=;
 b=HsMbeV/GK+60iNdYS3nkfZHgzJQ6mCwsZGxaqFcZn1zBCDZ/GhA9drOrl5FtdoRZSU
 pDnPXnEzS/YP5UADArHGQkR4nILtyFPru1Jebrd+kyTI5a9Fbe8HorGzT4sdu5ULsCD1
 HS7q8bbEN7NnHnkhx+LlF/HcH453qmkz8Hl0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575143; x=1799179943;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=z1PPVrzuBpm+k5IlBFnN50qkVwOPNyFlbAZOin9Md9U=;
 b=Iufivh2sojKERklNvpDx0nYvSy+SxoaLOxQtfyHTLxVHo8RBiEyV78mHxW28fak9sC
 i6nXjwvyFiz4Y8i3GBOPMccXQ7uxMgaSV6a/bjcpolbe5iJTExPPSBscOUG7syHdDPI0
 RlvAyoTObNmUIpxBsw4OTrxhscQeeAruhUUac7fyaPQR129ya6yCtF8GTM1wJG6qcz8u
 JzgD1AJeNL9JQSe7/fYNkXuu29NRqfKerdUjJS2co28p9sRQcZLyII/91KZClF3QBjuT
 ZUUY6w1vuNGsbhPzoxXfGqHvrsQ+3Gnq2bTxghkyfshcp1fyRnd6jMqTmd5jxfz/47Lw
 tLYQ==
X-Gm-Message-State: AB4q+uED38WW9mGSiv0FpU5ExbudloIiGBf1xYQPb5H85oOMG5T3tn3j
 9vNjCVIncWtbz9/9RAPPSqg75qtkvgA71PRrEDImdnKWLEIrVpaALmd4lpXZiXDZu5fXSk7b5xO
 Dy9xGUB4=
X-Gm-Gg: AZFdTZerF8EPaq0Bx9tU8XGE2Hr8lvSbLuMbn6vQHCCE2DwibEsbx+C57qtkftFwkE+
 M9qKGZnlUi+PwXFvCy33M/CpplUrPHQuwKTQEQ9w12fN+y0MIKFnxweyRfD7E9lPiJPGFYjHEY2
 GkDmvYhrXHPvMd08j3biRY2OO+FTWxjN0mpJBbLAofm1Xqkh3rg3swPryYuqrW7oNq9RCe/qcFL
 EjKbV1GKmyMDlWmUHDeF7JsoWqN7l2JQTRduxkuxzq/OB5sRci4m7bXEXERqXrCh97cvXTDrwJk
 t0MbaR/37MQ0+QJkQw3B2ECtE3uHKb8mED6tq73OoWaJxwAX7XGs4YdYkRR7T6hjWFWOb335JKv
 BOHIO6gvd6Pw6FFpndsJyAND3lSCqxH6JCDIOK1EEwnYnhWcxdUcmHGtfu/zF5vJuah5qOJ7sJo
 pHFI3yKJXkPzTkk6JKtzVq4qU589FelNhyzFy9y623R1CeWrDfVLWfEZdwSNjARL5DD9ON1pSwE
 rW2HntBMIKfIhxh3qCOgKoPXKi50VNEoJUJeVyDd3gkXFlee91mW1zmdfbaYBoP7xHMa0wkDTAG
 dKcExn6fEWNqHFcYqIu9petGdmQANHS97LxsMMHo78jHl6Yt3jd3KNr0qz5FuQOkcpeT9HmSSby
 orMzquwt2D43wBXuQDONjDFD4TOmcyZwkqaPF7wHrqlO4tQrAFZKN6sE9fV/DX+fgcyqnPb8bd7
 iNxt2gyr1R6d7SZHy7dgIkbxjL1jIX3iVpQ3LSyONJjaJo
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id
 5b1f17b1804b1-4bdd2039fbcmr389566305e9.32.1798575143252; 
 Tue, 29 Dec 2026 12:12:23 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm543121735e9.2.2026.12.29.12.12.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:12:22 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, Tom Rini <trini@konsulko.com>,
 Vinod Koul <vkoul@kernel.org>, u-boot-amlogic@groups.io
Subject: [PATCH v5 0/3] phy: dphy: align the MIPI D-PHY helpers with Linux
Date: Tue, 29 Dec 2026 21:12:13 +0100
Message-ID: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

This series ports three Linux commits to the MIPI D-PHY helpers. The
first one lets a driver get the default timings from the high-speed
clock rate, the other two correct the lpx and clk_pre defaults.

This series was part of "Support display on the BSH SMM S2/PRO
boards" [1], then split per subsystem as requested by Fabio
Estevam [2]. It does not depend on the others. A branch with all of
them applied is available at [3].

Tested on the BSH SMM S2 PRO.

[1] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amarulasolutions.com
[2] https://lore.kernel.org/r/CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com
[3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v5

Changes in v5:
- Update phy_mipi_dphy_config_validate() as the Linux commit does

Changes in v4:
- Split from the "Support display on the BSH SMM S2/PRO boards" series

Michael Trimarchi (3):
  phy: dphy: add support to calculate the timing based on hs_clk_rate
  phy: dphy: Correct lpx parameter and its derivatives(ta_{get,go,sure})
  phy: dphy: Correct clk_pre parameter

 drivers/phy/meson-axg-mipi-dphy.c |  2 +-
 drivers/phy/phy-core-mipi-dphy.c  | 38 +++++++++++++++++++++++--------
 include/phy-mipi-dphy.h           |  3 +++
 3 files changed, 33 insertions(+), 10 deletions(-)

---
base-commit: 116229a1ba85264edc168568c9d9848d34c17776
branch: imx8mn-bsh-smm-s2-display-dphy

-- 
2.43.0

