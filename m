Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E503E606A336
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fQAs8nEA;
	dkim=pass (2048-bit key, unprotected) header.d=osyx-tech.20260707.gappssmtp.com header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ouzzNK0N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBBF281EFB;
	Thu, 10 Dec 2026 14:23:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 61N5v7LjFWlW; Thu, 10 Dec 2026 14:23:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DDF68202B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912624;
	b=pIvBa5CfS2dscH05Ny8IKOkswFCPYhxY6DYdJ1JGEWfX5zrtQa7n+/P74N1Fb04O16wb
	 d2fdKI7+h4U3ncIpssib4rlEQNetUWmHX29zCD0np1GuXo2GQ72tJkOXa9pz5LfvbeVW0
	 7eOEa51Vw26OXG/fw3+d1deOR/brR6IEcIGSL6wPlZpMDFkc3/QOlU6IR6q0vZJv/DBMq
	 4pkMtTcN4MJhQ2gxCMjyXuNza7vUa+hp4BU5BDSzIQZzOqQm23f9qgF4AUp1GEcktRylP
	 e/AT4Nxkdj9U01ojOS+VVLzXXqPpM6wpPxaqj71nsicIHLeBz6uE21KU3MKYUeKBobQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912624;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=g6rSxLyM5rsD3QJk7i3w0M+hphIos7sSpn6D+JQBudo=;
	b=bncvQ2ZFZmxav520HefXO6s1ZCnoetgRVw7aOMP4L/tlWdybV0W7kVaCX65kf3TxcxdE
	 k/Gs567QoFJwwh1vob/RA5UMfq6oxhKhccE664l2Mqy2XAUb9jGcZYezYJ/scG2oRh2ph
	 6Dmy6GrsOmrVA7CDakSn3+miyy+Z3yOjlc1wOGJBFLbARvagVlVkRIe2Ae+GVIJUDk5QM
	 T6hTkA4Ga9q9dW9YvRfFxuBZwokvFNWL5fOZ+HvwP4lNNOi7xiSQuFmpfLZnJqSqDvRRm
	 fWx6PsDFI/KSdy2KyYxPjLtAul2Zdv9rodiX2QCVDZ44Or1oJsT03hFNS+nLoYqbU3w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=osyx.tech;
	dkim=pass header.d=osyx-tech.20260707.gappssmtp.com header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ouzzNK0N;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912624;
	bh=g6rSxLyM5rsD3QJk7i3w0M+hphIos7sSpn6D+JQBudo=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fQAs8nEAlfTwkqwSuMIuSapVzu9Qh4OkQ8R9aPAFk3kyOzLLcSsNbxHugCxqj56ce
	 9TQkm8/h3s3+SxPRgmE5w1MDFc/LTwHrSrtCgqZS8V1W1ZnQtLrpwTuT7NfmVIcRQj
	 JCBNQI4m5zwK/wpBhDw3YjEarfnVIWNyqJyI3nEtHt7PORKFDxfQebL/kf9E8tB6F9
	 rWkMrrcfC4eLqjjqI+hFgWQXWEU6dDWBuNenueGVSrOWISlLprGFmIsn4baUM0IyyR
	 /JA2hQrYL2f7FZeKwKemI+i1Tb+nLGbmYR8pWI+g0/F0CRIzbbNfsGwNSCdrQ9AYbF
	 dYUXGoFQW+ang==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DDF68202B;
	Thu, 10 Dec 2026 14:23:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AA82E111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9830081F63
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id thUeuF9ZnCn8 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:03:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4D04E80D77
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=jpeixoto@osyx.tech; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=osyx.tech
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=osyx-tech.20260707.gappssmtp.com
 header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=ouzzNK0N
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4D04E80D77
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:22 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so4123315e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=osyx-tech.20260707.gappssmtp.com; s=20260707; t=1796897001; x=1797501801;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=g6rSxLyM5rsD3QJk7i3w0M+hphIos7sSpn6D+JQBudo=;
 b=ouzzNK0N5VQ3fM30+vJ1USp65kThqWfFNhGylRePki6zk01bvDOX/GTM+6QhpQGFe9
 2zTqiNnBHirMJ3I7fG0OxVPZOZKOZ0hIqLxSrc3H/wJn39N+srX4iyBzBOJ4KZiSdd6c
 3Gpzp6ECjjtNmBVk72HVWiVJje5in18ZdrBZMfbYn62a8MjKriyGLcZk8lFBQ6wchtt9
 ThwzadPReLz9DvOqgdSPHloTUpkDDVbMfxQvc274tkTFh+MW6GBpV+qIoT2ynnz9jXHl
 zYY9T8tgW+/hPPZeovwnYft8NeCzKTsOwmmZiFO5i7ho6xzDWee4pyv7jyYD8BHdpT3O
 gFUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897001; x=1797501801;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=g6rSxLyM5rsD3QJk7i3w0M+hphIos7sSpn6D+JQBudo=;
 b=yO0xUlOTkoVk3R+j/sqcKf2hcuwtWTmlVeF1Eu7ErruzAk3kpzDvOcYFZpu5PtelQf
 BckTovzAWykQkxjdpU93rQ7hRA25IlS/tOW+cCV6tOKm2vRh2NFFsxMEzzObzzR/VKO4
 Ts8skOtPwU3P+6wjyw+GJzdq+7iUpKK6R32+63NTmOkuLyMxhlCgCTNb/dleR84T6wv5
 jP+Nkhdd+VZgcgcUUnB5ZIzDZlhk0YwxsrlnQWycLjkj9noQ6WJqU0i6qjvUvMG9uJ/M
 SCACKOVJd0KBR5xHe8X0as6+615xi7jHEWyYYfYq2zV/u1OTOGyF8W4Ft0B3iaFtQnnx
 1Adg==
