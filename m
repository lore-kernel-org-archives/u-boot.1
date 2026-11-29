Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08029606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=naL94gO+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnuLwWw7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D18A340587;
	Mon, 30 Nov 2026 07:17:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yt0pDR68Sezl; Mon, 30 Nov 2026 07:17:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AF58940534
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023058;
	b=WXesKgm6nLbwAphNxD0E+EmpDxP0shVd0MpW+O454v002SCNf0YYlLSjZ76pCC/eVGva
	 slrEp3lU70ZGUoHonevhrKZ933Tzc6SUJUWgmG3Vkwm98aH72KT+0zZCT484hMgh57ATc
	 WmOJ7xWW4fOBLSZAPM/H+LZBmI86FJjdVRUrdpcLhkO+lu/jCuqepZNmMVvbTTG0WCtEP
	 5K+PyM6OMhHjLEO0+pBwXWlLNGaMZWCA2bHAXPZw7JWho4hqnzMCUqX6FMZUuunZHol0j
	 EWYfZuzO66w3niSaSo6iAicx0m+mcsnDPh6t6FoC8adjvuQUsjn7aOyAmnhl1xhcX8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bLD0uUmlQ8Xgojy9+CXP2RsEBL1538lkuAeDpuyhGBk=;
	b=V9MREKx3DHFy+QGfZGRxQjem4qrP13iY8BB3RrgjdrDGqzRsnm8NdZ0MysGfNALQjIW/
	 aodG9byBMhBf0x7zOj/DvMvOnjYPeCypmwZTvGtNteU+DwDmERnEA/Xi7xLTLkisjEFa3
	 GEHXV5qDpUjCdrsHXc2zhH2fpnB3Kxud/klU6R+qlnP9vrIV/2aGSw6vF2ZKu7XurfrZS
	 If3kapeBRKGRftaY7yE3Hyil3CKJ7kJJABC16rkNhdpfDLWlVMwaszqxepxHsT10D3k4t
	 8XLFXisVU6OfUEojrfyOTsUaMMdlb/VXDz9NMBy0FZKH+BqkW4wK7YNvXCLoHPuJhMA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnuLwWw7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023058;
	bh=bLD0uUmlQ8Xgojy9+CXP2RsEBL1538lkuAeDpuyhGBk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=naL94gO+FxLILGcumsS7HKVgdxrqMxUlNMX3WtGIi7HPguKRPTm0gjlAYLRxAOKV3
	 2gYcJYUjjmcBiFaOh2uLBaN9XkmjgT8Z9av9X4dhqfIpycOCE+CgldomUIgXmkyFcf
	 3aqkghScmSE2Q3oX+9LN6kiwOUraAb4rTWjkMoYgOP4f3h5/QrjAk7M7FHDY852udN
	 HcUAbK7EOIkPr1tkWUrmDyLR0bWS07b0UyEBLQM/zNqGa36wr1IUQOAUU/uG0D6Wg3
	 d3RFbChYdINafU45tSE41rhVoVVJRQGyybpXX6oGAPNEhX97wpi5HFP1r1V30leiY7
	 Ae94o9Wr0b0XQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF58940534;
	Mon, 30 Nov 2026 07:17:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CA612A11
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:14:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BBE15405EF
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:14:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w0TppFfPLEIS for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:14:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BE65A405E5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=nnuLwWw7
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com
 [IPv6:2607:f8b0:4864:20::634])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BE65A405E5
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:14:13 +0000 (UTC)
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2efe591a1f6so30022555ad.2
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795932852; x=1796537652;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bLD0uUmlQ8Xgojy9+CXP2RsEBL1538lkuAeDpuyhGBk=;
 b=nnuLwWw7kj3jsulSyQaFqZ8+0FUG760xcgJPDW2yfJKIsPXgfHo2v6fLujORkk72Z6
 9Sopkzf5a9thXjg2ZrkJilXscyMYphMz9SnyjmoTji51FPQKCH7NN+IzfZXfI15z1tKj
 RTvNaa9rn5qalA8QRY6YtXi83/pAyHMu1EyHhVoQO7aMIPzIHcTuTVX+g1H7WPfYHQOO
 5Oehk2XuZGfAFI2BCwQkEqd81cUhpiOT6xLTYTRWZBb+jEv9kpLdPaUcLc5zmcjykNND
 uipXlwrNe6UlZ0sFcwLDFKnapM7lygMG9oWy0mflFmzxUQJurvRTVTFv3YT6nbO+Kt5F
 eBuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795932852; x=1796537652;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bLD0uUmlQ8Xgojy9+CXP2RsEBL1538lkuAeDpuyhGBk=;
 b=trCvwitfB4k8Xe/dO+ofsX86bKsjS/nXUQQkAJSF9qamOxsqnEO91OcXn5BoKT9kYH
 C+xS6OAbtR7bBHwvpKFiS3L9JAmXJJzsv58Y5OJdI/S17zkZhaEsgg1x+eKkZKBbDFRM
 8BexOZiWrfLtGBb9MnvnK71IfRNkxfgjxrjTktesZ3YTE1Vl2OREMUWrlzqWDkcObTG6
 bSMQSoTmHsyukTXceCvs+C5L5H6wXxXxUQG6R/T3CEsGWwLtL/322pmY5y2sGvB7NUNt
 R4JvQQ6FcB3CYVL3i49mn2IpjpejEmozVHnkEhlZMKqjij5SgaAivfzeH4EOR8nUruqo
 4ugA==
