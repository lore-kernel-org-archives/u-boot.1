Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE38606A338
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cMfgFNkb;
	dkim=pass (2048-bit key, unprotected) header.d=osyx-tech.20260707.gappssmtp.com header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CtlrMNwz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5AB3F60B45;
	Thu, 10 Dec 2026 18:20:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vkOxn261Mg0F; Thu, 10 Dec 2026 18:20:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7339C60B20
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926825;
	b=OUzbp+cBHn6GZ9JLCYAlERPHkNfwkeCz7rfhkEVD9uXZ1TUU8Rt+xXx9AsXzgxOJFCZi
	 fPYJNeySSxtZK31S15yJSqb8lSDPEKq1ZieLeDGIag4qCjgqNGgeLAbolIEdLhBhZ3BJP
	 rqvfIhHMyoGCaDga1/84DcdhOMONJkNC6NHQnK89+YiLsUOI1uNJI9eAd29rgMm7GRo6+
	 hlUFVcn4NLuwxRryB2t0f1poWvUmE8BXiWD6YPhoi3TCuj9wFXdUzZXUGr4ENDwNuEZR6
	 PQidjKlx9NmjcrZ3wgRmxoCOoL9tuEjzEV4V5iYbImK0rIDcg+Kldj5aq16Jf6F5fXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oMwd6z53gGSg2BMOO8vNwewXU85ZkYXpSFfG6sk3T4U=;
	b=CwpDlHuNN76OKCnZ1I/89WmQO9xVH1UPUqsptl1klNT6cBoyaQDByTRXE2b14Y8bWo5K
	 PLc0cGXSu/y0pVCOGW4Xs0MbZRrC2rTleCYMJT1Oah/vqnc1K/oi92CMDxGfJera0R2Ig
	 VsCF7qgRfkPagDe7+8Gt8MYnmSq8lX/ZIdMfZFF2M1lPdZSRULHjYzrzVTRgmjGCGe6MG
	 5pZFgD+ig8MNfjwzBBOJBpzA2BDXfv/jxl47JN0vcUL0/NqBCYobuEAbjzkV+NxM+EqBA
	 8FMfJ7vTr8eREQux35btU8ktUaEkiZYDCnGfYLGSjNOSJ1Sfto1A4Fbbl06VOpQmCaA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926825;
	bh=oMwd6z53gGSg2BMOO8vNwewXU85ZkYXpSFfG6sk3T4U=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cMfgFNkb629+PQ+w8uosUzPP4Sh9DsCNDy4JG9tyrp+mJZ71ICKEq52WMBH4cc9X7
	 5zzPHuvZYgb6ui0Uoz6Fb60E61dt+Az7vNVqoWz1aqvoI7+mN9wyJl9n7ENWC55py6
	 JR7OXCI1nRFCniogTsqkqlM7YGQpJAXaKnjp62WsYvOIgChQA0MdaYFXUeF9iNxQjA
	 FxJh/yBRR7nwdqe8SvAZnVwOoqbpbN6yyGf7KQl4Dkp3WKhZh7wCrzGpjs4Kkazjyr
	 QGIyJjTA9Fqjx2Vzoj1KE6hop95u/jLPNN0/U4l81RgqBtFo00oPgjSKlWJrzWVQDe
	 91ZzVJu2dLE5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7339C60B20;
	Thu, 10 Dec 2026 18:20:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A3B29372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 89848400E3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i-m5xeowUKve for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 17:12:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1EB4C400D8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=jpeixoto@osyx.tech; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=osyx.tech
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=osyx-tech.20260707.gappssmtp.com
 header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=CtlrMNwz
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1EB4C400D8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:37 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so126635e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=osyx-tech.20260707.gappssmtp.com; s=20260707; t=1796922756; x=1797527556;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oMwd6z53gGSg2BMOO8vNwewXU85ZkYXpSFfG6sk3T4U=;
 b=CtlrMNwzuFAztts8HlpHDFfK7RKghZtxm0zqtBWMU5SdpS8NBJFIflDJHzwQdwQfCN
 4Q1KAQFFlAU94/XmPqYHh3Swrbg0wOlmJFzNE3tClG5rhlluKVEHSKAtAG1GwXB9ykUu
 zPRqWUKwmSISgqdnUbq7NnztvFcmDQgRlBxtMFM1LpgYJbr3zYLpkisdd9sNKElC1ha9
 c3D9TNNw2pGtZ5WkS2qqnVG28nlByELApAezp6jokZz8NMqV+zE3gBUwd497iOAzvVs+
 UgW6ztvFZM8Z01XEXFCcPPCjcnVcPJ7/F04ABJnNl8p6jUlfFpAx45TawqI/bpFLu3QA
 GtNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796922756; x=1797527556;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oMwd6z53gGSg2BMOO8vNwewXU85ZkYXpSFfG6sk3T4U=;
 b=lyeXUujcpmQ2Ppva5eYT0nDvw6+wlytode5+9XLXrh2hadQ/DDfBiEzc+duCbjyU5g
 Qn0g/VEJp5lKEE6F3nDyVbDMG/Qp9FKGXVI49IKzYfPaXb1Pt3rtnaJqYeDgP3lzsvvA
 b+UZZba/R3n627mFRboqwjEBtfpsrpHU4w35N5b5j5oeED5fzg2wzyjnFyh4o7hB/ra3
 rtWQueCFyq9OQ1MwHvLj4TP0B9lPSEX0lgcHXEmaGaKnLwvCbXzx6gV2V+0X25Q3YyVk
 lQAQaxLalmuJc6e9ZQodY4J3mAPgAc3VdAkY+BbS+3oCPAdIGYYiI9OhWN932XIgrdLg
 4y7w==
