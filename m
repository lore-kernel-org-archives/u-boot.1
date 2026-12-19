Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA43606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zCdJXbMl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbPAvSby
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E4D49411DD;
	Sat, 19 Dec 2026 07:24:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jrgwJiJAF8lW; Sat, 19 Dec 2026 07:24:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9B33B411D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665072;
	b=g0dyxXOzV+v8Mk0dhLjTpmT2rM7Yzeb72zot58zwuzHsePFob5QuPMWCR5cAfQdeSqJ8
	 aeiWv/w2g2xhKMae0OjmtI3YbT9i4B9Jw4xzPFzFN8XG8YMM+Z49H7p8WywdewigNSPPX
	 KThtv9e1N6a4N2neTb8CE7dd75afShC4sRXs9g4i2VkywMyAABGQx81aY60x4ZgQ5Wrfb
	 5gXN7oiY+MBRd4Nj+o2LA/y2AdR2wmISHeTffBQxXT6xj2Tvth7M8bVNgF72omsf26yc7
	 0rBhPu1y2B77w37bc/2p6Z8xO3P4XAi5m8jFyFG/hs0DjAwjIiOsuGB/1239YQEL8dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665072;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pSQ2Pn78eZbj+nIPhva/kAWPiMg05WxYlK6k3V2/nfU=;
	b=fjDa3zqcRIE6YTYjj4A4CGO1evu5nkbINqrZB4RnMDChomzkL8jaY38Rz3HcX2b4wW/5
	 xOrc9ZJV/+GnR1h7ytdKYwgA7H75b+K3m7Emf8z6A5H5jw2ycn2lHc2Yj102ZvzUMTer3
	 DwY2pLEyOuXSq/cWG0R6lO0stItosfaEzpIJhYVyyBhmzqgt0JSRa87Rb9eRJPzVmfQsf
	 S2SN8mtdlRL9jldAFcmneEtgkf3CT1jecH5iIrLLKeywh7VrJCsRMo7Ft3F+Voq1RftKy
	 UTXqyHWXUZ9ChDhu3Ez8IGQ7a13XVNj+4jmrlnEkHIS4zbQZnYg9vksj3QkZhKDPifA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665072;
	bh=pSQ2Pn78eZbj+nIPhva/kAWPiMg05WxYlK6k3V2/nfU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zCdJXbMloWsiWPS2VbDAQol/93dZAJCQLs6qpyVdUCjs59S4Cl/Ff+3xzNAARjlH2
	 0Uj79AVoVRGFncd/jJaV7kMviQNYSCE3a0AmY8uouUBAdjAB+n7I/JlW2ci3j2llRG
	 ZHE3rHakYZQjj8XCHp4ilSDpXjSWjDE+MoPlD3POpxVL2DRm0hvJg25hdxqxTx6d6o
	 EPQxtKWwGjQ0CrXdTlU18xlOgheP5JSCZ9nY2Mj9+yHafYDGyb6eVYJM3X7ZjQnJxC
	 utwyQjPnMhVt8Uji6mkeG4GE1GD/Vzverkpy15tZAK7GyEJYsnDNvAReP6MW6VrvYC
	 cwTKBwZiZi9zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9B33B411D7;
	Sat, 19 Dec 2026 07:24:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 72FF31A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:43:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 599246069E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lYD-9fBlXQvM for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 02:43:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5356B60697
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1031"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=UbPAvSby
Received: from mail-pj1-x1031.google.com (mail-pj1-x1031.google.com
 [IPv6:2607:f8b0:4864:20::1031])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5356B60697
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:43:44 +0000 (UTC)
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b8eab3b6b5so2435062a91.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797648224; x=1798253024;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pSQ2Pn78eZbj+nIPhva/kAWPiMg05WxYlK6k3V2/nfU=;
 b=UbPAvSbyixZ71FdQY1WFzChTJv+KFjeLRJ9I+s6r1B8yJgqEFIvwXsKZMGA1heSTxq
 pM36H3k7EEXlH3UJkxga2GBx+0p239Hb0V/oH8YpQzZLfWBNoPq1iOH+gBMbrplrUMKa
 rj49JB8b78nvKmh/sbImoLsIwgVKucuoAZ6zYFDefaIMjrO2sBw96sK/Fz5IPy7YJipK
 4KV40sYPpN9CkNtwf05sFWcWk8gmqL/6Ys9HaVbSiePctTbNqfQaetd2pFhdFv68wFzU
 RbI9hm+ASgm5wlMwbWj47ISqS5ZdBZ11UTxo1G3TVub4CzYEXOtCublAavN8CMWke+0x
 uBuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797648224; x=1798253024;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pSQ2Pn78eZbj+nIPhva/kAWPiMg05WxYlK6k3V2/nfU=;
 b=o+h6k63ehmLA3QHCJPP9GVgJKMY0b9dyeTdsaTjGdxY4e25vhXey9pj32hSGu+SlhZ
 qdNYPPnayH3QyDChJewVgVMrZUsmKpjXbw86u0bhaS8yDFO/CaKv9uQScy290RKrHrU9
 7+u67KkHpG42CLzajOu+D12AQ9Jd+Bzh9e/mWn3QX79jY/C78/uzJekHPWc6L4OHF0TM
 Pq83H2EmNF5mr9dpa7nOtWXXV01Z8AIt9RBTvrIDBZEWOWP39ZCEps2tclBIx1icP1A5
 bHqbvgnGT2pMbzSylfLiENGZH3Cpa9qMz6+/nDA+JgkKolh+84RHmkNLaCnL6j6/kJ/X
 kJAw==
