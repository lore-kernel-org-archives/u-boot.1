Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22280606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JBbMfLvU;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=PbATWNa2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EED4240A1B;
	Thu,  3 Dec 2026 14:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mw8PWRO3F-Ow; Thu,  3 Dec 2026 14:04:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C0AF840A46
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306656;
	b=V1l21iJ5LoPSHULWjGb65DMFOLh67O81MlWEcvDDSeeth6qk3mIPcttL0yZAx9qf1sYr
	 dDvVuH2K92tqgkSF3nm7YihHwzYpezu0nairVkR8fLp9Iz9EMxKk2Ngka6T76jecQStay
	 NQmbyjzUY8OSFaXJoxJ/H64gnJ8k1xBnEpyCegsmQbYF77Ov3m/kCcm2NsFOtLg8tHEwp
	 WEuwBh+qJuvvZIES/q0Wa2khyTAay5Dz63HABUlNqHGr+W6s5Mt/t62jrfMKmZHMfM5Bc
	 o5NDkasXiNQwgfbs9RoMpQfEF+yLsrxUQyMyLvYgeiwHlKF9/GtDjTIvzC8EMCV5PiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hGabT8T5J9EEWLU2tZWUkn8lterywJWaEFjx7XnTZfQ=;
	b=b1rbBD72jLVFLPb955r8zsjjIgQnsfemdVtiwELzNdt3AoHr2iSqdhflNFw5o0p5+Ipc
	 TJr/j9z6HOuJRbbpFhHYvA4i8sSS/iTQSbBkkjNF0Y7A7fVwFhl9L1DeeyeyzXlaRs2Bs
	 UbJc+NDRwfqUW7Oz6Bz06KuJgT2+1tCE1+85HlRx+nKUgdmY4WcgzLK6wfsq9pByiDn7i
	 IerJGBR42P2VYzxNn3wFXDf4NlgWny4BhwiMfi7tjNDNsoZgJzp4qyGjyfx64D7xVubyg
	 6HussTAFwKYoLminVBbyfgCVp08Kstq4kQWJyIBuUF2UmUBWNiAEjRljYJbOPp0gCZg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306655;
	bh=hGabT8T5J9EEWLU2tZWUkn8lterywJWaEFjx7XnTZfQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JBbMfLvUyK5MOpCMkpAsCmSWfj1pzrPsQB4ra9K0eC7mb5gwJRnYFpFfKKT9TOMF3
	 VMvalVL5RNgpq7yHca+z2Bs5C5VQNfrG/D2VNBTX7s6xGZZ5fsL7PU6ipC8oxGC6yA
	 MUuJPMmUjTCfXOxd3+i4ZB5Fjgy1iafgkz+L6i/Ca+UlZATRTKU0/g2lT8W+oW7G2c
	 Q6imlGqAmFAWmU6YtCw0hZ5Y4LK21Ql+zM5ab4h1DYzx6N8oR03G+M836c9fejzUiD
	 OeyiGnnVUWrVC0LHJAbkgXGIQvGT+uYI/NbMjhsSe8r5xqJ/TCxfSdTDXXKR/DrviS
	 TpFIsPluV8JWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0AF840A46;
	Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 984E42C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7ED62615A3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SEGs7N1advNE for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB2CF61592
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=83.166.143.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.166.143.171;
 helo=smtp-8fab.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=PbATWNa2
