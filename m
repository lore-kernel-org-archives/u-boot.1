Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628D0606A334
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 00:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0xGPmLSV;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=HPsZc4KU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 368B586B61;
	Thu,  3 Dec 2026 00:28:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F4W_U7i2ZFTI; Thu,  3 Dec 2026 00:28:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46A8486B4C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796257737;
	b=lL7lSki/xPgPE7n9mJg0+7/9f8y3Ad738Aybg5TWpyK6ouRCpCdr1otLxqbbotMmc5+Q
	 P5a8tHlzOHz+CZcAT7JelUJGz/yHBHMMYDafHIFShca2OEipv/x9ECBIWBnLqbbb8Mv5K
	 DSm/eo0O5/dDZKGBr2kfTJsj9RoVz9F63eZEeSzi0Evpfh4A/1s5yyd1JBse4cKnPiTWk
	 dB0nII7IrzFL29Y0UTYSQ0fsL/WDs58qMecySqgOw8ympXHq3alq8HCjyZ2YjVBkp+YCz
	 rh9mWhstrzJ1jRrGPTMfjTS/iE99nL9lpMNFV132Zuu2TCIOiqw+Qew/AoGYQ7/wjFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796257737;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bTnAXjAZOb4ZcGSnxp7RVWzGYxVnnV7wqvz2sK26744=;
	b=lOqVrto5pKHDg5gYg02GZKCUi/xQ3I7BXMhYsadnYtwKtmcw5gx1U3tH38LmpZ9gze4F
	 ONKdTr/8CK9VottZE9/s89z8+S7t6aT6XhWsBf6z15Wmj0cKcU7mZIdetT26BnwK0C+ga
	 TFEbOlbV2VcASqSDvNMYRjHnl7sg2WvT+KQ8Ejdfh7FuH7JX/4Pp3Xtwa13/ccSsiSROV
	 8lCMskI9FdxFCotphOdlb5Rrk8gmW3f46PJJSIXrDvbE7qRIZKu4RcQp5L/w3MUybHJdA
	 lTqViL/9H7Bwv1eJdnp2MQj8joCq7EO+lpGuyw03W0aCvsB2qyphPnHytjYNIR4JR+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796257737;
	bh=bTnAXjAZOb4ZcGSnxp7RVWzGYxVnnV7wqvz2sK26744=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=0xGPmLSVLNVIgfda6NO6HjOc+6KfrZf/zZwxBCqLmQHkvF50rXRXrlzaVODUEKuiK
	 eyFHiWtc9Y6xziWDaDPmg2sgXW5sQlSpniGTGz5Os9BMHTd70EQbwPK32PzURvA7QM
	 9EvINpM7DTarhQ0N1P4mPND08WfMZvmXk9hEcY5QOzOos0sANjlwuhpM7GnhLoPM7A
	 imUH1MkXUR2oTNeuLQ1JrSI/GQcPSMKoew3gbbv3kXvcxK64riusW71G9EMOatP89l
	 0CMsGG1/pXsDY9tO3OtUR1SsWQnt+sxVDuZeHejC9l+ZXCI/QjpzTfwQ//blXDKdHe
	 78GsewTEiMewg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46A8486B4C;
	Thu,  3 Dec 2026 00:28:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EFAAA158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ED7046FBD5
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Q-SGava55TT for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 00:28:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 624B06FBC9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::112c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=HPsZc4KU
Received: from mail-yw1-x112c.google.com (mail-yw1-x112c.google.com
 [IPv6:2607:f8b0:4864:20::112c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 624B06FBC9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:46 +0000 (UTC)
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b4d07494b0so4890917b3.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 16:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796257726; x=1796862526;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bTnAXjAZOb4ZcGSnxp7RVWzGYxVnnV7wqvz2sK26744=;
 b=HPsZc4KURsOUse+6QFKxuSf6GiiemaOdAbfqH++3Q7gPzUYGaM2QxZFEG0rEWxLKz8
 aMD9KTq9Th7lPh5nBqrdQ0rlfLurT/fbVFCtHGvT241oJGLgD5su3+DfdZBJK5F2HC8s
 DrS4cf1xE9VzIvQdYmS8HsX3jxvgqVgEVlPVwGVzXB5vPyFTy/YKxm6dvYtZKJOAKxaj
 6fnJjtzcCUIGiSPmv5sgGTuBAlI9+Agm5uD9pTNzH3bGXJc6gE6OCrJUs/80w9jQtecu
 WW3lr0nT+17LYHilGFs13usJ80E9pmmEjHX6OA8FUcdmJQWW/RjAIKVQ7lHXssDNr9M4
 vdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257726; x=1796862526;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bTnAXjAZOb4ZcGSnxp7RVWzGYxVnnV7wqvz2sK26744=;
 b=HCQE9h6qATRYKYRlHnFaMAEEP65FD1pWJu/1HVDlPC51ou02iDtF78eTKnqpKpPEWz
 u12ietXri0ZGlguB7jMtj8gaQ7NdJs1soiSjCLN7pncMDVDRHOSgpn0pOr7yENCU4sdj
 jql3xZQRvFYKNYmmIgT3N8kupZS5GnsgHEf1043I7U/MYzAtgJmTJl7NyLNmZ+FOHtbx
 JnSVfai1+Sk33DaOrCmWhAwMAPTutNT4iT+Mtz153CJYopLzarOm3vTcopLagkU8AAub
 tHJ47f66mQ8lwUz3/dwb7IDoIlnwe29QFShxd+D6ADRqprjJWqbZawpQwRWcUw3G5ZcC
 Z6aA==
X-Forwarded-Encrypted: i=1;
 AL+hErEL6giebkZiBw6Jd1aVvKhbwLjbCtiaE9qDLNSqVt5igdD4a856Gph1HYWLN+R/di8MetXrhTY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/F9ibQgAJS0b47UR1dzm9uS99egwzlGkWuU9zfMYhKm/WAPSJq
 9Wpk2osGRniTN8lLsNyDDQhaeRYOaXxiXxPrMI9Exlcts0a0xJk5yx1ZVlnbvyhUOug=
X-Gm-Gg: AZFdTZdPqi/wJasBaCylCbKfqeQ0XJyrGVJL+TCJTDdVuVOdd5H/2N1Ply64Tgzp3kW
 TMZ+W2SNCeb2lNeYXk/M9ZyS/sB7p23WDlZDC5utawvSpp8X5PWcmgyPUUnQlNcMsu1cBlAVw0y
 k1qia+3Mtcc42eiRL0aEtHGc1QGMuKYBDmmU7P/uWylumyt7oqJRsZZR6jeJJ4lY6ZsDFJjiWAa
 nU6dfqh3E3UB22UrDzISq1f3fZMcHU/vHmpNFdBFomD34QZUj7SxuuJH5VkYN6PwWmBZZGNLEu1
 B2+H1ov1C+NG6TaMyF+D6Vh2qwFBGF2fdARY+5hezIhl86hplytssHTXXRS3E/W5VfpArFY7AkR
 esT+HGOec81Agn6ppWeWzkNP1QJTcfrLHpAsbtcqtamlczb4gdZS0bJzvNXDIC6C3V4jU/yRO0a
 p3d4+JLeUptRd2SONUaWLhcNHTK/1/2ZKVFusBDDcLNze6+WdRa5dJSzT9jWOOCFycx8IlwPlZc
 J0ZBtQQbQrfwJFA+rzscUJw0QjxRkz1FKkOBu4hzurB8xFZn24ok5pquE2qmri8Kk+GZDZXBu8B
 AZYrXvRb6jDs4te7ofYUn8JyLg1B6s530/oXgCvb0jnH+VbKmxVzTFNlYwpQM3Vt6d/D/0Lx4tm
 V9YTnFOJg5w9ZCx9Q8Lshl6TQa1K29A==
X-Received: by 2002:a05:690c:290:b0:8b5:6b8d:140a with SMTP id
 00721157ae682-8b5f5aaa219mr3078187b3.23.1796257725958; 
 Wed, 02 Dec 2026 16:28:45 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:5424:4b10:52d3:9c44])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b5202bc515sm170501037b3.19.2026.12.02.16.28.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:28:45 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH v3 0/2] SPI/NOR Flash Fixes
