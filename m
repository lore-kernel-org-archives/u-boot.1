Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6556606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 19:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X3GMDXCp;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=lJvEgFkH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B3B076082C;
	Fri,  4 Dec 2026 19:12:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8Obl3C0hH9E; Fri,  4 Dec 2026 19:12:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3CD76085E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411577;
	b=TpvYUh67jTPJpDSZcsAEK5wjliQn5lN+aO5aTgA4d1HSWwDy8osOLwZr3XT+yU6gaugH
	 Sy7WzeMl51Zeh93P4h11pupKhcTVdhg1fHtypH6fyFlhWp6V34X28rcgvp1kMqw71toi4
	 v6JFhu3oCK1Oenew8hEAafodobEhWKXdLCFF9uOAIZ/UPqW8vsStdbh+2mDQMIS302wd/
	 woiVRk36xO6HHYlLygJJ/C0qJxKxarP7aWndMH/ZvKkrCUC+x//WyDamipAs04k4cirGx
	 5AH7IXLSh9CXpEWD37M/7oBJDHPnZRqhWB3NiH9BcRFcnKltyG7NIORU3Q7h6AQWunw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AwLEKsA9b9R3Ao/WBuHUepq11W8ZLIsdlnsbojvBgNA=;
	b=pSAPbyDJEDEfiyIO1G4dIk+IOR8I2mz31a7nsqW1iknzPQBh7EZ4Rsqm1kE4i0NqWDZq
	 QVcnghlewqKmWo4WdaprXoSMoSXBnYgTn1Ht4zm0DRqYR0qUbzCZZ+7jtgnT1v+o4c7Oi
	 EEKC3c6A0Dia5+epapxajff8+U31b3occAG7lb9M1eH9BtTnneGw8QV4FnJ1jgGWDM4bo
	 7fZ/ldoInGOcfepod1KKbLrgdDeKAaAD2Sd3sf/77qNBKAWOkHeu0xzmYPrUMNo2sPFob
	 I703pDLzykc7PfQ98ATBbO3KFvvi+yEo490RnJWYKeAnV7sycETmui9YJvlXupWYaYw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796411577;
	bh=AwLEKsA9b9R3Ao/WBuHUepq11W8ZLIsdlnsbojvBgNA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X3GMDXCpgnsrBM0uk4SL7ZI46N2pH2/O3Y/nEH2YCd+4+XOv9sM6mn82h0oUmZHMz
	 dk8kI7prkdmDFhy1a4j36B2p6VHswYEC57PA/nga8z5RZQKyeNSlIdqJQqmHZ5//WM
	 p1ODy4/K8wMELUQm8kqEeBy1wybG46J2opb5NM1fkhTJhY+Cq+cIVdouCvUmwUJ9wX
	 y+0VhfYQwsadJUhEcdFWR4ZdRpJekVygCw/SSwHyQl41ofzNFzXovoDvAtUPdIY6lX
	 +FKJcyNwVATNmFCQCiHKB7XCCJ91GoS01NN9CBSCxte2985jSvm7EusY68PEy+r5Nu
	 uQNpWLovHfspg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3CD76085E;
	Fri,  4 Dec 2026 19:12:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E4AD5158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E25F2400F3
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xwg5LhfN6ams for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 19:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E4EAB40068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:8e30::bc09"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:8e30::bc09; helo=smtp-bc09.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=lJvEgFkH
Received: from smtp-bc09.mail.infomaniak.ch (smtp-bc09.mail.infomaniak.ch
 [IPv6:2001:1600:19:8e30::bc09])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E4EAB40068
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh1NJ4vmGzZYQ;
 Fri,  4 Dec 2026 20:12:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796411568;
 bh=AwLEKsA9b9R3Ao/WBuHUepq11W8ZLIsdlnsbojvBgNA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=lJvEgFkHLUZuN+6/LaCpFzsdd/2xfHJf/JmeOfP9/ImtQOIUzdU03ndwXt9IWPPFN
 LCukxyk9YhRAgmdchvetQ73G+4tT4P9U1Z0BqHpEXx520xcjDsmijcybzeNnOB1Po8
 2LokoqHp60LfRX2oANxnLjy4XLbdi76XZeLhyGXI8AOjUPlPDqSbPuIXf8TyFxBzpM
 j9ouFEndjGwcHSHprxxLZ8jRslMg6QtB1BsjjITT31Q4FjQntW/ftUt2yulgDPf/m0
 xorYp/804sIKIrXqzmNQTPzFSMt0NwIxvdNndC7TMwwN+LGSaIE0FDreMr1dVOLddm
 5d4aBglOcV3DA==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh1NH57xYzxJT; Fri,  4 Dec 2026 20:12:47 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 20:12:29 +0100
Subject: [PATCH 3/4] CI: Dockerfile: add cryptsetup-bin for veritysetup binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ci-skip-fewer-tests-v1-3-73888fc35b8d@cherry.de>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
In-Reply-To: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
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

From: Quentin Schulz <quentin.schulz@cherry.de>

veritysetup binary is required for test_mkimage_verity and
test_fit_verity_roothash_signed tests in
test/py/tests/test_fit_verity.py. They are currently skipped in CI
unless veritysetup is actually present in the container image.

Add cryptsetup-bin to the container image to stop skipping tests in
test/py.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/docker/Dockerfile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index e1517a448d66..ab82e705eff2 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -72,6 +72,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 	clang-20 \
 	coreutils \
 	cpio \
+	cryptsetup-bin \
 	curl \
 	device-tree-compiler \
 	dosfstools \

-- 
2.56.1

