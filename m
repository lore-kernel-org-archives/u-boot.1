Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC41606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 05:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=APT4Rsnk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNf1NZKk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4F84405AB;
	Wed,  9 Dec 2026 05:46:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c8se_sxGn3tX; Wed,  9 Dec 2026 05:46:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B2429405A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796795180;
	b=Ny5AQTY2nTiICD0ufTsaJux2naGBFo4ETSQj3HPyJq54FrcRfqZ2LTJ9SBIywtp/VUix
	 yhASPhXh36FYkoj9/T/vNKLToH478AMy270loY8FkgTQk1wzVNu67ly7cfegQJUtDr9Wl
	 vVHJGxnDQR/g3ENgbVDGPoqWQleDhEQVrA1ztqCVYFas8bAmpFJzlHZLbuk8N9yesYRQB
	 uNkqpQ3s9PXsgaNMjqdf603uwb+wunp6vuI8laNfCMJzcO4drvZD6NImDYiRwrKOu4MOM
	 PkeKq+uLj45DVUpT6CsDaaVHlJ14IXTHWJJrb6MdPVHHGDEIbay7F8XZOjXSk5Brddw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796795180;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NU3VtWFP6fG/Qg1dwkHAX5O59N6ZROYKDQX0caeniqE=;
	b=rnmNllNG3wjFCzCAL/b7E74zsLD6oFRuVdtuOfxY+pQzEBPFccfUYxBK/Ge8WCYjceoq
	 hSmyx6o/pqFGsFboKgB9RbSj1Njm8lIenu0UaA4xR0lq7RtkIgDDdIZNRenVvTjP4Kqk1
	 6Mm0PiqfljhvQP59wXRqQzh7eYxyyclHImILcsguRHykV5pbygDsFjKQ9Vs/cxXGT8DYT
	 LMFWya24TXJjUDYMWOuSezC/YumfofvNpCvcJoKTRr4G7/bNmVAXx5GKKQcfwYhSqMqLd
	 5v7YbgqLUuW1nQv2UUB0ZVgGJJjcahV5BAFrVZg2vq03H9mKoZ7qBvYPexnKbxz5O6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796795180;
	bh=NU3VtWFP6fG/Qg1dwkHAX5O59N6ZROYKDQX0caeniqE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=APT4RsnkgEyCImxfj2WjgeUpqyO0KG83qlg6sADfVbDDjTCz5MQoXBDiX1K25WaK1
	 LygoUU/0uhIhrzYPs60w421eLWyZ0uvaHhEUewsB4axEtiG65p9OUkD8FtZAM1ZtMP
	 9tlW0i/RZyl43EZDFRpdpYq/aygJ+NcdrByoCVY10LdHEUYN/fI7IWKP0up6C5v4uT
	 UCCoS+SCVqCMs7Vsm2bzoVma4z3yIBmLFjFoEpF6ImmHT+3AAFqqyQWsM1wZ+hMJaa
	 0bhUjPfRzVgjtmCz64yULR5lHTYql66uu+Cw5vTItHGA6k9k738EZEuHX11Ga3yzAQ
	 KzIUzdWm0/ZHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B2429405A1;
	Wed,  9 Dec 2026 05:46:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0857F36A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:45:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E203E80E14
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:45:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kOaIjihRDFy3 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 05:45:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1678580DC4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=joe.skb7@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rNf1NZKk
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1678580DC4
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:45:08 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-716c0217635so828787eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 21:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796795108; x=1797399908;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NU3VtWFP6fG/Qg1dwkHAX5O59N6ZROYKDQX0caeniqE=;
 b=rNf1NZKkO9Px8CXvp3gjUJIPm8lIPv3jquqjFJFmu/enXjc9gzTfEypvuAuasskC14
 LZHPtGsvSk35CeI0ts6duJ6cXXgjtVknOtSx2Pxrs0lhm/va2ZFCOrpjo2hJsq/yKPYB
 l6+fsbxADqXZ3LgLIN0b69pB43ZCL+7XpggDluwsWIwp5YRcppzWY1/kDJ1rUYkTs29g
 KhLxFAQ/i8BQwZc5Q1sWVrg/bW483gNMpk6LkAYz2LP/wojidqWXk3XrwlfW9pZWliVV
 A4/zl1bQa0uOHZHBQRBThXGZO56QjFdT8klCBV+wR0oNBzoI0LAI3yuuCKr6r8ZpnaSF
 CXZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796795108; x=1797399908;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NU3VtWFP6fG/Qg1dwkHAX5O59N6ZROYKDQX0caeniqE=;
 b=1iinWBS+8UFMoD57QmUHXy/P+XsXPkr4jCHo0RVKqQDcv1zhbOZg21rRn2T8gxmDrx
 GCw3wwf9wN3KErUR4XQp0IVERMQmHIIFyb8HQDwR7nEH9jUtkj5JAXcTArogD55XsXRa
 U9hA5nLJrujvKDoiTSv34OCVX5iJXKyEnr/7J3pmuRVrIHKqwCrlNxfnDl7P7NEyMcDj
 77G6Ld8eDduQA5OHJKSftgYuOwYvnGnB2hx0PU0TN2XYCGbXYPXOjX0Nb6QX2fvGpcpQ
 Vlg/NWRkmeQ8KRVSqhnO30kEOGPhvUW/Y24hbq9vAAaXRs11hXwQ6hzIJ/fTh++W0y7l
 vx8A==
