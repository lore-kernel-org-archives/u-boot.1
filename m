Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17350606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OgWQcxg0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SIAgm1ch
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E08184104B;
	Fri, 18 Dec 2026 09:51:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VxcsOG_AIkj5; Fri, 18 Dec 2026 09:51:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EF12F41045
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587485;
	b=h/DRedb3DVgqYDwKHD4rFwQl4CyB5MFucXBfbaogCgXFUpgml471GOT8kuem3+GXXYGr
	 DM4f9ZhJjQOBOb1b0u/ZLXNj6sQejxyS8VtUuwdrsj7KJ7F+8dLQosduwWkp7bYS1ZThi
	 Vz+6gpJdIQDm8v93+7hhPNwk6JN129DxXGJn77HOHMzqQYJCSzGEckpOmVX2NYpciMI3T
	 OCjeB5F1mYjSzwjV8N3oGfH9vTeZckx4a8CTnLjVQyVZ0jGDHDJv3/GRXO0OzFrTZ/Ob0
	 TfTvX6XDTHMtCpMtiAh1GzUepXM4FHS4zGKIpR9wZQUE8XQKCcN79sP7rQ8C0DARAgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uJ194rnfc1IEhan5kVZ6SfPuoOyPI9RwuENaIRWE9fw=;
	b=N/Xiw2lCj+q0hY3lozyCfRmHbOeb/QqYAnIEKDHqFDVSVivUmD9R1/NPri2+dXpR+KH+
	 Eei96sn+54q/1+s9c0tgR+E94fJ/3dRPRSmY7+J10yliePLKFaPXmvw40jxJcd8qfLf0K
	 dotfqtcykSdM+zyLA/+CC2DFdHDtMzX5YnrylOU7f7w0+Io8Zq62XJVz3bs1oW9VYeWsM
	 R0TpAACyKqe8qXgiYMs8TBFIvJNSOTOExxbCtgJw91DbXR3UKxVKfIsH13qU4C33e7H5z
	 zHnIQBGDiLCTZFF0H1gkDGUoBzDQnZ1mykzAVlovHGrpO//CTlH/sakxypKu2DcQw8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587485;
	bh=uJ194rnfc1IEhan5kVZ6SfPuoOyPI9RwuENaIRWE9fw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OgWQcxg02z7Rb31EVapJdnIiN9AfdAWsPIxHWPoO7ZC2yWjJkA8fatwrQ70t3nWo+
	 zH/zH6oG7lMxjPiFvCdYU+7aU0U4qMj2Xa16LF5AMC3s0RnvIxfaM6PrYXr4ZPIRXm
	 We7FVK7ctm9OOnDsB6fpDvSL/CuWsOQgIOFpXasK4FSCeuCpGFoCfG3kLMj9REnBSo
	 T625xejh7WEB5YMHq79MDTZPiQ3GumHvzK5ANsSSlf3HeET7/dkt/3nJrRCNlheGn4
	 KRT1m/DdMB1JoG8ppFYZTxRYGkeCrtbxnMS7dx68VpN9+DREbtu3hgyInOTCZWhTf5
	 TtokOF+DsuU9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF12F41045;
	Fri, 18 Dec 2026 09:51:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F3DE02B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E5891606ED
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cvqmm4Rb4dso for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:51:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DB565606E9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=SIAgm1ch
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DB565606E9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:22 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so285638f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587481; x=1798192281;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uJ194rnfc1IEhan5kVZ6SfPuoOyPI9RwuENaIRWE9fw=;
 b=SIAgm1chO7zULrLs0PpPJf76PhBO/XCabQTTrjPy8WG6UP6ZWOpAWandfv0EAKKdLM
 xneltySmgqqu9d9zwoBeo90soGGIKECBv/9POjEv2uZ8Ax+ga4WMZjkoTTkOwVe4PeZ6
 ZVNLXM98dPHNv44u2uW3EPctD9j9jsvOk9vi8P0nJY9yliJC0O7Teq+0I1dRik60IYt3
 XsswelrQ/8fkNpZwTS9q4IO2KJbVpylop5U58yPuXRsONbXxJys/Feg3hM82EhjlF639
 H/qSW+BOfixgRUdSc4Kz88LLLKtdaYE2ASAStWiZn/AClNyi/j1n7yv/ZGSVAGw2upi1
 V2dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587481; x=1798192281;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uJ194rnfc1IEhan5kVZ6SfPuoOyPI9RwuENaIRWE9fw=;
 b=iMGidZxr8Msxa8eYC4m3PR3+HR1co2wZdaX/7YA+yKqSFD/+ruJ3LC9Wun3i/MDFK4
 Zwch5k4FXUTZB398Z7Eef7tXGu319rcAqP2EMbgQf3Imi0sQCr/5NMtpay5HLgfrHs5X
 VYh67jRR8xRKGUxssfo5hIhmbHQy0avmaM037T2r2aRV0/s9ZJZ5kSp2OJKE4y3QODrS
 qy06/0/9kdv+w/ibkj4HXXTBXiOFX0776Q07YLiEV5+RAbffgumyFTWmSsKCvaigqxJD
 vCNLF4L+aOnUNFRBU+kw7uXgLue318Gr8J9nKzx2fKz4mhp5y85Xk7IPBqtf8/6I25ar
 7BZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFQ0JcT+i6iTIBQU1pJ+oPuyaTguPegid7zIyrqLl9nn5rpkKC/c3H52440Vvyw4UqSxBJ6im0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEdFtfveDFpmRSJF5RnLa1DHfyk3w55Zn5Yu7B0w8kIimBJ9HS1
 mdzZj6bRv3dOAmySPq50kGZwXRfGAnkI9TlfOpMSoqNpmw+tQx3IsbuokVPfLYftpls=
