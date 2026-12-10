Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3885606A33C
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MLVwoJNE;
	dkim=pass (2048-bit key) header.d=osyx-tech.20260707.gappssmtp.com header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FCuTkZnW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE45460AF6;
	Thu, 10 Dec 2026 14:23:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9OOMz3abnY2z; Thu, 10 Dec 2026 14:23:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D89FA60AB3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912626;
	b=CaC+KULwG3xQ0wdsmh9rhRrjmRnTEz1S2y3dTVxEhnLPEScnugHQk0ICtxx4vu41bboh
	 5CqNDS+K8pry0GRbaPLGyGZXbeC3/DynF+/UKk4JTt0iCBZfJlSVT6W8luDIHAyEkU6E6
	 8YgC/SVIMfqqiGiIql/84hzx0B1WlQAfdpojvfORPWLCtSyI0dARNRfphSmVdSzXafJFO
	 mm66Erk1UYkZvmMCnSFehd3P3JbThEyeCSGzBKccKhg4h3bY3ST72IAfQvZ/At96kbJ3E
	 0lBqgKCnd+Vvy2qtGXY1PT6t7L3vsf6XnQj/QmNGJ6XSmIhZH4ObEyU2d6kjc3r8v1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912626;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sePFH4C8iFRBt/JU3AJDMnp4QSKA9WDAHNcsRIuYRWo=;
	b=Qi2YKtdok0i76nXghNdorouLw0mQnHIcFvMMu5k5OvORwwVNjWVI2deNUGyLRZMEYRFZ
	 4TD+oDIdSuriQOsyJ5w5whOKIfzsgQB433Xo1z7dOgvW1aZCLuIj4i7cRPJx5N0LhQXZ1
	 eNvChcSrBBkMLFnB4EI3XJShDukBObYw7CkjKiiTtJO//fc+0W3AJl8nwbIHlBVe6aCVg
	 fwLdi2mitb/qhCzhVIkSHRmx1WfopszKIRP80Yn0NzfQ0giIhW2yX6JyI3Ft2kGPTM8sV
	 nEMehLUDijTWXyGQKzjy/M9Nj8EqZC1I+7s7FhzSZbyRcMJrPO1WaFpH1fOaeeUbSkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912626;
	bh=sePFH4C8iFRBt/JU3AJDMnp4QSKA9WDAHNcsRIuYRWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MLVwoJNE1Sen1p5dcOrJ//KfvHypCxPYCyjYobFPFnboh+qLZC/rq0Ii0Yagr9Orm
	 bJF95KazhRouU+tAW3bHRjyYSACxO1hAw90L0VZzPRu6bSGovksSgTDMUupZlHVAid
	 k1DSUwAomzlKXJFtjkWZ047HLqyJ5CA/ixGKr4J+1BhR+LR5TGJWRpmUWQjEoPah1g
	 L3dVeVzCRyu9LcnPLOOdkTSTiPyK5+CqHd4x5iVsPjk+zFJP27J8iDlOQTZohn5ijK
	 k5IXK6aKqm9TiqQs3nhicAiPjhajei2wDBi+5XVrZhLJp9qIHRLg0gVieE6lFFqKGK
	 We0jkp+pNA+Jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D89FA60AB3;
	Thu, 10 Dec 2026 14:23:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 70D1C426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6190D81F63
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s081i1SQhcZ6 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:03:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5639081F5C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=jpeixoto@osyx.tech; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=osyx.tech
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=osyx-tech.20260707.gappssmtp.com
 header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=FCuTkZnW
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5639081F5C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:23 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso6547215e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=osyx-tech.20260707.gappssmtp.com; s=20260707; t=1796897002; x=1797501802;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sePFH4C8iFRBt/JU3AJDMnp4QSKA9WDAHNcsRIuYRWo=;
 b=FCuTkZnWCDHPUIn3IpE5i65ElX/F6eYfSpnVWeJg2cmJykSPKKRPthmvi6kappLDa3
 pAvdVSEtfdPHkWikSrAl41X5WbyCYVVGJimt40tCX2a4VqrZUyxRjMvM0hB9/M7KAi86
 y0gAs2bpqwiEn94WuFJg3uqp4iLjSejDpCe/7X71P86ot1UqGhfQgPqGzhLDJiEeJ3vQ
 xT3YOIjEyqierELYLsxOe9EI1OsQDQLFMYr2izoTybTBsmODLI7tZkgb8+Uww11Qa33J
 60p90gLDOnPimOgDHtyCnTLT0Sdp2LPv0R3Hpq9URSptEspElrN2GOA0kBwb/jlj7hvH
 9MSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897002; x=1797501802;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sePFH4C8iFRBt/JU3AJDMnp4QSKA9WDAHNcsRIuYRWo=;
 b=FggyUUOjoQDRgMFpz66PG6q7OW5Bpr+xFuOk1tjlPA1I8E2M+A4shvjRPJhnZg81E1
 Yr5BqmcvDvyP7YZkpkpsRygWI5nDWAu5AiDZ7Ut+2vLBEQVjqWaCFvTw5mdtqc8M6kpN
 PAIhMmxExhGJI5gVCLuJejhvsx2nhkxGY0Jfgpl5LkT/qqhZTopIcj9NLXjxrR8HXRkD
 FMDZzw/AvH1rBrAVWotRYFEOsC/oJzAVHBOdDaI9PZL50gKn17qUpn9K43NCMvIPZPtW
 a2iXD3tnZO1t5xG2noJQArw4guoB8WklXbvdrLtCTSMv58DWqlzUwDzCcU3ffb+lVk5Q
 UPxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGHlQDSLSsBc/L54ZC0QPUiAGgi8Sz0b6+vG47fcs3rCxY/HiQQTXdmvZczFzBfwQZ3p2T9ln4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9MvlDwe2PA3Pb8UsWJgT/4XLjXWFoYUAqLGeWQVzHUDqhhA0Nc
 fFQkegsPYwfn49EBQiWMfkldgbPctfJix6ySNEw2bG4eRQX2bjUi9BaM0TyXKNvY8GgJ