X-Gm-Message-State: AB4q+uEt3ykVRWx5KZDTyheHYWlf35VM8NFwEbq2+fu4sc+g9KfywGdn
 ZqE+jM37tzISh9V/JZKzRLRsF+DMmCy0LoeVKszmHYBqwKcNkv9g6At07+S8cpJcvA0=
X-Gm-Gg: AZFdTZfG/u4gBQcwRSrJJwZinXIpG+YDXRlWZco4Y+BwqhphMctJQGu69ll00WlQU+X
 lJyfoa4l4fUVCAx7AuoOwV9xmaGNNifFjrwQ2rlPZ2/bK9952LduKFthrDDb/GPtv/alywy5cHO
 Km9GpUu1vLHfqYBC9g8hSw6D0AoJ6+aNtdwnpVQoqWVaC0EZcURfUgtNc2rdvQC70EiCwhxwJku
 1YHfzS+dFcwQvdG4Zigg8PJKi+7BhytXL6za1MaS0X3uTnsBK3grumFqEjZSKwqW9g6SLOyHXOY
 86ZTu++WgPb3iEzZpIkFssD676XNLyKy70kcLsSAnC8nZA9gCUKkHo1kTShqMRSElzMCK0m/zHa
 +XTD4lEY6FcJO9Wwuxw6ZAcp4dXwmTWM3h8Qca1px1zKTPx+1ChnhbLQma9aVzATV0BfK0I6xvC
 r8RVd2v5H8Evyk30S8qVKhjOI0VQspFqICz6hxkV78DY1j5AOruFOk1MvXgns09Bj1OkDzDeGbA
 /fMGhJtPCe3DOcfpOcoYUtTg1rlA9lr08dWpDN2YqWuyZf4s4ubiEYwbkn1cXiUga2RtsaJJFkX
 xi1F6ao7MK3mYRf6RPUTwJfJGEFQVDMlnz4PZiDyDjXCj4AUsaq2Idpd
X-Received: by 2002:a17:90b:3c88:b0:3b9:85c5:9ad9 with SMTP id
 98e67ed59e1d1-3b9b68f7978mr298310a91.25.1797648224268; 
 Fri, 18 Dec 2026 18:43:44 -0800 (PST)