X-Gm-Gg: AZFdTZduazP2i0wLf4B+2tt/FQ4qZR4dE/nSsyREsAou5/zrvqlApqEZDoOPWEFMpVc
 QbR0ql/L2EvsAHtbxn35Zg0YeEb56jCFpZgDKGHhruOCAWzc2sTjioyZ5SsoH+I+3chuIoiPv+b
 09yj4lgUyUFRYtNydSbG4T3/gOoONF8nNk1CqJRhkPfWTnFXpkY/ZyFhk1FJqJ1tvG5VgPv4Xye
 +ezH0o0Ff1if483yvd2N0Culm/kb3etzIWJhLPBGvwuRBGiWdRxMRglE1w5OqPB0DI7iRU9ZauD
 O+OOWRBMPHR4lqjPqGzewJRT3syI9XvebiQKRZNqyodRhSZWgfFQQ51MYRpQb5jx6TE7MYxnwPN
 CEs+VNK9Ikwmxl+3A3SJchP9S93RsKCwsqUVqwPTKNYmFJC9gH0xvgcpiMz/v1kLXTEXuEa5Snz
 Husb7TIiCdYN/V2y9H6MY+0lj6d7K+mNfNCKNxEEZcoy94OdcavCkJRCyFgae84h6PdG/wPsue4
 Ph9n4jEDvRAstgOEJF2cSnXio/krUEOmTEXG5IgVxyq9zqDBfazHs7QkXdAePOaEMCfkkwpmYQt
 SjRCCU2wEgvRBEUHA4F46m0gtd+bZMxP06BZqR5PaOGoyGaDkXACyYGLrEdC3RILICJpxdvMCUv
 FUEc13l+ueYFy7B5s0X3o2BE=
X-Received: by 2002:a05:6000:4618:b0:4ed:d3be:f043 with SMTP id
 ffacd0b85a97d-4edd3bef130mr1418919f8f.16.1797587480685; 
 Fri, 18 Dec 2026 01:51:20 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecc78fd833sm6384550f8f.28.2026.12.18.01.51.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:51:20 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Subject: [PATCH v4 0/2] renesas: Clear the RPC PHYCNT HS bit
Date: Fri, 18 Dec 2026 10:51:17 +0100
Message-Id: <20261218-clegoffic-rpc-phycnt-hs-v4-0-e776ff456595@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIABUCJWsC/yXMwQrCMAyA4VcZORtYw5Tiq4iHGdM1Il1ptqGMv
 bvdPH6H/1/BpKgYXJsViixqOqaK7tQAxz4NgvqsBmrp4sh55LcMYwjKWDJjjl9OE0bDjlxL5yC
 eeg+1zkWCfo7z7f63zY+X8LTvYNt+EMwUT3sAAAA=
X-Change-ID: 20261218-clegoffic-rpc-phycnt-hs-421025fe82a8
To: Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 u-boot@lists.u-boot-project.org
Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While testing the env erase series, the R-Car X5H Cortex-M33 port hung at
"Flash:" once two environments were saved.
The board code sets the PHYCNT HS bit, which is meant for DMA.
With HS set, some CPU reads of the HyperFlash never complete.
It was the reads that miss the RPC read cache at an address not aligned to 256
bytes.
The hang depends on where the variables fall in the saved environment.
Patches 1 and 2 clear HS and fix this issue.

Tested on the Ironhide board.
Patch 1 is only build-tested on the R-Car Gen3 boards that also use the
RPC HyperFlash driver. I don't have one to test.
An LLM was used to review the patches and chase the RPC issue.

checkpatch.pl warns about an unknown commit id in patch 1/2, a Linux commit.

---
Changes in v4:
- Split from the env erase series v3 as Marek asked
- Link to v3: https://patch.msgid.link/20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com

Changes in v3:
- Rebase on next
- Link to v2: https://patch.msgid.link/20261125-clegoffic-env-flash-erase-v2-0-8d31a33a54d2@baylibre.com

Changes in v2:
- New patches in the env erase series

---
Clément Le Goffic (2):
      mtd: rpc: renesas: Clear the PHYCNT HS bit
      board: renesas: gen5-cm33: Do not set the PHYCNT HS bit

 board/renesas/common/gen5-cm33.c | 4 ++--
 drivers/mtd/renesas_rpc_hf.c     | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261218-clegoffic-rpc-phycnt-hs-421025fe82a8

Best regards,
--  
Clément Le Goffic <clegoffic@baylibre.com>