X-Gm-Gg: AZFdTZfvltueKIWt2O4TF5QoyUshQS4fcQR7JSqQHCxApa9K4aeVWOJY+USmdjj7YQw
 6trrgVfvVu7QNfRNce2sf3+Cpe0oxG6a+SaErJSRSM+5FMZTepcRqP4rHmWrAUaclz2KEf0wh5C
 4cjZ98SaeWozPd+Jbo2eik2UAu+4zLJUzp7RXPzND7AnagxN8LARpVDv5g0wfL4yZ9vyaO/UhOL
 ILr8j0got0tnft8ALTsf4GGJeqxAtS5rVMTQImwtHJNBkQzWTKLMIU/nsoSsfTslIr8y+jht6pf
 hJ4YOLUGBm+J83FdXwFgMBEPiUTNYCBbOMhVOWwjEoDUZsZNJSxAi0ei3Klr6+u8CdoaNJ9H8We
 3cCiSiBdJXDIAGp+QDclvXvCFArDJ5voKa8oIEDT6Vj6sDVA0tsV8htyVCrIE1an/Fs4Q+3/Jut
 LXpXKpaxG7XD0LruEjLbGjOigwp7OTDwBrXaG9Jhs/q9ZZfUpaWpYHw0ku3EWViFCmJKo7HVrK1
 W0wpaOGLsg7WQF/zTBGanWyHovjw7dqyRyVTO+Hk71SNDihShMT50PBqv52NfAtr4XKk+eqn7ed
 XCx1YM6y36AZXevgOT4FMzwJFhRlMZsd52tg5fSDjk5cLQ==
X-Received: by 2002:a05:600c:6994:b0:4a1:c6f5:2450 with SMTP id
 5b1f17b1804b1-4bc19d826abmr38395375e9.17.1796897002216; 
 Thu, 10 Dec 2026 02:03:22 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:9c5f:6f93:707b:16a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad0f187sm19836745e9.4.2026.12.10.02.03.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:03:21 -0800 (PST)
From: "=?utf-8?q?Jo=C3=A3o_Peixoto?=" <jpeixoto@osyx.tech>
X-Google-Original-From: =?utf-8?q?Jo=C3=A3o_Peixoto?=
 <joaopeixotooficial@gmail.com>
Date: Thu, 10 Dec 2026 10:03:12 +0000
Subject: [PATCH 1/2] bootstd: android: read boot headers into cache-aligned
 buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-android-dma-align-v1-1-368fafc930fc@gmail.com>
