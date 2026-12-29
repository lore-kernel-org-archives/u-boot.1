Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAEB606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YWvoovVg;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=DLT6T46h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5F44606C6;
	Tue, 29 Dec 2026 14:24:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mWHoLh1KfQY9; Tue, 29 Dec 2026 14:24:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E0839606F7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554299;
	b=Cfbd1e1YhTgCC+/PWfTTSTJcna8/TQvJ/9t1uMM3fv++TvFB8VmuTEt0bMGVBUKS3OR+
	 MJAMzmkAITkLPdhSNZ1eZjA1jOuAShU9HrzedMASCW+01ADxcyAcl9ZYzynUH6Ac4pKZ0
	 +9IeiVoQ/fTHV2z1GZhqKIL+OpdUq9UdGzQh0z/M2qRP7/cy2sOLMUFlTFdpRf4jNNvsb
	 DpYSWJCsPBvMbwGXuIpG6Lc9lLd7d7qNgGObPqRdvMFT7hGhVo3jDeS1TRwKMxh1HW1lX
	 Xo2GN8F4dzjltEDzf4LoJLbve9YblSkcHQGtSbOmmFaZiHlfr0OE+tx5Nr0DCqh+9rQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Qsb2IWlRShLZeDDL/mYaTmHgznaQU9Ob2s5gjisX5Ow=;
	b=mB1pz4gRaOTqhS+TmukYf+LtM+O+fRgzS+2iRgIZ9zpISmPuxX1JvlN+Jr5B0qvxdtYn
	 JZf88SC9mfb/furEhYN6B78MJqg/dzPc+jEcDMntsCxHQS6fuLe2t4TYxxiudojPmGB6m
	 WEijmiWJ/PEynqJ8ROjEWQ/yog3DKoElKBQC2ulqfifMYKzPap6UhhRReQuaSg+mqbKtb
	 HT9hpvgibAE8wpysgHnzeW0rBIOKFDcxbid1Q1QZYAH4f3CpEGlvar8UVK+QFwQe1Y+60
	 /SlqNG+eyrjMarXIq/8CJ0G69sNhQ+KI/zgE0kWB++olb4FIfGItIfmkI1pPH51tFBA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554299;
	bh=Qsb2IWlRShLZeDDL/mYaTmHgznaQU9Ob2s5gjisX5Ow=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YWvoovVgXdF23py9t4UbwYj8nVlhRMbWQZwkXZzDXE62/HMbTS5cpKnvqmWbXNSlg
	 4DhzoQlQTGmu+6VdMmi0Pu6pD0ITbrSWvuWIyhC8418o+eFO2HCtZOmPutbTlhzmIQ
	 ZxylLg+t8cf8BihIa1nfgSLYUNnQaFQiJ5L2Ljx3RCTweEgtxo3r8EwJwF3RZjkuQa
	 Vb+87mM1PkkstTMCyzCE/rLF2WbrvXWzw4+/e9pyIhhob3R0nrjCv2mXbdKzIb6GJx
	 bMSfOGRiMPPTfQG7bkNypCZi5CNY82WkLdK6gDZwLl2aqU853HvEtqhn6VPKUBI5Gl
	 Nch7W6I7pVhjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0839606F7;
	Tue, 29 Dec 2026 14:24:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 68F30E19
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4B3F280A82
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K08sCMxD1k14 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 03:11:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9FB9480A80
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=DLT6T46h
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9FB9480A80
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:07 +0000 (UTC)
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 445CB3F28B
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798513865;
 bh=Qsb2IWlRShLZeDDL/mYaTmHgznaQU9Ob2s5gjisX5Ow=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=DLT6T46hfmMk5pTzyeNfCA3gNKfm0LPXPJ5oe05C1IvMUl9F4KH2YmRFksV6NHuQE
 66G+dc3yO/GOdwnimqmh+9MYdVrLO+gUnAGJVk6BykJa7nYXRyfO7iGoH/s5DBAWEv
 rdqgko5YZaDNEAQhVQxiKgNzSUsugFU6OO9RVtJmC93IxtiB2uS34YWxuJGqLPyvj2
 jB+Ha3IulsPzJoXRZGHQQFFqbR8MLwGHxgaN4jyVbZwC+QNj+6xMLsxEakAges+FHZ
 VMlK/PJ1KxaPer3kvG+C7oeNXpTZibo/06yx32XfRFgXwIxFfAVZJjMkCrMLmVdMI8
 BmtkD3HRgbWihJv2vXR8E3FIo70vbmEcRLqLu9hjWiOwf6jqrXvAo1sG4mqRumGUZ3
 UNXzIfbW2u2KXTAx/4Yx8BonRA/cJFVafPEWhF4niA7eGfgyZxR+zdnFN02vgGOzMj
 VQYq9/p+gvWS3cuaCWHPA287XBF4GKfQae6j5e0ZeDG808R5J0lHRtchym/OCFRqQb
 /DtjXZMMem21wjACOy+gV9pNCr92aWNQpdFJrRLYv0DeeFZl5J1IRh6mAuMv/5wn/o
 /BN9veWe/LYel+rhukqP9+Q6BLZxFhhlmUc8s7tm8nXYysGaX6W32xNdL9CknFnZlU
 DxPKahRd3n8gslGf4QOEBsho=
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e0e9e61bc9so4895760b3a.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:11:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798513864; x=1799118664;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qsb2IWlRShLZeDDL/mYaTmHgznaQU9Ob2s5gjisX5Ow=;
 b=hSfGmw2edh2pj91sSlV+fCXV92a3w7WGJH1VMHoyB0PDa1q8CqpRlQveiUM6khKrez
 8fhPaxxRhdifHX5zgD9FxvcKUNk/1xd6VOnk20lmzN21YlJ83HEajrMwyDh5t8M/IHWv
 mBKtptIgtzBaSeSV85PoKQ1PHKmFSY0zcqC6h6siRYHrKpZHuWSeSJzbCa2Usuj/95tl
 W3tlF4LgynhD7SDdex4IxkJG4vcCQP7MPR6Ief+BqCYo+N2I/sQUvCi3UlVPIBJoV4cg
 B094+alEQZ7+wDDEBEfjiwTFo4bZ4EoMJQM67faCHf1enXxMWE2asjs8VO1x6OFap32e
 U8ag==