X-Forwarded-Encrypted: i=1;
 AL+hErEy4A1ShtaF4mV7jVJhd+DqE+nZZH8a1MKgcRaGXvkTio6RK6cIHFLd2+6J34oFgF31SrCNOIc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/W3pdxHMiK4zjc6qf/8f1uGimSGno6zmYU9uJuZmhpQAth4Mn9
 5fJklMFM6OyGPP3xq9l5SQb0jZOibIQ3UxmvgMzuGxWsSPij85yjpuv2qgxBa3Bmql4P
X-Gm-Gg: AZFdTZd1myhaeqMCLS3E2DiXcuMa4jDUQ7LRmvYhGZ5hgy2bihYI8/xW2PwWgApD6r3
 oLpdpYfloD3+d/WBvDBd+FQXsX9SLHAVCImwyR+Sx0QPEHx9QDKs1QHNxDX6wXLDKxccqNjXY1K
 7pmGKUFVKuUFsnJxcnzbZx6pTPMUlvKy+N9+VSPon9W5WuACc+MKXuNV/fW9tKAlWo4axa/ORX7
 TNpbvvBomM7s0UyDoWA75rVqyw1S/cxMKru1tltGwViMGBF2Eg5RzPz02Jk5TWKGn/q0UOB1zLy
 26FThjklC8jZfxhokE9jdBw+zA6lIi9c1HNhwxfUxofkbi1thctzR5gBj1QCB4YYip0+LdrA3MW
 C51TMpUlZ2KzOJDsy4+2KncRAH96iVRyUbZzIc98oMeGHg79p2djj/vDv2emJdZdPu9WoidsSpH
 ET8uU2Hfn2E8u+/yu7Vi0KvpH9KRbIP67NGKj1UdjdLJXobqTQj24lG2iUcxHeiyhiHSoVqfrCq
 ssD8R7IJSkjn8on/z6/MHCG5JGCVvyIHvt4aoMtLmNJ/uV+x0mDhSnhgxMLBfNfeVT++GdgZrvf
 IG4DMyeKTc0XrV7LnpmKXqtqSVv9kiMMves6KeMs6XSwTg==
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id
 5b1f17b1804b1-4bc0ed3d200mr100273685e9.22.1796897000764; 
 Thu, 10 Dec 2026 02:03:20 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:9c5f:6f93:707b:16a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad0f187sm19836745e9.4.2026.12.10.02.03.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:03:20 -0800 (PST)
From: "=?utf-8?q?Jo=C3=A3o_Peixoto?=" <jpeixoto@osyx.tech>
X-Google-Original-From: =?utf-8?q?Jo=C3=A3o_Peixoto?=
 <joaopeixotooficial@gmail.com>