References: <20261210-android-dma-align-v1-0-368fafc930fc@gmail.com>
In-Reply-To: <20261210-android-dma-align-v1-0-368fafc930fc@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2761;
 i=joaopeixotooficial@gmail.com; h=from:subject:message-id;
 bh=/9IU1EQFn3BR9d/Mn30nf/XzUhWvrfOVi14/q4ScqC0=;
 b=owEB7QES/pANAwAKAWwUoQNh0fi4AcsmYgBrGnjmHF/UkpYH9coLvCHru//PFp2+3HHqBk7mG
 ywOrgJgewuJAbMEAAEKAB0WIQR3celkhBiXawyoPAhsFKEDYdH4uAUCaxp45gAKCRBsFKEDYdH4
 uEecDACEdcZ6gNZxn2bzfbV4If9dcEiP37LG3A3neRlhpZgsbE4o+h2uKtRoV0Qqa3qZHF282q0
 a/2UZMQK0mSJgY/4UuFd8DRYlTI8djU1jglhjpRbCB+A3tm2jTae39lIWm4B0BMY+VrqbMVGXLm
 XFQXkyZ0GFxNhAahyaA+0yhYbp9MSL3p14j4TA5p4YQ7wzetJ0nRSysADdewrH1B7D4OoGLEahH
 MwhGLC2XPoVe22iludcWRpVHsEy4/I1cvCG2dag7FzQtuikym3ZwmofRHTtd5wapsl0IfEzl0EV
 q6WqjNlNQVycSXkVnW9zwDY4j3+Bs0JlQALB+q3yL/zHgzXR60KWEjde6SSXA8hf8IfnyOLx/3K
 Ymkkgv9i6hPwA99Qf8C1UItUkudVjj9vpqqW/ukwlUfxXOcqptsSFlg+LNgL6O+vwupAwsSlo75
 rrO+5eW1DpaNhfXbhbdJexoMjqbl1k9g87XvJEvXuVPTxBIbLESAaxnUq81FTHaeXpU0E=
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

scan_boot_part() and scan_vendor_boot_part() read the first blocks of
the boot and vendor_boot partitions with blk_read() into a buffer from
malloc(). Such a buffer does not start on a cache line, so its first
line also holds the chunk header that malloc() keeps in front of it.

When the block driver does DMA into the buffer on a system without
coherent caches, the cache invalidation around the transfer covers
whole cache lines. Where an invalidation discards dirty lines, as
cbo.inval does on RISC-V when the firmware sets menvcfg.CBIE to
invalidate, the chunk header that malloc() has just written is lost.
free() then works on stale header bytes and corrupts the heap.

This was seen on a SpacemiT K3 board booting Android from an SD card
with a vendor tree based on v2026.07. The free() at the end of
scan_boot_part() took the buffer's own chunk for a free neighbour and
unlinked it through the first bytes of the buffer, the "ANDROID!" magic
of the boot image. Every boot ended in a store access fault whose
address reads "YNDROID!", the magic plus the offset of the bk pointer.

Allocate both buffers with malloc_cache_aligned(), as buffers for block
reads are expected to be, so that the DMA shares no cache line with
other data.

Fixes: 125d9f3306ea ("bootstd: Add a bootmeth for Android")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: João Peixoto <joaopeixotooficial@gmail.com>
---
 boot/bootmeth_android.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/boot/bootmeth_android.c b/boot/bootmeth_android.c
index 6f7e232d2c3..b7721934f1d 100644
--- a/boot/bootmeth_android.c
+++ b/boot/bootmeth_android.c
@@ -22,6 +22,7 @@
 #include <image.h>
 #include <malloc.h>
 #include <mapmem.h>
+#include <memalign.h>
 #include <part.h>
 #include <version.h>
 #include "bootmeth_android.h"
@@ -91,7 +92,11 @@ static int scan_boot_part(struct udevice *blk, struct android_priv *priv)
 
 	num_blks = DIV_ROUND_UP(sizeof(struct andr_boot_img_hdr_v0), desc->blksz);
 	bufsz = num_blks * desc->blksz;
-	buf = malloc(bufsz);
+	/*
+	 * The block device may DMA into this buffer, so it must not share a
+	 * cache line with other data, such as the chunk header of malloc()
+	 */
+	buf = malloc_cache_aligned(bufsz);
 	if (!buf)
 		return log_msg_ret("buf", -ENOMEM);
 
@@ -138,7 +143,8 @@ static int scan_vendor_boot_part(struct udevice *blk, struct android_priv *priv)
 
 	num_blks = DIV_ROUND_UP(sizeof(struct andr_vnd_boot_img_hdr), desc->blksz);
 	bufsz = num_blks * desc->blksz;
-	buf = malloc(bufsz);
+	/* Cache-aligned for DMA, see scan_boot_part() */
+	buf = malloc_cache_aligned(bufsz);
 	if (!buf)
 		return log_msg_ret("buf", -ENOMEM);
 

-- 
2.53.0

