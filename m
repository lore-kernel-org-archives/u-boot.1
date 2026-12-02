Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F2A606A325
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 03:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=R/cY6Zvj;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hwyZDREn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE7CF80E10;
	Wed,  2 Dec 2026 03:44:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VvS7LyZL0dvS; Wed,  2 Dec 2026 03:44:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 167CD80E14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796183042;
	b=SBshG3sRVGA+mnfn/2mI3NS20NWRjlZ82I1kIt2KeZ9YOf7GEBrPT6htEXm9AdZdqXJi
	 Y00v5bmNYRZgyCuRsi53fUuCmaVXVPo36TL0YrDwSPhFlIqhif1fXmekgTmvFPGajmH6V
	 olM2HujmqrR+LY6HMxP5tr1ezwX8wuLfV6gZCgoaj+gO+THGqq8hkSlxMqLK7lq88gtcM
	 rX6mPqvCntpiptxrgLV4jkwgT3SXECzkWGz531jrluNg5OR6kIvNZBy+q9+CU99BiFlki
	 P/b4H+CUmELQ7H3QK5HWfDCMkR/K3/READveDXRfyfPsULPXDBhaY7UcIOHJu1LY5Tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796183042;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PYo200kLbVYo6iBdpXnxL40zC+5OrZEfAAbhbz2GHMs=;
	b=BAFwZL8iAJInuzbni7WIlsb6O1wRmAXdvI9M8u4XCkPoZQOHYJLaEF1qIqxWoZZg0FnH
	 ZjqeuFU2TQn0s0lQjDHWPpx+v2PeFkuC1ygbzkAM/NrLgg9nUBsLiEzYI6zUCLfuvMGxL
	 RRcnPiiBs6vXYlQTu2o4Gi51lSQZLrOPamj93BUku7n3JZ+YRHA+vMsEmMCw03OXXQRT3
	 dR0ecxNgl+/OVCg5Dyk1vW7V45xh1jfgl7UlIdHFzg5FJVbBYHCcN/PNk8r/qAnbShiL7
	 6Qinfc1afxB7Ljhy/UcBDL5Pd5ALvafxP3ottOjAwgdGgIlyHT77tl5Z3q5hdRDGZSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hwyZDREn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796183042;
	bh=PYo200kLbVYo6iBdpXnxL40zC+5OrZEfAAbhbz2GHMs=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=R/cY6ZvjgmEcIbTYPTdoj7HcxXx3ogeDUW1aM5Vnh065q8/YHB0eiGVzNkiEAyjaz
	 prsJ3XFlvoJJRl7+JqNFV78q1vkD/Y8GEpNwZ8uJXP0sd/Pw3sFyEKMlHh5I7v4UdK
	 LsPwLkDfUa5excNhB8kUKrvGfrCZSABFNfvpbwmWZ5XE/4poLV5zj+eWvz4hYyWbgw
	 3Fhsxo0db4GENI6IP9y8dpSS3S5FuFJu4Owxyadj/vik4aYMbnjfGI9iS6YlzoE9Cv
	 QwhCglbS3mR0pS7a2pKF78Z//i1hvcWASFaEeS56oA9KYoszsrJKqC2xj21ZlhmzX4
	 jWhSuNJCMF1+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 167CD80E14;
	Wed,  2 Dec 2026 03:44:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 473E6325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:43:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2CC9180E14
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:43:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wiWZBa7ifZ97 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 03:43:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 661E980E10
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b12c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12c; helo=mail-yx1-xb12c.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=hwyZDREn
Received: from mail-yx1-xb12c.google.com (mail-yx1-xb12c.google.com
 [IPv6:2607:f8b0:4864:20::b12c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 661E980E10
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:43:56 +0000 (UTC)
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-675617e81f9so14729012d50.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 19:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796183035; x=1796787835;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PYo200kLbVYo6iBdpXnxL40zC+5OrZEfAAbhbz2GHMs=;
 b=hwyZDREnwR8jUQaT3l3xExoq1RcKsQTtYpb9OblAf+MT4osYqDfgVtgS8iPycumhcL
 FNh3lrnKXvMcma795yA0N9LRbJuh8odq16qm7ac+PrOwnZjhFJqw/URLRsyjwW1sSrHd
 W5vkIBaG4AesP7wd97/KdH75Kcc3XLS2FYnfK+jI0rbifweg1NuQCNgT22OYYfxMXssi
 NuOCEHZsBje0nU6V6bOFBuvhhG9q0jC+86XRFbvtIIy2X2Hg4f3kTpqUdxm59julcyjH
 yge3o6y/rcIB5kf+3Nu6bbwNzs44ltfCEUlnkh3dB/qOACPaMo/X99r7PONhE2sG+7CP
 mVUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796183035; x=1796787835;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=PYo200kLbVYo6iBdpXnxL40zC+5OrZEfAAbhbz2GHMs=;
 b=lj5Z6iHbSMeH0FiDXNWCmZrwNL26nJl3rVMPsBOXLEZzuDFuRaA8b6mEljYfA+BmnN
 khLvcSkgXU08wcScTeCfaDcG+lCvR78AFgviF7w+QvrY9R5r7DXisYUaKWxw6URjHVMR
 YAfGS9dRXrwDz2zdnVKePzo48WWQhiA/j2VKdPfqDAgnekv4W8bOAeG5ve1yYiVTb9ib
 LvAq1CO6xKk8rRgFEZ5vWxI/9DGY8pKkGqoGJPurSYpirzTkKkfAaFhVgmUr3xTIxNn6
 i1pmILOBw4fLC49GGqCGJqOYryPwDogEGs31m5b6XYEKifEWnRnpRzEkomPc4G7j5iFF
 ai+A==
X-Forwarded-Encrypted: i=1;
 AL+hErFMcB5f7kHsDwh73EIBCsy0LOsTSup7ekgSrVMEeiPpUEYfs0XqHpCvwlAelj4UtyS4go+Nkd4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/yB7kB/8IT0t+rbJTWU2srGkAst4lF7IVF7s7ZgmtYJLg8kBZ1
 HZlC43XJWwI4Wk2jfNbbYcQahj+GBxWIgHfiJtZPmenUaO0cRm0bXTEzCvIROFHrdcQ=
X-Gm-Gg: AZFdTZcLlt4HzPlAl1lbS8mj/NqO5ji3pUc+NFajyZOA+fEZc0/y5MZn292G9Vx1CmR
 5BoYXYPtT/mvM3Y8QVG6+dJTcfnUCTutMLQIP6XhgR/hdYt3BUZ8m/jBfGZ2EDANhdt6fZF2Dtw
 1AQMtnxPdewzRqkL68HhxU9C8OwdtzWXPf3T/6U0va9y6egSPJX3g0r1KIBQxuIKqSGxsjVK0DL
 eF5bwCJ2TwyoYKlM7ePLVSxlmhe8dvCDV3tEW484wgw+U35V3agMAcKyLcWFlMDbI+QKk7sYoI5
 jElOYSQVyGp/goHdYFdrQdI4fAQile4eZuzdlLKliNwQpVJcfsy2RNPyF1sDZui+3LCn6JSq/u3
 7BPnPeHqViizlBuFFldNf8+0FzMsLTfpkj8p+c0USw1qqXQqV8d6OP5fOgCdAmjyeu4pKOLhZs7
 O6AM3KWIk9bhj00nckHMN5IAqERydMQxAWLos6nmDo3FzQSUorNWsBc66TW0I4BwV50cvgGUfja
 WTlDInQVMdh2gK5lsGsGk67c6i58SBrQcim8uRI76hlLJW6S26w6ey/oynIjnVsLPMws3T0D0aX
 WxMO3U0SFX/pXmWSvJabl+2EcAjbDZPWgOQAtTfx6vdL52ZasEOP6zavn25FUwrsCvq49uBSwaO
 bMrdz2zA=
X-Received: by 2002:a05:690e:130d:b0:67d:c1e5:9094 with SMTP id
 956f58d0204a3-67df43cf2demr17414519d50.34.1796183035623; 
 Tue, 01 Dec 2026 19:43:55 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:f185:d25e:ebb6:9af])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df337bfd7sm18170689d50.15.2026.12.01.19.43.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 19:43:55 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH 0/4] Add support for Tenstorrent Atlantis