X-Gm-Message-State: APuU4Z8hAUQT78XAK35qkxcwYioD6L81XzNZefU82pJC/WQk2O4+a7GY
 QxXWFXOKtqxScDVlizqt/oWpcQn+VO0TPChJP5zWORpyLVjhXjOg28RNF0K7Sbh99QJY/w==
X-Gm-Gg: AZFdTZej4NUQbC9oy2jdVITBFt8+f+fa8YVjiB9W9trOgYs/ORnIDL1eDaCM1mraMGg
 7g1gXW5GLyIFwBA7kSd/cNlRqySjrIxRRY+w8fFv+MBTEllhRbIsy6ZLnq9rqtkGAO5tpSf28R2
 4rVjprobVKQ3WP+IcTzQ+y2YioY7Wd56XbOCPDBVG8cbFP2rMsou83diMPzlfSND7vojlPYZ9au
 lKp51/jLiV7U1QA7CsCwDr7b9CrnNLv7Z7EzsV/Pgy5wRydqt+tiwJgibZN5BZtJd10bj3lmE0p
 Npnkz+gwwJkHo3f721lYJ5eUScdhZMPVEi1cXnYXF2Egi2rVUgGYAxW2hYWD7GrmxXYe2L4hCoy
 PNc+sFIIswxsbK/BavMJXEuyasYDFtnGKho2Y5S5s3r68OFn0O2gImW9MV7zVjOug6DVMqVJ80C
 P8gFdtgIXa05K2G+qvvij+G1HBdsc/xT81Z6hK7YHj2fNsqLBJ4rU8wNEQVtZ1eh0ffD5Wr0Dtd
 9zwn5Gt6jbV2g30PIpDC0tUP6Pfea0AMkQb1iA6obMB7iPE6dzCuNi2U8WkcGAT/aYGJW/pgEhM
 jMhbvmpr4jhVB+wP0s6hohijyeLsA2kfDkfg93Jz0FrN5ZOcVxgtR20rhZUfwhEPTkVLk2wADX9
 TGEgW/pxbtOREipkU0iWbi9DODZuZFg==
X-Received: by 2002:a05:6820:1381:b0:6d3:abd1:9b87 with SMTP id
 006d021491bc7-71c1b05041amr3269482eaf.45.1796795107651; 
 Tue, 08 Dec 2026 21:45:07 -0800 (PST)
Received: from localhost ([2605:a601:aadf:5700:264b:feff:fe59:d7f7])
 by smtp.gmail.com with UTF8SMTPSA id
 586e51a60fabf-4f4c1f0e648sm1334493fac.16.2026.12.08.21.45.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 21:45:07 -0800 (PST)
