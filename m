Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA15606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 00:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DJxip+qk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlBwWAqL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8DD2A60BB6;
	Thu, 24 Dec 2026 00:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pZx6B1oLrCil; Thu, 24 Dec 2026 00:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 91C5660B1A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798071795;
	b=Mjg4Mm5g+72z84Pfpk5uywcSX1IVnb3TzSXrLb1HNVe50CNSFQjqrdrW6ZWQcDmyAnJf
	 ID5UtRCbcjU6UL3S4FoqGmWEhTFY1CfuNRaWEK2dbXed6hPl0afAYiaxtBkZQ3JvKlkRf
	 7s046NkapjMmdXBOrAdmsexgYeUVy/5SDzQjZ5/Gcarh3FLwz7/j6MhRgpkLC1G+bLUz6
	 9gCLjbxz2EUWyVeCJVREHkAjANJoE/KwkduDZRpWALR1VhNqxR6srPaK3P42SeEcl7gc1
	 vKFi0Yymslz6eZVB19kakw4OXw66VGhvtx8E7J1ctWEs8MCVLv2aw2WEwmfkqjV23yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798071795;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=j3nAVrELymX5M0t3NnVtTsbCvj2IqpIIvwmFJSTap4I=;
	b=Pc50DbOki57Ag9HJ1nhsshdWy3Y7LEypunyQZuTOPwL2BoOoaGKme0FFPBOX3BXUgNKy
	 sejYfy3YRe49agxQfRRxl4kozadBwY2VbJUjKW8lI589nimOC4TZDQxP4xfLWUIXg8sh7
	 tZ/wMOAKa4fDXIE3Hy1TIXoOhaVlhzIpuudmIwrgoLj4Zzw1lr954owcUEvFXe7XhnAzh
	 FbVH7O/stUg995aaWbbxabcbEzliKkc2hqsBOj95lWboT9ukT6+pWeNctXNReMR7UXsVn
	 Oan184oClRCm61woTyBIqogkA7nMJq4kYmJ/W9n0RGbrt86caaG9wjrukfxe7BzTHSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798071795;
	bh=j3nAVrELymX5M0t3NnVtTsbCvj2IqpIIvwmFJSTap4I=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DJxip+qk7c4WmFDf0MtXV6Q0MegdtzvAfmI60n55+7cIUe/rLwI1F5YR1qWj086+e
	 T1u92yVGckZrsGYinxsp8K2zemPDSUJLCJm/h1f+wKHwYci05zOX8uCzvYyqjEf0Hz
	 9XO0b8/sEWoeSR+JNJ6R1R7HsCG2oxkbzEs889chDoizcL68Mj8/KEHlzFe4Bl3e0r
	 Eb9Z4Q2nEplGdJ7JjsKGQ7tZWgYZVvi6Ke0bIMlHKpDWmrNo/tzvVpbetEwOtHLUtK
	 qn7aHFRsQuKRm2Tgudw8OqbGXNtRHx6y6a0J7+ZeOIN8H9zvN4tKm2+qmPzIsWsQ8v
	 u4SXzof4fe+jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 91C5660B1A;
	Thu, 24 Dec 2026 00:23:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 456482A8
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 36C3781076
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6u7-n0ePiiBL for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 00:23:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1E25B80F7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jlBwWAqL
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1E25B80F7B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:11 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so22136635e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798071790; x=1798676590;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=j3nAVrELymX5M0t3NnVtTsbCvj2IqpIIvwmFJSTap4I=;
 b=jlBwWAqLy7o+nuBGnU/Z/tB9AVSt6j4Coq9URYb8GUY/Mchz6xVfK39JsxmRLCq+80
 107AqOfrcRfiU+u7I0j0ws/rdJuj4mE82oW+fUxttpPvCsKMvm+o6eKJRr1lyEXkOraA
 uGIAQSORhiiAMM2J377gR+vcTFJv6+ewOA5hfOitvWiI6KE228YegpvgQ8b5jrJjI8Ub
 45p+sTxwv15aS3S4KZnN8o/o7juAobjlW4qKujHzr3dGO93fvRY1/JSilxKes3nB80ss
 D2Br/tMNxwv/+6K626UVMJr56VrWTOQH/9HpSIa2t8aeFlPHk5R4xVFzM+Ecr6wvz2r7
 tOQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798071790; x=1798676590;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j3nAVrELymX5M0t3NnVtTsbCvj2IqpIIvwmFJSTap4I=;
 b=NO2IWeiNWCZh9NxA4WyNdmT3vMpODsxxD7RfLUwToO2K06yC+q9mxK+E84z5o9Hj53
 Py4LIghx5Rar0a+PdbrJq2/f8Q0SOa6TYzb0eM4nlCLu6iTbQLUt3kDeoq7aX3bToOBk
 LN9saKDfd5KVvjksLwJNuOp5gbj5mQIA8C5DzqhGGiCHHcK20CoikjB/FdmhZYrx7e+3
 8m0NXgsHoCbEbtPlmDJmZY9sFB2HOGl27GQ4UkBme+/v9V9lw3tm1yrrI8ndbiHbhvkl
 GpOG56a6r7/PuQIbrGwXoo7C07SLi7c2z9IhQDnVtqnQj4Df4razOEKgADszuvVZ0GJa
 KNBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFTsWL7Uyb9O7MCr5ml2fyo/KElp39OzVn7Gnls7TydkFdcKHH4ryOZghU+6s2lFHqTtCs+FvI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEe/sWIA4F75kXwcVd0RdvsxQsx+ruh8ZIO1Ywd+TBmDkT7fi+M
 ZqfJEb4RuUBXTXd5+0fSZwJYV8JnUzbXQOBmIZr9tLNaFJ/h9906LpKKdPGlHqigSM0=
