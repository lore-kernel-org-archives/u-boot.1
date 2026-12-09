Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B452606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mhjBbPdn;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=Pfc70jBm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 55775811B5;
	Wed,  9 Dec 2026 16:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W5_EI0DBd-dR; Wed,  9 Dec 2026 16:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29280811DA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835567;
	b=jJnyt/Dt1S2Glz/V0VrYkv9uDCfw3DZrAPw16/142I8oOvN4/7axOjfEqaJAsvJs9IXo
	 05Z34kTi4H3G8/YGvhEqLnmZDiGwVVEs/XiAcTBKpgdpEH4vWaEVhdnTedYsrIJafV16h
	 irFWcaHc4UK77JFzoggCvpZsibYG6r1fnDkrw91cRGuBfnQWAdDHJE6gOTHVYksVfjU0p
	 r+RscU1alaCuX/e/LM7UcFoyZta1LB9LV/Umn9+vt8TTfyDy8NpI7M/0nrvg19d4qf9ku
	 JyUjh69LZO6UORz43tKAz51ck1i/oFwiopnOREgOUtdgAWWlliyjDeVTLihLX3xYNjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835567;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nWeR+fCxxdorMNb/Z9tHrWwse19k+5jQTnaaPEJgrsI=;
	b=VLik2vqwgcLKvXahyZSQHtSI0/85rJn9KBewtk/4Nyg3bPZvE+ScnWEn/favJaF1/cM9
	 xQ38r//PjqE4iYPGSLuZ87aXhF5pamjiIxAh1qrLG7E4B/Quk1yZciT6qTXurC6Yc3nr6
	 sI23DwfwB50aK7nOtURUnvRZoMZvYqykqlsJCCB0sErIaLgEbK7Sn7MgQcEgO1EzUwqkm
	 et0M7HbbA0rMM7j3+Zxwj7QeoIsr4W7+TXT72FTDS+OVwD2p6u6vlqsWGg5pgJfIGzLt9
	 JX7DSYz0ktOhMoV9JbZ2RXeeSp9VUnHh55IWFJSHyRb078NfYCbNW73noUYkRxDh1kw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835567;
	bh=nWeR+fCxxdorMNb/Z9tHrWwse19k+5jQTnaaPEJgrsI=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mhjBbPdn21Df/XbsQmWeOn2EoubF4PQ/CQP/Nvg8X8M7mGGfJ7YEfTNvvk5Ygm7aL
	 qwzHj+xWjw5ceHWUl/EDfbiEMjWaW147CkKfpOjeSVoT+T7HkFiPVLShTsktgpPIhl
	 YM0yeBSDLXXHLDey6nsPcUOL1Z66Ol/U5EF6cRoBTFeX9UtAIbZe3NIuYzbs2tILt9
	 0FdphZec8BGMDocQ+jx2DrkmX0xhvCdfXj3WqAAWqm9bmE/5HvEdpKCY9Rs11PQJ0C
	 QAOK7niRtGNuR9Fdlzn9hs2E4H2g2tZMtqayQQcocWJRzXFm0rC1cwd7iSfGayeRgI
	 SepeiZmgbhaWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29280811DA;
	Wed,  9 Dec 2026 16:59:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AE621C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 98BA140292
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DZJHyGN5PhnD for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:59:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 874AB40296
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:5550::42ac"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:5550::42ac; helo=smtp-42ac.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=Pfc70jBm
Received: from smtp-42ac.mail.infomaniak.ch (smtp-42ac.mail.infomaniak.ch
 [IPv6:2001:1600:19:5550::42ac])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 874AB40296
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:59:20 +0000 (UTC)
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch
 [10.4.36.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jl29x30d3z5gl;
 Wed,  9 Dec 2026 17:59:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796835557;
 bh=nWeR+fCxxdorMNb/Z9tHrWwse19k+5jQTnaaPEJgrsI=;
 h=From:Subject:Date:To:Cc:From;
 b=Pfc70jBmVC0HnFHAYo1KPzk9pCfPv+TViyZpnGCpid3m+r7zt5pYHwLz6Sx/hymTT
 adCBG9pqj+1WwjoZ1fFOwbsifdhcrau26wRVa3b4ZsOoGo0NKBslMzHyHWpLbzGTTD
 RjkEJag0r1AR11ZFKV+0y8MvBugjlyTdxRGNRt8hXjA+S9jsAGIYZ7tjj5NCF8p6lP
 8D9jK6DKE+GVjQoIyW3J0RGQfLNfPBv3Bg/wcf95Ayg+niKIZ1Qf1qm/hFZipzBGcc
 TpVt3GDq+Q2A9LyKUMwFXkdjL94/9/f89iBG5QQG19DInwAmZSG6taZef22H26Czo1
 MpaCLdchd3F8Q==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jl29v0x1GzfQP; Wed,  9 Dec 2026 17:59:15 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Subject: [PATCH v2 00/13] binman: various improvements to tests
Date: Wed, 09 Dec 2026 17:58:56 +0100
Message-Id: <20261209-binman-test-misc-v2-0-1063ff54c402@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/32OwQqDMBBEfyXs2ZQkolZP/Y/iwcRt3YLRZqNUx
 H8v2kJvPc7weDMrMAZChkqsEHAmpsFDJUwiwHWNv6OkFioBRplcG5VKS75vvIzIUfbETjZZnma
 lK9AUOSQCxoA3eh3Ka/3JPNkHurh7vkTA50RM8Yd1xHEIy3Fk1nv7Z3PWUkm0RetseVZOm4vrM
 ITl1CLU27a9ARs6ND3XAAAA
X-Change-ID: 20261203-binman-test-misc-a56359c7e276
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>, 
 Ivan Mikhaylov <fr0st61te@gmail.com>, 
 Paul HENRYS <paul.henrys_ext@softathome.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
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

Add necessary skip instructions for tests using lz4 or lzma_alone when
they aren't available. The binman test suite now passes on Fedora 44/45
(with 8 tests skipped due to missing lzma_alone, 4 due to missing
fiptool and 2 due to missing bootgen, and OpenSSL engine tests on f45),
with
https://lore.kernel.org/u-boot/20261116-qcheck_fix-v3-1-b6cf7e96944b@linaro.org/
applied.

Catch fit_check_sign happily succeeding without any signature node in
the pubkey DTB.

Improve code reuse by adding a new wrapper.

Increase test coverage with tests we can run in existing setups.

This does NOT depend on any other series anymore (unlike v1).

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
Changes in v2:
- added patch to remove boolean from _CheckSign,
- added patch to remove boolean from _CheckPreload,
- _CheckSign doesn't return a bool anymore,
- added wrapper for generating a DTB with a given public key and
  migrated all caller to fdt_add_pubkey to use that wrapper instead,
- removed unnecessary intermediate x509_pubkey variable,
- rebased patch 10/10 since v2 of the OpenSSL no-engine series doesn't
  modify the Makefile anymore, dependency on that series is dropped,
- Link to v1: https://patch.msgid.link/20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de

---
Konrad Vité (1):
      binman: test: do not link OpenSSL engine with libssl

Quentin Schulz (12):
      binman: cbfs_util_test: fix test_cbfs_raw_compress failing on systems without lzma
      binman: skip lzma-dependent tests when lzma is not installed
      binman: test: skip testCompressDtbPrependLength when lz4 is not available
      binman: test: skip testSymbolsCompressed when lz4 is not available
      binman: test: remove dead code for _CheckPreload
      binman: test: remove dead code for _CheckSign
      binman: test: fix _CheckSign passing with control DTB without signature node
      binman: test: migrate FIT signature check to use _CheckSign
      binman: test: add wrapper to generate a DTB with a pubkey
      binman: test: verify FIT signature with local keys
      binman: test: check image signatures for signed FIT images
      binman: test: exercise public key only stored in OpenSSL engine

 tools/binman/cbfs_util_test.py    |   4 +
 tools/binman/ftest.py             | 192 +++++++++++++++++++++++++++++++-------
 tools/binman/test/Makefile        |   2 +-
 tools/binman/test/fit/rsa2048.crt |  21 +++++
 4 files changed, 183 insertions(+), 36 deletions(-)
---
base-commit: 811653fec3c48e08dfb435cd87c2836fdf3ce8e5
change-id: 20261203-binman-test-misc-a56359c7e276

Best regards,
--  
Quentin Schulz <quentin.schulz@cherry.de>

