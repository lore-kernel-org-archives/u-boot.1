Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4DD606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 13:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RcdjJkG5;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Ca1YWemS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A993980E43;
	Mon, 14 Dec 2026 13:39:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AEygn8Q-fqQu; Mon, 14 Dec 2026 13:39:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE61080DC7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797255555;
	b=V95Rcvzxjiw/nsZn0MG8U2JYGy3aVZl81DtColrZgebbdQ95rGSd3lMQqvLXLR79+hyK
	 cCI0Kom/ORdGQeB0Eq4OPCUDzzQ39E9xMY4EpcaLU5SaXEwafPvN/Lt7P3I5UYAwWyelp
	 YX0OZGAr2ZwY7XfJO+MtPS5UY88WLt8szDmAXNj3wDlykVXZ/YF8BljoFfRap3CzLu/A6
	 zyT2n5iAgkRX/RwoZGuG7KmiW83wFINKuLFMAYno/FAbiJ8TkKumR7kqf46xo+UJi12p8
	 /X/cuW2r6fdv3GbEMH52Ui5TBzi9l8+ljQWw/Gv2C553yzLOPBFtTvwEc8W8KjjhX8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797255555;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=m4v6ZKqmVyrVtVTV+JF+3gb1V0hRzfESwBn9AqQ5Xrg=;
	b=XSqXwBNVX8Iii4C+lrpXvWlf650fWoWLIILOGhTwysymGrnuhQ5uEfngKma4sNJTuR0c
	 qTrKtvIJYHRZXeDKAsXfYCm+krapMqth+UporJY6r5ZQ06regxhZuh+0gaOb+Et+oAJN0
	 Sq8gucaPlgJuVnmnocsIURTuRLT+y4H0liVptYdumUX4e/JxhCgyboCaC9SZzIT8YUaMD
	 XEalqVEamDAJz6osvEgbyYDYWld9b57+0FIrnpJgWJL9LdswUPt9HfE0nx17p6dkLF65q
	 6eu//cDCjRPklIk/PND/EcM1nqdb9HfwpPy3AzRULYSPOUhC4lLfpzMHeViDPoUAaMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797255555;
	bh=m4v6ZKqmVyrVtVTV+JF+3gb1V0hRzfESwBn9AqQ5Xrg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RcdjJkG5v8iq5ye8U0EKkDiTAFCaX4JlKWnFOU364X9hYB5nC+vwOJxvGZIydnt1O
	 Fh/zLjSte3l6gbuZwyRjkGmKsD0HiI5Xq0D5fIvBVOWmViLakZOxAz+EHksVcOZfvG
	 XBlngqdQXe9694DUy4uMJ2oFAm4FrMdaiuialhbLrUcRxYqwyKuS4ymdYCNl4RytRy
	 6T6ovAFZS5pcNXeyvZmeA+mT8R5RbYe2k5VSwMKVgSsy+ZE04cpMzuhasrjZ5FEZ27
	 8RRgDo8Ppxkx95wXIFZMCUIzPlAtJaYKBvv2NisXQvryXWK499L0d4e/AiltVb2Lpt
	 SJFVehbs34+bA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE61080DC7;
	Mon, 14 Dec 2026 13:39:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B64D372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2F4D5606E0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XKyyHDXLQYKQ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:07:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 724F860649
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=Ca1YWemS
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 724F860649
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:05 +0000 (UTC)
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 409F93F57C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797246423;
 bh=m4v6ZKqmVyrVtVTV+JF+3gb1V0hRzfESwBn9AqQ5Xrg=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=Ca1YWemSWdl5zXiddlPmodutBzx2ivuEByCH050yEbiWChGi8wGGHShDowyUStKO6
 sl808y6J4AnE7ZI8dddjpeoAa/98RhMHCaT55Pk9wwPt4dXhdYz6Y9w881FZaYyt7X
 /W5UGVSt3L0MioUP8sXdeNHc8ck7k7o/MvbA04PtCCvdHdPFOEiej8qWJXlZFn+Oec
 qR7mzthPryR8uQ9a09BddPLluiLwxG5iVdJ9+m3R2l9XluDlHi8C8AbKF9igOoacH1
 ddlAs/AydahkOoCQL2xFUFnPOJZnd7it1Oi32UpF9/sTsPxbmDfwwq6gqJ/DYyV150
 3o6DdogYYd+2z/CsvYTfFmkZigKDDFPEsSGUNyodWnArxSDiMwgIYo8kHiYQ87ESjY
 pjAmJI8zGBdz0PL9gF291egGpGfUnnHUmQ0RBMSJ8XEdXdCBgy4u5CS7NJHBf7qRlz
 r3i4ssvHGZYA7xfsypNiO7PZzpsinT9MnpKqeahzx2n6jk9rOiFJ7gkv5EmEE/Ocyg
 DCHP/SrPWafGElhB9qPHuW4x70ldKnbh6s5M0DoErlTT2CA+wWXiPr2rzSicIuHkCF
 bOiG46U5BSs6HyqSiusaJLCStiPnjP0W9NgRXetA2gZUYVv20QCWMf36bQK1R1jmBc
 TYzCECAfsTFaMnuGge7qp+vk=
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cd652c0385bso1956412a12.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:07:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246421; x=1797851221;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m4v6ZKqmVyrVtVTV+JF+3gb1V0hRzfESwBn9AqQ5Xrg=;
 b=KW0WyX2GGo56K9h72B8O9LqmoSSHHHWB7KThLnRMdCboxpCMJjM0ShDOeDA8eF8EBc
 TXx4SiMfRXyDSQgZUHM14UqNVy8eVmUfdLsMim59sS2g/Ejz5Ho84uR45++PI4ynMC+e
 RX2HH8fAi0SR2yz3Fs54P6QIVkY9Slo1Y1DjQKkt0JDAnJMDbytSPz48bDv/A/oGFBpY
 9sgtqyPgvm0kVfCPpf+J1CyGc4Se8MPOTRbHwPtmC5jShromvHxQBBdnowI1bo9CHSu2
 43x+pKyJMfMkwdDK4KYMyDPfZrYLApu3UGJ1GR1YEicngMr33w7zFy+f7XnZRiiNgXGV
 023g==