Date: Wed, 02 Dec 2026 18:28:37 -0600
Message-Id: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALW3EGsC/22NzQrCMBAGX0VyNiU/tY2efA8RaePGRjAp2RiU0
 nc3qSAeehx2dr6JIAQLSA6biQRIFq13GeR2Q/TQuRtQe81MBBMNU0xSHO3F2Bcg3akGTL1ve8U
 6kv0xwHLI+un8ZXz2d9CxBIoxWIw+vJexxIu31k2cMiqlkQ20Tc1ZffSIVQRXngO4WGn/IGUhi
 V+DM8H/GyI3WtUZDkorLWG9Mc/zB8JQb0QCAQAA
X-Change-ID: 20260803-spi_fixes-586ef497b80a
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org
Cc: Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>, 
 Ssunk <ssunkkan@gmail.com>, Jeffrey Yu <jeyu@issi.com>, 
 Shiji Yang <yangshiji66@outlook.com>, 
 Boon Khai Ng <boon.khai.ng@altera.com>, 
 Flaviu Nistor <flaviu.nistor@gmail.com>, Vincent Jardin <vjardin@free.fr>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Anshul Dalal <anshuld@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds a new Micron NOR Flash Device ID and a fix to the Designware SPI
driver to not try dual/quad/octal modes.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Changes in v3:
- Rebase on top of u-boot/next, move flash part info to separate micro-st.c file
- Link to v2: https://patch.msgid.link/20261021-spi_fixes-v2-0-78af1e8c8c3e@oss.tenstorrent.com

Changes in v2:
- Change datasheet link to use Link: <url>
- Update DESIGNWARE_SPI kconfig entry to pick SPI_MEM
- Link to v1: https://patch.msgid.link/20260803-spi_fixes-v1-0-33f36e764104@oss.tenstorrent.com

---
Anirudh Srinivasan (2):
      mtd: spi-nor: Add variant of mt25qu256a chip
      spi: dw: Add supports_op function to reject unsupported transfer modes

 drivers/mtd/spi/micron-st.c  |  2 ++
 drivers/spi/Kconfig          |  1 +
 drivers/spi/designware_spi.c | 14 ++++++++++++++
 3 files changed, 17 insertions(+)
---
base-commit: b087acc3a35723739373fe074066cd17a95c123b
change-id: 20260803-spi_fixes-586ef497b80a

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

