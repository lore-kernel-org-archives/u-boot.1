Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39396606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u87MhcUV;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HHvsl4pS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB010608B1;
	Mon, 14 Dec 2026 16:04:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 54NIvCmjRDxx; Mon, 14 Dec 2026 16:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA05260860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264247;
	b=cK4CoqNt98y8ZKQhwUUoo1Vdm24+h4XC1735MvWkAUqMYZ5kbfZeO+vDH839qCdOqGBx
	 y0Z7ImbfxUuuYHmCNUgG/5UKy04nAARiQChIngMJINWXXHT+Jjf51NZoRKXUZjc5NHJpv
	 obZAag9YBOIUdcTLJnGzNkP8/seA6l+7NuC+wgiVgHYK06pJkETtt/fk8wUhSV+3wHlsZ
	 RxZglgZGLuisZPZrcWu1yJ3Tc7OO6jLLf1Bab+aBs/5I7QUICdA5kRqYD8VAxiWsS9M+8
	 Jc6JIABmqevtGQAhWzrkTnwCRzLO3nwa5csCCZvhZMJLIKaSn71IQsAiEG06StnHvjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=sMTchq83myqAC3cVUcFyYvooaVy77lPxXNiTsBaez/Y=;
	b=XD2Hc66UTpVpsqaR9FtVChGcdedJD/deqltWljNwGT5sKL6O2KwEFLh2yc8D17iypynf
	 FRLEdLGzpWNFe3k6R49n+HnhfZL6v34iZgitty06+XBeXjo/1VTbKGqZ3OJTK5H7gR2fJ
	 NOfiZYcj5zJmsR3I/UDnz5pFu67uLZtjXhSOYUae2mpgvob64Ih+baIsKZTRSrdF1E1bV
	 m/8c8oyJA/apMmrVDFqbRey9EQ569A5xgepRpP05ZSCLTUrm9c4ksiRYL3nrox1+JuZpO
	 a8yPv+HULeJZ9v367IkliSveRc92yXymztjlRZo65u5ZacAYsK308j+sMBy2ShQTF7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HHvsl4pS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264247;
	bh=sMTchq83myqAC3cVUcFyYvooaVy77lPxXNiTsBaez/Y=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=u87MhcUV+S2/+Fpk3/GwbI20XILaWLuAoiggUp4Zy7EZ33firbtrt/2iwpq/F3Yn8
	 DtVv/zUM04eMmk8/lzOqVqttsIEBuNB6q3S554GszgCdWaMRBYs3U4NSTqJtst4ugB
	 /2+bNDaPEHWWNRzL00jzDFejh3cCvLOdM7K42VY6TYYl7jUf6k+eQP7KgwdAeK9sVD
	 aIPUv9b5tiN49D/aDC+uFULwC5N9g9VF+qkBPoal5Pz5Tp0KH7WKqtcTl4BAaXoz2Z
	 U4FhbKIL8M+88E5big7NCqjYEukD5Ho7YptS6XRasdQh/iAnC51LG45QZh7hNHPMjD
	 Io2t9o6/KL67w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA05260860;
	Mon, 14 Dec 2026 16:04:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A6AB2372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9888060860
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a1fuAuAeS2yJ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:04:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5EF9760786
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=HHvsl4pS
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5EF9760786
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:03 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so1829816f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797264242; x=1797869042;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sMTchq83myqAC3cVUcFyYvooaVy77lPxXNiTsBaez/Y=;
 b=HHvsl4pSYCtHcDs+hBketp5kHlXsrAUsca9y0oFMAQ5PBVSU49IZOvVTgX/0bcXDYr
 jVQSQ/8/viFjm+K2x9qMkTnMDkM9nxkcYyeyxgcmyGPC6v8q41N8cKC27iHP1Dy9eJqp
 zr1eq81ZqhgDLIy3K1zjzV7SKIPRpbRQ6xVzIEukwSJnH8N6vuyGozonK6KoyoF1rXwH
 WGyf6tdq0IjtAwDMHXHFR1q+79N4ao3V0HoH7qvjo6G2hMzsqMLN9nKoCv3N3EnOaLuQ
 tVctiILh5h6ckJ10AG4vO5RpSJo+eljNfaXXsHBI9kjJ1f8iieq6rRwMcBYMfs7ovEOJ
 idFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264242; x=1797869042;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=sMTchq83myqAC3cVUcFyYvooaVy77lPxXNiTsBaez/Y=;
 b=GvyR5/sB1VKH+NL/lhiSCJ+OolsCJwSwBJAtN1hQvPGR24UqaX/vj8sVMcDrkgREMH
 J+1jMLRV1PcTSS1xlS3TYxwMHy0C3ZY92hcUW/TuInGVhrudO8DaWpTO30O/QhBKKyQt
 rODVD5Doqxtx3fykEAbMYibRFtE7q3yw70/pQwvCYD5ezAYKPPmWz6sgtHctCDCumkLr
 l6lg7cd5xXavGfe0Y1TL/eScXJ1epaTfh9Hn3e9A9CbpEmdLneneb4Pn7t8raUX4StkS
 H5UpTOujqVv9viDXJPEnLx7pZatWz0ZbMQHsJIKGVrzxw//P+fRIfsApDgJXT96N7pJ9
 7uMA==
