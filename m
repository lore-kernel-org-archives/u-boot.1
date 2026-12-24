Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F339D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 10:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N7kUboud;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZfdkFYRk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9EB1440CDF;
	Thu, 24 Dec 2026 10:39:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nhEVrjdOBBMo; Thu, 24 Dec 2026 10:39:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4F33140C85
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798108774;
	b=ZDfWN1PSq/hakZ8lEwJb6WNr2NOTN3UiEyKADsT65PFRYUMo+1hi1HDNmX9hpk5rs7gP
	 0x6OhK74rZE2FzGbbx0kXN8f6U6BA6zvSkbjiYyLRDaXxrI/Herq+o4L9fS926pLWzYxt
	 byexHBBERufAP6QVmscPP6CrbgixO7SFKzIvPXJXkOmtNlsUEqL3BJhV9adtVNYoKdsP3
	 zWZg9qLFODcfH2kY7lTB/IcSK16fQSr7Ows5f5n8QCj2lizR2zJN5SN9A00DZ+nIEABwz
	 EwuT/RKkHrjHmW9QRO6Hy4B/63IFUUbrUbBmmiwG5X8wRDrbM+HGK4DYOgZrD4XjuUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798108774;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 From:To:Cc:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=dXChYGeu+wQyQHhesDc1vha6tepuyDZSIORquMRe8JI=;
	b=h7Zwcq197HertnzIvrbFZNIMZ0Zcs+JifSf/Qdn8oSAq9LZfK5J5TRQCZ9l0MBUXC1ls
	 GvCySDoIvLTPG4tVA5SwYezjCPwHFpxcFg6c7grEGwZoHNy9XIkcglp/KIvwrYAJzUb1q
	 2ohl/+427kTGKpDjOFEj6lrbJ2QpzdYMxqiDXE3FkZgXrr7mfUI4mr1EsZ8EVK59uLTll
	 p3wi74kKxOhbEHcEkahz4aBFXouvLIj1Ezq+AK1oTsRHSQ/8MfgTkIWAsznw7OCR9oUtU
	 skmFXg1Un29bfQVrpvPmiXBLyqUBMUtGLkmEHX5qQ84M9g++WeqbTTqJexC9iD0i8bw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798108774;
	bh=dXChYGeu+wQyQHhesDc1vha6tepuyDZSIORquMRe8JI=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=N7kUboudc9+/CaSqIb8DoorIL+/LLUO+pA3VVoLUBCueZM1kWxo/l5yUFQKEgFN1m
	 dveqR+rjmLdPsVtXZGN+je9RaQeNxEEkK6bMhCVHWahuD7dEXYAXmRC51W1WCO3g6l
	 jU62YQLTXhf6C3Y0eoHYuGh/7cQ/XDS734BfzSmhfkpbwgJArjoqkwWBsCYDzQc1gu
	 LFfrERHnhG9AJIPAnqSi9kidgeajqP3XR0Yyy0WfWy5ylI+SwpmwA/evIA+si7EZia
	 Qy+VylnM44EQ2IBmAxBxl5XHwzYwMtjrNfjh2goVUSj6F1BUyB+kQU8OROQPiS3e4D
	 9VdDUoLoG29UQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F33140C85;
	Thu, 24 Dec 2026 10:39:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F7661A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:39:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 50E0780FB2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:39:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cqgjZ6hN4LbI for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 10:39:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B220B80F81
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::f; helo=out-15.mta0.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=ZfdkFYRk
Received: from out-15.mta0.migadu.com (out-15.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B220B80F81
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:39:27 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=2CSGLqzt0P9eiD6P41Du0/XdDmxUojq5hPOpeACKvpU=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798108763; v=1; x=1798713563;
 b=ZfdkFYRk7E3ghaMls8BMHtdIGiX/SAf/0/eOWYIJtrQ9AwcUY5FdwRwHogzZX5qQvoR5xndE
 fs3wPxLEINcKFQ6IPSlJy7WGQKenxDYyQJMMA8scoLZ4LAFToUgObhM0kyeAiYhdcXAI0Kx8LGI
 QMYjSi8KzIqmP73PBhjiU18g=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by mta10.migadu.com with ESMTPS id fc6a9d8896f87637;
 Thu, 24 Dec 2026 10:39:22 +0000
X-Mizu-Trace-ID: fc6a9d8896f87637
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 10:39:16 +0000
Message-ID: <20261224103916.2294972-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PULL] u-boot-ppc: PowerPC fix for main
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please pull the following change for PowerPC.

The following changes since commit 496cb67596cf83a0c75a9ccf138c6fb4069c730f:

  Merge tag 'mmc-for-2027-01-rc4' of https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc (2026-12-08 11:55:32 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-ppc.git tags/u-boot-ppc-main-20261224

for you to fetch changes up to f07e122cec990184f15ef9dd239785f338283032:

  powerpc: bootm: propagate cmdline and bd_t allocation failures (2026-12-15 11:39:16 +0000)

----------------------------------------------------------------
PowerPC fix for main

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-ppc/-/pipelines/2445

- Propagate cmdline and bd_t allocation failures in do_bootm_linux():
  Return boot_cmdline_linux() and boot_bd_t_linux() errors to bootm
  instead of jumping to the kernel with NULL pointers.

----------------------------------------------------------------
Bradley Morgan (1):
      powerpc: bootm: propagate cmdline and bd_t allocation failures

 arch/powerpc/lib/bootm.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)