X-Gm-Message-State: AB4q+uGIztA32n3Nj0WeauI7C1mxyRt52U66hg7JfUjzil90AYfNwqJR
 xr7GN0uGHgkhm+6yoNqamjeXbnbTy+rzRigCpnesYeKVyS5L+DBarEXf+EobqvF9GcU5wBaSUIs
 4mRdnlI1dqlGnUpKsxWOv5MDgKxZ3umq8/gZsdUKomLq2E2y1JMh5F4ztc+HNUEvSDhztBtrezp
 ZWngMQgX8on08tqeMEKg==
X-Gm-Gg: AZFdTZfL9jsjsp498l14zxRB3P//dSI76mjWzqM9KDlgNfjqWveNueEqs3FMmLuUTds
 mfZoOmXWUs3reqOsfRm3xFacCHihVKN4Bk2v05rMFFNOiVCfGbLFuF/nMUreg6zsaKgurktCIDr
 3lyZJRFBCs4a05/ru0sVp/d+mUOy01CNnv60I26h97hg4fJoqvM+ieelRgq0lhXoPq9nwdMNBhH
 XwQZmu6dYSc2tSFlvg23wbTrNergelC5F9oFhhd21CmOElXIXIY72hzXj4sAglWIYb+be4KKWYL
 IosBAb03VWLPbEe/nP475B7f504PSg/xva1fNu953cUAahop5EUr5WM5CLTG7bCRuuBA3QWOYYq
 r88AHyls44K9WWRTENG22cAPeV2ulg3PY+unxMa/Rsyz3z07MaPd85H700+uQ/Q6XQ8PT87zbQT
 PoNDtfdIz5PL1wzbqHyBxXwd671sz6UErGK0uBWJ38yPl301NFQZ2Bv+ovF0x46g==
X-Received: by 2002:a17:903:298c:b0:2db:733c:fd1f with SMTP id
 d9443c01a7336-2f4a920d7e5mr48112575ad.8.1797246421553; 
 Mon, 14 Dec 2026 03:07:01 -0800 (PST)
X-Received: by 2002:a17:903:298c:b0:2db:733c:fd1f with SMTP id
 d9443c01a7336-2f4a920d7e5mr48112355ad.8.1797246421080; 
 Mon, 14 Dec 2026 03:07:01 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-be6e-17b5-cbb3-cd12-603c.dynamic-ip6.hinet.net.
 [2001:b011:3808:be6e:17b5:cbb3:cd12:603c])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b30b328fsm39323725ad.32.2026.12.14.03.06.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:07:00 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Rasmus Villemoes <ravi@prevas.dk>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 0/3] slre: keep the compiler within the code array
Date: Sun, 13 Dec 2026 12:31:11 +0000
Message-ID: <20261214105815.720604-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:39:14 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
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

Testing:

- Sandbox built with CONFIG_ASAN=y, at each of the two fix commits and
  with the whole series: "ut lib lib_slre*", "ut setexpr", "ut env" and
  "ut hush" pass. Without CONFIG_ASAN, with the series, "ut lib" and
  "ut cmd" pass as well.
- A host program compiled 800000 generated regexes with lib/slre.c from
  before the series, with patch 1 and with both fixes. On 38463 of them
  no copy returned within 5 ms of CPU time. For the others, patch 1
  changes nothing where the old copy returns and never asks relocate()
  for a move that does not fit, and it rejects the rest. Patch 2
  changes the outcome only for a quantifier with nothing in front of
  it, where it depended on what the struct held before the call.
- The text of lib/slre.o grows by 64 bytes for anbernic-rgxx3-rk3566
  (arm64) and by 44 bytes for pm9261 (arm).

The series does not make the compiler stop at the first error, and it
does not touch the matcher. Other problems in the compiler, such as a
')' with no '(' that makes slre_compile() call compile() without end,
are left for separate patches.

The series is based on main (496cb67596c) and also applies to next.

Aristo Chen (3):
  slre: check that the code fits before moving it
  slre: look at the previous op only if it is all there
  test: slre: check long regexes and leading quantifiers

 lib/slre.c      | 17 +++++++---
 test/lib/slre.c | 88 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 101 insertions(+), 4 deletions(-)


base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
-- 
2.43.0

