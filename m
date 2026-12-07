Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0692606A336
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g8nWeqw9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SFxPNRDF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 592DB81121;
	Mon,  7 Dec 2026 16:18:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RAtY5XJHW4RK; Mon,  7 Dec 2026 16:18:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 03E518110A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796660326;
	b=imNaPsmiBatrmmNlTACrgEuX56OMYDykrczReNhBttKw15NizyMWtPA2Kx0YiR+DjdJ1
	 Kqt+OlqYlUoOgTxOv4lfmXGftxv4vUW5FowVDby5iZxeDXm9MSKGym0O9a14/C0eUZSKF
	 NFMeZNq/2A+MwQ7XDWP05OIbKhmDQ/fMs1b8GbINlCF6nsgT5qGqiEfiranbxerviiW+y
	 quOUb4kUaASe243UM00MDv1p1+0DFsWyo46KmqgoUg1nsCvVAu7zcf8gmAdJTMOsBOS3x
	 qJdWLQlLS9YmIGgu+ROhf1uoiAamqL1vNnQokSZiqXc5QDyOECGU+GIK8BUYY1wiwog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796660326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=z2zgUaA1R9wsatWugueEScqFaqTngrOVHhkNKI6+FnY=;
	b=SFOIZ2O2H2X8HXt+YBwmtST+yn7WWiiB7JTYriXA/K5booX++LDjc042WBUVV3FXTS7v
	 m4nAVgcRrWiyrif3USOGfKTSIMSpPiSjT2MEUQAeMxbntr7GZ/Cgr1QmBQ41S0aD0LQEM
	 btr4XiXzZFQD/zOwt0yzcfyzj14JTNBZjMyNTNs68FQ1NDC+cxriZJKYbWPLMVde3LxI3
	 DMG9Ez2nNYGgBrU0Ug2ezwRoAFapxD+z8VUqqM5n2M7887XiwuyJe7cD5cM3gUfcr6m5T
	 vwsMdcVTRm+H+IJm4A8y45gykNwuW1KxqU6CIDdOCahvBOjDOCjzBSm8d2N2Uu8qfpg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796660326;
	bh=z2zgUaA1R9wsatWugueEScqFaqTngrOVHhkNKI6+FnY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g8nWeqw94vy17xl9EYWqMo7H4mxWgMzgPMIAqeLpA5IXKx1nPkxHrpaa1/FQ7VvuT
	 0SwkVqSGZD3hewnsfUAwwgBZOD/E4RnRarRU3BVecKh7IfaJiGGk4IH22hIJs5BG5a
	 ft2FilV4nKUef97IfJVDQSzFD7wv4vp8b861B0IU0iZtz7Jew5DVv3xdz2mTFMMb+Q
	 LlWUHYqzc+AGzPyzLrA9O3ybJ6Agq7FUMyim4kRqdOFgCHDVsjkuPkNYQhAEtYuHaQ
	 pgaXph8/AhXVgHi1pxBb8qd8f/m+wQZLVcbr7sxbF7a+uqZerIqSYmUwgllgGwJ8ui
	 do0PxLugnrIig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03E518110A;
	Mon,  7 Dec 2026 16:18:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E26B36A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 709B5400B5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sbvIBaD_Yrvu for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:18:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 152E640085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=SFxPNRDF
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 152E640085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:35 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so24034825e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796660314; x=1797265114;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z2zgUaA1R9wsatWugueEScqFaqTngrOVHhkNKI6+FnY=;
 b=SFxPNRDFFK460ArC7JUaeZ5V4EfvZJxdq+RfKSAlxFXTIYu3M6qd9F5ZAVz8r85Px0
 HjD4OEcpMjW2UMYqeef4aZvsHZyC7WwZG/7/4qVJRrESNjC6Tot8sK7XuOlnYUwpMvbA
 WjJnv4v0URdN0LbwQDzLg7immzH0i4LAhM8NbKgval+6CE+wZmPjywIvssMPWIE5oPrK
 u/eSAcdRffSDiappncERFHJ6GP7oof0Jo1BvbRCmaLaFC/b5vrvtb+nepAa+HdAa0HVS
 kJQlnErd1uTSCAotIar53VnIS/svpEUA6BmDARyRgl3jR+i7ovmwOxVCcb42vzwA/Pc1
 7MFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660314; x=1797265114;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z2zgUaA1R9wsatWugueEScqFaqTngrOVHhkNKI6+FnY=;
 b=Le4mbofjKUIPRd8OrQrgQ6FsaaF0eAM90lHOg5u55iBfStJgW0xcbh2dI5ol/F+Ghw
 HKZh1Z9aj+sfGX6pawKQMhslIuTAdp7gwGB+iKJ4ZIxFE73NafEVRISbFNMO8GQV9NRn
 mtIsLrlVonXlooVPXu8c5QA8l5/RfqlCmxqOuke1MnCiZwRQaxRBibqnxXkLh3uoj1I2
 GLtDDXGOppVDQOgMsQl3yzaAyi777eQJ7Rc01YTaEMIdGdGyUAx+Q4F7lSrYMEVfV3CC
 nD5tewWxQD/TzbpTDz4eX3cOx7fig2G6HVs3/aD0OfLNPtkG6t2xm+zckbEbexkovNHt
 yLGA==
