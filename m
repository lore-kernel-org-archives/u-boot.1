Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11098606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BTP3ZroN;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XprXGVqT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2982E60A8D;
	Tue,  8 Dec 2026 15:53:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AXN2A4ci837U; Tue,  8 Dec 2026 15:53:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 46A6C60A90
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745216;
	b=shFlrgzLzTFRKad56bRgtjbirMX7RQxf7qN11MRntkwVhPFnQ7yY1RAbPXrvr5Ucm4DC
	 v4u8bcuTJW9nazLBPi0XOqsbqNn/wcaxSORDE/WDh+t3JgVki4wP/iFz1nWfplZW+m7s9
	 FsJHJJMVL68xe37bRHQbHuzXVDZiLwEVc8IQvlsL/wqqm01jQLi8qzk0D7FyeFX2EBxLs
	 Elfx/j29H1brf9HijG0BXYthJHCeJtIJB7HmwFbFdWRCGSZnDcdUX73UdRv6R3NruQI6c
	 PgUQuJh4gyqz5HP3pvPVanmTec/l9Ol+a/AVBpdigCQiHB02mLVvy5l/X/B0jIdTunQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TvgQjBXFbEJPfXtRX5DaQNvm7PUzSfT0iCznQi2Qn84=;
	b=QPJkihcsz2Gu2EZerQxYaVth1rJNIfrkglVKklPaFyKZoWFggzn1QGy+oLYv0Wly52SW
	 p8MjcKLWtwMWPo9/x5h5S4yWklNJSirrXpPs00e91g/sUmjwCAJpq+vOOTuUfO4cczMMN
	 ZLZcmzaW1zQ8UU1quMfWV3B7Awnt/I/wSEu0zkwne1LOD+riL7oo+N3A0Rsr2z0RqxGEq
	 1V3zdciPTzBjghMjIdVkSQMSmQtOLcmxc/FmE+BZzNuHGGIGfLeRQ6s2OUV2J3cZxjBtG
	 hKhvowuHFMug0e3AaSJvTBP9bdPwyWoqSOv0EBDaDfgkK1YpaBah8X1t+tNIZEi+0Pw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XprXGVqT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796745216;
	bh=TvgQjBXFbEJPfXtRX5DaQNvm7PUzSfT0iCznQi2Qn84=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BTP3ZroNmpE/5nYeXnlEiXwyJpXmw2MlguIGqnwmKinxPc6r5ejnAuOBhcU0VOx5C
	 MUJzYzUnlRDysq+VUDMq9zIzNP3dWXDb1RXGFTKdxqBlaAcagxuyZqAHOBbaBBORqm
	 9xMl8rvwHlGwgq9KB/GjU4B5NSNMGIOp7Rtw84XUXcThR5jr8bO94jeQmAKQg9pf6S
	 7VQcLW9XiMXD5wnZKQyTBTmEbrHw/UES6pIEs2L6Yu1FUBzKO428vmDnXOyOCq0a45
	 p11zykK8IBs09hn0wNy6+FpRLyc9lz/uGcOUkVk+A9P519MWVa819WdnId+D/9yuuM
	 5wEkwCUyHO4jQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 46A6C60A90;
	Tue,  8 Dec 2026 15:53:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 334B125C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 31110605DB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6jy86zczWSRj for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:53:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 424D7606CF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=XprXGVqT
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 424D7606CF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:31 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso42391125e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745210; x=1797350010;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TvgQjBXFbEJPfXtRX5DaQNvm7PUzSfT0iCznQi2Qn84=;
 b=XprXGVqTXgFy/GLaTWF9lpFRYHV5WogXUh9F+hxc+AaS6oWb/kX84DScS5ZBZ/pTHT
 fSCfGGraVvkXKKdHKuTxD1NsDHGif7gnyYV1BiL6G1xEk5rGDpq2JXC33ZtIX0BH9TRv
 R/Y+rSwVYqF4W8ebY1Zhwbh77FbbECcQNn3pwXHI+EMYRxkv7mInjDHhcfr15rtUQazz
 vy/DG2JBUisuavxbKnlo2OuS1c2XsAgHeC3GGZm7tJAteA5/G41QzgSAqu95hhXLcUBa
 S4QqNMMEMhkyr7a68Rk3TjW3qEU0n6bQ6t/T7ssL3aRN37xVWYe3LzeyCzTL0HPIz5PV
 1WEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745210; x=1797350010;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TvgQjBXFbEJPfXtRX5DaQNvm7PUzSfT0iCznQi2Qn84=;
 b=zSnuV6CE5ehwYj4F4uuyQGESwP92XxTZ/gf5LAdv4YeDzjuDGhVXdhMKU5unYVt6cJ
 ENMuIr+lWQG/HlVIlNsvhQAioEOCIDIGxrEFJ+2F/x7qUSAHd5YtyzCZbgtuhfoZ6h54
 5T6QRYPLoVZTiNHz89PuM5O122+dINrTR8VhojUdv61F4KWNs5icVyLd2KxZ2x3gJha8
 4oOgE7NSk85GKmU8j5RsSi5j+teD0Md1Te/gH2Elu8iF2N8SAIuWS89746+oHmBPgmO6
 U73AoVmbnTg+P0g/mJ9+ygmL5/6huDoywZJB2Xjy+6qIQg29PBBg3+MFd6x2R4u3DDWA
 BQyA==