X-Gm-Message-State: APuU4Z/Cv/wGsObd+PnJi3d0ffK8+POaibNeluz9RvXRE+TxpmmadsuN
 JeVoa0KaN9rJb4haoPWZr2lakmgMSOhcPdVNTer2CCyQFPc02XG4bCtDh9mrbw==
X-Gm-Gg: AZFdTZeu8dxweXfD25Bp0zMJOzmNat/UxMB8f7TsCgh2g8SWn8dr1p89oTOx9GG7sPN
 akCyO0w6bdFw7bXsdmvrmCSWHh+wjf7yKHz2u5cmQ/T9BsHcnJnEOJA9n8mCgNnhjtWvXipn/Lt
 qWL6vu9CVPTPV57fJ6whWO8PvNAhEd0nbYFcowhr5xJaSvx5E904Ihby4I5cp81ZJMMsFELEnV9
 WuUZFUc8vOZXXZ0ZpOxYz59OQ5RQt9RdZExRtJu6FF/IncdNhbdC6CkO6ihzlVhJfhMZmkeCxgC
 cVqqdrJPMCMlp7mqi1w2Sw4V6TlgcWvkBWAo7+4LIUTIJxV/jCW/Cf16fvZ1LdMIEoFrHt4YQAH
 F5T/P4TEcpJ7t0VbGTpfbDOscEM0fqKNFME/v9k08y+aC2TBP9E/A2HFN+KK8lRNDZjo3c2BgJT
 IlCfVQdn2e/Mig5zs23xgjGKbCNqQZOKpdavXSRQwu9Q2CnQ7FSCuX5//ZoOJSKhJSsKKmZPnlr
 Fx8SHoUX0LHX+nRF5RApXbYJDQdBfNPXkb+2FArAHJ1ZH+gyFxWbfyOegdBvMOCPBwabBdPxlIH
 vZtj3MFnJUAIZv4zkM+K8/+iAzwymAJI6tSSDAogk2UCrQ==
X-Received: by 2002:a17:902:d2c6:b0:2ef:f312:b842 with SMTP id
 d9443c01a7336-2f03f1b426emr302607475ad.46.1795932852568; 
 Sat, 28 Nov 2026 22:14:12 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f099a4d875sm104243055ad.37.2026.11.28.22.14.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:14:11 -0800 (PST)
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
Subject: [PATCH v4 0/2] net: add SpacemiT K1 EMAC support
Date: Sun, 29 Nov 2026 14:14:01 +0800
Message-ID: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20260926-b4-k1-emac-fa5f2b146f38
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795932734; l=3209;
 i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id;
 bh=hHjKoWrbqBnOpuv8pPXn4I+gEAi+Ya2rlznWpAkYsDI=;
 b=ATfFnKc/r940/bK/cerKzo8YvrwIx0nA8t6ojzsuPHZ1Vxkvfgw0Jq3JB6oEkF3Fu5YQQDI+M
 TugiCAb5ty5CLZLvN7AQcRilgH8z1CeK6ltTFpfm8y82v3DK8Rm1r6c
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519;
 pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 drivers/net/spacemit/Kconfig   |  14 +
 drivers/net/spacemit/Makefile  |   3 +
 drivers/net/spacemit/k1_emac.c | 920 +++++++++++++++++++++++++++++++++++++++++
 6 files changed, 946 insertions(+)
---
base-commit: ffdf122644c936510b74a26390b694ed4cdfa1c6
change-id: 20260926-b4-k1-emac-fa5f2b146f38

Best regards,
--  
Zixian Zeng <sycamoremoon376@gmail.com>

