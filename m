Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC589606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b78mYXjM;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Qup9f5NO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7FD2406E1;
	Mon,  7 Dec 2026 16:54:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZktAxNeSGdM3; Mon,  7 Dec 2026 16:54:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D92ED40665
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662489;
	b=D4ZJx0axzUEemi5iN+dEBMQr2S3MFD0VcHK+b1tkgocXhTMWCgJmT2xZu3bZqagNNwJf
	 4IOkrQatzqLOLqee6y+aqBov4JKSXgURu9w3KGB8QeyuDID5fSjTDltmnTmnHn0OvtIjT
	 0iZV2Yuru8mnwwrqG1BYR57CtDJp4/uia2g9kPUq/dRwX71cLIxDGMcWORDN8J8nzHBaA
	 THya9xTyAsH7voDrXlKyUUwCCR8xlb0J0VqQwO8YUj3tbocQKqUwxiBD4q3Z0vgcbCGQh
	 wpIijXUzNNCMtAcyatBviKboGKB9OK9bnT5nSEQyGZ/8CP63A8hT2j+LCQIkFRuGp2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662489;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5LfxyzlWSm3bPhZLv/hGT3eIgxBe6h0ioaByqBLFyjA=;
	b=mLoTbGgs8jaELgcd8ZCII4xbYmU8T6EYzu/dL/gsUaoTupkgNo/ijxtUY7meOVzRo5bt
	 ZKHLnPyf0XV8lD5Zw2gBYB3ETN7V4t7pbkHWb1JWVJU57teoNcnIAXig++hWcLacNfvlU
	 NusDmT2eM+KzGprvL/c2g1dNorJTGm1TpQaAE33JsnUlT51vX49LT9Gv5HBkczhh0OnRN
	 JWFbkk6GMsKLMU4fDU3JeqKEx5AhDlfJvUbLH0sAFDyHFY+6kGuBHhEcAPic7NdR+aQjr
	 fRjlAg0aGi/rOkB/b7Da8qX3tTk+/V0O3N2qPfMqSZqTH3W4jyLAt8ldxFfnHvdflZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662489;
	bh=5LfxyzlWSm3bPhZLv/hGT3eIgxBe6h0ioaByqBLFyjA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=b78mYXjMV+b/MppfMNR8l0xEsBiBKd+tTU6f0NTzwA+obB3FVWLmfzcc7cvyk0rKS
	 Wgiw0VxyoFLYSibfeS6yemMSOCUiVzw43rHHHlFREDdJol1dRX1Z13a/KETKcs0np2
	 xbXmR7dNg8hS3qsUXFZkV0OdxMtKMkp0sdvnpg5fpV8dlDrv+hCe9JIhI57CnAdMBo
	 Ou+ru8qs8WKXomXQBU5BJDtYchm33MwJY89VkasXhKhqYdq8DI6Oy3Teag58p29SA8
	 yjlD1o1jSFAdubARWhIwKqBFTOd1kVUq52B8Pt1pNG6NLcXI0VI9eQI6kETvBY0spq
	 XiE9EJs6f2Tlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D92ED40665;
	Mon,  7 Dec 2026 16:54:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 29134158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1BB7180E6D
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vEjv7-jnpacl for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 093D380EAD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Qup9f5NO
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 093D380EAD
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:41 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso22650565e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662480; x=1797267280;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5LfxyzlWSm3bPhZLv/hGT3eIgxBe6h0ioaByqBLFyjA=;
 b=Qup9f5NOFx46k8X24WbD+d0Csn/Yym/gHjeEse2I5GHhANEh4pE8mj+hUn0qDKZJjy
 E7BlUew5esXegaJaYq1YLceSwtnR9XKCXQWqd6VgnDcj5nJzwOqvcF10R3JnBtmbgvXZ
 +9D6IKa53Y0NQOFIyHUzT4jqgrDpIpbHOPd28=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662480; x=1797267280;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5LfxyzlWSm3bPhZLv/hGT3eIgxBe6h0ioaByqBLFyjA=;
 b=EonDvy+GU1xaDz3HvyBlqVnAyYTnsn2g3lA7JJJqXPxvAmun8j9YjYGA8uHXaP+F0g
 k6lLhTXzh1Y/P3y3Oqb1K/jqaURmKaLJblqn9VdsztiZfbQvxjbEDRUYKqnp4YmXVgtb
 Eaa3U3gwGIonfc0+Qci35WEoi/zKHLOdKOr2mSHI9NZZzpGFdOrQUnsJ+crPDh6Wa1Dh
 26lImiCw3byPKxxcOH/VZEqPe+/CrNGB3mIAAWbpGLZPnGPX+hEjZ9+5+ADT+V59xILU
 KLULdb94aHqyAvAJLhalTtuRQ+LHhVeOL4IkHnVJ5pN0e/3mFNpRwZYqIZ2GJrqS88UL
 ilNg==