X-Gm-Gg: AZFdTZcd/gve7f1v0wyA7Twnp3ejc0IsRsdVKVCqf4WQJinOlCkfpfMwNObDNK5YkmR
 SZIBoz7CNR745rh6yjWEiT70RJXKFSn/a6GfQkQOleejabwsbVu7Bxd2vrfl8sJPw17Avd1UiEk
 uIIjB+ip3h9OQ/KZbnGE8FfgLqkEgjD9rQv6v6g+KTMMvbYHl4x5GYDeAgYkT66MjjyWGh2WKiE
 HzQKRCtJO/jAr0NS+q4gbbbgiQkZ6p8RFAiyDRmXi1Vm1icWiLn7XCsAFrJDhiRXm8FzxDnrzLJ
 pUZa1DXo/ggiQ84VxoulaCOI8CXRqNuKjhVOdW1RDcdXC/VstaPSbCR9TEYxgmt+0LGjOHCtK+e
 XaPKewblW4mXBv7sB+GHCBYVbBHiuuskvHxQRLa+xrX+3e2nl7SPqYnZrblcW9E38XIaVaA350G
 /9UlhPSFgNE7xyOH+tRT7FOg+8pnm+iI07G+4zb9gMMuowsZP4LSfdhmJkM9vJ9RJfzi6ai5LKX
 uOA75zvjUD4ucKtDrSRlEvWiXLKtJhdPwRdLfrjaYnhSC224eqyQVi4mX2HkZE48a2B2fIu62hN
 AuC3GRf7iG92h5qTQbHLXQo19iGQRyFvqQi2xn/H4BaUPkuakP+bntFreQtL3hRwIbPg4GH3pV7
 yjKH6FO5gJNDSJRQ7keZ+RW/u3C8xEe5P+gXUq9HuINPZiuVNzoMewLSULIckhk0UUZh7Xl9eDX
 Huo7TGKng186WdG+bBHOsvoWhwLvzV5qj2WSBQ2pd+uWfiolPN14EMvubHRImwEuZNCyPB9jW5u
 u4=
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id
 5b1f17b1804b1-4bdcf8be555mr120443765e9.27.1798071789748; 
 Wed, 23 Dec 2026 16:23:09 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee7bsm13861880f8f.8.2026.12.23.16.23.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 16:23:09 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Richard Genoud <richard.genoud@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v3 0/2] fs/squashfs: Fix reading on big-endian systems
Date: Thu, 24 Dec 2026 01:23:06 +0100
Message-ID: <20261224002308.90295-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U-Boot reads a part of the squashfs metadata in host byte order, so on a
big-endian system it cannot list a directory or read a file. Patch 2
fixes that.

Patch 1 fixes a bug that Richard noticed in the v1 review. The
decompressor gets the raw size of a compressed fragment, including upper
bits that are never checked, so with a crafted image it can read past the
end of the buffer.

Tested again on next with qemu-ppce500 and qemu_arm, and with sandbox
under valgrind.

Changes in v3:
- Rebased on next, the only conflict was in sqfs_read_nest() with commit
  38a44995676 ("fs/squashfs: Avoid 64-bit divisions")
- Added Reviewed-by from Richard

Changes in v2:
- New patch 1 (Richard)
- Patch 2: no longer changes the fragment size passed to the decompressor
- Rebased on v2027.01-rc4

v2: https://lore.kernel.org/u-boot/20261209223915.33811-1-pepe.schlehofer@gmail.com/
v1: https://lore.kernel.org/u-boot/20261125095537.37979-1-pepe.schlehofer@gmail.com/

Josef Schlehofer (2):
  fs/squashfs: Pass the masked fragment size to the decompressor
  fs/squashfs: Fix reading on big-endian systems

 fs/squashfs/sqfs.c            | 53 ++++++++++++++++++++---------------
 fs/squashfs/sqfs_filesystem.h | 28 +++++++++---------
 fs/squashfs/sqfs_inode.c      |  2 +-
 3 files changed, 45 insertions(+), 38 deletions(-)


base-commit: a66f1ed5866a709e18fa91ce5bef1c00b67fe614
-- 
2.54.0 (Apple Git-157)