X-Gm-Message-State: APuU4Z+v2EUaZGt8NADvUScx0mdjAhuqTpPFISkyHsbpmk2UUJ4YqoCy
 SolJKGKr9Jv84ZXo4dLG6vogMclYxpynu/xnPwi4NElTTgqxOT0QrKwhEk84Z6eaAKYFtbSyq79
 stdTyrTA=
X-Gm-Gg: AZFdTZduoCIFD/LLOg/ahF7dYLrPw86e5uh7tbdXlCFznMQcAfD7TCi2IijnZg/Sggy
 J5paOtl8WQhzYT/5Y/yleNfizTH4OwNm0CfsqO3w4Y0v8LuOMRgUaqxmdiO+sVGE1em1QWthRto
 6AgiQIEAV9Dn+WGCnNRDoRC7e7xRTmDQuz4fmbdlLYH/jeHSaK3g2LiFQI9DeXIMpYZpn9tfR1s
 brqdzN5C4s0v7rYW8PbRIGqinJf1wsbnKO7ec6dpsD1CXHVT3FO4MizQLt5xw5J6UktKtMT4iU3
 3RNfTkPz7NeNWACNtTyLZLxrAMrSlYsdJ5gSnOP43ZSytm57GmDsKM1aNTCiOkd11pyWQkHbLxo
 R+3oSM9yq3KFDVYq2GMnX+lmFyRDZ4W+4m41xKKxlHk/2n/6sQwEIa2rsEklYjb6rLPXb19zSXC
 FvQOFpbJqNXvvEPvKOqdbXLBSFmhECDY8t+wBc1SvDqK6EX4orm5yEdSIjmnXALRFunu5lyOwgg
 3a8KLiQojEMZLuIrnNLpUvMROLBfYAwAUP2b5eUMKohvGbCgN1tpKsS/pGfDRkYJmmDwllo264L
 TummDViOJYwnmPfJy4eRS6e4Ji5rk7jNvlgFjBhh59zFsbsLuMM/s/F3PdiMeYjVyoKlCjukoJW
 vAVTfVjGG4aWk4WUbNpec9QE36NGoiAP0DHXsvmKrCZ0pQRs5uRb3jUJrHcSrU1tHxaxiwd7mb4
 wYSSCGVgLCGw==
X-Received: by 2002:a05:600c:a11b:b0:4bb:efbd:20fb with SMTP id
 5b1f17b1804b1-4bbefbd224cmr229067845e9.32.1796745209493; 
 Tue, 08 Dec 2026 07:53:29 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm107107255e9.4.2026.12.08.07.53.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:29 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Subject: [PATCH 0/7] doc: fix building the documentation
Date: Tue, 08 Dec 2026 16:53:54 +0100
Message-Id: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSQqAMBBE0atIr20wAQe8irjI0NEWiZKoCOLdj
 bp8UPUviBSYIrTZBYEOjrz4BJFnYEblB0K2ySALWQlZNOj4RLsY1DvPlv2AwpXWVapWzihItzV
 Q2nzJrv8ddz2R2d4O3PcDctJSTHQAAAA=
X-Change-ID: 20261208-fix-doc-building-1f5df6a7afca
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Trying to follow doc/build/documentation.rst, I encountered several
issues:

- htmldocs fails because autodoc cannot import the pytest modules.
  The doc says to install doc/sphinx/requirements.txt, but CI also
  installs test/py/requirements.txt. Fix it by adding
  test/py/requirements.txt.

- pdfdocs fails on deeply nested lists and SVG images.

- the texi2pdf workaround fails on the SVG logo.

- recent Perl versions warn about an operator precedence issue in
  kernel-doc.

This series fixes all these issues, and silences the fancyhdr warnings.

While at it, also refactor the documentation page to avoid duplication.

Tested with Sphinx 8.1.3 and TeX Live 2026, using the following command:

 $ make cleandocs && make htmldocs KDOC_WERROR=1 && make infodocs && make pdfdocs && make texinfodocs

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
Julien Stephan (7):
      scripts: kernel-doc: fix precedence of negated pattern match
      doc: build: install test/py requirements to build the documentation
      doc: pdfdocs: instruct LaTeX to cope with deeper nesting
      doc: pdfdocs: adjust \headheight for fancyhdr
      doc: convert SVG images for LaTeX and texinfo
      doc: build: use pdfdocs to build the PDF documentation
      doc: build: factor out the Python environment setup

 doc/build/documentation.rst | 74 ++++++++++++++++++++++-----------------------
 doc/conf.py                 | 10 ++++++
 scripts/kernel-doc          |  2 +-
 3 files changed, 47 insertions(+), 39 deletions(-)
---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261208-fix-doc-building-1f5df6a7afca

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