Subject: [PATCH 0/2] android: read into cache-aligned buffers only
Date: Thu, 10 Dec 2026 10:03:11 +0000
Message-Id: <20261210-android-dma-align-v1-0-368fafc930fc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqAIBBA4avErBvwp8K6SrSwnGygLBQikO6et
 PwW72VIFJkSDFWGSDcnPkOBrCtYNhs8IbtiUEJ1UkmBNrh4skN3WLQ7+4DNYmbZr8po3ULprkg
 rP/9znN73A0CpmyxjAAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2042;
 i=joaopeixotooficial@gmail.com; h=from:subject:message-id;
 bh=Wu40avP4eBtt4hDSn5SxVGsC3/XM24c/SrG5E/vj0mY=;
 b=owEB7QES/pANAwAKAWwUoQNh0fi4AcsmYgBrGnjmlqOVv7mDIyyokxuDyCDIajcD8fQwuNIdM
 E24TzWbQRGJAbMEAAEKAB0WIQR3celkhBiXawyoPAhsFKEDYdH4uAUCaxp45gAKCRBsFKEDYdH4
 uBOFC/9nCdCam7bSB5yTSViUEWCRzXyHn6w/4hHyeTI/cRQGJcYts8CpoMjQf5Hnkdt6wZm8n2K
 yqCy2wbAgTKejzZKqLY0hvGFBzYwzztBo9rUgisK5kwjpJ/OCqzNfXboaAAn8Tfb0meXcApe5gV
 e/aiHN2ghOKybb2wzFQC6qRKa98kPtjXaqHR5+FBR42ocijmT/HJ3yreCKQ8bqbEn3FB01MClOh
 fMcR9g6G0D0DIZXW9bcSXM0Emu9b6Tpsu2BYVTcDWVjWHAZXH5Tm9FZyGg31hbr/RAo+AHFIUsS
 wF4F1qym1T5HJx+XSzwjXRS8MRXpc9dNCP5WQzVpiT68hoRtF623BF5/StxTBsbReuw30zccPmT
 7MtsXmTLo1B5Gj1NdzkmjneoZV8UpSyzTlwCbQANNqIsz1r8Ok5egN2Dr0Vm1DUA6IwNeZS66UD
 1af0345Dbik37XjNPbc0Ud0ytj4a8jObH0U08eNgJVfmQWlrXHtrOpVHFAUK8n/UCvMhk=
X-Developer-Key: i=joaopeixotooficial@gmail.com; a=openpgp;
 fpr=7771E9648418976B0CA83C086C14A10361D1F8B8
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:37 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two places in the Android boot path let a block driver do DMA into a
buffer from malloc(). Such a buffer shares a cache line with the chunk
header that malloc() keeps in front of it. On a system whose cache
invalidation discards dirty lines, the header is lost during the
transfer and the heap is corrupted.

Patch 1 fixes the case that crashed every boot of Android from an SD
card on a SpacemiT K3 board (RISC-V, cbo.inval). Patch 2 fixes the same
pattern in the AVB block I/O helpers. It was found by reading the code
and was not seen to fail on its own.

Testing:
- SpacemiT K3 CoM260 with a vendor tree based on v2026.07, since
  mainline has no K3 support yet: a store access fault in free() at
  every boot without the patches, and Android boots from the SD card
  with both, in the form they take in that tree.
- sandbox on v2027.01-rc4, before and after the series:
  test_ut_dm_init_bootstd, the bootflow_android unit tests and
  test/py/tests/test_android give 28 passed and 2 skipped, the two AVB
  tests that do not run on sandbox.
- khadas-vim3_android_ab_defconfig builds.

Note on next: commit 5b15e8ad1484 ("bootstd: android: load and verify
init_boot") moved the header reads into scan_image_part(), which has a
single malloc(), so patch 1 conflicts there. The fix is the same one
line, and I can send a version based on next if you prefer.

An alternative to patch 2 is to make avb_malloc_() return cache-aligned
memory. I kept the existing bounce path because it also covers buffers
that other callers pass in.

---
João Peixoto (2):
      bootstd: android: read boot headers into cache-aligned buffers
      avb: bounce buffers that are not aligned to ARCH_DMA_MINALIGN

 boot/bootmeth_android.c | 10 ++++++++--
 include/avb_verify.h    |  7 ++++++-
 2 files changed, 14 insertions(+), 3 deletions(-)
---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261210-android-dma-align-4c8b19f28335

Best regards,
-- 
João Peixoto <joaopeixotooficial@gmail.com>