X-Gm-Message-State: APuU4Z8yPeFBncsJERweCuVr9Fk2tzqdTgq7a1/FZs5i8YDzIIfLKhWU
 3GwVbllxcHqpV4E86d9bv4TO1h6WbHW76xqP6OhbHYhYuSZd4tmvrfSvF2FwJwtowDE=
X-Gm-Gg: AZFdTZf7aHy7bYL34rEd8TuUbrt1oCePsIuISBLSx2Xlfy3CrYU2e/2xRHPvTE0G71E
 YTSv7z/SI20ggx2i15VSF3MOeLGFVVlCUre7EvSM/qHbMrWdQo7YBw+sofB4XLEie8iK/lJeXph
 SWIBS5LRLovUWf/7n/4hVWsxxXDB93YPjT5NtKgLK43vD55m6j1briCWmem8vYL/Bgexrn3NZ1V
 MUWyIpAtIPFsaZyGO3k3zW9UFpq6NTHQq4FMcZ6asKprv4UxH6AdUbQ1kAUdUiTaF5k+gV70i9D
 tQ9V179gF1R9Ko2vB8xxYAaKZ6Dsdic1QjD/ZwKGvUysW4zC9UecaFNb2pFqUVf2II6xMKAwXz/
 mxwhz7cMEAHZun+W76lqU6oaw7XR9mEDXfzMeR5GINAO0YZI8RSgDwN+m5cMAlA0+bH2V/p/Rix
 Www6a24DmGizfenq/d99RCBnDAga41pNSjgGn6fGOIvVaf5/iEATHn25mzFhucNCg1SrHI9euph
 RHWxhFzidr8Epu7Jh45aioGhbrH1Qh78yIeZrgH36w56HqTI/sBXUmkpV0qmDR0XhJvVlyyTNj1
 DHGqphg69Ph2LwTk8JRI6il0CkfqFtVovJDurF/5ME3ks17tBktiH0cmtUuBYjKiWXNaMUPV216
 nUtqFOSz6Vpf25c9p57mv1aY=
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id
 5b1f17b1804b1-4bbeb8d1ff0mr231545825e9.19.1796660313767; 
 Mon, 07 Dec 2026 08:18:33 -0800 (PST)
Received: from [192.168.1.103] ([2a01:e0a:a2f:12b0:658c:929e:76f5:3d64])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm688344255e9.11.2026.12.07.08.18.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:18:33 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 07 Dec 2026 17:19:00 +0100
Subject: [PATCH 6/6] configs: spacemit: k3: enable UFS support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-k3-pico-itx-add-ufs-support-v1-6-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable SCSI, the UFS core, the SpacemiT K3 UFS host controller driver
and the ufs command, so the Pico-ITX UFS storage can be used.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 configs/spacemit_k3_defconfig | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index 9bf582564d0..6b8e80325a1 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -27,6 +27,7 @@ CONFIG_CMD_TLV_EEPROM=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MTD=y
+CONFIG_CMD_UFS=y
 CONFIG_CMD_DNS=y
 CONFIG_CMD_WGET=y
 CONFIG_CMD_PMIC=y
@@ -62,6 +63,7 @@ CONFIG_PMIC_SPACEMIT_P1=y
 CONFIG_DM_REGULATOR=y
 CONFIG_DM_REGULATOR_FIXED=y
 CONFIG_DM_REGULATOR_SPACEMIT_P1=y
+CONFIG_SCSI=y
 CONFIG_DEBUG_UART_NS16550=y
 CONFIG_DEBUG_UART_SHIFT=2
 CONFIG_DEBUG_UART_ANNOUNCE=y
@@ -70,3 +72,5 @@ CONFIG_SYS_NS16550_MEM32=y
 CONFIG_SPI=y
 CONFIG_FSL_QSPI=y
 CONFIG_TIMER_EARLY=y
+CONFIG_UFS=y
+CONFIG_UFS_SPACEMIT=y

-- 
2.56.0

