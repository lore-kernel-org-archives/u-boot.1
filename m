Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D052606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xNIEYTe2;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=X9hQfGTm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2BF3860641;
	Sun, 20 Dec 2026 16:50:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bvf-Ej6NG_Xa; Sun, 20 Dec 2026 16:50:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D955060633
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785401;
	b=jEkrWqGkk2AwX9iSL3C6FrJ0xYUlKBOEdhaKQ1O3jR2nI7YQ8pXumIVbXfcvfRENJyfx
	 fkl91KY1EkB9tGmfsI70YTG/pOcVlBtGiOMf+GajUwJxHlQFc+MUrJ5pFyP5OaIDb32NG
	 Q9zLIWRkPmaMdgsDgfFNqMe1d6V03aRanYhMJLfWHj94MImxCzhXIZ6cIkxll1Yw1dvzJ
	 WvTR4qCNoplchqDXUyg7Ln110cCpwCVAlB0H8aUeEg6yz8F8UzuiKc+uTN8rThzCdY/Q9
	 ND9ai8owtk+8uE8kCQblfm4k+1WerE5XaOS+I3pa2ib/ob+bVPgRMA7RblNDYIaGhYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785401;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gGrO9Jq/alkwcEMeJRDFAc1nAYjUnoNtVqE/QkcNh2U=;
	b=ZCkSW66FiMs41JqZe3hDS3Ejf7Sb6455MtO/nsUhzliY+Y8H0rMPfuvtQJydh/NA47VL
	 8Jdmm3OAl7fIEJkqcpb0dUwBdWRuck3DJuXwK0crUFDm6w8QjHrnot5pAE+xQTxAeyOqB
	 7948WYtURkT7pWO39FDWY0xxLNfQRsNDGN0eKMRydxI4O4AQ78WI71s4lf9m8bs/5sTzY
	 sU4LJTCmiRXihlofg8mrnufI/AkaPYvarp7b+FMegTue4sz2R2MeILPecZ/lNPUKyDKRR
	 kT0jfSGIFAb2D+35qwHM1iOQFkGbqZFNP6JojXH45SM5UHXPthA+3RFOWzDvKlOOKvg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785401;
	bh=gGrO9Jq/alkwcEMeJRDFAc1nAYjUnoNtVqE/QkcNh2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xNIEYTe2MaHtqk4RMPmBRq0QfpOAJuVqYeVciTtBi8EOkPco3suNXT4MQ4+1/DROc
	 BLWRNBlBmu7JN4nY0XVwqUfiGdVYxGpOaNFCyCTL146SdxR9/71pWk7yDawcNTpsH/
	 K44tEgfQWP8GskCMTNog4eaMS4VPFBhbWLMmyFox44dSCvpdEXeFDiNO16Dj0oieeT
	 Xupr83jmk5F2RqKI+Lw9PwaXek4m0IJ0/XIYzm2gBGm/vkDEsfPCXFoOeLSVd4KDU5
	 nkddRsgiEBa+qsbEj4cnRKITdGrLgxSxaaBh//HhKno1KFF100HQxX0/2mIsaDvCGv
	 Yon4ru5QxTO+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D955060633;
	Sun, 20 Dec 2026 16:50:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE1D11A6
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CFC214008C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xo0gj5QT99Ub for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 00:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 333754007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=X9hQfGTm
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 333754007B
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:10 +0000 (UTC)
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 822443F31C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797726308;
 bh=gGrO9Jq/alkwcEMeJRDFAc1nAYjUnoNtVqE/QkcNh2U=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=X9hQfGTmucV5khWA2VoAk2UtkvfusTQQ3f1hx+Hkhult71odIcm2O4Nq5lFuhblhi
 6qsBV9aTFTSD+tBrsXt80naT5KAhAooGK3ok42FQUm3HN2fvP08KQwi9gTufoIsHgJ
 Mv4aeqhX/5YTeu18PA8YKVfqFx/RGbQo9i8AxJa82Mkr1Vd1vi47/IO0rVRnVlnfJj
 ou/Yv5Ur/suYNsBMjnY7K7P5OK3S92BIpmZaZLOH6cFj9fIdcNPFs9nsCCJR4ZGoN+
 HdBmxncxR/Cy7aajL8jX5wamj1WX9Pf71kJJHV/4W+p4m0taE2bap/baiFaVFhZH1p
 Ui4oPqz85WHa2CLDoptaqZqSPwsXnkHTjvwaDQx7W5cMvx/O6OkjxVZSGsDkg4sapQ
 uWaSf0B72rIxSzXdtglA9eVPfDJhvYrFCtBt2TzGsiLR1292gfAoGgCTx+bCdGUOX1
 iX5jMGj/2y1iwIxKvEwYntAgF+5kXe1GwGp3p4OjXJA01z140TtfVVa6awdPRzd/rv
 /M3TDH88ZnH+3I/8GYENVOP8OzJkrlXUu/LygTcQYBuQWsK8T7mcMzntWfZA7xNyaA
 BTypZf//UBCa5060JJckLDlGtMPGt0QHX45JgWlzlH21YdEyj4aAnqqvVB3T2hwgOC
 78F0ZcYniRmQKlbDIivSRKYE=
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8f2299aeab4so1000332b3a.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 16:25:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797726307; x=1798331107;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gGrO9Jq/alkwcEMeJRDFAc1nAYjUnoNtVqE/QkcNh2U=;
 b=j1Pz07AyFo9fbICSmrCeAvzU7MlBu8e3OEMWTFb34OaEtJDpC74+cpeCi377kjYX+E
 wJSxhaaEOKH0SWo79PLr3lMNzF8SeDgPREC5ognrzniM7MXhtLFN4rylDetsD77OaD02
 muA46yfoO9JvyStRvD1OpkEn72VCRr73PHvGaPQrnMdasptOxWFCcSMZfC76xaDiUcBO
 /4Y+PTBS3Fe0DdUQqq2SgTZ3ACFbf0JxndNKKqqYqP2oDYWKi2v64s5NuBHISHd5ixi0
 VyBPzJsmfZ4OhDtly18Sl/MRvO5937BZabH4QHq+CRYKvMJ3gaCqlP02bwref+BcYPzK
 wP5A==