X-Forwarded-Encrypted: i=1;
 AL+hErHuKEw2oZOWwougKWGNp3c8WWreC3pqf98J2Ie0irIwK2dECLpukwkjYIdAznxUuX2mssTeItM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9T88b6Kya2NpURa3/c/zvpqsr1CpITYgIvsqIMhKtikPGLnQ3u
 guXIDp3qD+4I/LLQtU40djyRtBFRHZqkjzcaUvFxs8JkkXC9vEltNt+MQ0Bc+HL31mXtQL8gGp9
 QVcHG/Ct0
X-Gm-Gg: AZFdTZdBiUWL4ag428GDh5JjGPUIAF0/NeJuB7K1VJsD4uvkdFr/1COAzvz+qsS+prM
 NGoPBJpK53WaorvtXqJNiZAbmwk3ASo2JFqRclOMNPLWGPZNQ9bynVmzG4OoT/335YavzovfxP2
 bqerX3froKdX+jBuLZGAYXpwb/ChR3Xx9cd9AwqUNeKe5p/FXcJXrXLoF9sZHLIcsJ91amDQSXM
 gpmnfjBOiC6UkYqkFbA0IPytzKSSzX2r0ZAeF3UNCg/zjTIV+kPgQH4kMePpNtFS+1ND/44bYdp
 i7Wh/v+trZ9kN4x9oForNfgkF5wCli6LhBmaf67xqfFxtLxMWDYgiYkX1LvoYMclhFBchTolYQT
 pB9kWz/DXy3dhzaDMH9tc7ZAzOhpiT0nggginBvpzEWufLu0m4wTK3/oi6jQlSMTikh3GpMA1jW
 fbBLP19B/tWomS7tXsjQZg+YlLv30XAU+0VJrnQbzoEbK0RSjv30AxTOUR07082p6cYOKgisurA
 7N+diLvULAZ/MSBnO94nffdcbpxyrbiSfV4rlcQvZjx/Zb+GsJAXF6cAhdp3+s4/Qupsy6rYVfB
 yQB/9mF2VBg3he+kaRH79u2ZMnclHSypJg==
X-Received: by 2002:a05:600d:11a:b0:4bc:222d:fc13 with SMTP id
 5b1f17b1804b1-4bc2799f866mr616735e9.4.1796922755374; 
 Thu, 10 Dec 2026 09:12:35 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:f09f:6139:2ae:8d0d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm14614561f8f.40.2026.12.10.09.12.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:12:34 -0800 (PST)
