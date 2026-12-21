Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8005A606A335
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 08:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DB3ij7IY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDBMp2AL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98C9D405D7;
	Mon, 21 Dec 2026 08:34:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 62XIxBm00l4B; Mon, 21 Dec 2026 08:34:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 54836405C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797842066;
	b=kfMXA0MLEwx9g52SmBmRS9P8IpL8J4JpX844QrlaIwX0tmWyFQYbezvHVMA9tr3VQeSG
	 5CQdJ38DAhjX9RRcMbzP5R9dHQOe8rm1FCkSbe4UN2BECQd64TPy7wfRFscDjjDdm5AeF
	 U/rtg2zDdIztnXT4e+dW59D7PQnQ8afU8EMz9EtQ+Xk3O3qiyrUelqyYyGDn8xL5DZ3l0
	 tnw2XrttKOTqF7jV1i/PSF4yXyS5/f+b0+0bJgxwb+EgF91ugoq8v6crEmATHyhBp0YOM
	 CLCk3T9mOVfMzpTtUIRnUAilrbFZAxG+WKti1Y7xOMG75HgjddjRunrRFNX9V0Nj2ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pWnVBb5iA/A8Kh3iQFmaXegkKA/wfn59a0WGzKdqBK8=;
	b=F4YV5XMeaVuwqSrl8M0i3LpDeWj6VxC7iwAJPcKdrhzNSxoIkxw69/EhlSX76Cvi/Sqr
	 Wns9qn89JYwLlBIaxNzCaJ/ZkJIPqrEmIrRHOzpiA0kM2q09YszEFIOAmOSM1Dydklvta
	 fwLp0ZTHIt8IVzeUuznff14K5jZqx3Q17wJrNRieWur47bx3hORpzl5Tw5162x4BrsBOT
	 dBQ7xI0a/JZo7RAW4ASIKZEbIBaIyGqTtd/fYBMn+fGIA26L5bOStvxYZBL3rPQYYoWnU
	 36qQJl0yNMJUAvoFx04+22XWzxV5O+kRzIBZoyd087YohHfLKbTcv1wVOC9pAvXeuiQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797842066;
	bh=pWnVBb5iA/A8Kh3iQFmaXegkKA/wfn59a0WGzKdqBK8=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DB3ij7IYozW5UKzYu9y/+6OCw+ZUd/5UxTaIV9SB2XqPlalsYAE7tDRxOg6DjyNS2
	 6j4ppPLoke9XgS9KJlqs2Vy+/97b0QbW2HnpB7Maq+d45DMw6ap5bxTkf0xBlur4HO
	 8usiSxhskpnaX6/G/ot4npy5hMdS44CwMpt/4YrATb6UoDba+MKAD+MjF7oZilRuMH
	 ZG2uPaKw6kjqDpADPF1qmPVh8O6sottpKWdDEquG06Ua3uCWef4m4eMLQ+tiqU6lTq
	 noG/2kCd2dqEU9lqgM3CNIPc6XIoQD9Uu/d0xum8IW2UCcYtVlO3DdcKI0sbVTz5jO
	 +JUs2Ud+WBhPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54836405C0;
	Mon, 21 Dec 2026 08:34:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 43496330
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:34:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3526C40071
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:34:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tWCv6CuHmR8c for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:34:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 673924006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZDBMp2AL
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 673924006F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:34:22 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso93267f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797842060; x=1798446860;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pWnVBb5iA/A8Kh3iQFmaXegkKA/wfn59a0WGzKdqBK8=;
 b=ZDBMp2ALx38H9HS1INHdVyhO7HwC7q/CnNNmpy9Db6ri6k3t0Uq9tggxeY2y2crMmh
 ZTdk7OYvUmfNMEUMZ6+u4Hwu2OogaIUm41PVzWhNV5ZT4Y6ZrDcujLtHvs9+FV52N6aw
 xXNCbdxE5o5btvZMmVBQATiV3aXHBAZUgUviyxgBUx3qhdJ0yzwK/xOtOGPdc4qbiJb2
 bYhiLkcnRp8RE6ShrPn9ZEDewbKcQND+A7ImJYOUAVM6d2RaIdTZwHFVnI5dygBwbZqg
 3n8uQDmuYB4YbTAncbpY69b2SxdkKAxPaSRmwxiaTBm+Afc8SjCKgs5pK4JLCaGBHw3u
 F2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797842060; x=1798446860;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pWnVBb5iA/A8Kh3iQFmaXegkKA/wfn59a0WGzKdqBK8=;
 b=22Jrtg2cfA2JhXevpoR92hFZ6lKi9qScd65rjpL2PP43aed5++twefKhBjCw3YYou2
 pH3l7kV6l2JmdGSC5QgxlS+MiswpomQ+G1QYwgJScrbF44OesAUhVqzBGUWZrtJ1kphk
 wSQ7Fg4kIUV+FEu3HfiBWsdDKFvoAnJzjsQU0tmLQ6tutDEI2ACgeLfG68faR2pQMOl4
 HPKEp/F4s6x+HGqHz2qJCa2lEJk8u0JBNZhoZfheO/BaU1EWWa+nvoiVvPREHlXuJ6W4
 EvOZy99LE1VRIrgrFuJ4q5Xi8W1oZB/S4vtg5Fd9ZL5b5yl9WHIaYmaOL4RRfCFkONxI
 ERrA==