Received: from morise.home ([20.89.104.82]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b08d8900sm670923a91.11.2026.12.18.18.43.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:43:43 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>, Tom Rini <trini@konsulko.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Guodong Xu <guodong.xu@riscstar.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Eric Chung <eric.chung@riscstar.com>, Yixun Lan <dlan@kernel.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, E Shattow <e@freeshell.de>,
 Yao Zi <me@ziyao.cc>, Dave Klotz <DaveWK225@protonmail.com>
Subject: [PATCH v5 0/2] net: add SpacemiT K1 EMAC support
Date: Sat, 19 Dec 2026 10:43:24 +0800
Message-ID: <20261219-b4-k1-emac-v5-0-3c0fd2718feb@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20260926-b4-k1-emac-fa5f2b146f38
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797648196; l=3741;
 i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id;
 bh=elB8HursiaRG4jY8W6xsKhX5PKkxZcZFxaZscHzYF+c=;
 b=On6Uuoa6bAi/O9pRPaRwbphiyWdGrhFzhAkgcjAyTmGKmmq1b/9++Ptl8XAMbKswokrl3IaQv
 pjBp5Eu+e0wDs1MS02cPC6H+vYbM6T0XQEpax3dh2uuKdxJAT6cIiR4
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519;
 pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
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

This series adds support for the Ethernet MACs integrated in
the SpacemiT K1 SoC, which includes adding a k1_emac driver with
MDIO and PHYLIB support for RGMII and RMII operation, enabling it
in the k1 defconfig.

The k1_emac driver in series draws upon Vivian Wang's work [1]. To make it
simple and working, driver which using small ring-buffers operates primarily
on polling and only implements basic functions.

Tested on both Banana Pi F3 Ethernet ports with RTL8211F PHYs
at 1000 Mbps full duplex, and tested command: dhcp, ping, tftp, etc.

[1]: https://lore.kernel.org/all/20250914-net-k1-emac-v12-0-65b31b398f44@iscas.ac.cn/

Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
Changes in v5:
- Trim the over-detailed Kconfig help text.
- Fix the comment on the mb() in k1_emac_advance_rx().
- Drop some redundant operations.
- Drop the pre-clear of MAC_MDIO_DATA, which is not needed for correctness.
- Program the MDIO clock divider from the bus clock rate, since the
  reset value of 0x40 would give 3.84 MHz at the 245.76 MHz parent clock
  pmua_aclk, which exceeds the 2.5 MHz limit required by IEEE 802.3.
- Link to v4: https://patch.msgid.link/20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com

Changes in v4:
- Use direct descriptor indexing and remove redundant cache barriers.
- Drop initial packet buffer zeroing and bulk flushes; document why RX
  buffers are flushed before being returned to DMA.
- Use a fixed TX completion retry count rather than timeout.
- Drop return value checks for MMIO regmap updates and duplicate
  interrupt masking in stop().
- Return -EOPNOTSUPP for recognized but unsupported PHY modes.
- Link to v3: https://patch.msgid.link/20261120-b4-k1-emac-v3-0-120679f97b45@gmail.com

Changes in v3:
- Add the "spacemit" keyword in both patch subjects.
- Patch 1: Remove PHY_GIGE dependency of SPACEMIT_K1_EMAC (suggested by
  Yixun Lan).
- Patch 1: Add Tested-by from Yixun Lan.
- Patch 2: Enable CONFIG_PHY_GIGE explicitly.
- Link to v2: https://patch.msgid.link/cc2ffcb6-167d-4e61-bd46-d16ff0319917@gmail.com

Changes in v2:
- Patch 1: Validate the full DMA range, not only the start address, in
  k1_emac_dma32() (suggested by Dave Klotz)
- Patch 1: Add Tested-by from Dave Klotz
- Drop the MAINTAINERS patch, as the top-level "RISC-V SPACEMIT" entry
  already covers the driver via its N:/K: patterns (suggested by Yixun Lan)
- Link to v1: https://patch.msgid.link/20261002-b4-k1-emac-v1-0-e1b6806b018a@gmail.com

To: u-boot@lists.u-boot-project.org
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: u-boot-spacemit@groups.io
Cc: Tom Rini <trini@konsulko.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>
Cc: Yixun Lan <dlan@kernel.org>
Cc: Julien Stephan <jstephan@baylibre.com>
Cc: David Lechner <dlechner@baylibre.com>
Cc: Johan Jonker <jbx6244@gmail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>
Cc: Eric Chung <eric.chung@riscstar.com>
Cc: Guodong Xu <guodong@riscstar.com>
Cc: Raymond Mao <raymond.mao@riscstar.com>
Cc: Yao Zi <me@ziyao.cc>

---
Zixian Zeng (2):
      net: spacemit: k1: add Ethernet MAC driver
      configs: spacemit: k1: enable Ethernet support

 configs/spacemit_k1_defconfig  |   7 +
 drivers/net/Kconfig            |   1 +
 drivers/net/Makefile           |   1 +
 drivers/net/spacemit/Kconfig   |  13 +
 drivers/net/spacemit/Makefile  |   3 +
 drivers/net/spacemit/k1_emac.c | 951 +++++++++++++++++++++++++++++++++++++++++
 6 files changed, 976 insertions(+)
---
base-commit: ffdf122644c936510b74a26390b694ed4cdfa1c6
change-id: 20260926-b4-k1-emac-fa5f2b146f38

Best regards,
--  
Zixian Zeng <sycamoremoon376@gmail.com>

