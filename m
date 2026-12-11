Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA50606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WHreDME5;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=PPz+WPx4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B357810FE;
	Fri, 11 Dec 2026 03:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gpl_mbA1MoH7; Fri, 11 Dec 2026 03:24:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B5455810E1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796959462;
	b=U3N679ANpBpGQsvDz9d+837BYKQOehNH2FymCkCxcbMWrsOyvIq5tE/ElUJQwAEn0u8S
	 SfXcvyDb3yHqiYNXAJSpueyKsNPK4x1qLsJM/nr5EHjPZ6OcS9T6MZ3o0l3hRe92z0AXG
	 UyI0nlde4IZnNVNKIs1+jBOJupOohE36GvzG+658e7SsVmKqgDhQeR4hQXqVXgHCrelUI
	 VN77lebmRKQPcQJr1NgoV8UH4j6XYmvkYIRtgZhGmTYBT3qJi52zwnu76gp6Ymi6A8arq
	 wAlxq4b5Lms4m/VHpHmpIMN/BZl51d6gUIGyCoL7w5NOdVVZ5fP1LowY5K2RtE2k7Fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796959462;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3On6iKxfq7zu91DyVqP2dMyLhMGDxj1MyNGFs8BZV4M=;
	b=L1MmqQCRQXIdYV3F95mzcLjybKcAtRrznYCH9x4NXgscc6oraG2zvS429YA8Z2SehxxF
	 BhuMjiG44Vm588oxoq3Nh28yIgzCxgTcBFgECG9jOLLcslyd64vvg8UBAfNsxl06zep/M
	 pcI5lwiUVbdsVN/AKD04pWxSrxQd4gryC3P8t/E9CxCKeaOYPntNrX4DfA/VwL2ZP4gYk
	 Jxw30AqdcZkthBYRScsTqFUSFOBa1iqnywBSeFGUv8Rl057F+gQW0Uci4gpzfMm5aV146
	 QE5DIHkWC7Pky3+9bSFsOriOmOoyCHhHmOc0vkSAz82ygS+z26SBfeuvy2iSEgRZm7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796959462;
	bh=3On6iKxfq7zu91DyVqP2dMyLhMGDxj1MyNGFs8BZV4M=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WHreDME5xtHqdhl/AleAzlpv6Q7pKs6Fbhok+lAHa2RV+BOGqlcoRqDe5VZ/6sRC1
	 lu9dYPya0xIEW/x0t9Xl5IjdndOpDMbGOgnL/j3+I4QUqk6MJ2zr34OB0wDtelVaTe
	 PqF6wSl9KAaBmdExAHpg4KI5wKpvwL6j3RTU7HsiAmfh2Ybxpsn5HjAN8a1+TsnoFF
	 KA5BO1K80EMHu50latFv0eDZI+W9uUUQiXoFI0V3MUu+LkqMPsSIZ+h2RzIusYGePA
	 s15TBMStour8MUvRDYxHBaZIJP7fBKD7KmhcImUbhv7X/i1c/zgjRq47uEMzZfwPLV
	 ULmUTM2tzLJpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B5455810E1;
	Fri, 11 Dec 2026 03:24:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 35859372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:24:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 271FA40680
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:24:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 58uWRqGwUUxE for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:24:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0A257400EC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=PPz+WPx4
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com
 [IPv6:2607:f8b0:4864:20::1330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0A257400EC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:24:19 +0000 (UTC)
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-33fb4680717so923243eec.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796959459; x=1797564259;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3On6iKxfq7zu91DyVqP2dMyLhMGDxj1MyNGFs8BZV4M=;
 b=PPz+WPx4/4A8pA294GzJ+LqK6yzeUht8jQuanj9byrhnW0NW2QvE6Fd7idPDs0fCU7
 jLDdpoFG6kxyH5ExUv5uEe9t+ZhQDwTzZMHOBR8GG89zPEDxtL+5hm88awhHFN6IK/zc
 7536RBIOYm347ynbhALLzqb9oVOXCvpuSZsJNjgdhs4WhsysZDHdgraAPhqWatMUbRyy
 r9VFHYS4eNwzClVLxoIkPSggQZrMg1eILPEnyTEcqDna5xB1XufRjxZP0+e5W6Zug409
 zRlVR+GBFjm/uBAzLWCcdvlSFB64JNmbMTTNBfvZBjTOhcYCDFjoeC13EmSQglq7aE8i
 XJ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796959459; x=1797564259;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3On6iKxfq7zu91DyVqP2dMyLhMGDxj1MyNGFs8BZV4M=;
 b=x16xi8toD85sLmtRodtEWa27FLwcGBG8CJQINJHLqFqRiS6267lsLN/tLV2viXI5eX
 jr459OivFUdsGH6he3rcXfgTLq7ulIifPoIiX3X55rkRtxKPhyhJ1S5wLSElrMNJC9Vz
 AWt8Iu2jfVE4F9ypgCUhjZsqO1sFljLP0qPSOZBu+VImJlQ6vJnxhxNA+MFyiOJg7eHt
 23uTmNpU4Pdoafon9XyUQbzYK+5qBQu8WXnkjf4U4z5s0naHWjoLAPuvNIJsaCLwIybf
 kaJKGSSjUdpnpPzja+QNQkHXlTYq8ORWfF+MPUHXW6c08TasTvEWfziNoH0lYFTYYqUZ
 5F7w==
X-Forwarded-Encrypted: i=1;
 AL+hErFMrFYfEj12tFKmAEX5YVNPwKg9W8ie1A+423qIaSUKxXPuRkd4bb5XhDIukcdvOiBZkmBfmSQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFOMc8VecRj6Gaa4pLGR10rRvTxVBC0cZEkE4FcUbCV54mv+GNE
 kZvrFkglfbUrJFAivhQ543eqdy1IRXMeIS3V93MUXrYMg4lrP61sfG/STfwlHH0ZI/A=
X-Gm-Gg: AZFdTZf15qMyxKlN8S+Yb+UqyUjnE3AreZyezl/tyW+wBw8yW4qN79lY0yth42la8jz
 ntGJXGZHEVTceH25RHJB2AafUMeTx66PaQEeElFsosDpGXutphffb+GeF16L+Ibw42475Ilk4J4
 pG759NVdkItKm2oZ505Ig9Gc6L9y6OKfaHV7G3SbR+xrwar+qosge8KgmE0CPgIt43r0O3ox35E
 nUIA6BQRZXLoF3QQUnu6X7d6zmSGWCFMNmA9Lo8hqjcUbMB63XtNgQxklCjNDsg75l0tnfRVckm
 MBd1Iyn2Y+wBnFH3CiIgc9nV3y4mjB7lYEprWgYoxo1v+kxsrZMPcdMGSveDhEf7qeyRgfYtOUl
 rsz8OQ+7Qk/PZvDli3kLz79mZWdvQ+Y3bR2tP0HxCA5yYC7VF7pmLpBV9FXu4Qtm8zcTwbXGidC
 cXD1zVKjpxElRCKSCkxTbbRYZDhdRo6bcLLsY/dzyE1YrmV217zxQytdLC+kzMwBaTo882eg62E
 nG+gs073/vqKmIlVPFYNDh865sDq1ycfy72O4N06wqANY/J7B5jhB8wIapaZZgISwEwKAiW5uGH
 KBcoSqH/R/86lX5aNZkW1u/7apWsrO9q7/KowujRFUwR
X-Received: by 2002:a05:7300:1491:b0:387:6eb0:fc90 with SMTP id
 5a478bee46e88-389e35ee953mr1276040eec.16.1796959458652; 
 Thu, 10 Dec 2026 19:24:18 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77b9345sm1100574eec.24.2026.12.10.19.24.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:24:18 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: Tom Rini <trini@konsulko.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Yixun Lan <dlan@kernel.org>,
 Eric Chung <eric.chung@riscstar.com>, u-boot@lists.u-boot-project.org,
 Dave Klotz <DaveWK225@protonmail.com>, tim609@andestech.com
Subject: [GIT PULL] u-boot-riscv/riscv-fixes-for-next
Date: Thu, 10 Dec 2026 19:23:56 -0800
Message-ID: <20261211032358.1188352-1-leo.liang@sifive.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit d61c3cd83d7d2d9dc036f7a9554bfec8be62219a:

  Merge tag 'fsl-qoriq-next-2026-12-09' of https://git.u-boot-project.org/u-boot/custodians/u-boot-fsl-qoriq into next (2026-12-09 11:10:05 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-riscv.git riscv-fixes-for-next

for you to fetch changes up to c348776514c90ade7417e9511bc9f8a3c802beca:

  pci: spacemit: do not fail the probe when the link is down (2026-12-10 02:14:11 -0800)

CI result shows no issue: https://git.u-boot-project.org/u-boot/custodians/u-boot-riscv/-/pipelines/2350 
----------------------------------------------------------------
- Fixes for spacemit phy and pci drivers
----------------------------------------------------------------
Dave Klotz (16):
      phy: spacemit: k1: enable refclk and deassert the PHY reset at probe
      phy: spacemit: k1: don't start the combo PHY PLL to calibrate
      phy: spacemit: k1: restore port A state after calibration
      phy: spacemit: k1: program the termination fields properly
      phy: spacemit: k1: set CLKSEL on every lane
      phy: spacemit: k1: don't overwrite whole PLL control registers
      phy: spacemit: k1: power on the combo PHY in USB 3 mode
      pci: spacemit: power the slot from vpcie3v3-supply
      pci: spacemit: hold the PHY interface in reset until link start
      pci: spacemit: soft reset the controller before bring-up
      pci: spacemit: check clock, reset and iATU setup results
      pci: spacemit: report link up from the link status register
      pci: spacemit: do not force the link to 2.5 GT/s
      pci: spacemit: do not advertise ASPM L1
      pci: spacemit: set the link width from num-lanes
      pci: spacemit: do not fail the probe when the link is down

 drivers/pci/pcie_dw_spacemit.c     | 231 +++++++++++++++++++++----------
 drivers/pci/pcie_dw_spacemit.h     |  12 --
 drivers/phy/spacemit/phy-k1-pcie.c | 270 +++++++++++++++++++++++++++----------
 3 files changed, 358 insertions(+), 155 deletions(-)

 Best regards,
 Leo