From: Sam Protsenko <joe.skb7@gmail.com>
X-Google-Original-From: Sam Protsenko <semen.protsenko@linaro.org>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PATCH] MAINTAINERS, mailmap: Update Sam Protsenko's email
Date: Tue,  8 Dec 2026 23:44:32 -0600
Message-ID: <20261209054433.12532-1-semen.protsenko@linaro.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 05:46:19 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sam Protsenko <joe.skb7@gmail.com>

Change my email in MAINTAINERS and update it correspondingly in mailmap
to stay reachable.

Signed-off-by: Sam Protsenko <joe.skb7@gmail.com>
---
 .mailmap    | 3 +--
 MAINTAINERS | 8 ++++----
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/.mailmap b/.mailmap
index 69864244d02f..23179a5b9df1 100644
--- a/.mailmap
+++ b/.mailmap
@@ -139,8 +139,7 @@ Ruchika Gupta <ruchika.gupta@nxp.com> <ruchika.gupta@freescale.com>
 Saeed Nowshadi <saeed.nowshadi@amd.com> <saeed.nowshadi@xilinx.com>
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com> <lakshmi.sai.krishna.potthuri@xilinx.com>
 Sai Pavan Boddu <sai.pavan.boddu@amd.com> <sai.pavan.boddu@xilinx.com>
-Sam Protsenko <semen.protsenko@linaro.org>
-Sam Protsenko <semen.protsenko@linaro.org> <joe.skb7@gmail.com>
+Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@linaro.org>
 Sandeep Gundlupet Raju <sandeep.gundlupet-raju@amd.com> <sandeep.gundlupet-raju@xilinx.com>
 Sandeep Paulraj <s-paulraj@ti.com>
 Sandeep Reddy Ghanapuram <sandeep.reddy-ghanapuram@amd.com> <sandeep.reddy-ghanapuram@xilinx.com>
diff --git a/MAINTAINERS b/MAINTAINERS
index 0e099ab379b3..08da8a965ae8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -99,7 +99,7 @@ F:	drivers/pci/pcie_dw_amd.c
 ANDROID AB
 M:	Mattijs Korpershoek <mkorpershoek@kernel.org>
 R:	Igor Opaniuk <igor.opaniuk@gmail.com>
-R:	Sam Protsenko <semen.protsenko@linaro.org>
+R:	Sam Protsenko <joe.skb7@gmail.com>
 R:	Guillaume La Roque <glaroque@baylibre.com>
 S:	Maintained
 T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu.git
@@ -584,7 +584,7 @@ F:	arch/arm/mach-s5pc1xx/
 F:	arch/arm/cpu/armv7/s5p-common/
 
 ARM SAMSUNG CLOCK
-M:	Sam Protsenko <semen.protsenko@linaro.org>
+M:	Sam Protsenko <joe.skb7@gmail.com>
 S:	Maintained
 F:	drivers/clk/exynos/clk-pll.c
 F:	drivers/clk/exynos/clk-pll.h
@@ -592,14 +592,14 @@ F:	drivers/clk/exynos/clk.c
 F:	drivers/clk/exynos/clk.h
 
 ARM SAMSUNG EXYNOS850 SOC
-M:	Sam Protsenko <semen.protsenko@linaro.org>
+M:	Sam Protsenko <joe.skb7@gmail.com>
 S:	Maintained
 F:	drivers/clk/exynos/clk-exynos850.c
 F:	drivers/phy/phy-exynos-usbdrd.c
 F:	drivers/pinctrl/exynos/pinctrl-exynos850.c
 
 ARM SAMSUNG SOC DRIVERS
-M:	Sam Protsenko <semen.protsenko@linaro.org>
+M:	Sam Protsenko <joe.skb7@gmail.com>
 S:	Maintained
 F:	doc/device-tree-bindings/soc/samsung/exynos-pmu.yaml
 F:	drivers/soc/samsung/*

base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
-- 
2.47.3