X-Gm-Message-State: AB4q+uETazgd2qZMPI/+yZOROampmMO022y3BpwGpPoYjagAB0oyA+QN
 124BmeuOwlfPCuQmyRn0E3nbA30ottpZa2ELsvyMbYtGm6Xaq1YZlADS/rztZxzu/7w=
X-Gm-Gg: AZFdTZd2QqGHVavJULCzApF40dqp5Smlho06DZRuvzez9vc+DGhhgoeXN2GUG4M1w4n
 k0B5St526XRoGSWrBdyMrqaiQvwKkGwuMApyFzeIWDfUcSZ5+brd23Reb2tv7HfW/UOQhmVrhDx
 CQMM43QDeVXIpezwknrLfB0lvmIFZ7sPMfgxAc6OdEQp8ovJTU99j52VUUuf4TK4DhUqbmKtvMn
 t53eUMHqJ981lYnlV3C+zKfA7KGViLd/HBboGTyplif33+s2kWAn7PmTMRCwlbTElOOvtVtNKWM
 zwlQ2TRhr6patDAR1Lfel9+h4nPzUtFogDhuSnA3X0kRDg/IEGH9gQ5lYq1OdAr1tG0ORSSKYj+
 /cD7q1JoAjtlSn3+wPZTCzYpjGn8QbC1xpok+8bU2CCkEANhfV/6uQp3gLTmfhwmtT+2ojg8rOY
 4nxbkbg0Nki+LG/3VSfTgoiFCc3c5X27TFXp+QgoscrhZ2CjEFp+JKEToSI4qPBIK6HFfVQboEE
 W1xc2Lo/I+kFTulXvpFusizwaxhTzkZ9/QIHZUuLpt3syaxTDwv/Re18Zvwh8BXGbm/I7UORPiG
 j4hyr4enbur/isnOa9mgBfiujQWYnLL+uv2wvOTO2X5asBfkI7fhMu1xARaN5/+KSGIgbK+Sks4
 mlSbbt+hHow1qrTsrcEscoXRhwdJO9RSZ3zpE/QO+SzP9Hvknv2/mWyzowAfxAgSac86QnJhEvv
 Pa0Wnu46qVww==
X-Received: by 2002:a05:6000:240a:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4e4e3405975mr13832332f8f.2.1797264241938; 
 Mon, 14 Dec 2026 08:04:01 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm10917815f8f.28.2026.12.14.08.04.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:04:01 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Subject: [PATCH v2 0/7] doc: fix building the documentation
Date: Mon, 14 Dec 2026 17:04:30 +0100
Message-Id: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Py27DIBBFf8ViXSrAPNys8h9VFjMwJDSxnYJtN
 Yry78X2rovuuNLlnDtPVignKuzQPFmmJZU0DjWot4b5Cwxn4inUzJRQVirR8Zh+eBg9xzndQhr
 OXEYTogUH0QOr3+6ZamdDfp72XGb8Ij+tnLVxSWUa82NzLnLt/YNfJBdcUwtaWPxwujsiPG4JM
 737sWen167I9D3X8dPuZT0V2LbXUza01Cv2SjmmG3EIgafhWjzcaTVIroA8Rtu2zv0xVD5CIV7
 ffZoOjVdGWOOs9V61KEzng9MW22CrRCOSMh0YpDrt9Qt7QogqXwEAAA==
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

This series depends on the CI Dockerfile patch adding inkscape [1]:
SVG images are now converted with ImageMagick, and Ubuntu's ImageMagick
(6 on noble, 7 on 26.04) is built without librsvg. Its internal SVG
renderer fails on some of our images, breaking the infodocs CI job
unless inkscape is installed.

Tested with Sphinx 8.1.3 and TeX Live 2026, using the following command:

 $ make cleandocs && make htmldocs KDOC_WERROR=1 && make infodocs && make pdfdocs && make texinfodocs

[1] https://lore.kernel.org/all/20261214-dockerfile-add-inkscape-v1-1-2aecbf633778@baylibre.com/

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
Changes in v2:
- List inkscape instead of librsvg in the documentation dependencies:
  Debian/Ubuntu's ImageMagick is built without librsvg and needs
  inkscape to convert SVG images.
- Depend on the CI Dockerfile patch adding inkscape [1].
- Link to v1: https://patch.msgid.link/20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com

To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
Cc: Julien Stephan <jstephan@baylibre.com>

---
Julien Stephan (7):
      scripts: kernel-doc: fix precedence of negated pattern match
      doc: build: install test/py requirements to build the documentation
      doc: pdfdocs: instruct LaTeX to cope with deeper nesting
      doc: pdfdocs: adjust \headheight for fancyhdr
      doc: convert SVG images for LaTeX and texinfo
      doc: build: use pdfdocs to build the PDF documentation
      doc: build: factor out the Python environment setup

 doc/build/documentation.rst | 75 ++++++++++++++++++++++-----------------------
 doc/conf.py                 | 10 ++++++
 scripts/kernel-doc          |  2 +-
 3 files changed, 48 insertions(+), 39 deletions(-)
---
base-commit: c25065766cc23b058cd746b3d62144bbe258a5be
change-id: 20261208-fix-doc-building-1f5df6a7afca

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

