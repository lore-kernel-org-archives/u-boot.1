Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638FF606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XX+nU9A1;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=BlGnLTRz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 407CB60606;
	Sat, 26 Dec 2026 10:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UCVFhjDfr6cL; Sat, 26 Dec 2026 10:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 98B7260608
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798281316;
	b=UzGkdQbK3rMf2HGRc871ntCk4P0DW61edAgjZenUvVJkMkyXyCIx5Bxku7lCJ40uxXMD
	 g2jfHiOx+5FADOngPE07P2cEkoRp552frk1MXPjnXV56672Z8cme2XNS1LwJT+i/8S9ZO
	 v2KtInmiaB0KsPolVwIorc9evLN6xpLiaCzEYBCXKA5bNOqK9OMAdpGeh859jl7rkGs+d
	 UD4PaybJdIJCoBUT113Fth6mRlE2OM4hWmdUvD8/o1LOGuLvOFW//uw/NNXYOyW5G/u3C
	 cEUuwx6yvK0XhYmuWIJztffz/12bI3hMWbFF0I2WEp8oeb20zFwp2+WNIJ0E5MuFWDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281316;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wUQTRNiha7PQ5mWyKB1m0qJ8bN7OnhCSIzkeRsLHv9s=;
	b=JlATJO2Ajc75Gq/jgk8gJ3hQJeadp+nwWZdv4G8AsydL3WxZlWx9Q5n9kuUfR/HmlCnI
	 vpMrkXOz4eZE+zgNfS/Ex72CW9vwM4PKDAy23lKAaMJ3irLwLGkVitSrC/b9uUApS/dVN
	 f1/bwZd4Poip9IlT2h1Z+du7gNjcwVylRWwRs9J7fQCHn4z/drRQf+s8M2FYV6KsmdUzz
	 Ei5aSeF72Cm6h5mS4RLEFHmQcm0Xb2GdOB6tneRLdOV1il4LcRkD88EqZZ3oJajEnadLd
	 zG0oHqA+vl0kWAy37G7cqcK9ZzaD/UXhZvBDHfxCccfecs/dKyD+Dqsvc+9Y7uFaixA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798281316;
	bh=wUQTRNiha7PQ5mWyKB1m0qJ8bN7OnhCSIzkeRsLHv9s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XX+nU9A14Zu/FQ9MBW9Bls27weONdf3QjuRMVxRE7bAhVUYq/0e7olg3Pl0HlpMTF
	 zy/6QZW+SnKV/BJb9Tpd81hM5lNJ5njCISDYF1kam7k8CGQyoKNnwdiTzkwSxWP/ey
	 Z0B6GIKyi4pRgsMq23YXrU+cWNOTY+zBfcRWUSPqR2ymQUXwtyjQHAdZ4d1TWxdbcl
	 0Q/eMo71y2caKnmLycag3gOdKCFu5LnqlG4FzSEF8IlpCr1lA8CMcTb1gDPSn7AV4h
	 pWIpYkB4SVf21XNvdqLhXzRo3BbdqlPq/AS3PSRTs43faUHJJfJAXrj3hWcyztjRXB
	 XRMasJp+wg+2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98B7260608;
	Sat, 26 Dec 2026 10:35:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DA912F5
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8F41C40074
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sHNJg2QcNDvD for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:35:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DBB8D40048
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=BlGnLTRz
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DBB8D40048
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:11 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=BlGnLTRzl3udZKnclR4wTfJ5cQvZ88yE/K2qID99ij5BRB9Tpw0wC/JcEemTtY5aeaLKDtduwm+uB69B49xjrTMokia/bgdefHbpjJCq04XTmYj6wnEoiVdRhtVabEi+ReX8kP0gzum4prLByQV0L/A6FwRcGg5xjPheVohd3co=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=wUQTRNiha7PQ5mWyKB1m0qJ8bN7OnhCSIzkeRsLHv9s=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798281279498627.9804377775881;
 Sat, 26 Dec 2026 02:34:39 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Sat, 26 Dec 2026 18:33:15 +0800
Subject: [PATCH v2 2/7] riscv: dts: spacemit: k3: Enable Zicbom detection
 for SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-k3-fastboot-v2-2-9e0ea0249e6a@pigmoral.tech>
References: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
In-Reply-To: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
X-Mailer: b4 0.16.0
X-ZohoMailClient: External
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add bootph-pre-ram to the /cpus and cpu@0 nodes so the SPL device tree
retains the CPU ISA and riscv,cbom-block-size properties required by
riscv_cpu_setup() for Zicbom detection.

Reviewed-by: Yixun Lan <dlan@kernel.org>
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 arch/riscv/dts/spacemit-k3-u-boot.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/dts/spacemit-k3-u-boot.dtsi b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
index 01194ceb9c7..b22f45ba77e 100644
--- a/arch/riscv/dts/spacemit-k3-u-boot.dtsi
+++ b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
@@ -19,6 +19,14 @@
 	};
 };
 
+&cpus {
+	bootph-pre-ram;
+
+	cpu@0 {
+		bootph-pre-ram;
+	};
+};
+
 &i2c2 {
 	bootph-pre-ram;
 

-- 
2.56.1

