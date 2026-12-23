Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36288606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LgDCG8rr;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=lF5QamB5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE6E98104B;
	Wed, 23 Dec 2026 14:39:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s6xtj-cVLI6e; Wed, 23 Dec 2026 14:39:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1B6A88101B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798036758;
	b=DpxA8zp4pVi9DxriRnVWAT/Tw1QBkal+nENajxMsRe11rzpPF7xUiqLxwePxBqve13My
	 p2jj93X55QL+xRWSuxLFl2uw7RXaGGMO6MZVH2plhblQL16zqSz73O1WqZ1n5PNmIgmjb
	 WQdPZNnEAUUc1mYFYgT+Ym9yHsJv6BR4Nda7w8BDGCO1YuRKWj5tah2ldaYNsz0LBOfjT
	 DGk+IdTEBZKEB3A4OAxZRc5J2liR3prbvxWJOOzsBqspRckoPoYIs4nR9+LUi/sUq3kAQ
	 8gOPUSWDzsHywRH81OqNxCg/D7AMhZtwiW33wJgJ3XEYMmMYFVqayZXL9DpbWBCxG3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798036758;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=bYyAfHUCpszT4dfRZD0s9j7LWQ1n4ZXF+CQ55q3QdrM=;
	b=L8PM/upq0C+0cFBQiZGIOthHlnO8ToNuVxmC+9Erj1Yet88aCdx1qgpKZzT3szT9smGn
	 pq9Iz/iEfNGtodniB9hWc9WGEqA7MW6RqXlzLSVBNS+XsVKFWEgisUV75Ta5TnnuWLNCh
	 6riE91AkZAAtquTYcTGXvn3UFAndfF9+W3ZS20npO1FkE5VyzNgBVkcxCWLMC4qHqlKq+
	 LdXga3np6NdXtVcf73MuAPvG/5NpGFg+8Jg3ILuiWEjwHXrrezRS0ixtM2uN3vKE4q7cQ
	 EG1C0fw66z0QRiNYkXQVkLrN+tASzW6Gp/EeeJULGv4cp1TEzdDc70MewU5mJ5B0SSA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=lF5QamB5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798036758;
	bh=bYyAfHUCpszT4dfRZD0s9j7LWQ1n4ZXF+CQ55q3QdrM=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LgDCG8rriZyFq8+bPxlzgMlpoVhD1T+VnZVOVNguNPi14z+0Iah7MDIYCV1URj144
	 rRIb9ELQN0z3JETECYwxj5+bf7usY8CbkbEUCP6uXHDnBf7CF9nFlFTNgNEeiRWYNp
	 oRLHhoV3h/myU01uqeFZCVMDxpRxI5rIDm0LhlVvXgjdKz6M9ZzLaSzfZEbMv9XvSy
	 ZVEWxIdo5WVUvklde2U9HSSz92pIHJgazvYx/fF+sC3NONf0kv04f4kjpuUJvKXQQB
	 zdjsrh1fDnJZEzaj3PBiSMlJ5TgzKypstw6ObddYXgXEhOhTqn7Q7W1njvqGyLrGEa
	 K+lUtOd1knviw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B6A88101B;
	Wed, 23 Dec 2026 14:39:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B3EE8D3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:39:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A59EB81025
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:39:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3zztmoccK7kl for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:39:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 853E981013
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=lF5QamB5
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 853E981013
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:39:14 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so15503005e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798036753; x=1798641553;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bYyAfHUCpszT4dfRZD0s9j7LWQ1n4ZXF+CQ55q3QdrM=;
 b=lF5QamB5z8Axwsaj47JEelqwQ+PnSxejauyMipP6rtHQFeGdonwa4FsUQ8Vq8AwPHz
 qN1Zr1SITwHbDyp08ttNP9IuAKlsHcr4jD/V3nr+WhmagnH33HMx0yMq4WZOShKmsDlF
 lLn5f1AqocPYCmDUSBmW7ylFC21E0G+rhllBTjuLrkpR3KqG+Tali5kgXVT6N7sZSMMJ
 hgCvyOZauG8jFYIH+UfpXCYHyz8e7NgEdguMTCvCOQx7SduYWObjsLvUYnIi1yAisXq8
 Qb8yCywvuz2fgwZhdsBGep68eSFThDChGyeGqozso4hmrPvAdPaT/75MICmEgKGFSkP0
 UjSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798036753; x=1798641553;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bYyAfHUCpszT4dfRZD0s9j7LWQ1n4ZXF+CQ55q3QdrM=;
 b=OoVN2xVaO+tEmhmUzyxqe4HLyV8qrHxzko2xKHGLGifv6rc+nJPjn//r3SVD8esVjo
 aabNchtg1EXenYpQS4dbt+I/Pmdbj5KDbEbx5PJX2QY35bjoaQvkjQy+5dYW9IX0C8ue
 axaezq5Dmclc7oebyuDiblDdWD+oL7jyN7OtXSW5jwzl4cVN5czMfJilcfiYNjZ5zPGv
 Dnrwi/Wq85Pp5vNYTtx8tuAyXKOj7fsS3G8AOVZ9LqKhysXhRpOJVIQiml8dJCh6S4c/
 TDvV8ELJopU7GBwtd0ErSpItLn3XvzY2R6ppCHN9KoOxWP25aANsYji7QjOAZRJ7iUgI
 ANyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG/EjHaPwoNIdVmRiw8Vf1CUY0f9DHeVO4RTHCw3WGOn4uHoypNceaFIR5+pn+qMkzGxft1d3s=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFG6h0xpWcMo09EMVXnpT5Q+LbRVJGKiar4GhbxBYVfA7tjCfg0
 N4ozVzt+d/BsiOZsURzbMbiWbdU2wzORCMhgyVCTukALDTjbX3bYCZWOQPdR7ILrpZk=