Received: from smtp-8fab.mail.infomaniak.ch (smtp-8fab.mail.infomaniak.ch
 [83.166.143.171])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EB2CF61592
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:11 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZd27Hmz1Bx5;
 Thu,  3 Dec 2026 15:04:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306649;
 bh=hGabT8T5J9EEWLU2tZWUkn8lterywJWaEFjx7XnTZfQ=;
 h=From:Subject:Date:To:Cc:From;
 b=PbATWNa2sGfpX1QoHqE3TASed1BaIzO//7PJNmtcvGshNy+KqGMHTc70NGlD9xdey
 H8/NrlF7mF8SWKFcPMMvYu8mJ22pEWOazgD7+C5tm6QVdz0Qfjh5LVN/KdJ/M0b+Df
 EYtkWyJIwCJQBk1yyHpgohmq7dYs/8gFgpPyUmhWM3pEw4KGNeueyHbZ+TJ9WSe6yC
 mFlKmuPb7tnvUsJ8vArDclWkKyFO/IVNqwpdg9uj+A8oOlTNZtiV4YiNqxIJ7SIYmm
 pN9KwNdxH4QNfWKZ82puQX5kcBCLKoofPcc13jhg74y7PEEKcpF2HT8LOQfEU/+We+
 EAUkV6pIiirHg==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZb2lWVzgw4; Thu,  3 Dec 2026 15:04:07 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Subject: [PATCH 00/10] binman: various improvements to tests
Date: Thu, 03 Dec 2026 15:03:38 +0100
Message-Id: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/y3MQQqDMBBA0asMs3ZAI0aaq5QuYjrqCKZtJkpBv
 Huxuvzw+BsqJ2FFBxsmXkXlFdFBVQCG0ceBSZ7oAE1pbGXKmjqJs4+UWTPNooF8Y+vmFlo2rcU
 C8J24l+9/eX+crUs3ccjH5xKJP4uo5Ivt+w8TL+qiiQAAAA==
X-Change-ID: 20261203-binman-test-misc-a56359c7e276
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
 Aristo Chen <aristo.chen@canonical.com>, 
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add necessary skip instructions for tests using lz4 or lzma_alone when
they aren't available. The binman test suite now passes on Fedora 44/45
(with 8 tests skipped due to missing lzma_alone, 4 due to missing
fiptool and 2 due to missing bootgen, and OpenSSL engine tests on f45),
with
https://lore.kernel.org/u-boot/20261116-qcheck_fix-v3-1-b6cf7e96944b@linaro.org/
applied.

Catch fit_check_sign happily succeeding without any signature node in
the control DTB (DTB containing the public key).

Migrate all FIT signing tests to use _CheckSign to reduce code
duplication (and properly test everything the same way).

Augment "FIT signature with local keys" test to include verifying the
image with the public key.

Augment FIT signature verification to include both image and
configuration nodes for FIT including both.

Augment "FIT signature with PKCS11 engine" test to include test for
public key only stored in engine (via mkimage).

Remove unnecessary dependency on libssl.so for the dummy RSA engine.

This depends on
https://lore.kernel.org/u-boot/20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de/
Specifically patch 3/4 for patch 10/10 in this series here, due to
changes made to tools/binman/test/Makefile and dummy-rsa-engine.so Make
target. I can split that into its own separate series if needed.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
Konrad Vité (1):
      binman: test: do not link OpenSSL engine with libssl

Quentin Schulz (9):
      binman: cbfs_util_test: fix test_cbfs_raw_compress failing on systems without lzma
      binman: skip lzma-dependent tests when lzma is not installed
      binman: test: skip testCompressDtbPrependLength when lz4 is not available
      binman: test: skip testSymbolsCompressed when lz4 is not available
      binman: test: fix _CheckSign passing with control DTB without signature node
      binman: test: migrate FIT signature check to use _CheckSign
      binman: test: verify FIT signature with local keys
      binman: test: check image signatures for signed FIT images
      binman: test: exercise public key only stored in OpenSSL engine

 tools/binman/cbfs_util_test.py    |   4 +
 tools/binman/ftest.py             | 201 +++++++++++++++++++++++++++++++++++---
 tools/binman/test/Makefile        |   8 +-
 tools/binman/test/fit/rsa2048.crt |  21 ++++
 4 files changed, 217 insertions(+), 17 deletions(-)
---
base-commit: 4138a08306b3ea1ccf93e6a70117dd6267098c32
change-id: 20261203-binman-test-misc-a56359c7e276

Best regards,
--  
Quentin Schulz <quentin.schulz@cherry.de>