X-Gm-Message-State: AB4q+uG4cRIWsmc10Dh8OEVO0gvCh/eKvHJA/SVAO8XC3Fo+wBbVewqv
 Xm/zC4E8R155KjVg0LTcQRJ4nHn3A1Er1gfoNXM1/rEzggCJybWB5TsQimcm0twCdO7At9K+K3z
 R2598HJpWFsu/X0UpVN3UbsJMiwG1lrCwhzYJwBJYzy5l11LXrkwo4l9vZqVPwdxiBZAepbxPKQ
 vNei+nF6jcC4oUSrm3kw==
X-Gm-Gg: AZFdTZcS2xNH8ib4NfvMdfVP/HueERWM/GTThRaXEqWs7kv4GkOerk9Ue3NTKqoyNci
 nDxaZN7CchMc8fvqpFFno+tupDjEpIM/IXls50wvzKf/4KSGz5m/Hhb0ZUjjBN9Nuh2BGOTJkO0
 t6H/T3PpSaIFgpG+VWradI312WQxVjyI7R8HgZBGHZdKSFLTOyCm+Rlpt81h0p2Iw6/YWeian2j
 NnfVJrwitlG1Hi/RC1geNZvwWxXn9/lCtpRvvmeeOqLRljEi21Carlj1tpqlmiuiCuzlY7sKkQm
 2VwRzVJH4WtKCSRmY2wVeprl0AJpag7RwsO7qlHy3XrHWw8h7l8Wh0JGIiqBGKImMYb35Q/z29o
 f1GRw0ALhPh9H88fe3Bzf28dtB/ms7BEXrJbE6PnALv9E06YH68soeCEw2cl38oSYV6isI2+shb
 xSY/knU3MC0l+Auhe0dPBRtayfHeKFQKja33nw57uVTj3Jm5p+MneYu2vGpglcbGBawtVYhxSb
X-Received: by 2002:a05:6a00:909e:b0:8f2:4229:353a with SMTP id
 d2e1a72fcca58-8f245ecf8afmr2096155b3a.2.1797726306658; 
 Sat, 19 Dec 2026 16:25:06 -0800 (PST)
X-Received: by 2002:a05:6a00:909e:b0:8f2:4229:353a with SMTP id
 d2e1a72fcca58-8f245ecf8afmr2096149b3a.2.1797726306247; 
 Sat, 19 Dec 2026 16:25:06 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-d008-542f-2e85-3fd8.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:d008:542f:2e85:3fd8])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628eef4sm2030303b3a.46.2026.12.19.16.25.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 16:25:05 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 0/5] slre: keep the compiler within the code array