X-Gm-Gg: AZFdTZff+FB2GpCjCy5dP8s8y1UBTd1edwyJOEJfJWf6DqLNbJnuuQclmun1inc6F88
 5p5EC1c6ZZP84gy97SrWbgK0v2KOOiLQU6NlTU+eeoCLuWMg+tO2CSe3u3+1gRN7N4H2zlgMd7T
 Bu1e2lYZxqeUC8++yu89VWg6zTh2RWrL5jKcjCTbWJ+McyKan08kpH/Q5KwxOpFTlGjbrjSoDVQ
 RMNLSMtlIzoWtspdooVqBtT6TN5sCEkqdbvMI4mF/Z1qTQaDSmCVPt0/n1XYTE7+GtOcv1Bbl9K
 72OB4zuNTo8U2OHjFqh8kTPc5hELy8VBHCOnHYFloQ0bMjpCB2PNTTpaHr0F+BljVnKbzIsdl3h
 aMBy5fAymb0NBF3Qgzw5mIMusXankfbicJVlxlmJZe5d6jzCDwMa0Sym4Odir01bbuTsbd3X9rP
 ZCAllopMP8KsQ06GHUJlXkjDIEBFoN6zCah4OiYwRvDkUlw3OuzwyChG8oqT/dSDjOLS1k4QoOJ
 UWc6llQW5hJEBx87rT0UaKe8HWi3wd9J39YiDIJKDqTQ0Dxb5aFpt4VFPSivd1mSWvtimaW4/tc
 Y7qrnuLBtb9NJ2gsp6OAmg+FcPpR38xdLHEXICeUHxZj9/hiv37WyU+qmhndqZRUs7sfoovh4LP
 j2WHBXwV8UE6RAnuhgs0kPUFOJ05Q
X-Received: by 2002:a05:600c:c83:b0:4bd:a3fe:3ee with SMTP id
 5b1f17b1804b1-4bdcf8ba123mr108801255e9.5.1798036752971; 
 Wed, 23 Dec 2026 06:39:12 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae.
 [83.110.133.2]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f96d9sm475509445e9.8.2026.12.23.06.39.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:39:12 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 23 Dec 2026 18:39:09 +0400