X-Gm-Message-State: AB4q+uGznQ/uXKpQlaHMaQFVsCZ65T5MeCQH5orkfmZGfnM5qTL3E1S2
 REa/IGj2D4VO/9GfqlZM5hk02sD1CL3sBf2ZwqN+OwGt86410blReUltEQGx+fBficY7ZdErm/o
 e1XxPY0ta6pttOginqAujS9RkSwbiJbeYjl//4LN6fZLwSMVpUfwQ75UvewGrLnldwgw4KElgUa
 cQU0IFav5VYfslGaYv6g==
X-Gm-Gg: AZFdTZe41vyGMqfvTFSyEQwVWLEXp7C3Q6iIneMQC/Pde4r7LBaBalExIOe/eXlyEPi
 mf0y4A834CFa/uQcTe625PL8FJ/Meb/fH9Qqfi2BoECStxFCufDB45rs13VBw6o3iHsu/YyL/rO
 YkVCteec89f0w7bMA3J0JWOzZ5COrTrRdhbEBpyudACgITm72e3N4hL6zI0REwwBnLj+sUfsUAJ
 Btlrz0NmZoOqUPscBjt5BmC1K+iHVIxoDAZbvc/17gfuagL453MAT7Dg4k7xMyOlIMMxZ1HioSn
 aPtrc6LEkoFstmjhrIFSZb4qVe1jSOK2YDsBx/GI2/szgLc6Ex73yo+1hPnDiEfLrQAt+tz2n4I
 USZhz3vH1Cb3VOtAw4JLbkwYSfMPCN2W6x63oPsOQfk+fZfXIAHdljXAxGURGCKGCThCRSF7OsS
 O1BmV5tt9TP+oB1r8TMVAftC0SKt/b0SlqeWTfmTYV391+x3hA8BS/7UH/QW3MZnl5Wzyim6tWU
 vJI9qjJXejL80Dk2TA=
X-Received: by 2002:a05:6a00:3d4e:b0:8a0:70ff:ab2c with SMTP id
 d2e1a72fcca58-8f274e361e4mr18481041b3a.57.1798513863715; 
 Mon, 28 Dec 2026 19:11:03 -0800 (PST)