From: =?utf-8?q?Jo=C3=A3o_Peixoto?= <jpeixoto@osyx.tech>
Subject: [PATCH v2 0/2] android: read into cache-aligned buffers only
Date: Thu, 10 Dec 2026 17:11:49 +0000
Message-Id: <20261210-android-dma-align-v2-0-dc68c1d9f974@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NSwrCMBRFt1Le2Cf5aGkduQ/pIObXB21SEglKy
 d6NXYDDc+Ceu0O2iWyGW7dDsoUyxdBAnDrQswreIpnGIJjoueAMVTApkkGzKlQL+YAXPTz56MQ
 g5RXabkvW0ftoPqbGM+VXTJ/jovCf/VcrHBnKfnDK6VEyp+9+VbScdVxhqrV+AQ5Vty6yAAAA
X-Change-ID: 20261210-android-dma-align-4c8b19f28335
To: Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, u-boot@lists.u-boot-project.org, 
 Igor Opaniuk <igor.opaniuk@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Jan Kehren <jan.kehren@emteria.com>, 
 =?utf-8?q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1413;
 i=joaopeixotooficial@gmail.com; h=from:subject:message-id;
 bh=+M8M5XW+OCUbANbDhXXKTRFYGaWOPXs4pGfdukqFSiA=;
 b=owEB7QES/pANAwAKAWwUoQNh0fi4AcsmYgBrGt16YzeptCehK+czCHlCabumVVetB/5Wpiqy0
 vA5pvrRNZKJAbMEAAEKAB0WIQR3celkhBiXawyoPAhsFKEDYdH4uAUCaxrdegAKCRBsFKEDYdH4
 uB0oC/sEOGhqDJ/3tL5JEkiY4P5Eg1KYrBbqTjvFvTsLFlGgFQns6iA6SvJyfr+AyyatC9wEVfv
 b3NqoAqSKSBa2QOuEPS12P/zKJqMWsZ/JN9XpVR43szO6csyYRzEjanQg9ghFJlSBBvPc9569hK
 37ifZUe9eBWStfnJbbLpHOmILAtgSEeSPeGmLH+tuzvhs8vaSpLdtO+Yhexc3yHf6FtEKk3G6pk
 jAvRphS4X7ZxNSpkOoCeCQikB08jCg8glLPIl562WDMhu+qrgS2dOYsq7/ZVQHMUNgH0KYjH62j
 qeRaudRtxApKRR25rsH+3MeYkwWHXvSF/9g6LA4bs+HY8DkSbkofnUzNVmFutQlSYf/n9PaIJ0K
 fvIfI/vlxf+xxqusX0s0og2REPsU3zc12n8VyO2NJGZmYqrOQaWmMBewDxSqokGuBOcRl6iVuY6
 qQsYyjTlqEr/UUdWMDon6vI1y8V8FhHaMSGKVcYf40fbtgLKeBAY+iSGOGNLvD1mbKkaI=
X-Developer-Key: i=joaopeixotooficial@gmail.com; a=openpgp;
 fpr=7771E9648418976B0CA83C086C14A10361D1F8B8
X-Mailman-Approved-At: Thu, 10 Dec 2026 18:20:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two places in the Android boot path read from a block device into a
malloc() buffer, which shares a cache line with the malloc() chunk
header. If the cache invalidation around DMA discards dirty lines
(cbo.inval on RISC-V), the header is lost and the heap gets corrupted.

Patch 1 fixes a crash at every Android boot from SD on a SpacemiT K3.
Patch 2 fixes the same pattern in the AVB helpers, found by code
inspection.

Tested on the K3 with a vendor tree based on v2026.07 (no mainline
support yet), and with the bootstd and android tests on sandbox.

Patch 1 conflicts with next, where 5b15e8ad1484 moved the reads into
scan_image_part(). The fix there is the same one line, I can send it
on top of next if you prefer.

---
Changes in v2:
- Drop the Assisted-by tags
- Shorten the commit messages
- Remove the code comments
- Link to v1: https://lore.kernel.org/r/20261210-android-dma-align-v1-0-368fafc930fc@gmail.com

---
João Peixoto (2):
      bootstd: android: read boot headers into cache-aligned buffers
      avb: bounce buffers that are not aligned to ARCH_DMA_MINALIGN

 boot/bootmeth_android.c | 5 +++--
 include/avb_verify.h    | 3 ++-
 2 files changed, 5 insertions(+), 3 deletions(-)
---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261210-android-dma-align-4c8b19f28335

Best regards,
-- 
João Peixoto <joaopeixotooficial@gmail.com>