X-Forwarded-Encrypted: i=1;
 AL+hErGXLJHo2nTgtFqHPlQxmXmr28AxgQSuajvESqgX5XjOqxcZARJwk9Zq4J6nYbLUYZjZW55a9y4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHLqOo7Ph+ZHKGZ5TyIbOXtMXY/L55QiTspe1sR8Ll7aQtUHYcP
 ZCmdtGlc0AVb+OWKdQ1sDEtCP9aO1iraQedzGaTIUhu9sGbzz57sSoU60s/8Pb3E
X-Gm-Gg: AZFdTZeBYEPVSE++pfSB1YvdXVeutTDqTCbh3Ut3bCuAkq/3DlV87I8uqo+jQ0umA6v
 dPugZ5v5ySTRHiQm6KW0TTVX8xkrak3kMDqTMekp+wPHe6Rr2CDV42ObyDQn9/ijT2dXcOulKcs
 S136dmYgm2XhiWKbIR8wDMFf1T+lz7bn8Pz+TA60fCJFY7CuXdiEwxNAaz7PHBnaCoSOT5IG/l6
 u2pESVPFKgL/rNC2hHhzdWUcJZmQ880IMjtmOPUCL7NoG4h+uuTcu7eMFRgTRkwPcC7VWpPBUfV
 bUFd0MRQtIIG1G3dUSK2VpIIckt3te4rBFaWmVfm42RV5qf6EE/HgDyJ62Zw3CcZ+09sySKlq7V
 IkQQ5FzUW8eHgx+ixt+FQ4fY2sinJW4mbR6X+d3XI7p6hK2pHwzQOtVxLO71H+/alzwI+xcO6Pl
 oYui4zB4d585MEWjK4z7f+oES7nr9pWMmnDFohRrOqSdIXsBxYQ4WBK2YzZD3mPAbp6amrZFOqz
 CTrtvjbaCvzsywGJd/1ifulA/SpZ1Hw24Ee4zCnp3dQtZlvwvbosJI1tObYF0xFV3WlPCY8I9nN
 7UYLtkzEEpUucGjlPzluGtdXzhFR5rGeTEvXtYaOp1LTSv1BGeZSMZyTomX0S0VKyRpLSMxVQUv
 mE430KqdqYZLtpc0kkXZAwYoOSBRLv+CRKeOAvxEp0GZPpqZNcxcRL+vK6wNKACIl258XZ6TkLL
 +g7EIqIF1D7r3bKldbB0M66Slj
X-Received: by 2002:adf:e00c:0:10b0:4ce:4963:cbd8 with SMTP id
 ffacd0b85a97d-4eede8ac8femr7749662f8f.1.1797842060123; 
 Mon, 21 Dec 2026 00:34:20 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4eeddd15306sm12564455f8f.3.2026.12.21.00.34.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:34:19 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>, Christian Marangi <ansuelsmth@gmail.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] sandbox: fix compilation error with SDL2 build
Date: Mon, 21 Dec 2026 09:34:13 +0100
Message-ID: <20261221083415.78568-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When SDL2 is included in the compilation, -D_GNU_SOURCE=1 is passed as a
command line arg. This conflicts with the define present in cpu/os.c and
the compiler complain for redefining a define.

To address this, guard the _GNU_SOURCE with #ifdef to account for every
possible value configured to _GNU_SOURCE.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 arch/sandbox/cpu/os.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/sandbox/cpu/os.c b/arch/sandbox/cpu/os.c
index e48eb23cdc01..cb995abe956e 100644
--- a/arch/sandbox/cpu/os.c
+++ b/arch/sandbox/cpu/os.c
@@ -3,7 +3,9 @@
  * Copyright (c) 2011 The Chromium OS Authors.
  */
 
+#ifndef _GNU_SOURCE
 #define _GNU_SOURCE
+#endif
 
 #include <dirent.h>
 #include <errno.h>
-- 
2.55.0