X-Received: by 2002:a05:6a00:3d4e:b0:8a0:70ff:ab2c with SMTP id
 d2e1a72fcca58-8f274e361e4mr18481025b3a.57.1798513863287; 
 Mon, 28 Dec 2026 19:11:03 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-d269-8bb1-43bc-a815-a9eb.dynamic-ip6.hinet.net.
 [2001:b011:3808:d269:8bb1:43bc:a815:a9eb])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628f8e7sm20938754b3a.48.2026.12.28.19.11.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 19:11:02 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Rasmus Villemoes <ravi@prevas.dk>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 0/4] tools: mkimage: avoid signing a FIT more than once
Date: Tue, 29 Dec 2026 03:07:47 +0000
Message-ID: <20261229030840.1382131-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To make room for hashes, signatures and public keys, mkimage extends
the FIT and the blob that receives the keys (-K, the key blob) by an
estimate, which has 1 KiB for each signature node. Each time one of
them is full it starts again with 1 KiB more, until the space that
it adds reaches 64 KiB. Every attempt makes the signatures again from
the first one and extends the file of the key blob once more.

With an RSA-4096 key and mkimage 2027.01-rc5, a FIT with one image
and one signed configuration is signed twice when the key blob has no
free space. One with 24 images and 40 signed configurations which
each use all 24 takes 19 attempts and 664 signing operations for its
40 signatures, and adds 988 KiB to the key blob. One with 12 images
and 64 such configurations (estimate above 64 KiB) cannot be signed:

	mkimage Can't add hashes to FIT blob: -28

The number of signing operations matters with a signing service that
has to be told beforehand how often a key will be used:
commit 7d4eacb0e68a ("mkimage: do a rough estimate for the size needed
for hashes/signatures") added the estimate for such a service. With
larger signatures, several attempts would be the normal case: those
of ML-DSA (FIPS 204), which mkimage does not support today, have 2420
to 4627 bytes.

- Patch 1 fixes mkimage -E for images of a few bytes. The offset and
  size that replace their data take more space than the data gives
  back, and mkimage gives the FIT no room for them. It comes first
  because the free space that a second attempt leaves in the FIT
  today can hide this failure, and patch 3 takes those attempts away.
- Patch 2 adds a test for it.
- Patch 3 gives the FIT and a copy of the key blob 1 MiB of room on
  top of the estimate, adds everything in one attempt and takes the
  room away again, so the estimate no longer has to be enough. It
  only starts again, with twice the room, when 1 MiB was not enough.
  Each of the three FITs above then takes one attempt, and one
  signing operation for each signature.
- Patch 4 adds tests for it. They do not count signing operations but
  check what a second attempt left behind: a larger FIT and key blob.

A run that succeeded in one attempt before writes the same FIT and the
same key blob, byte for byte, except for a few unusual key blobs that
patch 3 lists. Two more things change. mkimage needs the room while
it works: under a file size limit (ulimit -f) which the FIT with the
estimate and the room exceeds, SIGXFSZ kills it, and the FIT and the
key blob, each with the estimate and the room, must stay below 2 GiB.
And the key blob is written at the end and no longer changed in
place: of two runs that update one key blob at the same time, the one
that ends last drops what the other one added.

Testing:

- sandbox on x86_64: the five new tests pass, and all five fail
  without the two fixes. test/py (with "not event_dump", as in CI)
  passes.
- The FIT and the key blob that mkimage writes before and with the
  series were compared for 125 inputs with RSA keys or no signature.
  Both are the same for 96. The other 29 failed or needed several
  attempts before, or have one of the key blobs that patch 3 lists.
- A build of mkimage with ASan and UBSan (leak detection off) gives
  no report on 44 inputs.
- The series passed CI on my fork.
- Only built and run on 64-bit Linux. No hardware token or signing
  service was used.

The series is based on main (af98660d596) and also applies to next.

Aristo Chen (4):
  tools: mkimage: make room in a FIT whose data is moved out
  test: py: check mkimage -E on a FIT with an image of one byte
  tools: mkimage: avoid signing a FIT more than once
  test: py: check the space mkimage makes for FIT signatures

 test/py/tests/test_fit_external_data.py |  88 ++++++++++
 test/py/tests/test_fit_sign_space.py    | 223 ++++++++++++++++++++++++
 tools/fit_image.c                       | 147 +++++++++++++---
 3 files changed, 433 insertions(+), 25 deletions(-)
 create mode 100644 test/py/tests/test_fit_external_data.py
 create mode 100644 test/py/tests/test_fit_sign_space.py


base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
-- 
2.43.0