Date: Sun, 20 Dec 2026 00:13:05 +0000
Message-ID: <20261220001359.3326-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214105815.720604-1-aristo.chen@canonical.com>
References: <20261214105815.720604-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The regex compiler in lib/slre.c writes the compiled regex to code[],
an array of 256 bytes in struct slre. emit() sets an error when the
array is full, but the compiler goes on after such an error, and two
places in it can read or write past the end of code[].

relocate() moves compiled code up to make room for a BRANCH or for a
quantifier, and it does not check that the code still fits. Once a
regex is too long, each further '|' or quantifier writes further: into
data[], over the other members of struct slre and then past the end of
the struct, which every caller keeps on its stack. The callers are
setexpr, the "=~" operator of test, env grep, the lookup in the .flags
and .callbacks lists, and board_fit_config_name_match() of the Xilinx
boards. CONFIG_REGEX is selected by EFI_LOADER and by ARCH_K3 and is on
by default with NET_LEGACY.

To see it, give setexpr a regex of 250 dots followed by 200 stars:

	=> setexpr foo sub '<regex>' X abc

On sandbox built from main with CONFIG_ASAN=y, AddressSanitizer reports
a write past the end of the struct on the stack, from the memmove() in
relocate(). With the series, setexpr prints "Error compiling regex: RE
is too long (code overflow)" and returns 1.

- Patch 1 makes relocate() refuse a move that does not fit, with the
  message that emit() uses. No regex that fits is rejected.
- Patch 2 makes quantifier() look at the op in front of it only if all
  of that op lies within the code. It could read the first bytes of
  data[] and decrement one of them, or read bytes that are not part of
  the code when nothing precedes the quantifier.
- Patch 3 adds tests for both. They fail without the fixes.
- Patch 4 is new, suggested by Rasmus in [1]: slre_compile() returns as
  soon as compile() has set an error. It used to call compile() again,
  with no end for a ')' that has no '(', and on the bytes that follow
  the regex for a '(' that is not closed.
- Patch 5 adds a test for patch 4, which fails without it.

Testing:

- Sandbox built with CONFIG_ASAN=y, at each of the three fix commits
  and with the whole series: "ut lib lib_slre*", "ut setexpr", "ut env"
  and "ut hush" pass. Without CONFIG_ASAN, with the series, "ut lib" and
  "ut cmd" pass as well.
- A host program compiled 800000 generated regexes with lib/slre.c from
  before the series, with patch 1 and with patches 1 and 2. On 38463 of
  them no copy returned within 5 ms of CPU time. For the others, patch 1
  changes nothing where the old copy returns and never asks relocate()
  for a move that does not fit, and it rejects the rest. Patch 2
  changes the outcome only for a quantifier with nothing in front of
  it, where it depended on what the struct held before the call.
- It compiled 960000 more with and without patch 4. What compiled
  before gives the same code, nothing else compiles, and the 287561 for
  which slre_compile() did not return in that time are all refused now.
- The text of lib/slre.o grows by 76 bytes for anbernic-rgxx3-rk3566
  (arm64) and by 54 bytes for pm9261 (arm).

compile() itself still goes on after an error, and the series does not
touch the matcher. Other problems in the compiler are left for separate
patches.

The series is based on 496cb67596c, as v1 was, and also applies to
current main and to next.

[1] https://lore.kernel.org/u-boot/87y09pbk9n.fsf@prevas.dk/

Link to v1:
https://lore.kernel.org/r/20261214105815.720604-1-aristo.chen@canonical.com

Changes in v2:
- New patch 4, suggested by Rasmus: stop compiling when compile()
  returns with an error
- New patch 5: test for patch 4
- Patches 1 to 3 are unchanged

Aristo Chen (5):
  slre: check that the code fits before moving it
  slre: look at the previous op only if it is all there
  test: slre: check long regexes and leading quantifiers
  slre: stop compiling when compile() returns with an error
  test: slre: check brackets that do not pair up

 lib/slre.c      |  22 +++++++---
 test/lib/slre.c | 112 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 129 insertions(+), 5 deletions(-)


base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
-- 
2.43.0