Subject: [PATCH] efi_loader: Make efi_capsule_key.o depend on the capsule ESL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-efi-capsule-key-dep-v1-1-7b1300549535@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QqCQBCF4VeRuW7AHTGjV4kubD2rU2HLjoYhv
 ntbXn5wzr+SISmMzsVKCW81fY0Z7lCQH9qxB2uXTVLK0YlUjKDs22jzE/zAhztEDqghaFxdhhP
 lZ0x5tfyrl+tum293+OmXom37Ag4lNWl3AAAA
X-Change-ID: 20261223-efi-capsule-key-dep-fe5e2e7150f8
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 u-boot@lists.u-boot-project.org
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, Tom Rini <trini@konsulko.com>, 
 Anthony Pighin <anthony.pighin@nokia.com>, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1938; i=alchark@flipper.net;
 h=from:subject:message-id; bh=YxtSHdJHKImM7nG+g7kFZJ4AIHtZCeGH0dVb8RnYs3Y=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRr3xW4a7fN4WV+vl9/N88TgYUdkrPZXRhm8PJ/91M9q
 ji15JFZx0QWBjEuBksxRZa535bYTjXim7XLw+MrzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 aKRjrGPEwMUpAFM9XZiRYfnfE//TjX9OuPDdRkj5NSePpsbFVd2VWxpaAhfo3roeGs/wh6/j86S
 9yrx8zjPLjztUZtkwWjeEMU1aPuuldtJEI54FfAA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

efi_capsule_key.S pulls the generated ESL in with .incbin, but the
prerequisite sits on efi_capsule.o, which only refers to the
__efi_capsule_sig_begin/end symbols and does not need the file to
build. Nothing then orders the ESL before efi_capsule_key.o, so a
parallel build can assemble it before the ESL has been written. This
reproduces sporadically in the CI's sandbox allyesconfig build:

    CAPSULE_ESL_GEN capsule_esl_file
    ...
    AS      lib/efi_loader/efi_capsule_key.o
    ...
  lib/efi_loader/efi_capsule_key.S: Assembler messages:
  lib/efi_loader/efi_capsule_key.S:14: Error: file not found: ./capsule_esl_file
  make[3]: *** [scripts/Makefile.build:345: lib/efi_loader/efi_capsule_key.o] Error 1

Move the prerequisite to the object that actually consumes the file.

Fixes: fd58c275f6ba ("efi_loader: Move public cert for capsules to .rodata")
Reported-by: Anthony Pighin <anthony.pighin@nokia.com>
Closes: https://lore.kernel.org/all/BN0PR08MB6951841AE35F95A242553D91837BA@BN0PR08MB6951.namprd08.prod.outlook.com/
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
CI for this patch: https://git.u-boot-project.org/u-boot/contributors/alchark/u-boot/-/pipelines/2577
---
 lib/efi_loader/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/efi_loader/Makefile b/lib/efi_loader/Makefile
index 567db518a8fb..44f510f7f11b 100644
--- a/lib/efi_loader/Makefile
+++ b/lib/efi_loader/Makefile
@@ -93,7 +93,7 @@ $(objtree)/capsule_esl_file: FORCE
 	fi
 	$(call cmd,capsule_esl_gen)
 
-$(obj)/efi_capsule.o: $(objtree)/capsule_esl_file FORCE
+$(obj)/efi_capsule_key.o: $(objtree)/capsule_esl_file FORCE
 asflags-y += -DCAPSULE_ESL_PATH=\"$(objtree)/capsule_esl_file\"
 endif
 

---
base-commit: 904d52b8cc8ae5e7983fc2a328a1fde200702c93
change-id: 20261223-efi-capsule-key-dep-fe5e2e7150f8

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