Date: Tue, 01 Dec 2026 21:43:52 -0600
Message-Id: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPiTD2sC/yXMyw5AMBCF4VeRWWtCG9dXEYtiMCIlnRJJ490Vy
 y/5z/HAaAkZ6siDxZOYNhOQxhH0szYTChqCQSYyTxOphHarNo5YZKXSXaFUkVcZhHy3ONL1XTX
 tbz66BXv37uG+H6gXlDJsAAAA
X-Change-ID: 20261023-atlantis-583ab7337695
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>, 
 Raymond Mao <raymond.mao@riscstar.com>, E Shattow <e@freeshell.de>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>, Guodong Xu <guodong@riscstar.com>, 
 Stefan Roese <stefan.roese@mailbox.org>, 
 Chris Packham <judge.packham@gmail.com>, Adam Ford <aford173@gmail.com>, 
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support to U-Boot for the Tenstorrent Atlantis SoC and
the Tenstorrent Atlantis EVB board. This series adds a DT from [1] to
arch/riscv/dts that will make it in to Linux v7.5. Once U-Boot is
updated with DTs from that linux version, this board will switch to
OF_UPSTREAM. This U-boot build can be tested in the tt-atlantis machine
in QEMU, with working UART.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Anirudh Srinivasan (4):
      riscv: cpu: Add Tenstorrent Atlantis SoC
      board: tenstorrent: Add Atlantis EVB support
      configs: tenstorrent: add Atlantis defconfig
      doc: tenstorrent: Add atlantis-evb

 MAINTAINERS                            |   6 +
 arch/riscv/Kconfig                     |   5 +
 arch/riscv/cpu/atlantis/Kconfig        |  14 +
 arch/riscv/cpu/atlantis/Makefile       |   5 +
 arch/riscv/cpu/atlantis/dram.c         |  21 ++
 arch/riscv/dts/Makefile                |   1 +
 arch/riscv/dts/atlantis-evb.dts        |  29 ++
 arch/riscv/dts/atlantis-soc.dtsi       | 467 +++++++++++++++++++++++++++++++++
 board/tenstorrent/atlantis/Kconfig     |  26 ++
 configs/tenstorrent_atlantis_defconfig |  22 ++
 doc/board/index.rst                    |   1 +
 doc/board/tenstorrent/atlantis-evb.rst | 366 ++++++++++++++++++++++++++
 doc/board/tenstorrent/index.rst        |   9 +
 include/configs/tenstorrent_atlantis.h |  12 +
 14 files changed, 984 insertions(+)
---
base-commit: 55e5c6c34c519947641c3a02e449f09a6c5e8fad
change-id: 20261023-atlantis-583ab7337695

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