X-Gm-Message-State: APuU4Z/AdjgRZbJIVEBw3ka22lJNuDUJiI8a7LWZR6d/YMuCE02ltxGE
 slNMHZkpBAfrvxGeDrX49SmemDOAdNg1W7xq8uDGGKDrK+mg4X3OUre0rNdweaAu7q1sgyEbUpN
 SkIYH
X-Gm-Gg: AZFdTZero+/QYM+W24LYqiOKPAfCfLeuS4+JJOYLkQNulUfZ4GtpFRgq7auy3idsnQ1
 ryOyRJ0pSmRcgoM0T3tIiuDT+ClAi8G+eutj4Opt488qr+Vku6KT7jyetZsj9rHECu6fjsMo/8W
 xkPIUcSdXMvnlGgXMG2tgFYaAIypXo50+jGU8YqfTm7YRbRjSdY2UiSsGD2gkZ6Cnk0gswOdG0y
 lQBBEqduwLVKQ+KRH7q3B+WJ0UF2vMHtX1TUvlG8BDU39NV7ZAHtUl4NH8NxBc9WAjhOknU2DBp
 nhIlEMWfTzAG1WU1AXSfoJkZ1i3loXn8gMXwNKaMNiL742xpmNG5APONzXh3x5KYS9Urmaj/L/G
 st1oipCu0HTw55LySxQyVJlXjuPWO7xoWbJQ/dE+ITIonjx065aL1a1oTp1ecPoXfKJWCMajGHT
 J/UeAglD38BEfFPSQ+mPagHBMS8sSgymqsUTrCnSoXpr8hiKgzqOGye+DXozZ4bNLsd605aJmdd
 15mk/ULJUJA9W06ZKUaYvtUDCk8LS7jSdzPgIUv7iKkY9QCcDspMq5EsXVJDuVg8y/KzmWDlg34
 GAIsxfGUz+F4BHPKZ3BSCYYRUbmBKe5gB+WwKIRAuqgUkeT3MifLhtH0uJHGdHQGDKQlIouQQKs
 C8WJ9mHWYT602xpldvfExy29nH/h+AKdivZa98cbauUBjbuSPAq1kZqv5LEi77l9FL2GspTxeic
 SorXjxAAJO0g7h/RJXmhef56LUmQ==
X-Received: by 2002:a05:600c:628b:b0:4a1:811c:8078 with SMTP id
 5b1f17b1804b1-4bbeb8e110amr225758675e9.26.1796662479781; 
 Mon, 07 Dec 2026 08:54:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c01020sm939625e9.15.2026.12.07.08.54.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:54:39 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Marco Felsch <m.felsch@pengutronix.de>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Vinod Koul <vkoul@kernel.org>, u-boot-amlogic@groups.io
Subject: [PATCH v4 0/3] phy: dphy: align the MIPI D-PHY helpers with Linux
Date: Mon,  7 Dec 2026 17:54:29 +0100
Message-ID: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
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

Michael Trimarchi (3):
  phy: dphy: add support to calculate the timing based on hs_clk_rate
  phy: dphy: Correct lpx parameter and its derivatives(ta_{get,go,sure})
  phy: dphy: Correct clk_pre parameter

 drivers/phy/meson-axg-mipi-dphy.c |  2 +-
 drivers/phy/phy-core-mipi-dphy.c  | 36 ++++++++++++++++++++++++-------
 include/phy-mipi-dphy.h           |  3 +++
 3 files changed, 32 insertions(+), 9 deletions(-)

---
base-commit: 86193553d676e80bdf134cfd5dea6ae4cee80844
branch: imx8mn-bsh-smm-s2-display-v4-dphy

-- 
2.43.0

